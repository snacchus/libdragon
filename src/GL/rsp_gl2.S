############################################################
# rsp_gl2.S
#
# Authors: Dennis Heinze <dennis.heinze@mailbox.org>
#
############################################################

#include <rsp_queue.inc>
#include <rdpq_macros.h>
#include "gl_constants.h"
#include "GL/gl_enums.h"
#include <rsp_magma_state.inc>

    .data

    RSPQ_BeginOverlayHeader
        RSPQ_DefineCommand GLCmd_PreInitPipe,   4   # 0x0
        RSPQ_DefineCommand GLCmd_PreInitPipeTex,4   # 0x1
        RSPQ_DefineCommand GLCmd_SetPipeline,   8   # 0x2
        RSPQ_DefineCommand GLCmd_PreInitMagma,  8   # 0x3
    RSPQ_EndOverlayHeader

    RSPQ_BeginSavedState
    #include "rsp_gl_state.inc"
    RSPQ_EndSavedState

COMBINER_TABLE:
    # No texture
    .quad RDPQ_COMBINER1((0, 0, 0, SHADE), (0, 0, 0, SHADE))         # "modulate"
    .quad RDPQ_COMBINER1((0, 0, 0, PRIM), (0, 0, 0, PRIM))           # constant "modulate"
    .quad RDPQ_COMBINER1((0, 0, 0, SHADE), (0, 0, 0, SHADE))         # "replace"
    .quad RDPQ_COMBINER1((0, 0, 0, PRIM), (0, 0, 0, PRIM))           # constant "replace"

    # Texture enabled
    .quad RDPQ_COMBINER1((TEX0, 0, SHADE, 0), (TEX0, 0, SHADE, 0))   # modulate
    .quad RDPQ_COMBINER1((TEX0, 0, PRIM, 0), (TEX0, 0, PRIM, 0))     # constant modulate
    .quad RDPQ_COMBINER1((0, 0, 0, TEX0), (0, 0, 0, TEX0))           # replace
    .quad RDPQ_COMBINER1((0, 0, 0, TEX0), (0, 0, 0, TEX0))           # constant replace

COMBINER_MIPMAPMASK_TABLE: 
    .quad RDPQ_COMB1_MASK
    .quad RDPQ_COMB1_MASK
    .quad RDPQ_COMB1_MASK
    .quad RDPQ_COMB1_MASK

    .quad RDPQ_COMB1_MASK ^ (1<<37) ^ (1<<21)
    .quad RDPQ_COMB1_MASK ^ (1<<37) ^ (1<<21)
    .quad RDPQ_COMB1_MASK ^ (1<<6) ^ (1<<0)
    .quad RDPQ_COMB1_MASK ^ (1<<6) ^ (1<<0)

    .align 4
MG_STATE_STAGING:
    _MgState 1
    .align 4
    TEXTURE_MATRIX: .ds.b 48
    TEXTURE_SIZE: .ds.b 4
    TEXTURE_OFFSET: .ds.b 4
    .align 3
    LIGHTING_LIGHTS: .ds.b 256
    .align 1
    LIGHTING_AMBIENT: .ds.b 6
    LIGHTING_HAS_POINTS: .ds.b 1
    LIGHTING_COUNT: .ds.b 1
    MATERIAL_DIFFUSE: .ds.b 8
    MATERIAL_AMBIENT: .ds.b 6
    MATERIAL_FLAGS: .ds.b 2
    MATERIAL_EMISSIVE: .ds.b 6
    .align 3
    FOG_PARAMS: .ds.b 6
    FOG_MASK: .ds.b 1
    .align 3
MG_STATE_STAGING_END:

    .text

    .func GLCmd_PreInitPipe
GLCmd_PreInitPipe:
    sh a0, %lo(GL_STATE_PRIM_TYPE)

    #define state_flags  k1
    #define state_flags2 k0

    lw state_flags, %lo(GL_STATE_FLAGS)
    lw state_flags2, %lo(GL_STATE_FLAGS2)

    # Determine Culling mode

    #define cull_mode       t1
    #define front_face      t2
    #define cull_enabled    t3
    #define tri_cull        t4

    andi cull_enabled, state_flags, FLAG_CULL_FACE
    beqz cull_enabled, 1f
    # Any non-negative value other than 0 or 1 signifies that no faces should be culled
    li tri_cull, 2

    lhu cull_mode, %lo(GL_STATE_CULL_MODE)
    lhu front_face, %lo(GL_STATE_FRONT_FACE)

    # Set TRI_CULL to a negative number to cull all faces
    beq cull_mode, GL_FRONT_AND_BACK, 1f
    li tri_cull, -1

    # tri_cull = (cull_mode == GL_BACK) ^ (front_face == GL_CW)
    xori cull_mode, GL_FRONT
    sltu tri_cull, zero, cull_mode
    xori front_face, GL_CCW
    sltu front_face, zero, front_face
    xor tri_cull, front_face

1:
    sb tri_cull, %lo(GL_TRI_CULL)

    #undef cull_mode
    #undef front_face
    #undef cull_enabled
    #undef tri_cull

    #define modes0          t8
    #define modes1          t9
    #define is_points       v0
    #define active_tex      s7

    # Get Active texture
    
    andi t1, state_flags, FLAG_TEXTURE_2D
    bnez t1, 1f
    li active_tex, %lo(GL_BOUND_TEXTURE_2D)
    andi t1, state_flags, FLAG_TEXTURE_1D
    bnez t1, 1f
    li active_tex, %lo(GL_BOUND_TEXTURE_1D)
    move active_tex, zero
1:
    #define tri_cmd     t4
    srl tri_cmd, state_flags, TRICMD_ATTR_SHIFT
    andi tri_cmd, TRICMD_ATTR_MASK
    ori tri_cmd, 0xCC00
    sh tri_cmd, %lo(GL_TRI_CMD)

    #undef tri_cmd

    # Multisampling
    and t0, state_flags2, FLAG2_REDUCED_ALIASING
    or modes0, t0, (SOM_TF0_RGB | SOM_TF1_RGB) >> 32
    and modes1, state_flags2, FLAG2_MULTISAMPLE

    # Alpha test
    andi t0, state_flags, FLAG_ALPHA_TEST
    beqz t0, 1f         
    lhu t1, %lo(GL_STATE_ALPHA_FUNC)
    xori t1, GL_GREATER
    sltu t0, t1, 1
    or modes1, t0
1:

    # Depth mask
    and t0, state_flags, FLAG_DEPTH_TEST | FLAG_DEPTH_MASK
    xor t0, FLAG_DEPTH_TEST | FLAG_DEPTH_MASK
    sltu t0, 1
    sll t0, SOM_Z_WRITE_SHIFT
    or modes1, t0

    #define depth_func t3

    # Depth test
    and t0, state_flags, FLAG_DEPTH_TEST
    beqz t0, 1f
    lhu depth_func, %lo(GL_STATE_DEPTH_FUNC)
    xori t1, depth_func, GL_ALWAYS
    sltu t1, zero, t1
    sll t0, t1, SOM_Z_COMPARE_SHIFT
    or modes1, t0
1:

    # Z mode
    xori t1, depth_func, GL_EQUAL
    beqz t1, 1f
    li t0, SOM_ZMODE_DECAL
    xori t1, depth_func, GL_LESS_INTERPENETRATING_N64
    beqz t1, 1f
    li t0, SOM_ZMODE_INTERPENETRATING
    andi t0, state_flags, FLAG_BLEND
    # t0 = (state_flags & FLAG_BLEND) ? SOM_ZMODE_TRANSPARENT : SOM_ZMODE_OPAQUE
    sll t0, ZMODE_BLEND_FLAG_SHIFT
1:
    or modes1, t0

    #undef depth_func

    # Dither
    andi t1, state_flags, FLAG_DITHER
    beqz t1, 1f
    li t0, (SOM_RGBDITHER_NONE | SOM_ALPHADITHER_NONE) >> 32
    lw t0, %lo(GL_STATE_DITHER_MODE)
1:
    or modes0, t0

    # Points
    lhu t0, %lo(GL_STATE_PRIM_TYPE)
    beqz t0, 1f                         # prim_type == GL_POINTS
    li is_points, 1

    addi t0, -1
    sltu t0, (GL_TRIANGLES - 1)
    bne t0, zero, 1f                    # prim_type == GL_LINES || prim_type == GL_LINE_LOOP || prim_type == GL_LINE_STRIP
    move is_points, zero

    lhu t0, %lo(GL_STATE_POLYGON_MODE)
    xori t0, GL_POINT
    sltu is_points, t0, 1               # polygon_mode == GL_POINT

1:
    bnez is_points, 1f
    sll t3, is_points, SOM_ZSOURCE_SHIFT
    or modes0, SOM_TEXTURE_PERSP >> 32
1:
    or modes1, t3

    # * Skip construction of CC/CB if FLAG2_USE_RDPQ_MATERIAL is active
    andi t1, state_flags2, FLAG2_USE_RDPQ_MATERIAL
    bnez t1, gl_skipcombinerblender

    # Blend cycle
    andi t0, state_flags, FLAG_BLEND
    beqz t0, 1f
    move t1, zero
    lw t1, %lo(GL_STATE_BLEND_CYCLE)
1:
    sw t1, %lo(RDPQ_MODE_BLENDER_STEPS) + 0x4

    # Fog cycle
    andi t0, state_flags, FLAG_FOG
    beqz t0, 1f
    move t2, zero
    li t2, RDPQ_FOG_STANDARD | SOM_BLENDING
1:
    sw t2, %lo(RDPQ_MODE_BLENDER_STEPS) + 0x0

    # Combiner
    move t5, is_points
    lw t3, %lo(GL_STATE_TEX_ENV_MODE)

    li t4, GL_REPLACE
    bne t3, t4, 1f
    nop
    ori t5, COMBINER_FLAG_REPLACE
1:
    srl t0, state_flags, TEX_ACTIVE_COMBINER_SHIFT
    andi t0, COMBINER_FLAG_TEXTURE
    or t5, t0

    sll t5, 3
    lw t0, %lo(COMBINER_TABLE) + 0x0(t5)
    lw t1, %lo(COMBINER_TABLE) + 0x4(t5)
    lw t2, %lo(COMBINER_MIPMAPMASK_TABLE) + 0x0(t5)
    lw t3, %lo(COMBINER_MIPMAPMASK_TABLE) + 0x4(t5)

    # TODO: The following is sort of equivalent to RDPQCmd_ResetMode. Maybe make that callable from ucode?

    sw t0, %lo(RDPQ_COMBINER) + 0x0
    sw t1, %lo(RDPQ_COMBINER) + 0x4
    sw t2, %lo(RDPQ_COMBINER_MIPMAPMASK) + 0x0
    sw t3, %lo(RDPQ_COMBINER_MIPMAPMASK) + 0x4

gl_skipcombinerblender:

    # * Skip specific GL texture flags if FLAG2_USE_RDPQ_TEXTURING is active and instead apply RDPQ ones

    andi t1, state_flags2, FLAG2_USE_RDPQ_TEXTURING
    bnez t1, gl_mergemask
    nop

    # Texture
    beqz active_tex, 2f
    lw t4, TEXTURE_FLAGS_OFFSET(active_tex)

    andi t5, t4, TEX_FLAG_COMPLETE
    beqz t5, 2f
    lhu t3, TEXTURE_MIN_FILTER_OFFSET(active_tex)
    lhu t2, TEXTURE_MAG_FILTER_OFFSET(active_tex)

    andi t5, t3, TEXTURE_MIPMAP_MASK
    or t2, t3
    andi t2, TEXTURE_BILINEAR_MASK

    # If bilinear sampling is active, texture coords need to be offset by half a texel,
    # which is 0x10 in s10.5
    andi t7, state_flags2, FLAG2_TEX_FLIP_T
    lh t6, %lo(GL_STATE_TEX_SIZE) + 2
    sll t1, t2, TEX_BILINEAR_OFFSET_SHIFT
    neg t1, t1
    beqz t7, 1f
    sh t1, %lo(GL_STATE_TEX_OFFSET) + 0
    sra t6, 1
    sub t1, t6
1:
    sh t1, %lo(GL_STATE_TEX_OFFSET) + 2

    beqz t5, 1f
    sll t2, TEX_BILINEAR_SHIFT
    or t2, SOM_TEXTURE_LOD >> 32

    andi t5, t4, TEX_FLAG_DETAIL
    sll t5, TEX_DETAIL_SHIFT
    or t2, t5

1:
    andi t3, TEXTURE_INTERPOLATE_MASK
    beqz t3, 1f
    nop # :(
    ori t2, SOMX_LOD_INTERPOLATE >> 32

1:
    # TODO: Combine into a single field?
    lbu t0, TEXTURE_LEVELS_COUNT_OFFSET(active_tex)
    lbu t1, TEXTURE_TLUT_MODE_OFFSET(active_tex)

    sll t0, SOMX_NUMLODS_SHIFT - 32
    sll t1, SOM_TLUT_SHIFT - 32

    or t0, t1
    or t7, t0, t2
    or modes0, t7
2:

    j 1f
    nop # :(
gl_mergemask:
    # If we have FLAG2_USE_RDPQ_TEXTURING active, we need to use some of the RDPQ params instead of GL's

    lw t1, %lo(RDPQ_OTHER_MODES) + 0x0
    and t1, RDPQ_TEXTURING_MASK
    and t2, modes0, ~(RDPQ_TEXTURING_MASK)
    or  modes0, t1, t2


1:

    lw t0, %lo(RDPQ_OTHER_MODES) + 0x0

    sw modes0, %lo(RDPQ_OTHER_MODES) + 0x0
    sw modes1, %lo(RDPQ_OTHER_MODES) + 0x4

    # If cycle mode was copy or fill, update scissor rect
    sll t0, ((64-2)-SOM_CYCLE_SHIFT)
    bgez t0, 1f
    lw a0, %lo(RDPQ_SCISSOR_RECT) + 0x0
    jal RDPQ_WriteSetScissor
    lw a1, %lo(RDPQ_SCISSOR_RECT) + 0x4

1:

    j RDPQ_UpdateRenderMode
    sw state_flags, %lo(GL_STATE_FLAGS)

    #undef modes0
    #undef modes1
    #undef is_points
    #undef active_tex
    #undef state_flags
    .endfunc

    .func GLCmd_PreInitPipeTex
GLCmd_PreInitPipeTex:
    #define tex_id          s0
    #define uploaded_tex    s1
    #define active_tex      s7
    #define active_tex_id   s6
    #define tex_flags       t7
    #define state_flags     k1
    #define state_flags2    k0

    # Skip processing texture state if we are using rdpq API for texturing
    # (FLAG2_USE_RDPQ_TEXTURING)
    lw state_flags2, %lo(GL_STATE_FLAGS2)
    andi t1, state_flags2, FLAG2_USE_RDPQ_TEXTURING
    beqz t1, 2f
    lw state_flags, %lo(GL_STATE_FLAGS)

    or state_flags, FLAG_TEXTURE_ACTIVE
    sw state_flags, %lo(GL_STATE_FLAGS)

    # If bilinear sampling is active, texture coords need to be offset by half a texel,
    # which is 0x10 in s10.5
    lw t2, %lo(RDPQ_OTHER_MODES) + 0x4
    and t2, (SOM_SAMPLE_BILINEAR >> 32)
    sll t2, t2, (SOM_SAMPLE_SHIFT - 32 + 1)

    andi t3, state_flags2, FLAG2_TEX_FLIP_T
    lh t6, %lo(GL_STATE_TEX_SIZE) + 2
    sll t1, t2, TEX_BILINEAR_OFFSET_SHIFT
    neg t1, t1
    beqz t7, 1f
    sh t1, %lo(GL_STATE_TEX_OFFSET) + 0
    sra t6, 1
    sub t1, t6

1:
    sh t1, %lo(GL_STATE_TEX_OFFSET) + 2
    j RSPQ_Loop

2:
    # Get pointer to active texture state in DMEM
    li active_tex_id, %lo(GL_STATE_TEXTURE_IDS) + 0x4
    andi t1, state_flags, FLAG_TEXTURE_2D
    bnez t1, 1f
    li active_tex, %lo(GL_BOUND_TEXTURE_2D)
    andi t1, state_flags, FLAG_TEXTURE_1D
    li active_tex_id, %lo(GL_STATE_TEXTURE_IDS) + 0x0
    bnez t1, 1f
    li active_tex, %lo(GL_BOUND_TEXTURE_1D)
    j gl_set_texture_not_active
1:
    lw uploaded_tex, %lo(GL_STATE_UPLOADED_TEX)

    # CHeck if the texture is complete (that is, all mipmaps have been loaded)
    # otherwise, we consider it not complete and avoid displaying it
    lw tex_flags, TEXTURE_FLAGS_OFFSET(active_tex)
    andi t0, tex_flags, TEX_FLAG_COMPLETE
    beqz t0, gl_set_texture_not_active

    # Copy width/height of the active texture into the state
    lh t0, IMAGE_WIDTH_OFFSET(active_tex)
    lh t1, IMAGE_HEIGHT_OFFSET(active_tex)
    andi t2, state_flags2, FLAG2_TEX_FLIP_T
    beqz t2, 1f
    sh t0, %lo(GL_STATE_TEX_SIZE) + 0
    neg t1, t1
1:
    sh t1, %lo(GL_STATE_TEX_SIZE) + 2

    # Make sure FLAG_TEXTURE_ACTIVE is set
    or state_flags, FLAG_TEXTURE_ACTIVE
    sw state_flags, %lo(GL_STATE_FLAGS)

    # Load ID of active texture (that is, RDRAM pointer)
    lw tex_id, (active_tex_id)
    
    # Proceed with the upload if:
    #  * the requested texture ID is different from the one currently uploaded to TMEM
    #  * the dirty flag is set
    bne tex_id, uploaded_tex, 1f
    andi t0, tex_flags, TEX_FLAG_UPLOAD_DIRTY
    beqz t0, RSPQ_Loop
#    nop

1:
    # OK we are going to do the upload. Update the state: clear dirty flag and
    # set the current texture ID.
    li t0, ~TEX_FLAG_UPLOAD_DIRTY
    and tex_flags, t0
    sw tex_flags, TEXTURE_FLAGS_OFFSET(active_tex)
    sw tex_id, %lo(GL_STATE_UPLOADED_TEX)

    # Do the upload: we tail call to the RSPQ block that is within 
    # the texture state (at offset TEXTURE_LEVELS_BLOCK_OFFSET). This
    # block was recorded by glTexImageN64 and contains the commands
    # necessary to upload the texture(s) to TMEM.
    addi a0, tex_id, TEXTURE_LEVELS_BLOCK_OFFSET
    j RSPQCmd_Call
    li a1, 1<<2   # nesting level 1

gl_set_texture_not_active:
    and state_flags, ~FLAG_TEXTURE_ACTIVE
    j RSPQ_Loop
    sw state_flags, %lo(GL_STATE_FLAGS)

    #undef active_tex
    #undef uploaded_tex
    #undef tex_id
    #undef tex_flags
    #undef state_flags
    #undef state_flags2
    .endfunc

    #############################################################
    # GLCmd_SetPipeline
    #
    # ARGS:
    #   a0: Bit 31..24: Command id
    #       Bit 23..0: RDRAM pointer to shader text
    #   a1: Bit 31..16: Offset into GL_PIPELINES
    #       Bit 15..0: shader text size
    #############################################################
    .func GLCmd_SetPipeline
GLCmd_SetPipeline:
    srl t0, a1, 16
    sw a0, %lo(GL_PIPELINES) + 0(t0)
    jr ra
    sh a1, %lo(GL_PIPELINES) + 6(t0)
    .endfunc

.set noreorder
.set noat
.set nomacro

#undef zero
#undef at
#undef v0
#undef v1
#undef a0
#undef a1
#undef a2
#undef a3
#undef t0
#undef t1
#undef t2
#undef t3
#undef t4
#undef t5
#undef t6
#undef t7
#undef s0
#undef s1
#undef s2
#undef s3
#undef s4
#undef s5
#undef s6
#undef s7
#undef t8
#undef t9
#undef k0
#undef k1
#undef gp
#undef sp
#undef fp
#undef ra
.equ hex.$zero, 0
.equ hex.$at, 1
.equ hex.$v0, 2
.equ hex.$v1, 3
.equ hex.$a0, 4
.equ hex.$a1, 5
.equ hex.$a2, 6
.equ hex.$a3, 7
.equ hex.$t0, 8
.equ hex.$t1, 9
.equ hex.$t2, 10
.equ hex.$t3, 11
.equ hex.$t4, 12
.equ hex.$t5, 13
.equ hex.$t6, 14
.equ hex.$t7, 15
.equ hex.$s0, 16
.equ hex.$s1, 17
.equ hex.$s2, 18
.equ hex.$s3, 19
.equ hex.$s4, 20
.equ hex.$s5, 21
.equ hex.$s6, 22
.equ hex.$s7, 23
.equ hex.$t8, 24
.equ hex.$t9, 25
.equ hex.$k0, 26
.equ hex.$k1, 27
.equ hex.$gp, 28
.equ hex.$sp, 29
.equ hex.$fp, 30
.equ hex.$ra, 31
#define vco 0
#define vcc 1
#define vce 2

GLCmd_PreInitMagma:
  lw $k0, %lo(GL_STATE_FLAGS + 0)                    ## L:1247 |      ^ | u32<$k0> flags = load(GL_STATE_FLAGS, 0);
  or $s7, $zero, $zero                               ## L:1251 |      2 | u32 features = 0;
  lui $s6, 0x3000                                    ## L:1253 |      3 | u32 env_mask = 0x30000000;
  and $s5, $k0, $s6                                  ## L:1254 |      4 | u32 tmp = flags & env_mask;
  bne $s5, $s6, LABEL_GLCmd_PreInitMagma_0001        ## L:1255 |      5 | if (tmp == env_mask)
  nop                                                ## L:1255 |     *7 | if (tmp == env_mask)
  lhu $s3, %lo(GL_TEX_GEN + 128)                     ## L:1258 |      8 | u16 mode_s = load(GL_TEX_GEN, 128);
  lhu $s2, %lo(GL_TEX_GEN + 130)                     ## L:1259 |      9 | u16 mode_t = load(GL_TEX_GEN, 130);
  addiu $s4, $zero, 9218                             ## L:1257 |     10 | u16 sphere_map = 0x2402;
  bne $s3, $s4, LABEL_GLCmd_PreInitMagma_0001        ## L:1260 |     11 | if (mode_s == sphere_map)
  nop                                                ## L:1260 |    *13 | if (mode_s == sphere_map)
  bne $s2, $s4, LABEL_GLCmd_PreInitMagma_0001        ## L:1262 |     14 | if (mode_t == sphere_map)
  nop                                                ## L:1262 |    *16 | if (mode_t == sphere_map)
  ori $s7, $s7, 1                                    ## L:1264 |     17 | features |= 1;
  LABEL_GLCmd_PreInitMagma_0001:
  andi $s4, $k0, 4096                                ## L:1269 |     18 | u32 normalize_enabled = flags & 0x1000;
  beq $s4, $zero, LABEL_GLCmd_PreInitMagma_0004      ## L:1270 |     19 | if (normalize_enabled != 0)
  nop                                                ## L:1270 |    *21 | if (normalize_enabled != 0)
  ori $s7, $s7, 2                                    ## L:1272 |     22 | features |= 2;
  LABEL_GLCmd_PreInitMagma_0004:
  sll $s7, $s7, 3                                    ## L:1275 |     23 | features = features << 3;
  addiu $at, $s7, GL_PIPELINES                       ## L:1277 |     24 | vec16 pipeline = load(features, GL_PIPELINES).xyzw;
  ldv $v28, 0, 0, $at                                ## L:1277 |     25 | vec16 pipeline = load(features, GL_PIPELINES).xyzw;
  lhu $s6, %lo(GL_MATRIX_PROJECTION + 54)            ## L:1291 |     26 | u16 m23f = load(GL_MATRIX_PROJECTION, 0x36);
  ori $at, $zero, %lo(MG_SHADER_TEXT)                ## L:1278 |     27 | store(pipeline.xyzw, MG_SHADER_TEXT);
  lh $s7, %lo(GL_MATRIX_PROJECTION + 22)             ## L:1290 |     28 | s16 m23i = load(GL_MATRIX_PROJECTION, 0x16);
  sdv $v28, 0, 0, $at                                ## L:1278 |     29 | store(pipeline.xyzw, MG_SHADER_TEXT);
  ori $at, $zero, %lo(GL_VIEWPORT_SCALE)             ## L:1283 |     30 | vec16 viewport = load(GL_VIEWPORT_SCALE, 0);
  lqv $v28, 0, 0, $at                                ## L:1283 |     31 | vec16 viewport = load(GL_VIEWPORT_SCALE, 0);
  or $s5, $s7, $s6                                   ## L:1292 |     32 | u16 m23 = m23i | m23f;
  ori $at, $zero, %lo(MG_VIEWPORT)                   ## L:1284 |     33 | store(viewport, MG_VIEWPORT, 0);
  bne $s5, $zero, LABEL_GLCmd_PreInitMagma_0005      ## L:1293 |     34 | if (m23 == 0)
  sqv $v28, 0, 0, $at                                ## L:1284 |    *36 | store(viewport, MG_VIEWPORT, 0);
  ori $s4, $zero, 0xFFFF                             ## L:1297 |     37 | u16 norm_factor = 0xFFFF;
  beq $zero, $zero, LABEL_GLCmd_PreInitMagma_0006    ## L:1298 |     38 | store(norm_factor, MG_VIEWPORT, 0x6);
  sh $s4, %lo(6 + MG_VIEWPORT)($zero)                ## L:1298 |    *40 | store(norm_factor, MG_VIEWPORT, 0x6);
  LABEL_GLCmd_PreInitMagma_0005:
  ori $at, $zero, %lo(GL_MATRIX_PROJECTION)          ## L:1320 |     41 | m:sint = load(GL_MATRIX_PROJECTION, 0x10);
  lqv $v28, 0, 48, $at                               ## L:1321 |     42 | m:ufract = load(GL_MATRIX_PROJECTION, 0x30);
  lqv $v27, 0, 16, $at                               ## L:1320 |     43 | m:sint = load(GL_MATRIX_PROJECTION, 0x10);
  ori $at, $zero, %lo(MG_VIEWPORT)                   ## L:1333 |   **46 | store(a:sfract.x, MG_VIEWPORT, 0x6);
  vmudl $v29, $v28, $v28.e2                          ## L:1324 |      ^ | vec32 a = m * m.z;
  vmadm $v29, $v27, $v28.e2                          ## L:1324 |     47 | vec32 a = m * m.z;
  vmadn $v26, $v28, $v27.e2                          ## L:1324 |     48 | vec32 a = m * m.z;
  vmadh $v25, $v27, $v27.e2                          ## L:1324 |     49 | vec32 a = m * m.z;
  vsubc $v24, $v26, $v00.e7                          ## L:1326 |   **52 | vec32 b = a - 1;
  vsub $v23, $v25, $v30.e7                           ## L:1326 |     53 | vec32 b = a - 1;
  vrcph $v25.e0, $v25.e6                             ## L:1328 |     54 | a.x = invert_half(a).Z;
  vrcpl $v26.e0, $v26.e6                             ## L:1328 |     55 | a.x = invert_half(a).Z;
  vrcph $v25.e0, $v00.e6                             ## L:1328 |     56 | a.x = invert_half(a).Z;
  vmudl $v29, $v26, $v24.e2                          ## L:1330 |   **59 | a *= b.z;
  vmadm $v29, $v25, $v24.e2                          ## L:1330 |     60 | a *= b.z;
  vmadn $v26, $v26, $v23.e2                          ## L:1330 |     61 | a *= b.z;
  vmadh $v25, $v25, $v23.e2                          ## L:1330 |     62 | a *= b.z;
  vmudn $v26, $v26, $v30.e6                          ## L:1331 |   **65 | a *= 2;
  vmadh $v25, $v25, $v30.e6                          ## L:1331 |  ***69 | a *= 2;
  ssv $v26, 0, 6, $at                                ## L:1333 |      ^ | store(a:sfract.x, MG_VIEWPORT, 0x6);
  LABEL_GLCmd_PreInitMagma_0006:
  lhu $s7, %lo(GL_TRI_CMD + 0)                       ## L:1339 |     70 | u16 tri_cmd = load(GL_TRI_CMD, 0);
  sh $s7, %lo(0 + MG_TRI_CMD)($zero)                 ## L:1340 |   **73 | store(tri_cmd, MG_TRI_CMD, 0);
  lbu $s7, %lo(GL_TRI_CULL + 0)                      ## L:1345 |     74 | u8 cull = load(GL_TRI_CULL, 0);
  andi $s5, $k0, 16384                               ## L:1354 |     75 | u32 palette_enabled = flags & 0x4000;
  beq $s5, $zero, LABEL_GLCmd_PreInitMagma_0007      ## L:1355 |     76 | if (palette_enabled != 0)
  sb $s7, %lo(0 + MG_CULL_MODE)($zero)               ## L:1346 |    *78 | store(cull, MG_CULL_MODE, 0);
  lw $s1, %lo(GL_PALETTE_PTR + 0)                    ## L:1358 |     79 | u32<$s1> palette_ptr = load(GL_PALETTE_PTR);
  lw $s4, %lo(GL_STATE_PALETTE_INDEX + 0)            ## L:1359 |     80 | u32 palette_index = load(GL_STATE_PALETTE_INDEX);
  addiu $t2, $zero, -32768                           ## L:1361 |     81 | dma_out_async(GL_MATRIX_PALETTE, rdram_ptr, 64);
  ori $t0, $zero, 63                                 ## L:1361 |     82 | dma_out_async(GL_MATRIX_PALETTE, rdram_ptr, 64);
  addu $s0, $s1, $s4                                 ## L:1360 |     83 | rdram_ptr = palette_ptr + palette_index;
  jal DMAExec                                        ## L:1361 |     84 | dma_out_async(GL_MATRIX_PALETTE, rdram_ptr, 64); ## Args: $t0, $t1, $s0, $s4, $t2
  ori $s4, $zero, %lo(GL_MATRIX_PALETTE)             ## L:1361 |    *86 | dma_out_async(GL_MATRIX_PALETTE, rdram_ptr, 64);
  lbu $s3, %lo(GL_CUR_MTX_INDEX + 0)                 ## L:1363 |     87 | u8 cur_mtx_index = load(GL_CUR_MTX_INDEX);
  or $t2, $zero, $zero                               ## L:1367 |     88 | dma_in_async(MG_MATRIX_MV, rdram_ptr, 64);
  sll $s4, $s3, 6                                    ## L:1364 |    *90 | palette_index = cur_mtx_index << 6;
  addu $s0, $s1, $s4                                 ## L:1366 |     91 | rdram_ptr = palette_ptr + palette_index;
  ori $s4, $zero, %lo(MG_MATRIX_MV)                  ## L:1367 |     92 | dma_in_async(MG_MATRIX_MV, rdram_ptr, 64);
  jal DMAExec                                        ## L:1367 |     93 | dma_in_async(MG_MATRIX_MV, rdram_ptr, 64); ## Args: $t0, $t1, $s0, $s4, $t2
  ori $t0, $zero, 63                                 ## L:1367 |    *95 | dma_in_async(MG_MATRIX_MV, rdram_ptr, 64);
  beq $zero, $zero, LABEL_GLCmd_PreInitMagma_0008    ## L:1367 |     96 | dma_in_async(MG_MATRIX_MV, rdram_ptr, 64);
  nop                                                ## L:1367 |    *98 | dma_in_async(MG_MATRIX_MV, rdram_ptr, 64);
  LABEL_GLCmd_PreInitMagma_0007:
  ori $s7, $zero, %lo(GL_MATRIX_MODELVIEW)           ## L:1371 |     99 | copy_src = GL_MATRIX_MODELVIEW;
  lqv $v28, 0, 0, $s7                                ## L:1234 |    100 | vec16 m0 = load(src, 0x00);
  lqv $v27, 0, 16, $s7                               ## L:1235 |    101 | vec16 m1 = load(src, 0x10);
  ori $s6, $zero, %lo(MG_MATRIX_MV)                  ## L:1372 |    102 | copy_dst = MG_MATRIX_MV;
  lqv $v25, 0, 48, $s7                               ## L:1237 |    103 | vec16 m3 = load(src, 0x30);
  sqv $v28, 0, 0, $s6                                ## L:1239 |    104 | store(m0, dst, 0x00);
  lqv $v26, 0, 32, $s7                               ## L:1236 |    105 | vec16 m2 = load(src, 0x20);
  sqv $v27, 0, 16, $s6                               ## L:1240 |    106 | store(m1, dst, 0x10);
  sqv $v25, 0, 48, $s6                               ## L:1242 |   *108 | store(m3, dst, 0x30);
  sqv $v26, 0, 32, $s6                               ## L:1241 |    109 | store(m2, dst, 0x20);
  LABEL_GLCmd_PreInitMagma_0008:
  ori $s7, $zero, %lo(GL_MATRIX_PROJECTION)          ## L:1376 |    110 | copy_src = GL_MATRIX_PROJECTION;
  lqv $v27, 0, 16, $s7                               ## L:1235 |    111 | vec16 m1 = load(src, 0x10);
  lqv $v26, 0, 32, $s7                               ## L:1236 |    112 | vec16 m2 = load(src, 0x20);
  lqv $v28, 0, 0, $s7                                ## L:1234 |    113 | vec16 m0 = load(src, 0x00);
  ori $s6, $zero, %lo(MG_MATRIX_P)                   ## L:1377 |    114 | copy_dst = MG_MATRIX_P;
  lqv $v25, 0, 48, $s7                               ## L:1237 |    115 | vec16 m3 = load(src, 0x30);
  sqv $v27, 0, 16, $s6                               ## L:1240 |    116 | store(m1, dst, 0x10);
  ori $at, $zero, %lo(GL_MATRIX_TEXTURE)             ## L:1386 |    117 | tm0:sint   = load(GL_MATRIX_TEXTURE, 0x00).xyzw;
  sqv $v28, 0, 0, $s6                                ## L:1239 |    118 | store(m0, dst, 0x00);
  sqv $v26, 0, 32, $s6                               ## L:1241 |    119 | store(m2, dst, 0x20);
  sqv $v25, 0, 48, $s6                               ## L:1242 |    120 | store(m3, dst, 0x30);
  ldv $v28, 0, 32, $at                               ## L:1387 |    121 | tm0:ufract = load(GL_MATRIX_TEXTURE, 0x20).xyzw;
  ldv $v26, 0, 40, $at                               ## L:1389 |    122 | tm1:ufract = load(GL_MATRIX_TEXTURE, 0x28).xyzw;
  ldv $v27, 0, 0, $at                                ## L:1386 |    123 | tm0:sint   = load(GL_MATRIX_TEXTURE, 0x00).xyzw;
  ldv $v23, 0, 24, $at                               ## L:1390 |    124 | tm3:sint   = load(GL_MATRIX_TEXTURE, 0x18).xyzw;
  ldv $v24, 0, 56, $at                               ## L:1391 |    125 | tm3:ufract = load(GL_MATRIX_TEXTURE, 0x38).xyzw;
  ldv $v25, 0, 8, $at                                ## L:1388 |    126 | tm1:sint   = load(GL_MATRIX_TEXTURE, 0x08).xyzw;
  ori $at, $zero, %lo(GL_STATE_TEX_SIZE)             ## L:1393 |    127 | vec16 tex_size = load(GL_STATE_TEX_SIZE, 0).xy;
  llv $v21, 0, 4, $at                                ## L:1394 |    128 | vec16 tex_offset = load(GL_STATE_TEX_SIZE, 4).xy;
  llv $v22, 0, 0, $at                                ## L:1393 |    129 | vec16 tex_size = load(GL_STATE_TEX_SIZE, 0).xy;
  ori $at, $zero, %lo(TEXTURE_MATRIX)                ## L:1396 |    130 | store(tm0:sint.xyzw,    TEXTURE_MATRIX, 0x00);
  sdv $v28, 0, 24, $at                               ## L:1397 |   *132 | store(tm0:ufract.xyzw,  TEXTURE_MATRIX, 0x18);
  sdv $v23, 0, 16, $at                               ## L:1400 |    133 | store(tm3:sint.xyzw,    TEXTURE_MATRIX, 0x10);
  sdv $v26, 0, 32, $at                               ## L:1399 |    134 | store(tm1:ufract.xyzw,  TEXTURE_MATRIX, 0x20);
  sdv $v25, 0, 8, $at                                ## L:1398 |    135 | store(tm1:sint.xyzw,    TEXTURE_MATRIX, 0x08);
  sdv $v27, 0, 0, $at                                ## L:1396 |    136 | store(tm0:sint.xyzw,    TEXTURE_MATRIX, 0x00);
  sdv $v24, 0, 40, $at                               ## L:1401 |    137 | store(tm3:ufract.xyzw,  TEXTURE_MATRIX, 0x28);
  ori $at, $zero, %lo(GL_STATE_TEX_SIZE)             ## L:1403 |    138 | vec16 tex_size = load(GL_STATE_TEX_SIZE, 0).xy;
  llv $v20, 0, 0, $at                                ## L:1403 |    139 | vec16 tex_size = load(GL_STATE_TEX_SIZE, 0).xy;
  or $s7, $zero, $zero                               ## L:1414 |    140 | u32 color_constant = 0;
  llv $v19, 0, 4, $at                                ## L:1404 |    141 | vec16 tex_offset = load(GL_STATE_TEX_SIZE, 4).xy;
  ori $at, $zero, %lo(TEXTURE_SIZE)                  ## L:1408 |   *143 | store(tex_size.xy, TEXTURE_SIZE);
  vmudn $v20, $v20, $v30.e1                          ## L:1406 |      ^ | tex_size = tex_size << 6;
  slv $v20, 0, 0, $at                                ## L:1408 | ***147 | store(tex_size.xy, TEXTURE_SIZE);
  ori $at, $zero, %lo(TEXTURE_OFFSET)                ## L:1409 |    148 | store(tex_offset.xy, TEXTURE_OFFSET);
  bne $a1, $zero, LABEL_GLCmd_PreInitMagma_0009      ## L:1415 |    149 | if (client_flags == 0) {
  slv $v19, 0, 0, $at                                ## L:1409 |   *151 | store(tex_offset.xy, TEXTURE_OFFSET);
  addiu $s7, $zero, 1                                ## L:1416 |    152 | color_constant = 1;
  LABEL_GLCmd_PreInitMagma_0009:
  or $s6, $zero, $zero                               ## L:1423 |    153 | u8 light_count = 0;
  or $s5, $zero, $zero                               ## L:1424 |    154 | u8 point_count = 0;
  andi $s3, $k0, 1024                                ## L:1428 |    155 | u32 enabled = flags & 0x400;
  beq $s3, $zero, LABEL_GLCmd_PreInitMagma_000A      ## L:1429 |    156 | if (enabled != 0)
  or $s4, $zero, $zero                               ## L:1426 |   *158 | u16 color_material = 0;
  ori $at, $zero, %lo(GL_STATE_LIGHT_AMBIENT)        ## L:1431 |    159 | light_ambient.xyzw = load(GL_STATE_LIGHT_AMBIENT, 0);
  lqv $v28, 0, 0, $at                                ## L:1431 |    160 | light_ambient.xyzw = load(GL_STATE_LIGHT_AMBIENT, 0);
  ori $at, $zero, %lo(GL_MAT_AMBIENT)                ## L:1432 |    161 | ambient.xyzw = load(GL_MAT_AMBIENT, 0);
  lqv $v27, 0, 0, $at                                ## L:1432 |    162 | ambient.xyzw = load(GL_MAT_AMBIENT, 0);
  andi $s2, $k0, 2048                                ## L:1437 |    163 | u32 color_material_enabled = flags & 0x800;
  ori $at, $zero, %lo(GL_MAT_DIFFUSE)                ## L:1433 |    164 | diffuse.xyzw = load(GL_MAT_DIFFUSE, 0);
  lqv $v26, 0, 0, $at                                ## L:1433 |    165 | diffuse.xyzw = load(GL_MAT_DIFFUSE, 0);
  ori $at, $zero, %lo(GL_MAT_EMISSIVE)               ## L:1434 |    166 | emissive.xyzw = load(GL_MAT_EMISSIVE, 0);
  beq $s2, $zero, LABEL_GLCmd_PreInitMagma_000C      ## L:1438 |    167 | if (color_material_enabled != 0) {
  lqv $v25, 0, 0, $at                                ## L:1434 |   *169 | emissive.xyzw = load(GL_MAT_EMISSIVE, 0);
  bne $a1, $zero, LABEL_GLCmd_PreInitMagma_000C      ## L:1440 |    170 | if (client_flags == 0) {
  lhu $s4, %lo(GL_MAT_COLOR_TARGET + 0)              ## L:1439 |   *172 | color_material = load(GL_MAT_COLOR_TARGET);
  ori $at, $zero, %lo(GL_CUR_COLOR)                  ## L:1441 |    173 | vec16 color = load(GL_CUR_COLOR).xyzw;
  ldv $v23, 0, 0, $at                                ## L:1441 |    174 | vec16 color = load(GL_CUR_COLOR).xyzw;
  andi $s1, $s4, 1                                   ## L:1442 |    175 | u16 tmp = color_material & 0x1;
  beq $s1, $zero, LABEL_GLCmd_PreInitMagma_000E      ## L:1443 |    176 | if (tmp != 0) {
  nop                                                ## L:1443 |   *178 | if (tmp != 0) {
  vor $v26, $v00, $v23                               ## L:1444 |    179 | diffuse = color;
  LABEL_GLCmd_PreInitMagma_000E:
  andi $s1, $s4, 2                                   ## L:1446 |      ^ | tmp = color_material & 0x2;
  beq $s1, $zero, LABEL_GLCmd_PreInitMagma_000F      ## L:1447 |    180 | if (tmp != 0) {
  nop                                                ## L:1447 |   *182 | if (tmp != 0) {
  vor $v27, $v00, $v23                               ## L:1448 |    183 | ambient = color;
  LABEL_GLCmd_PreInitMagma_000F:
  andi $s1, $s4, 4                                   ## L:1450 |      ^ | tmp = color_material & 0x4;
  beq $s1, $zero, LABEL_GLCmd_PreInitMagma_0010      ## L:1451 |    184 | if (tmp != 0) {
  nop                                                ## L:1451 |   *186 | if (tmp != 0) {
  vor $v25, $v00, $v23                               ## L:1452 |    187 | emissive = color;
  LABEL_GLCmd_PreInitMagma_0010:
  or $s4, $zero, $zero                               ## L:1455 |      ^ | color_material = 0;
  LABEL_GLCmd_PreInitMagma_000C:
  ori $sp, $zero, %lo(LIGHTING_LIGHTS)               ## L:1462 |    188 | u16 out_ptr = LIGHTING_LIGHTS;
  lui $s1, 0x10                                      ## L:1459 |    189 | u32 light_flag = 0x100000;
  ori $s0, $zero, %lo(GL_LIGHTS)                     ## L:1460 |    190 | u16 light_ptr = GL_LIGHTS;
  ori $fp, $zero, %lo(GL_TEX_GEN)                    ## L:1461 |    191 | u16 light_end = GL_TEX_GEN;
  LABEL_GLCmd_PreInitMagma_0011:
  sltu $at, $s0, $fp                                 ## L:1463 |    192 | while (light_ptr < light_end)
  beq $at, $zero, LABEL_GLCmd_PreInitMagma_0012      ## L:1463 |    193 | while (light_ptr < light_end)
  nop                                                ## L:1463 |   *195 | while (light_ptr < light_end)
  and $k1, $k0, $s1                                  ## L:1465 |    196 | u32 light_enabled = flags & light_flag;
  beq $k1, $zero, LABEL_GLCmd_PreInitMagma_0013      ## L:1466 |    197 | if (light_enabled != 0) {
  nop                                                ## L:1466 |   *199 | if (light_enabled != 0) {
  lh $t9, 6($s0)                                     ## L:1475 |    200 | s16 w = load(light_ptr, 6);
  lqv $v23, 0, 0, $s0                                ## L:1467 |    201 | vec16 light_props0 = load(light_ptr, 0x00);
  lqv $v22, 0, 16, $s0                               ## L:1468 |    202 | vec16 light_props1 = load(light_ptr, 0x10);
  sdv $v23, 8, 8, $sp                                ## L:1471 |  **205 | store(light_props0.XYZW, out_ptr, 0x08);
  sdv $v22, 0, 16, $sp                               ## L:1472 |    206 | store(light_props1.xyzw, out_ptr, 0x10);
  sdv $v23, 0, 0, $sp                                ## L:1470 |    207 | store(light_props0.xyzw, out_ptr, 0x00);
  beq $t9, $zero, LABEL_GLCmd_PreInitMagma_0014      ## L:1476 |    208 | if (w != 0) {
  sdv $v22, 8, 24, $sp                               ## L:1473 |   *210 | store(light_props1.XYZW, out_ptr, 0x18);
  addiu $s5, $s5, 1                                  ## L:1477 |    211 | point_count += 1;
  LABEL_GLCmd_PreInitMagma_0014:
  addiu $s6, $s6, 1                                  ## L:1480 |    212 | light_count += 1;
  addiu $sp, $sp, 32                                 ## L:1481 |    213 | out_ptr += 32;
  LABEL_GLCmd_PreInitMagma_0013:
  sll $s1, $s1, 1                                    ## L:1484 |    214 | light_flag = light_flag << 1;
  j LABEL_GLCmd_PreInitMagma_0011                    ## L:1484 |    215 | light_flag = light_flag << 1;
  addiu $s0, $s0, 32                                 ## L:1483 |   *217 | light_ptr += 32;
  LABEL_GLCmd_PreInitMagma_0012:
  beq $zero, $zero, LABEL_GLCmd_PreInitMagma_000B    ## L:1484 |    218 | light_flag = light_flag << 1;
  nop                                                ## L:1484 |   *220 | light_flag = light_flag << 1;
  LABEL_GLCmd_PreInitMagma_000A:
  addiu $at, $zero, 32767                            ## L:1488 |    221 | light_ambient.x = 0x7FFF;
  vor $v25, $v00, $v00                               ## L:1487 |      ^ | emissive = VZERO;
  mtc2 $at, $v28.e0                                  ## L:1488 |    222 | light_ambient.x = 0x7FFF;
  beq $a1, $zero, LABEL_GLCmd_PreInitMagma_0015      ## L:1491 |    223 | if (client_flags != 0) {
  vor $v28, $v00, $v28.e0                            ## L:1489 | ***227 | light_ambient = light_ambient.x;
  beq $zero, $zero, LABEL_GLCmd_PreInitMagma_000B    ## L:1492 |    228 | color_material = 0x1 | 0x2;
  addiu $s4, $zero, 3                                ## L:1492 |   *230 | color_material = 0x1 | 0x2;
  LABEL_GLCmd_PreInitMagma_0015:
  ori $at, $zero, %lo(GL_CUR_COLOR)                  ## L:1494 |    231 | ambient = load(GL_CUR_COLOR).xyzw;
  ldv $v27, 0, 0, $at                                ## L:1494 |    232 | ambient = load(GL_CUR_COLOR).xyzw;
  vor $v26, $v00, $v27                               ## L:1495 | ***236 | diffuse = ambient;
  LABEL_GLCmd_PreInitMagma_000B:
  ori $at, $zero, %lo(LIGHTING_AMBIENT)              ## L:1499 |      ^ | @Barrier("store_lighting") store(light_ambient.xyzw, LIGHTING_AMBIENT, 0); ## Barrier: 0x1
  sdv $v28, 0, 0, $at                                ## L:1499 |    237 | @Barrier("store_lighting") store(light_ambient.xyzw, LIGHTING_AMBIENT, 0); ## Barrier: 0x1
  sb $s5, %lo(0 + LIGHTING_HAS_POINTS)($zero)        ## L:1500 |    238 | @Barrier("store_lighting") store(point_count, LIGHTING_HAS_POINTS, 0); ## Barrier: 0x1
  sb $s6, %lo(0 + LIGHTING_COUNT)($zero)             ## L:1501 |    239 | @Barrier("store_lighting") store(light_count, LIGHTING_COUNT, 0); ## Barrier: 0x1
  ori $at, $zero, %lo(MATERIAL_DIFFUSE)              ## L:1502 |    240 | @Barrier("store_lighting") store(diffuse.xyzw, MATERIAL_DIFFUSE, 0); ## Barrier: 0x1
  sdv $v26, 0, 0, $at                                ## L:1502 |    241 | @Barrier("store_lighting") store(diffuse.xyzw, MATERIAL_DIFFUSE, 0); ## Barrier: 0x1
  ori $at, $zero, %lo(MATERIAL_AMBIENT)              ## L:1503 |    242 | @Barrier("store_lighting") store(ambient.xyzw, MATERIAL_AMBIENT, 0); ## Barrier: 0x1
  sdv $v27, 0, 0, $at                                ## L:1503 |    243 | @Barrier("store_lighting") store(ambient.xyzw, MATERIAL_AMBIENT, 0); ## Barrier: 0x1
  sh $s4, %lo(0 + MATERIAL_FLAGS)($zero)             ## L:1504 |    244 | @Barrier("store_lighting") store(color_material, MATERIAL_FLAGS, 0); ## Barrier: 0x1
  ori $at, $zero, %lo(MATERIAL_EMISSIVE)             ## L:1505 |    245 | @Barrier("store_lighting") store(emissive.xyzw, MATERIAL_EMISSIVE, 0); ## Barrier: 0x1
  sdv $v25, 0, 0, $at                                ## L:1505 |    246 | @Barrier("store_lighting") store(emissive.xyzw, MATERIAL_EMISSIVE, 0); ## Barrier: 0x1
  ori $at, $zero, %lo(GL_STATE_FOG_PARAMS)           ## L:1510 |    247 | vec32 fog_parms = load(GL_STATE_FOG_PARAMS, 0).xy;
  llv $v28, 0, 4, $at                                ## L:1510 |    248 | vec32 fog_parms = load(GL_STATE_FOG_PARAMS, 0).xy;
  llv $v27, 0, 0, $at                                ## L:1510 |    249 | vec32 fog_parms = load(GL_STATE_FOG_PARAMS, 0).xy;
  andi $s7, $k0, 8                                   ## L:1518 |  **252 | u32 enabled = flags & 0x8;
  vsubc $v26, $v28, $v28.e1                          ## L:1511 |      ^ | vec32 diff = fog_parms - fog_parms.y;
  addiu $s6, $zero, 119                              ## L:1519 |    253 | u8 mask = 0x77;
  vsub $v25, $v27, $v27.e1                           ## L:1511 |      ^ | vec32 diff = fog_parms - fog_parms.y;
  vrcph $v23.e0, $v25.e0                             ## L:1513 | ***257 | factor.x = invert_half(diff).x;
  vrcpl $v24.e0, $v26.e0                             ## L:1513 |    258 | factor.x = invert_half(diff).x;
  vrcph $v23.e0, $v00.e0                             ## L:1513 |    259 | factor.x = invert_half(diff).x;
  vmudl $v22, $v24, $v31.e4                          ## L:1514 |  **262 | vec16 factor_f = factor << 11;
  vmadn $v22, $v23, $v31.e4                          ## L:1514 |    263 | vec16 factor_f = factor << 11;
  vsubc $v21, $v00, $v28.e1                          ## L:1515 |    264 | vec32 offset = VZERO - fog_parms.y;
  vsub $v20, $v00, $v27.e1                           ## L:1515 |    265 | vec32 offset = VZERO - fog_parms.y;
  vmudl $v29, $v21, $v30.e2                          ## L:1516 |  **268 | offset = offset << 5;
  vmadn $v20, $v20, $v30.e2                          ## L:1516 |    269 | offset = offset << 5;
  bne $s7, $zero, LABEL_GLCmd_PreInitMagma_0017      ## L:1520 |      ^ | if (enabled == 0) {
  vmudn $v21, $v21, $v30.e2                          ## L:1516 |   *271 | offset = offset << 5;
  addiu $s6, $zero, 255                              ## L:1521 |    272 | mask = 0xFF;
  LABEL_GLCmd_PreInitMagma_0017:
  ori $at, $zero, %lo(FOG_PARAMS)                    ## L:1524 |    273 | store(offset:sint.x, FOG_PARAMS, 0x0);
  ssv $v22, 0, 4, $at                                ## L:1526 |    274 | store(factor_f.x, FOG_PARAMS, 0x4);
  ssv $v21, 0, 2, $at                                ## L:1525 |    275 | store(offset:ufract.x, FOG_PARAMS, 0x2);
  sb $s6, %lo(0 + FOG_MASK)($zero)                   ## L:1527 |    276 | store(mask, FOG_MASK, 0);
  jal DmaMagmaState                                  ## L:1530 |    277 | DmaMagmaState();
  ssv $v20, 0, 0, $at                                ## L:1524 |   *279 | store(offset:sint.x, FOG_PARAMS, 0x0);
  j RSPQ_Loop                                        ## L:1531 |    280 | }
  nop                                                ## L:1531 |   *282 | }

GLCmd_PreInitMagma_end:

#define zero $0
#define v0 $2
#define v1 $3
#define a0 $4
#define a1 $5
#define a2 $6
#define a3 $7
#define t0 $8
#define t1 $9
#define t2 $10
#define t3 $11
#define t4 $12
#define t5 $13
#define t6 $14
#define t7 $15
#define s0 $16
#define s1 $17
#define s2 $18
#define s3 $19
#define s4 $20
#define s5 $21
#define s6 $22
#define s7 $23
#define t8 $24
#define t9 $25
#define k0 $26
#define k1 $27
#define gp $28
#define sp $29
#define fp $30
#define ra $31

.set at
.set macro

DmaMagmaState:
    li t0, MG_STATE_STAGING_END - MG_STATE_STAGING
    addi t0, 0x7
    andi t0, 0xFFF8
    addi t0, -1
    li s4, %lo(MG_STATE_STAGING)
    j DMAOut
    move s0, a0

#include "rsp_gl_common.inc"
#include <rsp_rdpq.inc>
