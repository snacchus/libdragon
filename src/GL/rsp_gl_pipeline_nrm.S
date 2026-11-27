## Auto-generated file, transpiled with RSPL
#define ENABLE_NORMALIZE
#define __MAGMA_CONSTANTS
#define MG_VERTEX_CACHE_COUNT 48
#define MG_DEFAULT_GUARD_BAND 2
#define MG_INLINE_UNIFORM_HEADER 12
#define MG_MAX_UNIFORM_PAYLOAD_SIZE (RSPQ_MAX_COMMAND_SIZE*4 - 12)
#define MG_CLIP_PLANE_COUNT 6
#define MG_CLIP_PLANE_SIZE 8
#define MG_CLIP_CACHE_SIZE 9
#define MG_VTX_XYZ 0
#define MG_VTX_CLIP_CODE 6
#define MG_VTX_TR_CODE 7
#define MG_VTX_RGBA 8
#define MG_VTX_ST 12
#define MG_VTX_Wi 16
#define MG_VTX_Wf 18
#define MG_VTX_INVWi 20
#define MG_VTX_INVWf 22
#define MG_VTX_CS_POSi 24
#define MG_VTX_CS_POSf 32
#define MG_VTX_SIZE 40
#define MG_VTX_SIZE2 80
#define MG_MAX_UNIFORMS_SIZE 0x160
#define MG_MATRIX_SIZE 64
#define MG_NORMAL_MATRIX_SIZE 24
#define MG_MATRIX_STACK_COUNT 16
#define MG_MTX_STACK_FLAG_PROJ (1<<29)
#define MG_MTX_STACK_FLAG_MULT (1<<30)
#define MG_MTX_STACK_FLAG_LOAD (1<<31)
#define __GL_CONSTANTS
#define __MGFX_CONSTANTS
#define MGFX_ATTRIBUTE_POSITION 0
#define MGFX_ATTRIBUTE_NORMAL 1
#define MGFX_ATTRIBUTE_COLOR 2
#define MGFX_ATTRIBUTE_TEXCOORD 3
#define MGFX_BINDING_TEXTURING 0
#define MGFX_BINDING_LIGHTING 1
#define MGFX_BINDING_FOG 2
#define MGFX_LIGHT_COUNT_MAX 8
#define MGFX_LIGHT_POSITION 0
#define MGFX_LIGHT_POSITIONW 6
#define MGFX_LIGHT_COLOR 8
#define MGFX_LIGHT_INTENSITY 14
#define MGFX_LIGHT_SIZE 16
#define MGFX_VTX_TEX_SHIFT 5
#define PIPELINE_FEATURE_COUNT 2
#define PIPELINE_COUNT (1<<2)
#define MODELVIEW_STACK_SIZE 32
#define PROJECTION_STACK_SIZE 2
#define TEXTURE_STACK_SIZE 2
#define PALETTE_STACK_SIZE 1
#define VERTEX_UNIT_COUNT 1
#define MATRIX_PALETTE_SIZE 32
#define VERTEX_CACHE_SIZE 32
#define CLIPPING_PLANE_COUNT 6
#define CLIPPING_CACHE_SIZE 9
#define CLIPPING_PLANE_SIZE 8
#define TEX_COORD_COUNT 4
#define TEX_GEN_COUNT 4
#define TEX_GEN_PLANE_COUNT 2
#define TEX_GEN_SIZE 34
#define TEX_GEN_STRUCT_SIZE 144
#define TEX_GEN_INTEGER_OFFSET 0
#define TEX_GEN_FRACTION_OFFSET 64
#define TEX_GEN_MODE_OFFSET 128
#define TEX_GEN_MODE_T_OFFSET 130
#define TEX_GEN_CONST_SIZE (4*2)
#define TEX_SIZE_SHIFT 6
#define LIGHT_COUNT 8
#define MAX_TEXTURE_SIZE 64
#define MAX_TEXTURE_LEVELS 7
#define TEXTURE_IMAGE_SIZE 6
#define TEXTURE_OBJECT_PROPS_OFFSET (6 * 7)
#define TEXTURE_LEVELS_COUNT_OFFSET ((6 * 7) + 0)
#define TEXTURE_TLUT_MODE_OFFSET ((6 * 7) + 1)
#define TEXTURE_LEVELS_BLOCK_OFFSET ((6 * 7) + 2)
#define TEXTURE_FLAGS_OFFSET ((6 * 7) + 62)
#define TEXTURE_MIN_FILTER_OFFSET ((6 * 7) + 66)
#define TEXTURE_MAG_FILTER_OFFSET ((6 * 7) + 68)
#define TEXTURE_OBJECT_SIZE ((6 * 7) + 70)
#define IMAGE_WIDTH_OFFSET 0
#define IMAGE_HEIGHT_OFFSET 2
#define IMAGE_INTERNAL_FORMAT_OFFSET 4
#define TEXTURE_BILINEAR_MASK 0x001
#define TEXTURE_INTERPOLATE_MASK 0x002
#define TEXTURE_MIPMAP_MASK 0x100
#define MAX_PIXEL_MAP_SIZE 32
#define ATTRIB_TYPE_COUNT 10
#define FLAG_DITHER (1 << 0)
#define FLAG_BLEND (1 << 1)
#define FLAG_ALPHA_TEST (1 << 2)
#define FLAG_FOG (1 << 3)
#define FLAG_SCISSOR_TEST (1 << 4)
#define FLAG_TEXTURE_1D (1 << 5)
#define FLAG_TEXTURE_2D (1 << 6)
#define FLAG_CULL_FACE (1 << 7)
#define FLAG_LIGHTING (1 << 10)
#define FLAG_COLOR_MATERIAL (1 << 11)
#define FLAG_NORMALIZE (1 << 12)
#define FLAG_MATRIX_PALETTE (1 << 14)
#define FLAG_DEPTH_TEST (1 << 16)
#define FLAG_TEXTURE_ACTIVE (1 << 17)
#define FLAG_DEPTH_MASK (1 << 18)
#define FLAG_FINAL_MTX_DIRTY (1 << 19)
#define FLAG_LIGHT0 (1 << 20)
#define FLAG_LIGHT1 (1 << 21)
#define FLAG_LIGHT2 (1 << 22)
#define FLAG_LIGHT3 (1 << 23)
#define FLAG_LIGHT4 (1 << 24)
#define FLAG_LIGHT5 (1 << 25)
#define FLAG_LIGHT6 (1 << 26)
#define FLAG_LIGHT7 (1 << 27)
#define FLAG_TEX_GEN_S (1 << 28)
#define FLAG_TEX_GEN_T (1 << 29)
#define FLAG_TEX_GEN_R (1 << 30)
#define FLAG_TEX_GEN_Q (1 << 31)
#define FLAG2_USE_RDPQ_MATERIAL (1 << 0)
#define FLAG2_USE_RDPQ_TEXTURING (1 << 1)
#define FLAG2_REDUCED_ALIASING (1 << 2)
#define FLAG2_MULTISAMPLE (1 << 3)
#define FLAG2_TEX_FLIP_T (1 << 4)
#define CLIENT_FLAG_BEGIN_END (1 << 0)
#define CLIENT_FLAG_COLOR_ARRAY (1 << 1)
#define TEX_FLAG_COMPLETE (1 << 0)
#define TEX_FLAG_UPLOAD_DIRTY (1 << 1)
#define TEX_FLAG_FORCE_COMPLETE (1 << 2)
#define TEX_FLAG_DETAIL (1 << 3)
#define DITHER_MASK (SOM_RGBDITHER_MASK | SOM_ALPHADITHER_MASK)
#define BLEND_MASK SOM_ZMODE_MASK
#define DEPTH_TEST_MASK SOM_Z_COMPARE
#define DEPTH_MASK_MASK SOM_Z_WRITE
#define POINTS_MASK (SOM_ZSOURCE_MASK | SOM_TEXTURE_PERSP)
#define ALPHA_TEST_MASK SOM_ALPHACOMPARE_MASK
#define LOAD_TILE 7
#define GUARD_BAND_FACTOR 2
#define MULTISAMPLE_FLAG_SHIFT 2
#define ZMODE_BLEND_FLAG_SHIFT 10
#define COMBINER_FLAG_CONSTANT (1 << 0)
#define COMBINER_FLAG_REPLACE (1 << 1)
#define COMBINER_FLAG_TEXTURE (1 << 2)
#define TEXTURE_ACTIVE_SHIFT 17
#define TEX_ACTIVE_COMBINER_SHIFT (17 - 2)
#define TEX_COORD_SHIFT 3
#define HALF_TEXEL 0x0010
#define TEX_BILINEAR_SHIFT 13
#define TEX_BILINEAR_OFFSET_SHIFT 4
#define TEX_DETAIL_SHIFT 15
#define BILINEAR_TEX_OFFSET_SHIFT 9
#define TRICMD_ATTR_SHIFT 8
#define TRICMD_ATTR_MASK 0x300
#define LIGHT0_SHIFT 20
#define TEX_GEN_S_SHIFT 28
#define TEX_GEN_LINEAR_FLAG_SHIFT 8
#define TEX_GEN_SPHERICAL_FLAG_SHIFT 9
#define NEED_EYE_SPACE_SHIFT 13
#define RDPQ_TEXTURING_MASK ((SOM_SAMPLE_MASK | SOM_TEXTURE_LOD | SOMX_LOD_INTERPOLATE | SOMX_NUMLODS_MASK | SOM_TLUT_MASK)>>32)
#define PALETTE_MATRIX_INDEX 3
#define PALETTE_DIRTY_FLAGS_SIZE ((32+7)>>3)
#define GLP_LIGHT_POSITION 0
#define GLP_LIGHT_POSITIONW 6
#define GLP_LIGHT_DIFFUSE 8
#define GLP_LIGHT_AMBIENT 14
#define GLP_LIGHT_ATT_INT 20
#define GLP_LIGHT_ATT_FRAC 26
#define GLP_LIGHT_SIZE 32
#define GLP_ATTRIBUTE_POSITION 0
#define GLP_ATTRIBUTE_NORMAL 1
#define GLP_ATTRIBUTE_COLOR 2
#define GLP_ATTRIBUTE_TEXCOORD 3
#define GLP_BINDING_TEXTURING 0
#define GLP_BINDING_LIGHTING 1
#define GLP_BINDING_FOG 2
#define GLP_VTX_POS_SHIFT 5
#define GLP_VTX_TEX_SHIFT 8
#define GLP_MATERIAL_FLAG_DIFFUSE 0x1
#define GLP_MATERIAL_FLAG_AMBIENT 0x2
#define GLP_MATERIAL_FLAG_EMISSIVE 0x4
#define SCRATCH_MAT_DIFFUSE 0x30
#define SCRATCH_MAT_AMBIENT 0x40
#define SCRATCH_MAT_EMISSIVE 0x50
#define SCRATCH_RGBA_IN 0x60
#include <rsp_magma.inc>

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

MgBeginShaderUniforms
  MgBeginUniform TEXTURING, 0
    .align 4
    TEXTURE_MATRIX: .ds.b 48
    .align 1
    TEXTURE_SIZE: .ds.b 4
    .align 1
    TEXTURE_OFFSET: .ds.b 4
  MgEndUniform

  MgBeginUniform LIGHTING, 1
    LIGHTING_LIGHTS: .ds.b 256
    .align 1
    LIGHTING_AMBIENT: .ds.b 6
    LIGHTING_HAS_POINTS: .ds.b 1
    LIGHTING_COUNT: .ds.b 1
    .align 1
    MATERIAL_DIFFUSE: .ds.b 8
    .align 1
    MATERIAL_AMBIENT: .ds.b 6
    .align 1
    MATERIAL_FLAGS: .ds.b 2
    .align 1
    MATERIAL_EMISSIVE: .ds.b 6
  MgEndUniform

  MgBeginUniform FOG, 2
    .align 1
    FOG_PARAMS: .ds.b 6
    FOG_MASK: .ds.b 1
  MgEndUniform

MgEndShaderUniforms

MgBeginVertexInput
  MgBeginVertexAttribute 0, 0
    MgVertexAttributeLoaders LOAD_POSITION655, LOAD_POSITION656, LOAD_POSITION985, LOAD_POSITION986
  MgEndVertexAttribute

  MgBeginVertexAttribute 1, 1
    MgVertexAttributeLoaders LOAD_NORMAL653, LOAD_NORMAL654, LOAD_NORMAL984, LOAD_NORMAL983
  MgEndVertexAttribute

  MgBeginVertexAttribute 2, 1
    MgVertexAttributeLoaders LOAD_COLOR657, LOAD_COLOR658, LOAD_COLOR987, LOAD_COLOR988
  MgEndVertexAttribute

  MgBeginVertexAttribute 3, 1
    MgVertexAttributeLoaders LOAD_TEXCOORD683, LOAD_TEXCOORD686
  MgEndVertexAttribute

MgEndVertexInput

MgBeginShader
  ori $at, $zero, %lo(MG_VERTEX_SIZE)                ## L:552  |      ^ | vec16 vvtx_size = load(MG_VERTEX_SIZE).xyzw;
  ldv $v01, 0, 0, $at                                ## L:552  |      2 | vec16 vvtx_size = load(MG_VERTEX_SIZE).xyzw;
  addiu $t0, $gp, %lo(RSPQ_DMEM_BUFFER)  -6          ## L:551  |      3 | u32 inputs_ptr = get_cmd_address(0x2);
  ldv $v02, 0, 0, $t0                                ## L:553  |      4 | vec16 vinputs = load(inputs_ptr).xyzw;
  vmudh $v04, $v02, $v01.v                           ## L:555  |   ***8 | vec32 vproducts = vinputs * vvtx_size;
  vsar $v03, COP2_ACC_HI                             ## L:555  |      9 | vec32 vproducts = vinputs * vvtx_size;
  lw $s0, %lo(MG_VERTEX_BUFFER + 0)                  ## L:569  |      ^ | u32<$s0> vtx_buffer = load(MG_VERTEX_BUFFER);
  vsar $v04, COP2_ACC_MD                             ## L:555  |     10 | vec32 vproducts = vinputs * vvtx_size;
  ori $s4, $zero, %lo(MG_VERTEX_CACHE_END)           ## L:577  |      ^ | vtx_in0_ptr = MG_VERTEX_CACHE_END;
  ori $at, $zero, %lo(RSPQ_SCRATCH_MEM)              ## L:556  |     11 | @Barrier("inputs0") store(vproducts:ufract.xyzw, RSPQ_SCRATCH_MEM); ## Barrier: 0x1
  ssv $v03, 0, 8, $at                                ## L:557  |    *13 | @Barrier("inputs1") store(vproducts.x, RSPQ_SCRATCH_MEM, 0x8); ## Barrier: 0x2
  ssv $v04, 0, 10, $at                               ## L:557  |     14 | @Barrier("inputs1") store(vproducts.x, RSPQ_SCRATCH_MEM, 0x8); ## Barrier: 0x2
  sdv $v04, 0, 0, $at                                ## L:556  |     15 | @Barrier("inputs0") store(vproducts:ufract.xyzw, RSPQ_SCRATCH_MEM); ## Barrier: 0x1
  lw $t2, %lo(RSPQ_SCRATCH_MEM + 8)                  ## L:567  |     16 | @Barrier("inputs1") buffer_offset = load(RSPQ_SCRATCH_MEM, 0x8); ## Barrier: 0x2
  lhu $s7, %lo(RSPQ_SCRATCH_MEM + 2)                 ## L:563  |     17 | @Barrier("inputs0") vtx_out0_ptr = load(RSPQ_SCRATCH_MEM, 0x2); ## Barrier: 0x1
  lhu $t1, %lo(RSPQ_SCRATCH_MEM + 4)                 ## L:565  |     18 | @Barrier("inputs0") vertices_size = load(RSPQ_SCRATCH_MEM, 0x4); ## Barrier: 0x1
  andi $t3, $t2, 7                                   ## L:572  |     19 | u32 misalignment = buffer_offset & 0x7;
  addu $s0, $s0, $t2                                 ## L:570  |     20 | vtx_buffer += buffer_offset;
  addu $t0, $t1, $t3                                 ## L:573  |     21 | dma_size = vertices_size + misalignment;
  addiu $t0, $t0, 7                                  ## L:574  |     22 | dma_size += 0x7;
  andi $t0, $t0, 4088                                ## L:575  |     23 | dma_size &= 0xFF8;
  subu $s4, $s4, $t0                                 ## L:578  |     24 | vtx_in0_ptr -= dma_size;
  addiu $t0, $t0, -1                                 ## L:580  |     25 | dma_in(vtx_in0_ptr, vtx_buffer, dma_size);
  jal DMAExec                                        ## L:580  |     26 | dma_in(vtx_in0_ptr, vtx_buffer, dma_size); ## Args: $t0, $t1, $s0, $s4, $t2
  addiu $t2, $zero, 12                               ## L:580  |    *28 | dma_in(vtx_in0_ptr, vtx_buffer, dma_size);
  ori $at, $zero, %lo(MG_MATRIX_NORMAL)              ## L:599  |     29 | vmn0 = load(MG_MATRIX_NORMAL, 0x00).xyzwxyzw;
  ldv $v09, 0, 0, $at                                ## L:599  |     30 | vmn0 = load(MG_MATRIX_NORMAL, 0x00).xyzwxyzw;
  addiu $sp, $zero, 64                               ## L:626  |     31 | u16 mat_ptr_ambient  = 0x40;
  ldv $v10, 0, 8, $at                                ## L:600  |     32 | vmn1 = load(MG_MATRIX_NORMAL, 0x08).xyzwxyzw;
  lhu $t8, %lo(MG_VERTEX_SIZE + 0)                   ## L:582  |     33 | vtx_size = load(MG_VERTEX_SIZE);
  ori $t0, $zero, %lo(MG_MATRIX_MVP)                 ## L:594  |     34 | u16 mvpaddr = MG_MATRIX_MVP;
  ldv $v09, 8, 0, $at                                ## L:599  |     35 | vmn0 = load(MG_MATRIX_NORMAL, 0x00).xyzwxyzw;
  ori $t4, $zero, %lo(MG_SCRATCH_MEM)                ## L:614  |     36 | u16 prev_out1 = MG_SCRATCH_MEM;
  ldv $v07, 0, 24, $t0                               ## L:538  |     37 | m3:sint   = load(address, 0x18).xyzwxyzw;
  ldv $v11, 0, 16, $at                               ## L:601  |     38 | vmn2 = load(MG_MATRIX_NORMAL, 0x10).xyzwxyzw;
  ldv $v11, 8, 16, $at                               ## L:601  |     39 | vmn2 = load(MG_MATRIX_NORMAL, 0x10).xyzwxyzw;
  ldv $v10, 8, 8, $at                                ## L:600  |     40 | vmn1 = load(MG_MATRIX_NORMAL, 0x08).xyzwxyzw;
  ori $at, $zero, %lo(MG_NORMAL_MASK)                ## L:603  |     41 | vec16 vnormmask = load(MG_NORMAL_MASK,0x0).xyzwxyzw;
  ldv $v12, 0, 0, $at                                ## L:603  |     42 | vec16 vnormmask = load(MG_NORMAL_MASK,0x0).xyzwxyzw;
  ldv $v12, 8, 0, $at                                ## L:603  |     43 | vec16 vnormmask = load(MG_NORMAL_MASK,0x0).xyzwxyzw;
  sll $t9, $t8, 1                                    ## L:583  |     44 | vtx_size2 = vtx_size * 2;
  ldv $v06, 0, 48, $t0                               ## L:537  |     45 | m2:ufract = load(address, 0x30).xyzwxyzw;
  ldv $v13, 0, 8, $at                                ## L:604  |     46 | vec16 vnormfactor = load(MG_NORMAL_MASK,0x8).xyzwxyzw;
  ldv $v04, 0, 40, $t0                               ## L:535  |     47 | m1:ufract = load(address, 0x28).xyzwxyzw;
  ldv $v13, 8, 8, $at                                ## L:604  |     48 | vec16 vnormfactor = load(MG_NORMAL_MASK,0x8).xyzwxyzw;
  addu $s6, $s4, $t1                                 ## L:585  |     49 | vtx_in_end = vtx_in0_ptr + vertices_size;
  addiu $s7, $s7, %lo(MG_VERTEX_CACHE)               ## L:586  |     50 | vtx_out0_ptr += MG_VERTEX_CACHE;
  ori $at, $zero, %lo(MATERIAL_DIFFUSE)              ## L:630  |     51 | vec16 vdiffuse = load(MATERIAL_DIFFUSE).xyzwxyzw;
  ldv $v06, 8, 48, $t0                               ## L:537  |     52 | m2:ufract = load(address, 0x30).xyzwxyzw;
  ldv $v21, 0, 0, $at                                ## L:630  |     53 | vec16 vdiffuse = load(MATERIAL_DIFFUSE).xyzwxyzw;
  ldv $v21, 8, 0, $at                                ## L:630  |     54 | vec16 vdiffuse = load(MATERIAL_DIFFUSE).xyzwxyzw;
  ori $at, $zero, %lo(MATERIAL_AMBIENT)              ## L:631  |     55 | vec16 vambient = load(MATERIAL_AMBIENT).xyzwxyzw;
  ldv $v03, 0, 8, $t0                                ## L:534  |     56 | m1:sint   = load(address, 0x08).xyzwxyzw;
  ldv $v05, 0, 16, $t0                               ## L:536  |     57 | m2:sint   = load(address, 0x10).xyzwxyzw;
  ldv $v04, 8, 40, $t0                               ## L:535  |     58 | m1:ufract = load(address, 0x28).xyzwxyzw;
  ldv $v22, 0, 0, $at                                ## L:631  |     59 | vec16 vambient = load(MATERIAL_AMBIENT).xyzwxyzw;
  ldv $v03, 8, 8, $t0                                ## L:534  |     60 | m1:sint   = load(address, 0x08).xyzwxyzw;
  ldv $v02, 0, 32, $t0                               ## L:533  |     61 | m0:ufract = load(address, 0x20).xyzwxyzw;
  ldv $v01, 0, 0, $t0                                ## L:532  |     62 | m0:sint   = load(address, 0x00).xyzwxyzw;
  ldv $v08, 0, 56, $t0                               ## L:539  |     63 | m3:ufract = load(address, 0x38).xyzwxyzw;
  ldv $v22, 8, 0, $at                                ## L:631  |     64 | vec16 vambient = load(MATERIAL_AMBIENT).xyzwxyzw;
  ori $at, $zero, %lo(MATERIAL_EMISSIVE)             ## L:632  |     65 | vec16 vemissive = load(MATERIAL_EMISSIVE).xyzwxyzw;
  ldv $v01, 8, 0, $t0                                ## L:532  |     66 | m0:sint   = load(address, 0x00).xyzwxyzw;
  lhu $s0, %lo(MATERIAL_FLAGS + 0)                   ## L:638  |     67 | u16 mat_flags = load(MATERIAL_FLAGS);
  addiu $fp, $zero, 80                               ## L:627  |     68 | u16 mat_ptr_emissive = 0x50;
  ldv $v05, 8, 16, $t0                               ## L:536  |     69 | m2:sint   = load(address, 0x10).xyzwxyzw;
  ldv $v02, 8, 32, $t0                               ## L:533  |     70 | m0:ufract = load(address, 0x20).xyzwxyzw;
  ldv $v23, 0, 0, $at                                ## L:632  |     71 | vec16 vemissive = load(MATERIAL_EMISSIVE).xyzwxyzw;
  andi $s1, $s0, 1                                   ## L:639  |     72 | u16 tmp = mat_flags & 0x1;
  ldv $v23, 8, 0, $at                                ## L:632  |     73 | vec16 vemissive = load(MATERIAL_EMISSIVE).xyzwxyzw;
  ldv $v07, 8, 24, $t0                               ## L:538  |     74 | m3:sint   = load(address, 0x18).xyzwxyzw;
  ldv $v08, 8, 56, $t0                               ## L:539  |     75 | m3:ufract = load(address, 0x38).xyzwxyzw;
  ori $at, $zero, %lo(MG_SCRATCH_MEM)                ## L:634  |     76 | store(vdiffuse, MG_SCRATCH_MEM, 0x30);
  addiu $k1, $zero, 48                               ## L:625  |     77 | u16 mat_ptr_diffuse  = 0x30;
  lbu $t0, %lo(LIGHTING_HAS_POINTS + 0)              ## L:607  |     78 | u8 has_points = load(LIGHTING_HAS_POINTS);
  sqv $v22, 0, 64, $at                               ## L:635  |     79 | store(vambient, MG_SCRATCH_MEM, 0x40);
  addu $t1, $s4, $t8                                 ## L:610  |     80 | u16 vtx_in1_ptr = vtx_in0_ptr + vtx_size;
  addiu $t2, $s7, 40                                 ## L:611  |     81 | u16 vtx_out1_ptr = vtx_out0_ptr + 40;
  sqv $v23, 0, 80, $at                               ## L:636  |     82 | store(vemissive, MG_SCRATCH_MEM, 0x50);
  sqv $v21, 0, 48, $at                               ## L:634  |     83 | store(vdiffuse, MG_SCRATCH_MEM, 0x30);
  beq $s1, $zero, LABEL_gl_pipeline_0001             ## L:640  |     84 | if (tmp != 0) {
  ori $t3, $zero, %lo(MG_SCRATCH_MEM)                ## L:613  |    *86 | u16 prev_out0 = MG_SCRATCH_MEM;
  addiu $k1, $zero, 96                               ## L:641  |     87 | mat_ptr_diffuse = 0x60;
  LABEL_gl_pipeline_0001:
  andi $s1, $s0, 2                                   ## L:643  |     88 | tmp = mat_flags & 0x2;
  beq $s1, $zero, LABEL_gl_pipeline_0002             ## L:644  |     89 | if (tmp != 0 ) {
  nop                                                ## L:644  |    *91 | if (tmp != 0 ) {
  addiu $sp, $zero, 96                               ## L:645  |     92 | mat_ptr_ambient = 0x60;
  LABEL_gl_pipeline_0002:
  andi $s1, $s0, 4                                   ## L:647  |     93 | tmp = mat_flags & 0x4;
  beq $s1, $zero, LABEL_gl_pipeline_0003             ## L:648  |     94 | if (tmp != 0) {
  nop                                                ## L:648  |    *96 | if (tmp != 0) {
  addiu $fp, $zero, 96                               ## L:649  |     97 | mat_ptr_emissive = 0x60;
  LABEL_gl_pipeline_0003:
  LOAD_NORMAL653: lsv $v15, 0, 0, $s4                ## L:653  |     98 | @AttrLoader("NORMAL") vnorm.x = load(vtx_in0_ptr).x;
  LOAD_NORMAL654: lsv $v15, 8, 0, $t1                ## L:654  |     99 | @AttrLoader("NORMAL") vnorm.X = load(vtx_in1_ptr).x;
  LOAD_POSITION655: ldv $v14, 0, 0, $s4              ## L:655  |    100 | @AttrLoader("POSITION") vpos.xyzw = load(vtx_in0_ptr).xyzw;
  LOAD_COLOR657: llv $v18, 0, 0, $s4                 ## L:657  |    101 | @AttrLoader("COLOR") vrgba_in.xy = load(vtx_in0_ptr).xy;
  LOAD_POSITION656: ldv $v14, 8, 0, $t1              ## L:656  |    102 | @AttrLoader("POSITION") vpos.XYZW = load(vtx_in1_ptr).xyzw;
  LOAD_COLOR658: llv $v18, 4, 0, $t1                 ## L:658  |    103 | @AttrLoader("COLOR") vrgba_in.zw = load(vtx_in1_ptr).xy;
  VERTEX_LOOP:
  vand $v15, $v12, $v15.h0                           ## L:690  |      ^ | vnorm = vnormmask & vnorm.xxxxXXXX;
  vmudn $v15, $v15, $v13.v                           ## L:691  | ***107 | vnorm *= vnormfactor;
  suv $v17, 4, 8, $t4                                ## L:672  |      ^ | @Barrier("st_tex1") store_vec_u8(vrgba.X, prev_out1, 8); ## Barrier: 0x80
  sdv $v19, 8, 0, $t4                                ## L:664  |    108 | @Barrier("st_c1") @Barrier("st_tr1") store(vpos_clip:sint.XYZW, prev_out1, 0); ## Barrier: 0x30
  vmudn $v29, $v02, $v14.h0                          ## L:694  |      ^ | VTEMP = vmvp0  * vpos.xxxxXXXX;
  vmadh $v29, $v01, $v14.h0                          ## L:694  |    109 | VTEMP = vmvp0  * vpos.xxxxXXXX;
  vmadn $v29, $v04, $v14.h1                          ## L:695  |    110 | VTEMP = vmvp1 +* vpos.yyyyYYYY;
  slv $v16, 8, 12, $t4                               ## L:675  |      ^ | @Barrier("st_tex1") store(vtex.XY, prev_out1, 12); ## Barrier: 0x80
  vmadh $v29, $v03, $v14.h1                          ## L:695  |    111 | VTEMP = vmvp1 +* vpos.yyyyYYYY;
  ori $at, $zero, %lo(RSPQ_SCRATCH_MEM)              ## L:677  |      ^ | @Barrier("unpack_col") store(vrgba_in.xyzw, RSPQ_SCRATCH_MEM); ## Barrier: 0x100
  vmadn $v29, $v06, $v14.h2                          ## L:696  |    112 | VTEMP = vmvp2 +* vpos.zzzzZZZZ;
  suv $v17, 0, 8, $t3                                ## L:671  |      ^ | @Barrier("st_tex0") store_vec_u8(vrgba.x, prev_out0, 8); ## Barrier: 0x40
  vmadh $v29, $v05, $v14.h2                          ## L:696  |    113 | VTEMP = vmvp2 +* vpos.zzzzZZZZ;
  sdv $v19, 0, 0, $t3                                ## L:663  |      ^ | @Barrier("st_c0") @Barrier("st_tr0") store(vpos_clip:sint.xyzw, prev_out0, 0); ## Barrier: 0xC
  slv $v16, 0, 12, $t3                               ## L:674  |    114 | @Barrier("st_tex0") store(vtex.xy, prev_out0, 12); ## Barrier: 0x40
  vmadn $v20, $v08, $v30.e2                          ## L:697  |      ^ | vpos_clip = vmvp3 +* 0x20;
  vmadh $v19, $v07, $v30.e2                          ## L:697  |    115 | vpos_clip = vmvp3 +* 0x20;
  sdv $v18, 0, 0, $at                                ## L:677  |      ^ | @Barrier("unpack_col") store(vrgba_in.xyzw, RSPQ_SCRATCH_MEM); ## Barrier: 0x100
  LOAD_TEXCOORD683: llv $v16, 0, 0, $s4              ## L:683  |    116 | @AttrLoader("TEXCOORD") vtex.xy = load(vtx_in0_ptr).xy; ## Barrier: 0x7E00
  vmulf $v29, $v09, $v15.h0                          ## L:699  |      ^ | VTEMP = vmn0:sfract  * vnorm:sfract.xxxxXXXX;
  vmacf $v29, $v10, $v15.h1                          ## L:700  |    117 | VTEMP = vmn1:sfract +* vnorm:sfract.yyyyYYYY;
  luv $v18, 0, 0, $at                                ## L:678  |      ^ | @Barrier("unpack_col") vrgba_in = load_vec_u8(RSPQ_SCRATCH_MEM); ## Barrier: 0x100
  LOAD_TEXCOORD686: llv $v16, 8, 0, $t1              ## L:686  |    118 | @AttrLoader("TEXCOORD") vtex.XY = load(vtx_in1_ptr).xy; ## Barrier: 0x7E00
  vmacf $v15, $v11, $v15.h2                          ## L:701  |      ^ | vnorm = vmn2:sfract +* vnorm:sfract.zzzzZZZZ;
  sdv $v19, 8, 24, $t2                               ## L:730  |  **121 | @Barrier("st_cp1") store(vpos_clip.XYZW, vtx_out1_ptr, 24); ## Barrier: 0x400
  sb $k0, 7($t4)                                     ## L:669  |    122 | @Barrier("st_tr1") store(tr1, prev_out1, 7); ## Barrier: 0x20
  vmudh $v22, $v15, $v15.v                           ## L:705  |      ^ | vec32 vsqdist = vnorm * vnorm;
  vsar $v22, COP2_ACC_MD                             ## L:705  |    123 | vec32 vsqdist = vnorm * vnorm;
  vsar $v21, COP2_ACC_HI                             ## L:705  |    124 | vec32 vsqdist = vnorm * vnorm;
  vaddc $v24, $v22, $v22.h1                          ## L:706  |  **127 | vec32 vtmp = vsqdist + vsqdist.yyyyYYYY;
  ori $at, $zero, %lo(MG_SCRATCH_MEM)                ## L:679  |      ^ | store(vrgba_in, MG_SCRATCH_MEM, 0x60);
  vadd $v23, $v21, $v21.h1                           ## L:706  |    128 | vec32 vtmp = vsqdist + vsqdist.yyyyYYYY;
  sb $t7, 7($t3)                                     ## L:668  |      ^ | @Barrier("st_tr0") store(tr0, prev_out0, 7); ## Barrier: 0x8
  vaddc $v22, $v24, $v22.h2                          ## L:707  |  **131 | vsqdist = vtmp + vsqdist.zzzzZZZZ;
  vadd $v21, $v23, $v21.h2                           ## L:707  |    132 | vsqdist = vtmp + vsqdist.zzzzZZZZ;
  vrsqh $v25.e0, $v21.e0                             ## L:710  | ***136 | vinvdist.x = invert_half_sqrt(vsqdist).x;
  sqv $v18, 0, 96, $at                               ## L:679  |      ^ | store(vrgba_in, MG_SCRATCH_MEM, 0x60);
  vrsql $v26.e0, $v22.e0                             ## L:710  |    137 | vinvdist.x = invert_half_sqrt(vsqdist).x;
  ori $at, $zero, %lo(MG_CLIP_FACTORS)               ## L:719  |      ^ | vec16 vclip_factors = load(MG_CLIP_FACTORS).xyzwxyzw;
  sb $t6, 6($t4)                                     ## L:667  |    138 | @Barrier("st_c1") store(c1, prev_out1, 6); ## Barrier: 0x10
  vrsqh $v25.e0, $v21.e4                             ## L:711  |      ^ | vinvdist.X = invert_half_sqrt(vsqdist).X;
  vrsql $v26.e4, $v22.e4                             ## L:711  |    139 | vinvdist.X = invert_half_sqrt(vsqdist).X;
  ldv $v21, 0, 0, $at                                ## L:719  |      ^ | vec16 vclip_factors = load(MG_CLIP_FACTORS).xyzwxyzw;
  vrsqh $v25.e4, $v00.e0                             ## L:711  |    140 | vinvdist.X = invert_half_sqrt(vsqdist).X;
  ldv $v21, 8, 0, $at                                ## L:719  |      ^ | vec16 vclip_factors = load(MG_CLIP_FACTORS).xyzwxyzw;
  vmudm $v29, $v15, $v26.h0                          ## L:713  |  **143 | vnorm *= vinvdist.xxxxXXXX;
  sdv $v19, 0, 24, $s7                               ## L:729  |      ^ | @Barrier("st_cp0") store(vpos_clip.xyzw, vtx_out0_ptr, 24); ## Barrier: 0x200
  vmadh $v15, $v15, $v25.h0                          ## L:713  |    144 | vnorm *= vinvdist.xxxxXXXX;
  sdv $v20, 8, 32, $t2                               ## L:730  |      ^ | @Barrier("st_cp1") store(vpos_clip.XYZW, vtx_out1_ptr, 24); ## Barrier: 0x400
  sdv $v20, 0, 32, $s7                               ## L:729  |    145 | @Barrier("st_cp0") store(vpos_clip.xyzw, vtx_out0_ptr, 24); ## Barrier: 0x200
  vmudn $v23, $v20, $v21.v                           ## L:720  |      ^ | vec32 vguard = vpos_clip * vclip_factors;
  ori $at, $zero, %lo(FOG_PARAMS)                    ## L:734  |    146 | vec16 vfog_parms = load(FOG_PARAMS).xyzwxyzw;
  vmadh $v22, $v19, $v21.v                           ## L:720  |      ^ | vec32 vguard = vpos_clip * vclip_factors;
  sb $t5, 6($t3)                                     ## L:666  | ***150 | @Barrier("st_c0") store(c0, prev_out0, 6); ## Barrier: 0x4
  vch $v29, $v22, $v22.h3                            ## L:721  |      ^ | u16 clip_codes = clip(vguard, vguard.wwwwWWWW);
  ldv $v22, 0, 0, $at                                ## L:734  |    151 | vec16 vfog_parms = load(FOG_PARAMS).xyzwxyzw;
  vcl $v29, $v23, $v23.h3                            ## L:721  |      ^ | u16 clip_codes = clip(vguard, vguard.wwwwWWWW);
  cfc2 $s0, $vcc                                     ## L:721  |    152 | u16 clip_codes = clip(vguard, vguard.wwwwWWWW);
  vch $v29, $v19, $v19.h3                            ## L:725  |      ^ | u16 tr_codes = clip(vpos_clip, vpos_clip.wwwwWWWW);
  vcl $v29, $v20, $v20.h3                            ## L:725  |    153 | u16 tr_codes = clip(vpos_clip, vpos_clip.wwwwWWWW);
  ldv $v22, 8, 0, $at                                ## L:734  |      ^ | vec16 vfog_parms = load(FOG_PARAMS).xyzwxyzw;
  andi $s2, $s0, 1799                                ## L:498  |   *155 | t0 = codes & 0x707;
  srl $s3, $s2, 5                                    ## L:499  |    156 | t1 = t0 >> 5;
  ori $at, $zero, %lo(MG_VIEWPORT)                   ## L:743  |    157 | vec16 vviewscale = load(MG_VIEWPORT, 0).xyzwxyzw;
  vaddc $v23, $v20, $v22.h1                          ## L:735  |      ^ | vec16 vtmp:ufract = vpos_clip:ufract + vfog_parms:ufract.yyyyYYYY;
  vadd $v21, $v19, $v22.h0                           ## L:736  |    158 | vfog:sint = vpos_clip:sint + vfog_parms:sint.xxxxXXXX;
  or $t5, $s2, $s3                                   ## L:506  |      ^ | result = t0 | t1;
  srl $s1, $s0, 4                                    ## L:518  |    159 | u16 codes2 = codes >> 4;
  andi $s2, $s1, 1799                                ## L:498  |    160 | t0 = codes & 0x707;
  cfc2 $s1, $vcc                                     ## L:725  |    161 | u16 tr_codes = clip(vpos_clip, vpos_clip.wwwwWWWW);
  vmudn $v29, $v23, $v22.h2                          ## L:738  |      ^ | VTEMP = vtmp:ufract * vfog_parms:sint.zzzzZZZZ;
  vmadh $v21, $v21, $v22.h2                          ## L:739  |    162 | vfog = vfog:sint +* vfog_parms:sint.zzzzZZZZ;
  ldv $v22, 0, 0, $at                                ## L:743  |      ^ | vec16 vviewscale = load(MG_VIEWPORT, 0).xyzwxyzw;
  ldv $v22, 8, 0, $at                                ## L:743  |    163 | vec16 vviewscale = load(MG_VIEWPORT, 0).xyzwxyzw;
  srl $s3, $s2, 5                                    ## L:499  |    164 | t1 = t0 >> 5;
  or $t6, $s2, $s3                                   ## L:506  |   *166 | result = t0 | t1;
  vge $v21, $v00, $v21.h2                            ## L:740  |      ^ | vfog = max(VZERO, vfog.zzzzZZZZ);
  vmudl $v20, $v20, $v22.h3                          ## L:746  |    167 | vpos_clip *= vviewscale:sfract.wwwwWWWW;
  andi $s3, $s1, 1799                                ## L:498  |      ^ | t0 = codes & 0x707;
  srl $s2, $s1, 4                                    ## L:525  |    168 | u16 codes2 = codes >> 4;
  vmadm $v19, $v19, $v22.h3                          ## L:746  |      ^ | vpos_clip *= vviewscale:sfract.wwwwWWWW;
  ldv $v23, 0, 8, $at                                ## L:744  |    169 | vec16 vviewoff = load(MG_VIEWPORT, 8).xyzwxyzw;
  vmadn $v20, $v00, $v00                             ## L:746  |      ^ | vpos_clip *= vviewscale:sfract.wwwwWWWW;
  ldv $v23, 8, 8, $at                                ## L:744  |    170 | vec16 vviewoff = load(MG_VIEWPORT, 8).xyzwxyzw;
  srl $s5, $s3, 5                                    ## L:499  |   *172 | t1 = t0 >> 5;
  vrcph $v24.e3, $v19.e3                             ## L:753  |      ^ | vinvw.w = invert_half(vpos_clip).w;
  ssv $v19, 14, 16, $t2                              ## L:750  |    173 | @Barrier("st_w1") store(vpos_clip.W, vtx_out1_ptr, 16); ## Barrier: 0x1000
  vrcpl $v25.e3, $v20.e3                             ## L:753  |      ^ | vinvw.w = invert_half(vpos_clip).w;
  vrcph $v24.e3, $v19.e7                             ## L:754  |    174 | vinvw.W = invert_half(vpos_clip).W;
  ssv $v19, 6, 16, $s7                               ## L:749  |      ^ | @Barrier("st_w0") store(vpos_clip.w, vtx_out0_ptr, 16); ## Barrier: 0x800
  nor $t7, $s3, $s5                                  ## L:513  |    175 | result = t0 ~| t1;
  vrcpl $v25.e7, $v20.e7                             ## L:754  |      ^ | vinvw.W = invert_half(vpos_clip).W;
  andi $s3, $s2, 1799                                ## L:498  |    176 | t0 = codes & 0x707;
  vrcph $v24.e7, $v00.e7                             ## L:754  |      ^ | vinvw.W = invert_half(vpos_clip).W;
  srl $s5, $s3, 5                                    ## L:499  |    177 | t1 = t0 >> 5;
  ssv $v20, 6, 18, $s7                               ## L:749  |    178 | @Barrier("st_w0") store(vpos_clip.w, vtx_out0_ptr, 16); ## Barrier: 0x800
  ssv $v20, 14, 18, $t2                              ## L:750  |    179 | @Barrier("st_w1") store(vpos_clip.W, vtx_out1_ptr, 16); ## Barrier: 0x1000
  vmudl $v29, $v20, $v25.h3                          ## L:759  |      ^ | vpos_clip *= vinvw.wwwwWWWW;
  ssv $v24, 14, 20, $t2                              ## L:757  |    180 | @Barrier("st_iw1") store(vinvw.W, vtx_out1_ptr, 20); ## Barrier: 0x4000
  vmadm $v29, $v19, $v25.h3                          ## L:759  |      ^ | vpos_clip *= vinvw.wwwwWWWW;
  vmadn $v20, $v20, $v24.h3                          ## L:759  |    181 | vpos_clip *= vinvw.wwwwWWWW;
  ssv $v24, 6, 20, $s7                               ## L:756  |      ^ | @Barrier("st_iw0") store(vinvw.w, vtx_out0_ptr, 20); ## Barrier: 0x2000
  vmadh $v19, $v19, $v24.h3                          ## L:759  |    182 | vpos_clip *= vinvw.wwwwWWWW;
  ssv $v25, 14, 22, $t2                              ## L:757  |      ^ | @Barrier("st_iw1") store(vinvw.W, vtx_out1_ptr, 20); ## Barrier: 0x4000
  nor $k0, $s3, $s5                                  ## L:513  |    183 | result = t0 ~| t1;
  ssv $v25, 6, 22, $s7                               ## L:756  |    184 | @Barrier("st_iw0") store(vinvw.w, vtx_out0_ptr, 20); ## Barrier: 0x2000
  vmudh $v29, $v23, $v30.e7                          ## L:763  |      ^ | VTEMP = vviewoff:sint * 1;
  vmadn $v20, $v20, $v22.v                           ## L:764  |    185 | vpos_clip = vpos_clip +* vviewscale;
  beq $t0, $zero, LABEL_gl_pipeline_0004             ## L:770  |      ^ | if (has_points != 0)
  vmadh $v19, $v19, $v22.v                           ## L:764  |   *187 | vpos_clip = vpos_clip +* vviewscale;
  ori $s0, $zero, %lo(MG_MATRIX_MV)                  ## L:773  |    188 | u16 addr = MG_MATRIX_MV;
  ldv $v02, 0, 32, $s0                               ## L:533  |    189 | m0:ufract = load(address, 0x20).xyzwxyzw;
  ldv $v02, 8, 32, $s0                               ## L:533  |    190 | m0:ufract = load(address, 0x20).xyzwxyzw;
  ldv $v04, 0, 40, $s0                               ## L:535  |    191 | m1:ufract = load(address, 0x28).xyzwxyzw;
  ldv $v04, 8, 40, $s0                               ## L:535  |    192 | m1:ufract = load(address, 0x28).xyzwxyzw;
  ldv $v03, 0, 8, $s0                                ## L:534  |    193 | m1:sint   = load(address, 0x08).xyzwxyzw;
  ldv $v01, 0, 0, $s0                                ## L:532  |    194 | m0:sint   = load(address, 0x00).xyzwxyzw;
  vmudn $v29, $v02, $v14.h0                          ## L:776  |      ^ | VTEMP = vmvp0  * vpos.xxxxXXXX;
  ldv $v01, 8, 0, $s0                                ## L:532  |    195 | m0:sint   = load(address, 0x00).xyzwxyzw;
  ldv $v06, 0, 48, $s0                               ## L:537  |    196 | m2:ufract = load(address, 0x30).xyzwxyzw;
  ldv $v05, 0, 16, $s0                               ## L:536  |    197 | m2:sint   = load(address, 0x10).xyzwxyzw;
  ldv $v03, 8, 8, $s0                                ## L:534  |    198 | m1:sint   = load(address, 0x08).xyzwxyzw;
  ldv $v08, 0, 56, $s0                               ## L:539  |    199 | m3:ufract = load(address, 0x38).xyzwxyzw;
  ldv $v06, 8, 48, $s0                               ## L:537  |    200 | m2:ufract = load(address, 0x30).xyzwxyzw;
  vmadh $v29, $v01, $v14.h0                          ## L:776  |      ^ | VTEMP = vmvp0  * vpos.xxxxXXXX;
  ldv $v07, 0, 24, $s0                               ## L:538  |    201 | m3:sint   = load(address, 0x18).xyzwxyzw;
  ldv $v05, 8, 16, $s0                               ## L:536  |    202 | m2:sint   = load(address, 0x10).xyzwxyzw;
  vmadn $v29, $v04, $v14.h1                          ## L:777  |      ^ | VTEMP = vmvp1 +* vpos.yyyyYYYY;
  ldv $v08, 8, 56, $s0                               ## L:539  |    203 | m3:ufract = load(address, 0x38).xyzwxyzw;
  vmadh $v29, $v03, $v14.h1                          ## L:777  |      ^ | VTEMP = vmvp1 +* vpos.yyyyYYYY;
  vmadn $v29, $v06, $v14.h2                          ## L:778  |    204 | VTEMP = vmvp2 +* vpos.zzzzZZZZ;
  ldv $v07, 8, 24, $s0                               ## L:538  |      ^ | m3:sint   = load(address, 0x18).xyzwxyzw;
  vmadh $v29, $v05, $v14.h2                          ## L:778  |   *206 | VTEMP = vmvp2 +* vpos.zzzzZZZZ;
  vmadn $v29, $v08, $v30.e2                          ## L:779  |    207 | vpos = vmvp3 +* 0x20;
  vmadh $v14, $v07, $v30.e2                          ## L:779  |    208 | vpos = vmvp3 +* 0x20;
  LABEL_gl_pipeline_0004:
  ori $at, $zero, %lo(LIGHTING_AMBIENT)              ## L:782  |      ^ | vrgba = load(LIGHTING_AMBIENT).xyzwxyzw;
  ldv $v17, 0, 0, $at                                ## L:782  |    209 | vrgba = load(LIGHTING_AMBIENT).xyzwxyzw;
  ori $s1, $zero, %lo(LIGHTING_LIGHTS)               ## L:795  |    210 | u16 light_ptr = LIGHTING_LIGHTS;
  ldv $v17, 8, 0, $at                                ## L:782  |    211 | vrgba = load(LIGHTING_AMBIENT).xyzwxyzw;
  addiu $at, $k1, MG_SCRATCH_MEM                     ## L:784  |    212 | vec16 vdiffuse = load(mat_ptr_diffuse, MG_SCRATCH_MEM);
  lqv $v22, 0, 0, $at                                ## L:784  |    213 | vec16 vdiffuse = load(mat_ptr_diffuse, MG_SCRATCH_MEM);
  addiu $at, $sp, MG_SCRATCH_MEM                     ## L:785  |    214 | vec16 vambient = load(mat_ptr_ambient, MG_SCRATCH_MEM);
  lqv $v23, 0, 0, $at                                ## L:785  |    215 | vec16 vambient = load(mat_ptr_ambient, MG_SCRATCH_MEM);
  lbu $s0, %lo(LIGHTING_COUNT + 0)                   ## L:793  |    216 | u8 light_count = load(LIGHTING_COUNT);
  addiu $at, $fp, MG_SCRATCH_MEM                     ## L:786  |    217 | vec16 vemissive = load(mat_ptr_emissive, MG_SCRATCH_MEM);
  lqv $v24, 0, 0, $at                                ## L:786  |    218 | vec16 vemissive = load(mat_ptr_emissive, MG_SCRATCH_MEM);
  vmudh $v29, $v24, $v30.e7                          ## L:788  | ***222 | VTEMP = vemissive:sint * 1;
  beq $s0, $zero, LIGHT_END                          ## L:796  |      ^ | if (light_count == 0) goto LIGHT_END;
  vmacf $v17, $v17, $v23.v                           ## L:789  |   *224 | vrgba:sfract = vrgba:sfract +* vambient:sfract;
  LIGHT_LOOP:
  lh $s3, 6($s1)                                     ## L:806  |    225 | s16 light_w = load(light_ptr, 6);
  ldv $v25, 0, 8, $s1                                ## L:801  |    226 | vec16 vlcol = load(light_ptr, 8).xyzwxyzw;
  ldv $v26, 0, 0, $s1                                ## L:802  |    227 | vec16 vlpos = load(light_ptr, 0).xyzwxyzw;
  addiu $s2, $s1, 14                                 ## L:799  |    228 | u16 amb_ptr = light_ptr + 14;
  ldv $v25, 8, 8, $s1                                ## L:801  |    229 | vec16 vlcol = load(light_ptr, 8).xyzwxyzw;
  ldv $v24, 0, 0, $s2                                ## L:800  |    230 | vec16 vlambient = load(amb_ptr, 0).xyzwxyzw;
  ldv $v26, 8, 0, $s1                                ## L:802  |    231 | vec16 vlpos = load(light_ptr, 0).xyzwxyzw;
  ldv $v24, 8, 0, $s2                                ## L:800  |    232 | vec16 vlambient = load(amb_ptr, 0).xyzwxyzw;
  beq $s3, $zero, LABEL_gl_pipeline_0006             ## L:807  |    233 | if (light_w != 0)
  vmulf $v25, $v25, $v22.v                           ## L:804  |   *235 | vlcol:sfract *= vdiffuse;
  vsubc $v26, $v26, $v14.v                           ## L:821  |    236 | vlpos -= vpos;
  addiu $s5, $s1, 20                                 ## L:815  |      ^ | u16 att_ptr = light_ptr + 20;
  ldv $v01, 0, 0, $s5                                ## L:817  | ***240 | vatten:sint = load(att_ptr, 0).xyzwxyzw;
  vmudh $v04, $v26, $v26.v                           ## L:822  |      ^ | vec32 vsqdist = vlpos * vlpos;
  vsar $v04, COP2_ACC_MD                             ## L:822  |    241 | vec32 vsqdist = vlpos * vlpos;
  ldv $v01, 8, 0, $s5                                ## L:817  |      ^ | vatten:sint = load(att_ptr, 0).xyzwxyzw;
  vsar $v03, COP2_ACC_HI                             ## L:822  |    242 | vec32 vsqdist = vlpos * vlpos;
  vaddc $v06, $v04, $v04.h1                          ## L:823  |  **245 | vec32 vtmp = vsqdist + vsqdist.yyyyYYYY;
  vadd $v05, $v03, $v03.h1                           ## L:823  |    246 | vec32 vtmp = vsqdist + vsqdist.yyyyYYYY;
  addiu $s5, $s5, 6                                  ## L:818  |      ^ | att_ptr += 6;
  vaddc $v04, $v06, $v04.h2                          ## L:824  |  **249 | vsqdist = vtmp + vsqdist.zzzzZZZZ;
  ldv $v02, 0, 0, $s5                                ## L:819  |      ^ | vatten:ufract = load(att_ptr, 0).xyzwxyzw;
  vadd $v03, $v05, $v03.h2                           ## L:824  |    250 | vsqdist = vtmp + vsqdist.zzzzZZZZ;
  vrsqh $v05.e0, $v03.e0                             ## L:826  | ***254 | vtmp.x = invert_half_sqrt(vsqdist).x;
  vrsql $v06.e0, $v04.e0                             ## L:826  |    255 | vtmp.x = invert_half_sqrt(vsqdist).x;
  vrsqh $v05.e0, $v03.e4                             ## L:827  |    256 | vtmp.X = invert_half_sqrt(vsqdist).X;
  vrsql $v06.e4, $v04.e4                             ## L:827  |    257 | vtmp.X = invert_half_sqrt(vsqdist).X;
  vrsqh $v05.e4, $v00.e0                             ## L:827  |    258 | vtmp.X = invert_half_sqrt(vsqdist).X;
  vmudl $v29, $v06, $v04.v                           ## L:829  |  **261 | vec32 vdist = vtmp * vsqdist;
  ldv $v02, 8, 0, $s5                                ## L:819  |      ^ | vatten:ufract = load(att_ptr, 0).xyzwxyzw;
  vmadm $v29, $v05, $v04.v                           ## L:829  |    262 | vec32 vdist = vtmp * vsqdist;
  vmadn $v08, $v06, $v03.v                           ## L:829  |    263 | vec32 vdist = vtmp * vsqdist;
  vmadh $v07, $v05, $v03.v                           ## L:829  |    264 | vec32 vdist = vtmp * vsqdist;
  vmudm $v29, $v26, $v06.h0                          ## L:831  |    265 | vlpos *= vtmp.xxxxXXXX;
  ori $s5, $zero, %lo(MG_MATRIX_MVP)                 ## L:850  |      ^ | u16 addr = MG_MATRIX_MVP;
  vmadh $v26, $v26, $v05.h0                          ## L:831  |    266 | vlpos *= vtmp.xxxxXXXX;
  vmudn $v29, $v02, $v30.e7                          ## L:833  |    267 | VTEMP = vatten * 1;
  ldv $v06, 8, 48, $s5                               ## L:537  |      ^ | m2:ufract = load(address, 0x30).xyzwxyzw;
  vmadh $v29, $v01, $v30.e7                          ## L:833  |    268 | VTEMP = vatten * 1;
  ldv $v05, 8, 16, $s5                               ## L:536  |      ^ | m2:sint   = load(address, 0x10).xyzwxyzw;
  vmadl $v29, $v08, $v02.h1                          ## L:834  |    269 | VTEMP = vdist +* vatten.yyyyYYYY;
  ldv $v06, 0, 48, $s5                               ## L:537  |      ^ | m2:ufract = load(address, 0x30).xyzwxyzw;
  vmadm $v29, $v07, $v02.h1                          ## L:834  |    270 | VTEMP = vdist +* vatten.yyyyYYYY;
  vmadn $v29, $v08, $v01.h1                          ## L:834  |    271 | VTEMP = vdist +* vatten.yyyyYYYY;
  ldv $v08, 8, 56, $s5                               ## L:539  |      ^ | m3:ufract = load(address, 0x38).xyzwxyzw;
  vmadh $v29, $v07, $v01.h1                          ## L:834  |    272 | VTEMP = vdist +* vatten.yyyyYYYY;
  ldv $v07, 8, 24, $s5                               ## L:538  |      ^ | m3:sint   = load(address, 0x18).xyzwxyzw;
  vmadl $v29, $v04, $v02.h2                          ## L:835  |    273 | vatten = vsqdist +* vatten.zzzzZZZZ;
  vmadm $v29, $v03, $v02.h2                          ## L:835  |    274 | vatten = vsqdist +* vatten.zzzzZZZZ;
  vmadn $v02, $v04, $v01.h2                          ## L:835  |    275 | vatten = vsqdist +* vatten.zzzzZZZZ;
  vmadh $v01, $v03, $v01.h2                          ## L:835  |    276 | vatten = vsqdist +* vatten.zzzzZZZZ;
  ldv $v05, 0, 16, $s5                               ## L:536  |      ^ | m2:sint   = load(address, 0x10).xyzwxyzw;
  vrcph $v01.e0, $v01.e0                             ## L:837  | ***280 | vatten.x = invert_half(vatten).x;
  ldv $v04, 8, 40, $s5                               ## L:535  |      ^ | m1:ufract = load(address, 0x28).xyzwxyzw;
  vrcpl $v02.e0, $v02.e0                             ## L:837  |    281 | vatten.x = invert_half(vatten).x;
  ldv $v07, 0, 24, $s5                               ## L:538  |      ^ | m3:sint   = load(address, 0x18).xyzwxyzw;
  vrcph $v01.e0, $v01.e4                             ## L:838  |  **284 | vatten.X = invert_half(vatten).X;
  ldv $v04, 0, 40, $s5                               ## L:535  |      ^ | m1:ufract = load(address, 0x28).xyzwxyzw;
  vrcpl $v02.e4, $v02.e4                             ## L:838  |    285 | vatten.X = invert_half(vatten).X;
  ldv $v03, 8, 8, $s5                                ## L:534  |      ^ | m1:sint   = load(address, 0x08).xyzwxyzw;
  vrcph $v01.e4, $v00.e4                             ## L:838  |    286 | vatten.X = invert_half(vatten).X;
  ldv $v03, 0, 8, $s5                                ## L:534  |      ^ | m1:sint   = load(address, 0x08).xyzwxyzw;
  vmudm $v29, $v25, $v02.h0                          ## L:840  |  **289 | vlcol *= vatten.xxxxXXXX;
  vmadh $v25, $v25, $v01.h0                          ## L:840  |    290 | vlcol *= vatten.xxxxXXXX;
  ldv $v08, 0, 56, $s5                               ## L:539  |      ^ | m3:ufract = load(address, 0x38).xyzwxyzw;
  vmudm $v29, $v23, $v02.h0                          ## L:841  |    291 | vambient *= vatten.xxxxXXXX;
  ldv $v02, 0, 32, $s5                               ## L:533  |      ^ | m0:ufract = load(address, 0x20).xyzwxyzw;
  ldv $v02, 8, 32, $s5                               ## L:533  |    292 | m0:ufract = load(address, 0x20).xyzwxyzw;
  vmadh $v23, $v23, $v01.h0                          ## L:841  |      ^ | vambient *= vatten.xxxxXXXX;
  ldv $v01, 0, 0, $s5                                ## L:532  |    293 | m0:sint   = load(address, 0x00).xyzwxyzw;
  ldv $v01, 8, 0, $s5                                ## L:532  |    294 | m0:sint   = load(address, 0x00).xyzwxyzw;
  LABEL_gl_pipeline_0006:
  vmulf $v26, $v26, $v15.v                           ## L:856  |      ^ | vlpos *= vnorm:sfract;
  addiu $s1, $s1, 32                                 ## L:868  | ***298 | light_ptr += 32;
  vmulf $v29, $v25, $v26.h0                          ## L:857  |      ^ | VTEMP = vlcol:sfract * vlpos:sfract.xxxxXXXX;
  addiu $s0, $s0, 65535                              ## L:869  |    299 | light_count -= 1;
  vmacf $v29, $v25, $v26.h1                          ## L:858  |      ^ | VTEMP = vlcol:sfract +* vlpos:sfract.yyyyYYYY;
  vmacf $v25, $v25, $v26.h2                          ## L:859  |    300 | vlcol = vlcol:sfract +* vlpos:sfract.zzzzZZZZ;
  vmulf $v24, $v24, $v23.v                           ## L:862  |    301 | vlambient = vlambient:sfract * vambient:sfract;
  vge $v25, $v25, $v00                               ## L:860  |  **304 | vlcol = max(vlcol, VZERO);
  vmudh $v29, $v17, $v30.e7                          ## L:864  |    305 | VTEMP = vrgba:sint * 1;
  vmadh $v29, $v24, $v30.e7                          ## L:865  |    306 | VTEMP = vlambient:sint +* 1;
  bne $s0, $zero, LIGHT_LOOP                         ## L:870  |      ^ | if (light_count != 0) goto LIGHT_LOOP;
  vmadh $v17, $v25, $v30.e7                          ## L:866  |  **309 | vrgba = vlcol:sint +* 1;
  LIGHT_END:
  vmov $v17.e3, $v22.e3                              ## L:874  |    310 | vrgba.w = vdiffuse.w;
  lbu $s2, %lo(FOG_MASK + 0)                         ## L:881  |      ^ | u8 fog_mask = load(FOG_MASK);
  ori $at, $zero, %lo(TEXTURE_MATRIX)                ## L:944  |    311 | vmt0:sint   = load(TEXTURE_MATRIX, 0x00).xyzwxyzw;
  ldv $v27, 0, 16, $at                               ## L:948  |    312 | vmt3:sint   = load(TEXTURE_MATRIX, 0x10).xyzwxyzw;
  vmov $v17.e7, $v22.e7                              ## L:875  |      ^ | vrgba.W = vdiffuse.W;
  ctc2 $s2, $vcc                                     ## L:882  |    313 | set_vcc(fog_mask);
  ldv $v28, 0, 40, $at                               ## L:949  |    314 | vmt3:ufract = load(TEXTURE_MATRIX, 0x28).xyzwxyzw;
  ldv $v24, 0, 24, $at                               ## L:945  |    315 | vmt0:ufract = load(TEXTURE_MATRIX, 0x18).xyzwxyzw;
  ldv $v26, 0, 32, $at                               ## L:947  |    316 | vmt1:ufract = load(TEXTURE_MATRIX, 0x20).xyzwxyzw;
  ldv $v24, 8, 24, $at                               ## L:945  |    317 | vmt0:ufract = load(TEXTURE_MATRIX, 0x18).xyzwxyzw;
  ldv $v23, 0, 0, $at                                ## L:944  |    318 | vmt0:sint   = load(TEXTURE_MATRIX, 0x00).xyzwxyzw;
  ldv $v23, 8, 0, $at                                ## L:944  |    319 | vmt0:sint   = load(TEXTURE_MATRIX, 0x00).xyzwxyzw;
  vmrg $v17, $v17, $v21.h2                           ## L:883  |      ^ | vrgba = select(vrgba, vfog.zzzzZZZZ);
  ldv $v26, 8, 32, $at                               ## L:947  |    320 | vmt1:ufract = load(TEXTURE_MATRIX, 0x20).xyzwxyzw;
  ldv $v25, 0, 8, $at                                ## L:946  |    321 | vmt1:sint   = load(TEXTURE_MATRIX, 0x08).xyzwxyzw;
  ldv $v25, 8, 8, $at                                ## L:946  |    322 | vmt1:sint   = load(TEXTURE_MATRIX, 0x08).xyzwxyzw;
  ldv $v28, 8, 40, $at                               ## L:949  |    323 | vmt3:ufract = load(TEXTURE_MATRIX, 0x28).xyzwxyzw;
  vmudn $v29, $v24, $v16.h0                          ## L:951  |      ^ | VTEMP = vmt0  * vtex.xxxxXXXX;
  ldv $v27, 8, 16, $at                               ## L:948  |    324 | vmt3:sint   = load(TEXTURE_MATRIX, 0x10).xyzwxyzw;
  vmadh $v29, $v23, $v16.h0                          ## L:951  |      ^ | VTEMP = vmt0  * vtex.xxxxXXXX;
  or $t3, $zero, $s7                                 ## L:976  |    325 | prev_out0 = vtx_out0_ptr;
  vmadn $v29, $v26, $v16.h1                          ## L:952  |      ^ | VTEMP = vmt1 +* vtex.yyyyYYYY;
  addu $t1, $t1, $t9                                 ## L:979  |    326 | vtx_in1_ptr += vtx_size2;
  vmadh $v29, $v25, $v16.h1                          ## L:952  |      ^ | VTEMP = vmt1 +* vtex.yyyyYYYY;
  or $t4, $zero, $t2                                 ## L:977  |    327 | prev_out1 = vtx_out1_ptr;
  vmadn $v22, $v28, $v31.e7                          ## L:953  |      ^ | vtex_transformed = vmt3 +* 0x100;
  vmadh $v21, $v27, $v31.e7                          ## L:953  |    328 | vtex_transformed = vmt3 +* 0x100;
  addu $s4, $s4, $t9                                 ## L:978  |      ^ | vtx_in0_ptr += vtx_size2;
  vrcph $v23.e0, $v21.e3                             ## L:958  | ***332 | vinv_tex.x = invert_half(vtex_transformed).w;
  ori $at, $zero, %lo(TEXTURE_SIZE)                  ## L:968  |      ^ | vtex_size.xy = load(TEXTURE_SIZE).xy;
  LOAD_POSITION985: ldv $v14, 0, 0, $s4              ## L:985  |    333 | @AttrLoader("POSITION") vpos.xyzw = load(vtx_in0_ptr).xyzw;
  vrcpl $v24.e0, $v22.e3                             ## L:958  |      ^ | vinv_tex.x = invert_half(vtex_transformed).w;
  vrcph $v23.e0, $v21.e7                             ## L:959  |    334 | vinv_tex.X = invert_half(vtex_transformed).W;
  addiu $t2, $t2, 80                                 ## L:981  |      ^ | vtx_out1_ptr += 80;
  vrcpl $v24.e4, $v22.e7                             ## L:959  |    335 | vinv_tex.X = invert_half(vtex_transformed).W;
  addiu $s7, $s7, 80                                 ## L:980  |      ^ | vtx_out0_ptr += 80;
  vrcph $v23.e4, $v00.e7                             ## L:959  |    336 | vinv_tex.X = invert_half(vtex_transformed).W;
  LOAD_COLOR987: llv $v18, 0, 0, $s4                 ## L:987  |      ^ | @AttrLoader("COLOR") vrgba_in.xy = load(vtx_in0_ptr).xy;
  LOAD_POSITION986: ldv $v14, 8, 0, $t1              ## L:986  |    337 | @AttrLoader("POSITION") vpos.XYZW = load(vtx_in1_ptr).xyzw;
  LOAD_NORMAL984: lsv $v15, 8, 0, $t1                ## L:984  |   *339 | @AttrLoader("NORMAL") vnorm.X = load(vtx_in1_ptr).x;
  vmudl $v29, $v22, $v24.h0                          ## L:961  |      ^ | vtex_transformed *= vinv_tex.xxxxXXXX;
  vmadm $v29, $v21, $v24.h0                          ## L:961  |    340 | vtex_transformed *= vinv_tex.xxxxXXXX;
  LOAD_COLOR988: llv $v18, 4, 0, $t1                 ## L:988  |      ^ | @AttrLoader("COLOR") vrgba_in.zw = load(vtx_in1_ptr).xy;
  vmadn $v22, $v22, $v23.h0                          ## L:961  |    341 | vtex_transformed *= vinv_tex.xxxxXXXX;
  LOAD_NORMAL983: lsv $v15, 0, 0, $s4                ## L:983  |      ^ | @AttrLoader("NORMAL") vnorm.x = load(vtx_in0_ptr).x;
  vmadh $v21, $v21, $v23.h0                          ## L:961  |    342 | vtex_transformed *= vinv_tex.xxxxXXXX;
  llv $v23, 0, 0, $at                                ## L:968  |      ^ | vtex_size.xy = load(TEXTURE_SIZE).xy;
  llv $v23, 8, 0, $at                                ## L:969  |    343 | vtex_size.XY = load(TEXTURE_SIZE).xy;
  ori $at, $zero, %lo(TEXTURE_OFFSET)                ## L:970  |    344 | vtex_offset.xy = load(TEXTURE_OFFSET).xy;
  llv $v24, 0, 0, $at                                ## L:970  |    345 | vtex_offset.xy = load(TEXTURE_OFFSET).xy;
  llv $v24, 8, 0, $at                                ## L:971  |    346 | vtex_offset.XY = load(TEXTURE_OFFSET).xy;
  sltu $at, $s4, $s6                                 ## L:990  | ***350 | if (vtx_in0_ptr < vtx_in_end) goto VERTEX_LOOP;
  vmudh $v29, $v24, $v30.e7                          ## L:973  |      ^ | VTEMP = vtex_offset:sint * 1;
  vmadn $v29, $v22, $v23.v                           ## L:974  |    351 | vtex = vtex_transformed +* vtex_size;
  bne $at, $zero, VERTEX_LOOP                        ## L:990  |      ^ | if (vtx_in0_ptr < vtx_in_end) goto VERTEX_LOOP;
  vmadh $v16, $v21, $v23.v                           ## L:974  |   *353 | vtex = vtex_transformed +* vtex_size;
  sdv $v19, 0, 0, $t3                                ## L:992  |    354 | @Barrier("st_c0") @Barrier("st_tr0") store(vpos_clip:sint.xyzw, prev_out0, 0); ## Barrier: 0xC
  suv $v17, 4, 8, $t4                                ## L:1001 |    355 | @Barrier("st_tex1") store_vec_u8(vrgba.X, prev_out1, 8); ## Barrier: 0x80
  sdv $v19, 8, 0, $t4                                ## L:993  |    356 | @Barrier("st_c1") @Barrier("st_tr1") store(vpos_clip:sint.XYZW, prev_out1, 0); ## Barrier: 0x30
  sb $t6, 6($t4)                                     ## L:996  |    357 | @Barrier("st_c1") store(c1, prev_out1, 6); ## Barrier: 0x10
  sb $t5, 6($t3)                                     ## L:995  |    358 | @Barrier("st_c0") store(c0, prev_out0, 6); ## Barrier: 0x4
  slv $v16, 8, 12, $t4                               ## L:1004 |    359 | @Barrier("st_tex1") store(vtex.XY, prev_out1, 12); ## Barrier: 0x80
  suv $v17, 0, 8, $t3                                ## L:1000 |    360 | @Barrier("st_tex0") store_vec_u8(vrgba.x, prev_out0, 8); ## Barrier: 0x40
  slv $v16, 0, 12, $t3                               ## L:1003 |    361 | @Barrier("st_tex0") store(vtex.xy, prev_out0, 12); ## Barrier: 0x40
  sb $t7, 7($t3)                                     ## L:997  |    362 | @Barrier("st_tr0") store(tr0, prev_out0, 7); ## Barrier: 0x8
  j RSPQ_Loop                                        ## L:1005 |    363 | }
  sb $k0, 7($t4)                                     ## L:998  |   *365 | @Barrier("st_tr1") store(tr1, prev_out1, 7); ## Barrier: 0x20

MgEndShader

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