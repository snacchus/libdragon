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
  lw $k0, %lo(GL_STATE_FLAGS + 0)                    ## L:1234 |      ^ | u32<$k0> flags = load(GL_STATE_FLAGS, 0);
  lui $s6, 0x3000                                    ## L:1240 |      2 | u32 env_mask = 0x30000000;
  and $s5, $k0, $s6                                  ## L:1241 |     *4 | u32 tmp = flags & env_mask;
  bne $s5, $s6, LABEL_GLCmd_PreInitMagma_0001        ## L:1242 |      5 | if (tmp == env_mask)
  or $s7, $zero, $zero                               ## L:1238 |     *7 | u32 features = 0;
  lhu $s3, %lo(GL_TEX_GEN + 128)                     ## L:1245 |      8 | u16 mode_s = load(GL_TEX_GEN, 128);
  addiu $s4, $zero, 9218                             ## L:1244 |      9 | u16 sphere_map = 0x2402;
  lhu $s2, %lo(GL_TEX_GEN + 130)                     ## L:1246 |     10 | u16 mode_t = load(GL_TEX_GEN, 130);
  bne $s3, $s4, LABEL_GLCmd_PreInitMagma_0001        ## L:1247 |     11 | if (mode_s == sphere_map)
  nop                                                ## L:1247 |    *13 | if (mode_s == sphere_map)
  bne $s2, $s4, LABEL_GLCmd_PreInitMagma_0001        ## L:1249 |     14 | if (mode_t == sphere_map)
  nop                                                ## L:1249 |    *16 | if (mode_t == sphere_map)
  ori $s7, $s7, 1                                    ## L:1251 |     17 | features |= 1;
  LABEL_GLCmd_PreInitMagma_0001:
  andi $s4, $k0, 4096                                ## L:1256 |     18 | u32 normalize_enabled = flags & 0x1000;
  beq $s4, $zero, LABEL_GLCmd_PreInitMagma_0004      ## L:1257 |     19 | if (normalize_enabled != 0)
  nop                                                ## L:1257 |    *21 | if (normalize_enabled != 0)
  ori $s7, $s7, 2                                    ## L:1259 |     22 | features |= 2;
  LABEL_GLCmd_PreInitMagma_0004:
  sll $s7, $s7, 3                                    ## L:1262 |     23 | features = features << 3;
  addiu $at, $s7, GL_PIPELINES                       ## L:1264 |     24 | vec16 pipeline = load(features, GL_PIPELINES).xyzw;
  ldv $v28, 0, 0, $at                                ## L:1264 |     25 | vec16 pipeline = load(features, GL_PIPELINES).xyzw;
  lhu $s6, %lo(GL_MATRIX_PROJECTION + 54)            ## L:1278 |     26 | u16 m23f = load(GL_MATRIX_PROJECTION, 0x36);
  ori $at, $zero, %lo(MG_SHADER_TEXT)                ## L:1265 |     27 | store(pipeline.xyzw, MG_SHADER_TEXT);
  lh $s7, %lo(GL_MATRIX_PROJECTION + 22)             ## L:1277 |     28 | s16 m23i = load(GL_MATRIX_PROJECTION, 0x16);
  sdv $v28, 0, 0, $at                                ## L:1265 |     29 | store(pipeline.xyzw, MG_SHADER_TEXT);
  ori $at, $zero, %lo(GL_VIEWPORT_SCALE)             ## L:1270 |     30 | vec16 viewport = load(GL_VIEWPORT_SCALE, 0);
  lqv $v28, 0, 0, $at                                ## L:1270 |     31 | vec16 viewport = load(GL_VIEWPORT_SCALE, 0);
  or $s5, $s7, $s6                                   ## L:1279 |     32 | u16 m23 = m23i | m23f;
  ori $at, $zero, %lo(MG_VIEWPORT)                   ## L:1271 |     33 | store(viewport, MG_VIEWPORT, 0);
  bne $s5, $zero, LABEL_GLCmd_PreInitMagma_0005      ## L:1280 |     34 | if (m23 == 0)
  sqv $v28, 0, 0, $at                                ## L:1271 |    *36 | store(viewport, MG_VIEWPORT, 0);
  ori $s4, $zero, 0xFFFF                             ## L:1284 |     37 | u16 norm_factor = 0xFFFF;
  beq $zero, $zero, LABEL_GLCmd_PreInitMagma_0006    ## L:1285 |     38 | store(norm_factor, MG_VIEWPORT, 0x6);
  sh $s4, %lo(6 + MG_VIEWPORT)($zero)                ## L:1285 |    *40 | store(norm_factor, MG_VIEWPORT, 0x6);
  LABEL_GLCmd_PreInitMagma_0005:
  ori $at, $zero, %lo(GL_MATRIX_PROJECTION)          ## L:1307 |     41 | m:sint = load(GL_MATRIX_PROJECTION, 0x10);
  lqv $v28, 0, 48, $at                               ## L:1308 |     42 | m:ufract = load(GL_MATRIX_PROJECTION, 0x30);
  lqv $v27, 0, 16, $at                               ## L:1307 |     43 | m:sint = load(GL_MATRIX_PROJECTION, 0x10);
  ori $at, $zero, %lo(MG_VIEWPORT)                   ## L:1320 |   **46 | store(a:sfract.x, MG_VIEWPORT, 0x6);
  vmudl $v29, $v28, $v28.e2                          ## L:1311 |      ^ | vec32 a = m * m.z;
  vmadm $v29, $v27, $v28.e2                          ## L:1311 |     47 | vec32 a = m * m.z;
  vmadn $v26, $v28, $v27.e2                          ## L:1311 |     48 | vec32 a = m * m.z;
  vmadh $v25, $v27, $v27.e2                          ## L:1311 |     49 | vec32 a = m * m.z;
  vsubc $v24, $v26, $v00.e7                          ## L:1313 |   **52 | vec32 b = a - 1;
  vsub $v23, $v25, $v30.e7                           ## L:1313 |     53 | vec32 b = a - 1;
  vrcph $v25.e0, $v25.e6                             ## L:1315 |     54 | a.x = invert_half(a).Z;
  vrcpl $v26.e0, $v26.e6                             ## L:1315 |     55 | a.x = invert_half(a).Z;
  vrcph $v25.e0, $v00.e6                             ## L:1315 |     56 | a.x = invert_half(a).Z;
  vmudl $v29, $v26, $v24.e2                          ## L:1317 |   **59 | a *= b.z;
  vmadm $v29, $v25, $v24.e2                          ## L:1317 |     60 | a *= b.z;
  vmadn $v26, $v26, $v23.e2                          ## L:1317 |     61 | a *= b.z;
  vmadh $v25, $v25, $v23.e2                          ## L:1317 |     62 | a *= b.z;
  vmudn $v26, $v26, $v30.e6                          ## L:1318 |   **65 | a *= 2;
  vmadh $v25, $v25, $v30.e6                          ## L:1318 |  ***69 | a *= 2;
  ssv $v26, 0, 6, $at                                ## L:1320 |      ^ | store(a:sfract.x, MG_VIEWPORT, 0x6);
  LABEL_GLCmd_PreInitMagma_0006:
  ori $at, $zero, %lo(GL_MATRIX_TEXTURE)             ## L:1341 |     70 | tm0:sint   = load(GL_MATRIX_TEXTURE, 0x00).xyzw;
  ldv $v24, 0, 56, $at                               ## L:1346 |     71 | tm3:ufract = load(GL_MATRIX_TEXTURE, 0x38).xyzw;
  ldv $v27, 0, 0, $at                                ## L:1341 |     72 | tm0:sint   = load(GL_MATRIX_TEXTURE, 0x00).xyzw;
  lhu $s7, %lo(GL_TRI_CMD + 0)                       ## L:1326 |     73 | u16 tri_cmd = load(GL_TRI_CMD, 0);
  ldv $v26, 0, 40, $at                               ## L:1344 |     74 | tm1:ufract = load(GL_MATRIX_TEXTURE, 0x28).xyzw;
  ldv $v28, 0, 32, $at                               ## L:1342 |     75 | tm0:ufract = load(GL_MATRIX_TEXTURE, 0x20).xyzw;
  ldv $v25, 0, 8, $at                                ## L:1343 |     76 | tm1:sint   = load(GL_MATRIX_TEXTURE, 0x08).xyzw;
  ldv $v23, 0, 24, $at                               ## L:1345 |     77 | tm3:sint   = load(GL_MATRIX_TEXTURE, 0x18).xyzw;
  ori $at, $zero, %lo(GL_STATE_TEX_SIZE)             ## L:1348 |     78 | vec16 tex_size = load(GL_STATE_TEX_SIZE, 0).xy;
  llv $v22, 0, 0, $at                                ## L:1348 |     79 | vec16 tex_size = load(GL_STATE_TEX_SIZE, 0).xy;
  llv $v21, 0, 4, $at                                ## L:1349 |     80 | vec16 tex_offset = load(GL_STATE_TEX_SIZE, 4).xy;
  ori $at, $zero, %lo(TEXTURE_MATRIX)                ## L:1351 |     81 | store(tm0:sint.xyzw,    TEXTURE_MATRIX, 0x00);
  sdv $v28, 0, 24, $at                               ## L:1352 |    *83 | store(tm0:ufract.xyzw,  TEXTURE_MATRIX, 0x18);
  sdv $v25, 0, 8, $at                                ## L:1353 |     84 | store(tm1:sint.xyzw,    TEXTURE_MATRIX, 0x08);
  sdv $v27, 0, 0, $at                                ## L:1351 |     85 | store(tm0:sint.xyzw,    TEXTURE_MATRIX, 0x00);
  sdv $v23, 0, 16, $at                               ## L:1355 |     86 | store(tm3:sint.xyzw,    TEXTURE_MATRIX, 0x10);
  sdv $v26, 0, 32, $at                               ## L:1354 |     87 | store(tm1:ufract.xyzw,  TEXTURE_MATRIX, 0x20);
  sdv $v24, 0, 40, $at                               ## L:1356 |     88 | store(tm3:ufract.xyzw,  TEXTURE_MATRIX, 0x28);
  ori $at, $zero, %lo(GL_STATE_TEX_SIZE)             ## L:1358 |     89 | vec16 tex_size = load(GL_STATE_TEX_SIZE, 0).xy;
  llv $v20, 0, 0, $at                                ## L:1358 |     90 | vec16 tex_size = load(GL_STATE_TEX_SIZE, 0).xy;
  sh $s7, %lo(0 + MG_TRI_CMD)($zero)                 ## L:1327 |     91 | store(tri_cmd, MG_TRI_CMD, 0);
  lbu $s7, %lo(GL_TRI_CULL + 0)                      ## L:1332 |     92 | u8 cull = load(GL_TRI_CULL, 0);
  llv $v19, 0, 4, $at                                ## L:1359 |    *94 | vec16 tex_offset = load(GL_STATE_TEX_SIZE, 4).xy;
  vmudn $v20, $v20, $v30.e1                          ## L:1361 |      ^ | tex_size = tex_size << 6;
  sb $s7, %lo(0 + MG_CULL_MODE)($zero)               ## L:1333 |     95 | store(cull, MG_CULL_MODE, 0);
  ori $at, $zero, %lo(TEXTURE_SIZE)                  ## L:1363 |     96 | store(tex_size.xy, TEXTURE_SIZE);
  or $s7, $zero, $zero                               ## L:1369 |     97 | u32 color_constant = 0;
  slv $v20, 0, 0, $at                                ## L:1363 |     98 | store(tex_size.xy, TEXTURE_SIZE);
  ori $at, $zero, %lo(TEXTURE_OFFSET)                ## L:1364 |     99 | store(tex_offset.xy, TEXTURE_OFFSET);
  bne $a1, $zero, LABEL_GLCmd_PreInitMagma_0007      ## L:1370 |    100 | if (client_flags == 0) {
  slv $v19, 0, 0, $at                                ## L:1364 |   *102 | store(tex_offset.xy, TEXTURE_OFFSET);
  addiu $s7, $zero, 1                                ## L:1371 |    103 | color_constant = 1;
  LABEL_GLCmd_PreInitMagma_0007:
  or $s5, $zero, $zero                               ## L:1379 |    104 | u8 point_count = 0;
  andi $s3, $k0, 1024                                ## L:1383 |    105 | u32 enabled = flags & 0x400;
  or $s6, $zero, $zero                               ## L:1378 |    106 | u8 light_count = 0;
  beq $s3, $zero, LABEL_GLCmd_PreInitMagma_0008      ## L:1384 |    107 | if (enabled != 0)
  or $s4, $zero, $zero                               ## L:1381 |   *109 | u16 color_material = 0;
  ori $at, $zero, %lo(GL_STATE_LIGHT_AMBIENT)        ## L:1386 |    110 | light_ambient.xyzw = load(GL_STATE_LIGHT_AMBIENT, 0);
  lqv $v28, 0, 0, $at                                ## L:1386 |    111 | light_ambient.xyzw = load(GL_STATE_LIGHT_AMBIENT, 0);
  ori $at, $zero, %lo(GL_MAT_AMBIENT)                ## L:1387 |    112 | ambient.xyzw = load(GL_MAT_AMBIENT, 0);
  lqv $v27, 0, 0, $at                                ## L:1387 |    113 | ambient.xyzw = load(GL_MAT_AMBIENT, 0);
  andi $s2, $k0, 2048                                ## L:1392 |    114 | u32 color_material_enabled = flags & 0x800;
  ori $at, $zero, %lo(GL_MAT_DIFFUSE)                ## L:1388 |    115 | diffuse.xyzw = load(GL_MAT_DIFFUSE, 0);
  lqv $v26, 0, 0, $at                                ## L:1388 |    116 | diffuse.xyzw = load(GL_MAT_DIFFUSE, 0);
  ori $at, $zero, %lo(GL_MAT_EMISSIVE)               ## L:1389 |    117 | emissive.xyzw = load(GL_MAT_EMISSIVE, 0);
  beq $s2, $zero, LABEL_GLCmd_PreInitMagma_000A      ## L:1393 |    118 | if (color_material_enabled != 0) {
  lqv $v25, 0, 0, $at                                ## L:1389 |   *120 | emissive.xyzw = load(GL_MAT_EMISSIVE, 0);
  bne $a1, $zero, LABEL_GLCmd_PreInitMagma_000A      ## L:1395 |    121 | if (client_flags == 0) {
  lhu $s4, %lo(GL_MAT_COLOR_TARGET + 0)              ## L:1394 |   *123 | color_material = load(GL_MAT_COLOR_TARGET);
  ori $at, $zero, %lo(GL_CUR_COLOR)                  ## L:1396 |    124 | vec16 color = load(GL_CUR_COLOR).xyzw;
  ldv $v23, 0, 0, $at                                ## L:1396 |    125 | vec16 color = load(GL_CUR_COLOR).xyzw;
  andi $s1, $s4, 1                                   ## L:1397 |    126 | u16 tmp = color_material & 0x1;
  beq $s1, $zero, LABEL_GLCmd_PreInitMagma_000C      ## L:1398 |    127 | if (tmp != 0) {
  nop                                                ## L:1398 |   *129 | if (tmp != 0) {
  vor $v26, $v00, $v23                               ## L:1399 |    130 | diffuse = color;
  LABEL_GLCmd_PreInitMagma_000C:
  andi $s1, $s4, 2                                   ## L:1401 |      ^ | tmp = color_material & 0x2;
  beq $s1, $zero, LABEL_GLCmd_PreInitMagma_000D      ## L:1402 |    131 | if (tmp != 0) {
  nop                                                ## L:1402 |   *133 | if (tmp != 0) {
  vor $v27, $v00, $v23                               ## L:1403 |    134 | ambient = color;
  LABEL_GLCmd_PreInitMagma_000D:
  andi $s1, $s4, 4                                   ## L:1405 |      ^ | tmp = color_material & 0x4;
  beq $s1, $zero, LABEL_GLCmd_PreInitMagma_000E      ## L:1406 |    135 | if (tmp != 0) {
  nop                                                ## L:1406 |   *137 | if (tmp != 0) {
  vor $v25, $v00, $v23                               ## L:1407 |    138 | emissive = color;
  LABEL_GLCmd_PreInitMagma_000E:
  or $s4, $zero, $zero                               ## L:1410 |      ^ | color_material = 0;
  LABEL_GLCmd_PreInitMagma_000A:
  lui $s1, 0x10                                      ## L:1414 |    139 | u32 light_flag = 0x100000;
  ori $sp, $zero, %lo(LIGHTING_LIGHTS)               ## L:1417 |    140 | u16 out_ptr = LIGHTING_LIGHTS;
  ori $s0, $zero, %lo(GL_LIGHTS)                     ## L:1415 |    141 | u16 light_ptr = GL_LIGHTS;
  ori $fp, $zero, %lo(GL_TEX_GEN)                    ## L:1416 |    142 | u16 light_end = GL_TEX_GEN;
  LABEL_GLCmd_PreInitMagma_000F:
  sltu $at, $s0, $fp                                 ## L:1418 |    143 | while (light_ptr < light_end)
  beq $at, $zero, LABEL_GLCmd_PreInitMagma_0010      ## L:1418 |    144 | while (light_ptr < light_end)
  nop                                                ## L:1418 |   *146 | while (light_ptr < light_end)
  and $k1, $k0, $s1                                  ## L:1420 |    147 | u32 light_enabled = flags & light_flag;
  beq $k1, $zero, LABEL_GLCmd_PreInitMagma_0011      ## L:1421 |    148 | if (light_enabled != 0) {
  nop                                                ## L:1421 |   *150 | if (light_enabled != 0) {
  lqv $v22, 0, 16, $s0                               ## L:1423 |    151 | vec16 light_props1 = load(light_ptr, 0x10);
  lh $t9, 6($s0)                                     ## L:1430 |    152 | s16 w = load(light_ptr, 6);
  lqv $v23, 0, 0, $s0                                ## L:1422 |    153 | vec16 light_props0 = load(light_ptr, 0x00);
  sdv $v22, 0, 16, $sp                               ## L:1427 |  **156 | store(light_props1.xyzw, out_ptr, 0x10);
  sdv $v23, 8, 8, $sp                                ## L:1426 |    157 | store(light_props0.XYZW, out_ptr, 0x08);
  sdv $v23, 0, 0, $sp                                ## L:1425 |    158 | store(light_props0.xyzw, out_ptr, 0x00);
  beq $t9, $zero, LABEL_GLCmd_PreInitMagma_0012      ## L:1431 |    159 | if (w != 0) {
  sdv $v22, 8, 24, $sp                               ## L:1428 |   *161 | store(light_props1.XYZW, out_ptr, 0x18);
  addiu $s5, $s5, 1                                  ## L:1432 |    162 | point_count += 1;
  LABEL_GLCmd_PreInitMagma_0012:
  addiu $sp, $sp, 32                                 ## L:1436 |    163 | out_ptr += 32;
  addiu $s6, $s6, 1                                  ## L:1435 |    164 | light_count += 1;
  LABEL_GLCmd_PreInitMagma_0011:
  addiu $s0, $s0, 32                                 ## L:1438 |    165 | light_ptr += 32;
  j LABEL_GLCmd_PreInitMagma_000F                    ## L:1439 |    166 | light_flag = light_flag << 1;
  sll $s1, $s1, 1                                    ## L:1439 |   *168 | light_flag = light_flag << 1;
  LABEL_GLCmd_PreInitMagma_0010:
  beq $zero, $zero, LABEL_GLCmd_PreInitMagma_0009    ## L:1439 |    169 | light_flag = light_flag << 1;
  nop                                                ## L:1439 |   *171 | light_flag = light_flag << 1;
  LABEL_GLCmd_PreInitMagma_0008:
  addiu $at, $zero, 32767                            ## L:1443 |    172 | light_ambient.x = 0x7FFF;
  vor $v25, $v00, $v00                               ## L:1442 |      ^ | emissive = VZERO;
  mtc2 $at, $v28.e0                                  ## L:1443 |    173 | light_ambient.x = 0x7FFF;
  beq $a1, $zero, LABEL_GLCmd_PreInitMagma_0013      ## L:1446 |    174 | if (client_flags != 0) {
  vor $v28, $v00, $v28.e0                            ## L:1444 | ***178 | light_ambient = light_ambient.x;
  beq $zero, $zero, LABEL_GLCmd_PreInitMagma_0009    ## L:1447 |    179 | color_material = 0x1 | 0x2;
  addiu $s4, $zero, 3                                ## L:1447 |   *181 | color_material = 0x1 | 0x2;
  LABEL_GLCmd_PreInitMagma_0013:
  ori $at, $zero, %lo(GL_CUR_COLOR)                  ## L:1449 |    182 | ambient = load(GL_CUR_COLOR).xyzw;
  ldv $v27, 0, 0, $at                                ## L:1449 |    183 | ambient = load(GL_CUR_COLOR).xyzw;
  vor $v26, $v00, $v27                               ## L:1450 | ***187 | diffuse = ambient;
  LABEL_GLCmd_PreInitMagma_0009:
  ori $at, $zero, %lo(LIGHTING_AMBIENT)              ## L:1454 |      ^ | @Barrier("store_lighting") store(light_ambient.xyzw, LIGHTING_AMBIENT, 0); ## Barrier: 0x1
  sdv $v28, 0, 0, $at                                ## L:1454 |    188 | @Barrier("store_lighting") store(light_ambient.xyzw, LIGHTING_AMBIENT, 0); ## Barrier: 0x1
  sb $s5, %lo(0 + LIGHTING_HAS_POINTS)($zero)        ## L:1455 |    189 | @Barrier("store_lighting") store(point_count, LIGHTING_HAS_POINTS, 0); ## Barrier: 0x1
  sb $s6, %lo(0 + LIGHTING_COUNT)($zero)             ## L:1456 |    190 | @Barrier("store_lighting") store(light_count, LIGHTING_COUNT, 0); ## Barrier: 0x1
  ori $at, $zero, %lo(MATERIAL_DIFFUSE)              ## L:1457 |    191 | @Barrier("store_lighting") store(diffuse.xyzw, MATERIAL_DIFFUSE, 0); ## Barrier: 0x1
  sdv $v26, 0, 0, $at                                ## L:1457 |    192 | @Barrier("store_lighting") store(diffuse.xyzw, MATERIAL_DIFFUSE, 0); ## Barrier: 0x1
  ori $at, $zero, %lo(MATERIAL_AMBIENT)              ## L:1458 |    193 | @Barrier("store_lighting") store(ambient.xyzw, MATERIAL_AMBIENT, 0); ## Barrier: 0x1
  sdv $v27, 0, 0, $at                                ## L:1458 |    194 | @Barrier("store_lighting") store(ambient.xyzw, MATERIAL_AMBIENT, 0); ## Barrier: 0x1
  sh $s4, %lo(0 + MATERIAL_FLAGS)($zero)             ## L:1459 |    195 | @Barrier("store_lighting") store(color_material, MATERIAL_FLAGS, 0); ## Barrier: 0x1
  ori $at, $zero, %lo(MATERIAL_EMISSIVE)             ## L:1460 |    196 | @Barrier("store_lighting") store(emissive.xyzw, MATERIAL_EMISSIVE, 0); ## Barrier: 0x1
  sdv $v25, 0, 0, $at                                ## L:1460 |    197 | @Barrier("store_lighting") store(emissive.xyzw, MATERIAL_EMISSIVE, 0); ## Barrier: 0x1
  ori $at, $zero, %lo(GL_STATE_FOG_PARAMS)           ## L:1465 |    198 | vec32 fog_parms = load(GL_STATE_FOG_PARAMS, 0).xy;
  llv $v28, 0, 4, $at                                ## L:1465 |    199 | vec32 fog_parms = load(GL_STATE_FOG_PARAMS, 0).xy;
  llv $v27, 0, 0, $at                                ## L:1465 |    200 | vec32 fog_parms = load(GL_STATE_FOG_PARAMS, 0).xy;
  andi $s7, $k0, 8                                   ## L:1473 |  **203 | u32 enabled = flags & 0x8;
  vsubc $v26, $v28, $v28.e1                          ## L:1466 |      ^ | vec32 diff = fog_parms - fog_parms.y;
  vsub $v25, $v27, $v27.e1                           ## L:1466 |    204 | vec32 diff = fog_parms - fog_parms.y;
  vrcph $v23.e0, $v25.e0                             ## L:1468 | ***208 | factor.x = invert_half(diff).x;
  vrcpl $v24.e0, $v26.e0                             ## L:1468 |    209 | factor.x = invert_half(diff).x;
  vrcph $v23.e0, $v00.e0                             ## L:1468 |    210 | factor.x = invert_half(diff).x;
  vmudl $v22, $v24, $v31.e4                          ## L:1469 |  **213 | vec16 factor_f = factor << 11;
  vmadn $v22, $v23, $v31.e4                          ## L:1469 |    214 | vec16 factor_f = factor << 11;
  vsubc $v21, $v00, $v28.e1                          ## L:1470 |    215 | vec32 offset = VZERO - fog_parms.y;
  vsub $v20, $v00, $v27.e1                           ## L:1470 |    216 | vec32 offset = VZERO - fog_parms.y;
  vmudl $v29, $v21, $v30.e2                          ## L:1471 |  **219 | offset = offset << 5;
  addiu $s6, $zero, 119                              ## L:1474 |      ^ | u8 mask = 0x77;
  vmadn $v20, $v20, $v30.e2                          ## L:1471 |    220 | offset = offset << 5;
  bne $s7, $zero, LABEL_GLCmd_PreInitMagma_0015      ## L:1475 |      ^ | if (enabled == 0) {
  vmudn $v21, $v21, $v30.e2                          ## L:1471 |   *222 | offset = offset << 5;
  addiu $s6, $zero, 255                              ## L:1476 |    223 | mask = 0xFF;
  LABEL_GLCmd_PreInitMagma_0015:
  ori $at, $zero, %lo(FOG_PARAMS)                    ## L:1479 |    224 | store(offset:sint.x, FOG_PARAMS, 0x0);
  ssv $v20, 0, 0, $at                                ## L:1479 |    225 | store(offset:sint.x, FOG_PARAMS, 0x0);
  ssv $v21, 0, 2, $at                                ## L:1480 |    226 | store(offset:ufract.x, FOG_PARAMS, 0x2);
  ssv $v22, 0, 4, $at                                ## L:1481 |    227 | store(factor_f.x, FOG_PARAMS, 0x4);
  j DmaMagmaState                                    ## L:1485 |    228 | DmaMagmaState();
  sb $s6, %lo(0 + FOG_MASK)($zero)                   ## L:1482 |   *230 | store(mask, FOG_MASK, 0);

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
