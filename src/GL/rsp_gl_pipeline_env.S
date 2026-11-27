## Auto-generated file, transpiled with RSPL
#define ENABLE_ENV_MAP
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
    MgVertexAttributeLoaders LOAD_NORMAL653, LOAD_NORMAL654, LOAD_NORMAL983, LOAD_NORMAL984
  MgEndVertexAttribute

  MgBeginVertexAttribute 2, 1
    MgVertexAttributeLoaders LOAD_COLOR657, LOAD_COLOR658, LOAD_COLOR988, LOAD_COLOR987
  MgEndVertexAttribute

  MgBeginVertexAttribute 3, 1
  MgEndVertexAttribute

MgEndVertexInput

MgBeginShader
  ori $at, $zero, %lo(MG_VERTEX_SIZE)                ## L:552  |      ^ | vec16 vvtx_size = load(MG_VERTEX_SIZE).xyzw;
  ldv $v01, 0, 0, $at                                ## L:552  |      2 | vec16 vvtx_size = load(MG_VERTEX_SIZE).xyzw;
  addiu $t0, $gp, %lo(RSPQ_DMEM_BUFFER)  -6          ## L:551  |      3 | u32 inputs_ptr = get_cmd_address(0x2);
  ldv $v02, 0, 0, $t0                                ## L:553  |      4 | vec16 vinputs = load(inputs_ptr).xyzw;
  ori $s4, $zero, %lo(MG_VERTEX_CACHE_END)           ## L:577  |   ***8 | vtx_in0_ptr = MG_VERTEX_CACHE_END;
  vmudh $v04, $v02, $v01.v                           ## L:555  |      ^ | vec32 vproducts = vinputs * vvtx_size;
  vsar $v04, COP2_ACC_MD                             ## L:555  |      9 | vec32 vproducts = vinputs * vvtx_size;
  ori $at, $zero, %lo(RSPQ_SCRATCH_MEM)              ## L:556  |      ^ | @Barrier("inputs0") store(vproducts:ufract.xyzw, RSPQ_SCRATCH_MEM); ## Barrier: 0x1
  vsar $v03, COP2_ACC_HI                             ## L:555  |     10 | vec32 vproducts = vinputs * vvtx_size;
  lw $s0, %lo(MG_VERTEX_BUFFER + 0)                  ## L:569  |      ^ | u32<$s0> vtx_buffer = load(MG_VERTEX_BUFFER);
  sdv $v04, 0, 0, $at                                ## L:556  |   **13 | @Barrier("inputs0") store(vproducts:ufract.xyzw, RSPQ_SCRATCH_MEM); ## Barrier: 0x1
  ssv $v03, 0, 8, $at                                ## L:557  |     14 | @Barrier("inputs1") store(vproducts.x, RSPQ_SCRATCH_MEM, 0x8); ## Barrier: 0x2
  ssv $v04, 0, 10, $at                               ## L:557  |     15 | @Barrier("inputs1") store(vproducts.x, RSPQ_SCRATCH_MEM, 0x8); ## Barrier: 0x2
  lw $t2, %lo(RSPQ_SCRATCH_MEM + 8)                  ## L:567  |     16 | @Barrier("inputs1") buffer_offset = load(RSPQ_SCRATCH_MEM, 0x8); ## Barrier: 0x2
  lhu $s7, %lo(RSPQ_SCRATCH_MEM + 2)                 ## L:563  |     17 | @Barrier("inputs0") vtx_out0_ptr = load(RSPQ_SCRATCH_MEM, 0x2); ## Barrier: 0x1
  lhu $t1, %lo(RSPQ_SCRATCH_MEM + 4)                 ## L:565  |     18 | @Barrier("inputs0") vertices_size = load(RSPQ_SCRATCH_MEM, 0x4); ## Barrier: 0x1
  addu $s0, $s0, $t2                                 ## L:570  |     19 | vtx_buffer += buffer_offset;
  andi $t3, $t2, 7                                   ## L:572  |     20 | u32 misalignment = buffer_offset & 0x7;
  addiu $t2, $zero, 12                               ## L:580  |     21 | dma_in(vtx_in0_ptr, vtx_buffer, dma_size);
  addu $t0, $t1, $t3                                 ## L:573  |     22 | dma_size = vertices_size + misalignment;
  addiu $t0, $t0, 7                                  ## L:574  |     23 | dma_size += 0x7;
  andi $t0, $t0, 4088                                ## L:575  |     24 | dma_size &= 0xFF8;
  subu $s4, $s4, $t0                                 ## L:578  |     25 | vtx_in0_ptr -= dma_size;
  jal DMAExec                                        ## L:580  |     26 | dma_in(vtx_in0_ptr, vtx_buffer, dma_size); ## Args: $t0, $t1, $s0, $s4, $t2
  addiu $t0, $t0, -1                                 ## L:580  |    *28 | dma_in(vtx_in0_ptr, vtx_buffer, dma_size);
  ori $t0, $zero, %lo(MG_MATRIX_MVP)                 ## L:594  |     29 | u16 mvpaddr = MG_MATRIX_MVP;
  ori $at, $zero, %lo(MG_MATRIX_NORMAL)              ## L:599  |     30 | vmn0 = load(MG_MATRIX_NORMAL, 0x00).xyzwxyzw;
  ldv $v10, 0, 8, $at                                ## L:600  |     31 | vmn1 = load(MG_MATRIX_NORMAL, 0x08).xyzwxyzw;
  ldv $v05, 0, 16, $t0                               ## L:536  |     32 | m2:sint   = load(address, 0x10).xyzwxyzw;
  lhu $t8, %lo(MG_VERTEX_SIZE + 0)                   ## L:582  |     33 | vtx_size = load(MG_VERTEX_SIZE);
  ldv $v11, 0, 16, $at                               ## L:601  |     34 | vmn2 = load(MG_MATRIX_NORMAL, 0x10).xyzwxyzw;
  ldv $v09, 0, 0, $at                                ## L:599  |     35 | vmn0 = load(MG_MATRIX_NORMAL, 0x00).xyzwxyzw;
  ldv $v09, 8, 0, $at                                ## L:599  |     36 | vmn0 = load(MG_MATRIX_NORMAL, 0x00).xyzwxyzw;
  ldv $v11, 8, 16, $at                               ## L:601  |     37 | vmn2 = load(MG_MATRIX_NORMAL, 0x10).xyzwxyzw;
  ldv $v10, 8, 8, $at                                ## L:600  |     38 | vmn1 = load(MG_MATRIX_NORMAL, 0x08).xyzwxyzw;
  ori $at, $zero, %lo(MG_NORMAL_MASK)                ## L:603  |     39 | vec16 vnormmask = load(MG_NORMAL_MASK,0x0).xyzwxyzw;
  ldv $v12, 0, 0, $at                                ## L:603  |     40 | vec16 vnormmask = load(MG_NORMAL_MASK,0x0).xyzwxyzw;
  ldv $v12, 8, 0, $at                                ## L:603  |     41 | vec16 vnormmask = load(MG_NORMAL_MASK,0x0).xyzwxyzw;
  ldv $v07, 0, 24, $t0                               ## L:538  |     42 | m3:sint   = load(address, 0x18).xyzwxyzw;
  ldv $v13, 0, 8, $at                                ## L:604  |     43 | vec16 vnormfactor = load(MG_NORMAL_MASK,0x8).xyzwxyzw;
  ldv $v07, 8, 24, $t0                               ## L:538  |     44 | m3:sint   = load(address, 0x18).xyzwxyzw;
  addu $s6, $s4, $t1                                 ## L:585  |     45 | vtx_in_end = vtx_in0_ptr + vertices_size;
  ldv $v13, 8, 8, $at                                ## L:604  |     46 | vec16 vnormfactor = load(MG_NORMAL_MASK,0x8).xyzwxyzw;
  ori $at, $zero, %lo(MATERIAL_DIFFUSE)              ## L:630  |     47 | vec16 vdiffuse = load(MATERIAL_DIFFUSE).xyzwxyzw;
  ldv $v21, 0, 0, $at                                ## L:630  |     48 | vec16 vdiffuse = load(MATERIAL_DIFFUSE).xyzwxyzw;
  ldv $v02, 0, 32, $t0                               ## L:533  |     49 | m0:ufract = load(address, 0x20).xyzwxyzw;
  ldv $v21, 8, 0, $at                                ## L:630  |     50 | vec16 vdiffuse = load(MATERIAL_DIFFUSE).xyzwxyzw;
  ori $at, $zero, %lo(MATERIAL_AMBIENT)              ## L:631  |     51 | vec16 vambient = load(MATERIAL_AMBIENT).xyzwxyzw;
  ldv $v22, 0, 0, $at                                ## L:631  |     52 | vec16 vambient = load(MATERIAL_AMBIENT).xyzwxyzw;
  ldv $v22, 8, 0, $at                                ## L:631  |     53 | vec16 vambient = load(MATERIAL_AMBIENT).xyzwxyzw;
  ldv $v04, 0, 40, $t0                               ## L:535  |     54 | m1:ufract = load(address, 0x28).xyzwxyzw;
  ldv $v06, 0, 48, $t0                               ## L:537  |     55 | m2:ufract = load(address, 0x30).xyzwxyzw;
  lhu $fp, %lo(MATERIAL_FLAGS + 0)                   ## L:638  |     56 | u16 mat_flags = load(MATERIAL_FLAGS);
  ldv $v04, 8, 40, $t0                               ## L:535  |     57 | m1:ufract = load(address, 0x28).xyzwxyzw;
  ori $at, $zero, %lo(MATERIAL_EMISSIVE)             ## L:632  |     58 | vec16 vemissive = load(MATERIAL_EMISSIVE).xyzwxyzw;
  ldv $v23, 0, 0, $at                                ## L:632  |     59 | vec16 vemissive = load(MATERIAL_EMISSIVE).xyzwxyzw;
  ldv $v03, 0, 8, $t0                                ## L:534  |     60 | m1:sint   = load(address, 0x08).xyzwxyzw;
  ldv $v01, 0, 0, $t0                                ## L:532  |     61 | m0:sint   = load(address, 0x00).xyzwxyzw;
  ldv $v23, 8, 0, $at                                ## L:632  |     62 | vec16 vemissive = load(MATERIAL_EMISSIVE).xyzwxyzw;
  ldv $v03, 8, 8, $t0                                ## L:534  |     63 | m1:sint   = load(address, 0x08).xyzwxyzw;
  ori $t2, $zero, %lo(MG_SCRATCH_MEM)                ## L:613  |     64 | u16 prev_out0 = MG_SCRATCH_MEM;
  addiu $k1, $zero, 64                               ## L:626  |     65 | u16 mat_ptr_ambient  = 0x40;
  ldv $v05, 8, 16, $t0                               ## L:536  |     66 | m2:sint   = load(address, 0x10).xyzwxyzw;
  ldv $v01, 8, 0, $t0                                ## L:532  |     67 | m0:sint   = load(address, 0x00).xyzwxyzw;
  addiu $s7, $s7, %lo(MG_VERTEX_CACHE)               ## L:586  |     68 | vtx_out0_ptr += MG_VERTEX_CACHE;
  ldv $v08, 0, 56, $t0                               ## L:539  |     69 | m3:ufract = load(address, 0x38).xyzwxyzw;
  ldv $v08, 8, 56, $t0                               ## L:539  |     70 | m3:ufract = load(address, 0x38).xyzwxyzw;
  ldv $v06, 8, 48, $t0                               ## L:537  |     71 | m2:ufract = load(address, 0x30).xyzwxyzw;
  andi $s0, $fp, 1                                   ## L:639  |     72 | u16 tmp = mat_flags & 0x1;
  ori $at, $zero, %lo(MG_SCRATCH_MEM)                ## L:634  |     73 | store(vdiffuse, MG_SCRATCH_MEM, 0x30);
  sqv $v21, 0, 48, $at                               ## L:634  |     74 | store(vdiffuse, MG_SCRATCH_MEM, 0x30);
  sqv $v23, 0, 80, $at                               ## L:636  |     75 | store(vemissive, MG_SCRATCH_MEM, 0x50);
  ldv $v02, 8, 32, $t0                               ## L:533  |     76 | m0:ufract = load(address, 0x20).xyzwxyzw;
  addiu $t1, $s7, 40                                 ## L:611  |     77 | u16 vtx_out1_ptr = vtx_out0_ptr + 40;
  addiu $sp, $zero, 80                               ## L:627  |     78 | u16 mat_ptr_emissive = 0x50;
  addu $t0, $s4, $t8                                 ## L:610  |     79 | u16 vtx_in1_ptr = vtx_in0_ptr + vtx_size;
  sqv $v22, 0, 64, $at                               ## L:635  |     80 | store(vambient, MG_SCRATCH_MEM, 0x40);
  addiu $k0, $zero, 48                               ## L:625  |     81 | u16 mat_ptr_diffuse  = 0x30;
  ori $t3, $zero, %lo(MG_SCRATCH_MEM)                ## L:614  |     82 | u16 prev_out1 = MG_SCRATCH_MEM;
  beq $s0, $zero, LABEL_gl_pipeline_0001             ## L:640  |     83 | if (tmp != 0) {
  sll $t9, $t8, 1                                    ## L:583  |    *85 | vtx_size2 = vtx_size * 2;
  addiu $k0, $zero, 96                               ## L:641  |     86 | mat_ptr_diffuse = 0x60;
  LABEL_gl_pipeline_0001:
  andi $s0, $fp, 2                                   ## L:643  |     87 | tmp = mat_flags & 0x2;
  beq $s0, $zero, LABEL_gl_pipeline_0002             ## L:644  |     88 | if (tmp != 0 ) {
  nop                                                ## L:644  |    *90 | if (tmp != 0 ) {
  addiu $k1, $zero, 96                               ## L:645  |     91 | mat_ptr_ambient = 0x60;
  LABEL_gl_pipeline_0002:
  andi $s0, $fp, 4                                   ## L:647  |     92 | tmp = mat_flags & 0x4;
  beq $s0, $zero, LABEL_gl_pipeline_0003             ## L:648  |     93 | if (tmp != 0) {
  nop                                                ## L:648  |    *95 | if (tmp != 0) {
  addiu $sp, $zero, 96                               ## L:649  |     96 | mat_ptr_emissive = 0x60;
  LABEL_gl_pipeline_0003:
  LOAD_POSITION655: ldv $v14, 0, 0, $s4              ## L:655  |     97 | @AttrLoader("POSITION") vpos.xyzw = load(vtx_in0_ptr).xyzw;
  LOAD_NORMAL653: lsv $v15, 0, 0, $s4                ## L:653  |     98 | @AttrLoader("NORMAL") vnorm.x = load(vtx_in0_ptr).x;
  LOAD_NORMAL654: lsv $v15, 8, 0, $t0                ## L:654  |     99 | @AttrLoader("NORMAL") vnorm.X = load(vtx_in1_ptr).x;
  LOAD_COLOR657: llv $v18, 0, 0, $s4                 ## L:657  |    100 | @AttrLoader("COLOR") vrgba_in.xy = load(vtx_in0_ptr).xy;
  LOAD_COLOR658: llv $v18, 4, 0, $t0                 ## L:658  |    101 | @AttrLoader("COLOR") vrgba_in.zw = load(vtx_in1_ptr).xy;
  LOAD_POSITION656: ldv $v14, 8, 0, $t0              ## L:656  |   *103 | @AttrLoader("POSITION") vpos.XYZW = load(vtx_in1_ptr).xyzw;
  VERTEX_LOOP:
  vand $v15, $v12, $v15.h0                           ## L:690  |      ^ | vnorm = vnormmask & vnorm.xxxxXXXX;
  sdv $v19, 8, 0, $t3                                ## L:664  |    104 | @Barrier("st_c1") @Barrier("st_tr1") store(vpos_clip:sint.XYZW, prev_out1, 0); ## Barrier: 0x30
  ori $at, $zero, %lo(RSPQ_SCRATCH_MEM)              ## L:677  |    105 | @Barrier("unpack_col") store(vrgba_in.xyzw, RSPQ_SCRATCH_MEM); ## Barrier: 0x100
  sdv $v19, 0, 0, $t2                                ## L:663  |    106 | @Barrier("st_c0") @Barrier("st_tr0") store(vpos_clip:sint.xyzw, prev_out0, 0); ## Barrier: 0xC
  sdv $v18, 0, 0, $at                                ## L:677  |    107 | @Barrier("unpack_col") store(vrgba_in.xyzw, RSPQ_SCRATCH_MEM); ## Barrier: 0x100
  vmudn $v15, $v15, $v13.v                           ## L:691  |      ^ | vnorm *= vnormfactor;
  luv $v18, 0, 0, $at                                ## L:678  |    108 | @Barrier("unpack_col") vrgba_in = load_vec_u8(RSPQ_SCRATCH_MEM); ## Barrier: 0x100
  vmudn $v29, $v02, $v14.h0                          ## L:694  |      ^ | VTEMP = vmvp0  * vpos.xxxxXXXX;
  suv $v17, 4, 8, $t3                                ## L:672  |    109 | @Barrier("st_tex1") store_vec_u8(vrgba.X, prev_out1, 8); ## Barrier: 0x80
  vmadh $v29, $v01, $v14.h0                          ## L:694  |      ^ | VTEMP = vmvp0  * vpos.xxxxXXXX;
  vmadn $v29, $v04, $v14.h1                          ## L:695  |    110 | VTEMP = vmvp1 +* vpos.yyyyYYYY;
  ori $at, $zero, %lo(MG_SCRATCH_MEM)                ## L:679  |      ^ | store(vrgba_in, MG_SCRATCH_MEM, 0x60);
  sb $t5, 6($t3)                                     ## L:667  |    111 | @Barrier("st_c1") store(c1, prev_out1, 6); ## Barrier: 0x10
  sqv $v18, 0, 96, $at                               ## L:679  |    112 | store(vrgba_in, MG_SCRATCH_MEM, 0x60);
  vmadh $v29, $v03, $v14.h1                          ## L:695  |      ^ | VTEMP = vmvp1 +* vpos.yyyyYYYY;
  vmadn $v29, $v06, $v14.h2                          ## L:696  |    113 | VTEMP = vmvp2 +* vpos.zzzzZZZZ;
  ori $at, $zero, %lo(MG_CLIP_FACTORS)               ## L:719  |      ^ | vec16 vclip_factors = load(MG_CLIP_FACTORS).xyzwxyzw;
  vmadh $v29, $v05, $v14.h2                          ## L:696  |    114 | VTEMP = vmvp2 +* vpos.zzzzZZZZ;
  ldv $v21, 0, 0, $at                                ## L:719  |      ^ | vec16 vclip_factors = load(MG_CLIP_FACTORS).xyzwxyzw;
  slv $v16, 8, 12, $t3                               ## L:675  |    115 | @Barrier("st_tex1") store(vtex.XY, prev_out1, 12); ## Barrier: 0x80
  vmadn $v20, $v08, $v30.e2                          ## L:697  |      ^ | vpos_clip = vmvp3 +* 0x20;
  ldv $v21, 8, 0, $at                                ## L:719  |    116 | vec16 vclip_factors = load(MG_CLIP_FACTORS).xyzwxyzw;
  vmadh $v19, $v07, $v30.e2                          ## L:697  |      ^ | vpos_clip = vmvp3 +* 0x20;
  vmulf $v29, $v09, $v15.h0                          ## L:699  |    117 | VTEMP = vmn0:sfract  * vnorm:sfract.xxxxXXXX;
  suv $v17, 0, 8, $t2                                ## L:671  |      ^ | @Barrier("st_tex0") store_vec_u8(vrgba.x, prev_out0, 8); ## Barrier: 0x40
  vmacf $v29, $v10, $v15.h1                          ## L:700  |    118 | VTEMP = vmn1:sfract +* vnorm:sfract.yyyyYYYY;
  ori $at, $zero, %lo(FOG_PARAMS)                    ## L:734  |      ^ | vec16 vfog_parms = load(FOG_PARAMS).xyzwxyzw;
  slv $v16, 0, 12, $t2                               ## L:674  |    119 | @Barrier("st_tex0") store(vtex.xy, prev_out0, 12); ## Barrier: 0x40
  vmacf $v15, $v11, $v15.h2                          ## L:701  |      ^ | vnorm = vmn2:sfract +* vnorm:sfract.zzzzZZZZ;
  sb $t4, 6($t2)                                     ## L:666  |    120 | @Barrier("st_c0") store(c0, prev_out0, 6); ## Barrier: 0x4
  vmudn $v23, $v20, $v21.v                           ## L:720  |      ^ | vec32 vguard = vpos_clip * vclip_factors;
  vmadh $v22, $v19, $v21.v                           ## L:720  |    121 | vec32 vguard = vpos_clip * vclip_factors;
  sdv $v19, 8, 24, $t1                               ## L:730  |      ^ | @Barrier("st_cp1") store(vpos_clip.XYZW, vtx_out1_ptr, 24); ## Barrier: 0x400
  sb $t7, 7($t3)                                     ## L:669  |    122 | @Barrier("st_tr1") store(tr1, prev_out1, 7); ## Barrier: 0x20
  sb $t6, 7($t2)                                     ## L:668  |    123 | @Barrier("st_tr0") store(tr0, prev_out0, 7); ## Barrier: 0x8
  sdv $v19, 0, 24, $s7                               ## L:729  |    124 | @Barrier("st_cp0") store(vpos_clip.xyzw, vtx_out0_ptr, 24); ## Barrier: 0x200
  sdv $v20, 8, 32, $t1                               ## L:730  |    125 | @Barrier("st_cp1") store(vpos_clip.XYZW, vtx_out1_ptr, 24); ## Barrier: 0x400
  vch $v29, $v22, $v22.h3                            ## L:721  |      ^ | u16 clip_codes = clip(vguard, vguard.wwwwWWWW);
  ldv $v22, 0, 0, $at                                ## L:734  |    126 | vec16 vfog_parms = load(FOG_PARAMS).xyzwxyzw;
  vcl $v29, $v23, $v23.h3                            ## L:721  |      ^ | u16 clip_codes = clip(vguard, vguard.wwwwWWWW);
  cfc2 $fp, $vcc                                     ## L:721  |    127 | u16 clip_codes = clip(vguard, vguard.wwwwWWWW);
  ldv $v22, 8, 0, $at                                ## L:734  |    128 | vec16 vfog_parms = load(FOG_PARAMS).xyzwxyzw;
  ori $at, $zero, %lo(MG_VIEWPORT)                   ## L:743  |    129 | vec16 vviewscale = load(MG_VIEWPORT, 0).xyzwxyzw;
  andi $s1, $fp, 1799                                ## L:498  |    130 | t0 = codes & 0x707;
  vch $v29, $v19, $v19.h3                            ## L:725  |      ^ | u16 tr_codes = clip(vpos_clip, vpos_clip.wwwwWWWW);
  vcl $v29, $v20, $v20.h3                            ## L:725  |    131 | u16 tr_codes = clip(vpos_clip, vpos_clip.wwwwWWWW);
  srl $s2, $s1, 5                                    ## L:499  |      ^ | t1 = t0 >> 5;
  vaddc $v23, $v20, $v22.h1                          ## L:735  |    132 | vec16 vtmp:ufract = vpos_clip:ufract + vfog_parms:ufract.yyyyYYYY;
  srl $s0, $fp, 4                                    ## L:518  |      ^ | u16 codes2 = codes >> 4;
  vadd $v21, $v19, $v22.h0                           ## L:736  |    133 | vfog:sint = vpos_clip:sint + vfog_parms:sint.xxxxXXXX;
  or $t4, $s1, $s2                                   ## L:506  |      ^ | result = t0 | t1;
  andi $s1, $s0, 1799                                ## L:498  |    134 | t0 = codes & 0x707;
  srl $s2, $s1, 5                                    ## L:499  |    135 | t1 = t0 >> 5;
  sdv $v20, 0, 32, $s7                               ## L:729  |    136 | @Barrier("st_cp0") store(vpos_clip.xyzw, vtx_out0_ptr, 24); ## Barrier: 0x200
  vmudn $v29, $v23, $v22.h2                          ## L:738  |      ^ | VTEMP = vtmp:ufract * vfog_parms:sint.zzzzZZZZ;
  ldv $v23, 0, 8, $at                                ## L:744  |    137 | vec16 vviewoff = load(MG_VIEWPORT, 8).xyzwxyzw;
  vmadh $v21, $v21, $v22.h2                          ## L:739  |      ^ | vfog = vfog:sint +* vfog_parms:sint.zzzzZZZZ;
  ldv $v22, 0, 0, $at                                ## L:743  |    138 | vec16 vviewscale = load(MG_VIEWPORT, 0).xyzwxyzw;
  ldv $v22, 8, 0, $at                                ## L:743  |    139 | vec16 vviewscale = load(MG_VIEWPORT, 0).xyzwxyzw;
  or $t5, $s1, $s2                                   ## L:506  |    140 | result = t0 | t1;
  ori $fp, $zero, %lo(MG_MATRIX_MV)                  ## L:773  |    141 | u16 addr = MG_MATRIX_MV;
  cfc2 $s0, $vcc                                     ## L:725  |    142 | u16 tr_codes = clip(vpos_clip, vpos_clip.wwwwWWWW);
  vge $v21, $v00, $v21.h2                            ## L:740  |      ^ | vfog = max(VZERO, vfog.zzzzZZZZ);
  vmudl $v20, $v20, $v22.h3                          ## L:746  |    143 | vpos_clip *= vviewscale:sfract.wwwwWWWW;
  ldv $v03, 0, 8, $fp                                ## L:534  |      ^ | m1:sint   = load(address, 0x08).xyzwxyzw;
  vmadm $v19, $v19, $v22.h3                          ## L:746  |    144 | vpos_clip *= vviewscale:sfract.wwwwWWWW;
  ldv $v05, 0, 16, $fp                               ## L:536  |      ^ | m2:sint   = load(address, 0x10).xyzwxyzw;
  ldv $v06, 0, 48, $fp                               ## L:537  |    145 | m2:ufract = load(address, 0x30).xyzwxyzw;
  vmadn $v20, $v00, $v00                             ## L:746  |      ^ | vpos_clip *= vviewscale:sfract.wwwwWWWW;
  ldv $v01, 0, 0, $fp                                ## L:532  |    146 | m0:sint   = load(address, 0x00).xyzwxyzw;
  ldv $v23, 8, 8, $at                                ## L:744  |    147 | vec16 vviewoff = load(MG_VIEWPORT, 8).xyzwxyzw;
  ldv $v02, 0, 32, $fp                               ## L:533  |    148 | m0:ufract = load(address, 0x20).xyzwxyzw;
  ori $at, $zero, %lo(LIGHTING_AMBIENT)              ## L:782  |    149 | vrgba = load(LIGHTING_AMBIENT).xyzwxyzw;
  vrcph $v24.e3, $v19.e3                             ## L:753  |      ^ | vinvw.w = invert_half(vpos_clip).w;
  vrcpl $v25.e3, $v20.e3                             ## L:753  |    150 | vinvw.w = invert_half(vpos_clip).w;
  ldv $v06, 8, 48, $fp                               ## L:537  |      ^ | m2:ufract = load(address, 0x30).xyzwxyzw;
  vrcph $v24.e3, $v19.e7                             ## L:754  |    151 | vinvw.W = invert_half(vpos_clip).W;
  ssv $v19, 6, 16, $s7                               ## L:749  |      ^ | @Barrier("st_w0") store(vpos_clip.w, vtx_out0_ptr, 16); ## Barrier: 0x800
  vrcpl $v25.e7, $v20.e7                             ## L:754  |    152 | vinvw.W = invert_half(vpos_clip).W;
  ldv $v02, 8, 32, $fp                               ## L:533  |      ^ | m0:ufract = load(address, 0x20).xyzwxyzw;
  vrcph $v24.e7, $v00.e7                             ## L:754  |    153 | vinvw.W = invert_half(vpos_clip).W;
  ldv $v17, 0, 0, $at                                ## L:782  |      ^ | vrgba = load(LIGHTING_AMBIENT).xyzwxyzw;
  ldv $v03, 8, 8, $fp                                ## L:534  |    154 | m1:sint   = load(address, 0x08).xyzwxyzw;
  ldv $v01, 8, 0, $fp                                ## L:532  |    155 | m0:sint   = load(address, 0x00).xyzwxyzw;
  andi $s2, $s0, 1799                                ## L:498  |    156 | t0 = codes & 0x707;
  vmudl $v29, $v20, $v25.h3                          ## L:759  |      ^ | vpos_clip *= vinvw.wwwwWWWW;
  vmadm $v29, $v19, $v25.h3                          ## L:759  |    157 | vpos_clip *= vinvw.wwwwWWWW;
  ldv $v07, 0, 24, $fp                               ## L:538  |      ^ | m3:sint   = load(address, 0x18).xyzwxyzw;
  ssv $v19, 14, 16, $t1                              ## L:750  |    158 | @Barrier("st_w1") store(vpos_clip.W, vtx_out1_ptr, 16); ## Barrier: 0x1000
  srl $s1, $s0, 4                                    ## L:525  |    159 | u16 codes2 = codes >> 4;
  ssv $v20, 14, 18, $t1                              ## L:750  |    160 | @Barrier("st_w1") store(vpos_clip.W, vtx_out1_ptr, 16); ## Barrier: 0x1000
  ssv $v20, 6, 18, $s7                               ## L:749  |    161 | @Barrier("st_w0") store(vpos_clip.w, vtx_out0_ptr, 16); ## Barrier: 0x800
  vmadn $v20, $v20, $v24.h3                          ## L:759  |      ^ | vpos_clip *= vinvw.wwwwWWWW;
  ldv $v07, 8, 24, $fp                               ## L:538  |    162 | m3:sint   = load(address, 0x18).xyzwxyzw;
  vmadh $v19, $v19, $v24.h3                          ## L:759  |      ^ | vpos_clip *= vinvw.wwwwWWWW;
  vmudh $v29, $v23, $v30.e7                          ## L:763  |    163 | VTEMP = vviewoff:sint * 1;
  ssv $v24, 14, 20, $t1                              ## L:757  |      ^ | @Barrier("st_iw1") store(vinvw.W, vtx_out1_ptr, 20); ## Barrier: 0x4000
  ldv $v04, 0, 40, $fp                               ## L:535  |    164 | m1:ufract = load(address, 0x28).xyzwxyzw;
  ldv $v08, 0, 56, $fp                               ## L:539  |    165 | m3:ufract = load(address, 0x38).xyzwxyzw;
  srl $s3, $s2, 5                                    ## L:499  |    166 | t1 = t0 >> 5;
  vmadn $v20, $v20, $v22.v                           ## L:764  |      ^ | vpos_clip = vpos_clip +* vviewscale;
  ldv $v05, 8, 16, $fp                               ## L:536  |    167 | m2:sint   = load(address, 0x10).xyzwxyzw;
  ssv $v24, 6, 20, $s7                               ## L:756  |    168 | @Barrier("st_iw0") store(vinvw.w, vtx_out0_ptr, 20); ## Barrier: 0x2000
  ldv $v08, 8, 56, $fp                               ## L:539  |    169 | m3:ufract = load(address, 0x38).xyzwxyzw;
  vmadh $v19, $v19, $v22.v                           ## L:764  |      ^ | vpos_clip = vpos_clip +* vviewscale;
  ldv $v04, 8, 40, $fp                               ## L:535  |    170 | m1:ufract = load(address, 0x28).xyzwxyzw;
  ldv $v17, 8, 0, $at                                ## L:782  |    171 | vrgba = load(LIGHTING_AMBIENT).xyzwxyzw;
  nor $t6, $s2, $s3                                  ## L:513  |    172 | result = t0 ~| t1;
  vmudn $v29, $v02, $v14.h0                          ## L:776  |      ^ | VTEMP = vmvp0  * vpos.xxxxXXXX;
  andi $s2, $s1, 1799                                ## L:498  |    173 | t0 = codes & 0x707;
  vmadh $v29, $v01, $v14.h0                          ## L:776  |      ^ | VTEMP = vmvp0  * vpos.xxxxXXXX;
  addiu $at, $k0, MG_SCRATCH_MEM                     ## L:784  |    174 | vec16 vdiffuse = load(mat_ptr_diffuse, MG_SCRATCH_MEM);
  srl $s3, $s2, 5                                    ## L:499  |    175 | t1 = t0 >> 5;
  lqv $v22, 0, 0, $at                                ## L:784  |    176 | vec16 vdiffuse = load(mat_ptr_diffuse, MG_SCRATCH_MEM);
  vmadn $v29, $v04, $v14.h1                          ## L:777  |      ^ | VTEMP = vmvp1 +* vpos.yyyyYYYY;
  addiu $at, $k1, MG_SCRATCH_MEM                     ## L:785  |    177 | vec16 vambient = load(mat_ptr_ambient, MG_SCRATCH_MEM);
  vmadh $v29, $v03, $v14.h1                          ## L:777  |      ^ | VTEMP = vmvp1 +* vpos.yyyyYYYY;
  lqv $v23, 0, 0, $at                                ## L:785  |    178 | vec16 vambient = load(mat_ptr_ambient, MG_SCRATCH_MEM);
  vmadn $v29, $v06, $v14.h2                          ## L:778  |      ^ | VTEMP = vmvp2 +* vpos.zzzzZZZZ;
  addiu $at, $sp, MG_SCRATCH_MEM                     ## L:786  |    179 | vec16 vemissive = load(mat_ptr_emissive, MG_SCRATCH_MEM);
  vmadh $v29, $v05, $v14.h2                          ## L:778  |      ^ | VTEMP = vmvp2 +* vpos.zzzzZZZZ;
  lqv $v24, 0, 0, $at                                ## L:786  |    180 | vec16 vemissive = load(mat_ptr_emissive, MG_SCRATCH_MEM);
  vmadn $v29, $v08, $v30.e2                          ## L:779  |      ^ | vpos = vmvp3 +* 0x20;
  lbu $fp, %lo(LIGHTING_COUNT + 0)                   ## L:793  |    181 | u8 light_count = load(LIGHTING_COUNT);
  vmadh $v14, $v07, $v30.e2                          ## L:779  |      ^ | vpos = vmvp3 +* 0x20;
  ori $s0, $zero, %lo(LIGHTING_LIGHTS)               ## L:795  |    182 | u16 light_ptr = LIGHTING_LIGHTS;
  nor $t7, $s2, $s3                                  ## L:513  |    183 | result = t0 ~| t1;
  ssv $v25, 14, 22, $t1                              ## L:757  |    184 | @Barrier("st_iw1") store(vinvw.W, vtx_out1_ptr, 20); ## Barrier: 0x4000
  vmudh $v29, $v24, $v30.e7                          ## L:788  |      ^ | VTEMP = vemissive:sint * 1;
  ssv $v25, 6, 22, $s7                               ## L:756  |    185 | @Barrier("st_iw0") store(vinvw.w, vtx_out0_ptr, 20); ## Barrier: 0x2000
  beq $fp, $zero, LIGHT_END                          ## L:796  |    186 | if (light_count == 0) goto LIGHT_END;
  vmacf $v17, $v17, $v23.v                           ## L:789  |   *188 | vrgba:sfract = vrgba:sfract +* vambient:sfract;
  LIGHT_LOOP:
  addiu $s1, $s0, 14                                 ## L:799  |    189 | u16 amb_ptr = light_ptr + 14;
  ldv $v25, 0, 8, $s0                                ## L:801  |    190 | vec16 vlcol = load(light_ptr, 8).xyzwxyzw;
  lh $s2, 6($s0)                                     ## L:806  |    191 | s16 light_w = load(light_ptr, 6);
  ldv $v24, 0, 0, $s1                                ## L:800  |    192 | vec16 vlambient = load(amb_ptr, 0).xyzwxyzw;
  ldv $v25, 8, 8, $s0                                ## L:801  |    193 | vec16 vlcol = load(light_ptr, 8).xyzwxyzw;
  ldv $v24, 8, 0, $s1                                ## L:800  |    194 | vec16 vlambient = load(amb_ptr, 0).xyzwxyzw;
  ldv $v26, 0, 0, $s0                                ## L:802  |    195 | vec16 vlpos = load(light_ptr, 0).xyzwxyzw;
  ldv $v26, 8, 0, $s0                                ## L:802  |    196 | vec16 vlpos = load(light_ptr, 0).xyzwxyzw;
  beq $s2, $zero, LABEL_gl_pipeline_0005             ## L:807  |    197 | if (light_w != 0)
  vmulf $v25, $v25, $v22.v                           ## L:804  |   *199 | vlcol:sfract *= vdiffuse;
  addiu $s3, $s0, 20                                 ## L:815  |    200 | u16 att_ptr = light_ptr + 20;
  vsubc $v26, $v26, $v14.v                           ## L:821  |      ^ | vlpos -= vpos;
  vmudh $v04, $v26, $v26.v                           ## L:822  | ***204 | vec32 vsqdist = vlpos * vlpos;
  ldv $v01, 0, 0, $s3                                ## L:817  |      ^ | vatten:sint = load(att_ptr, 0).xyzwxyzw;
  ldv $v01, 8, 0, $s3                                ## L:817  |    205 | vatten:sint = load(att_ptr, 0).xyzwxyzw;
  vsar $v04, COP2_ACC_MD                             ## L:822  |      ^ | vec32 vsqdist = vlpos * vlpos;
  addiu $s3, $s3, 6                                  ## L:818  |    206 | att_ptr += 6;
  vsar $v03, COP2_ACC_HI                             ## L:822  |      ^ | vec32 vsqdist = vlpos * vlpos;
  ldv $v02, 0, 0, $s3                                ## L:819  |  **209 | vatten:ufract = load(att_ptr, 0).xyzwxyzw;
  vaddc $v06, $v04, $v04.h1                          ## L:823  |      ^ | vec32 vtmp = vsqdist + vsqdist.yyyyYYYY;
  ldv $v02, 8, 0, $s3                                ## L:819  |    210 | vatten:ufract = load(att_ptr, 0).xyzwxyzw;
  vadd $v05, $v03, $v03.h1                           ## L:823  |      ^ | vec32 vtmp = vsqdist + vsqdist.yyyyYYYY;
  vaddc $v04, $v06, $v04.h2                          ## L:824  |  **213 | vsqdist = vtmp + vsqdist.zzzzZZZZ;
  vadd $v03, $v05, $v03.h2                           ## L:824  |    214 | vsqdist = vtmp + vsqdist.zzzzZZZZ;
  vrsqh $v05.e0, $v03.e0                             ## L:826  | ***218 | vtmp.x = invert_half_sqrt(vsqdist).x;
  vrsql $v06.e0, $v04.e0                             ## L:826  |    219 | vtmp.x = invert_half_sqrt(vsqdist).x;
  vrsqh $v05.e0, $v03.e4                             ## L:827  |    220 | vtmp.X = invert_half_sqrt(vsqdist).X;
  vrsql $v06.e4, $v04.e4                             ## L:827  |    221 | vtmp.X = invert_half_sqrt(vsqdist).X;
  vrsqh $v05.e4, $v00.e0                             ## L:827  |    222 | vtmp.X = invert_half_sqrt(vsqdist).X;
  vmudl $v29, $v06, $v04.v                           ## L:829  |  **225 | vec32 vdist = vtmp * vsqdist;
  vmadm $v29, $v05, $v04.v                           ## L:829  |    226 | vec32 vdist = vtmp * vsqdist;
  vmadn $v08, $v06, $v03.v                           ## L:829  |    227 | vec32 vdist = vtmp * vsqdist;
  vmadh $v07, $v05, $v03.v                           ## L:829  |    228 | vec32 vdist = vtmp * vsqdist;
  vmudm $v29, $v26, $v06.h0                          ## L:831  |    229 | vlpos *= vtmp.xxxxXXXX;
  vmadh $v26, $v26, $v05.h0                          ## L:831  |    230 | vlpos *= vtmp.xxxxXXXX;
  vmudn $v29, $v02, $v30.e7                          ## L:833  |    231 | VTEMP = vatten * 1;
  vmadh $v29, $v01, $v30.e7                          ## L:833  |    232 | VTEMP = vatten * 1;
  vmadl $v29, $v08, $v02.h1                          ## L:834  |    233 | VTEMP = vdist +* vatten.yyyyYYYY;
  vmadm $v29, $v07, $v02.h1                          ## L:834  |    234 | VTEMP = vdist +* vatten.yyyyYYYY;
  vmadn $v29, $v08, $v01.h1                          ## L:834  |    235 | VTEMP = vdist +* vatten.yyyyYYYY;
  vmadh $v29, $v07, $v01.h1                          ## L:834  |    236 | VTEMP = vdist +* vatten.yyyyYYYY;
  vmadl $v29, $v04, $v02.h2                          ## L:835  |    237 | vatten = vsqdist +* vatten.zzzzZZZZ;
  vmadm $v29, $v03, $v02.h2                          ## L:835  |    238 | vatten = vsqdist +* vatten.zzzzZZZZ;
  vmadn $v02, $v04, $v01.h2                          ## L:835  |    239 | vatten = vsqdist +* vatten.zzzzZZZZ;
  vmadh $v01, $v03, $v01.h2                          ## L:835  |    240 | vatten = vsqdist +* vatten.zzzzZZZZ;
  vrcph $v01.e0, $v01.e0                             ## L:837  | ***244 | vatten.x = invert_half(vatten).x;
  vrcpl $v02.e0, $v02.e0                             ## L:837  |    245 | vatten.x = invert_half(vatten).x;
  vrcph $v01.e0, $v01.e4                             ## L:838  |  **248 | vatten.X = invert_half(vatten).X;
  vrcpl $v02.e4, $v02.e4                             ## L:838  |    249 | vatten.X = invert_half(vatten).X;
  vrcph $v01.e4, $v00.e4                             ## L:838  |    250 | vatten.X = invert_half(vatten).X;
  vmudm $v29, $v25, $v02.h0                          ## L:840  |  **253 | vlcol *= vatten.xxxxXXXX;
  vmadh $v25, $v25, $v01.h0                          ## L:840  |    254 | vlcol *= vatten.xxxxXXXX;
  vmudm $v29, $v23, $v02.h0                          ## L:841  |    255 | vambient *= vatten.xxxxXXXX;
  vmadh $v23, $v23, $v01.h0                          ## L:841  |    256 | vambient *= vatten.xxxxXXXX;
  LABEL_gl_pipeline_0005:
  addiu $s0, $s0, 32                                 ## L:868  |      ^ | light_ptr += 32;
  vmulf $v26, $v26, $v15.v                           ## L:856  |    257 | vlpos *= vnorm:sfract;
  vmulf $v29, $v25, $v26.h0                          ## L:857  | ***261 | VTEMP = vlcol:sfract * vlpos:sfract.xxxxXXXX;
  vmacf $v29, $v25, $v26.h1                          ## L:858  |    262 | VTEMP = vlcol:sfract +* vlpos:sfract.yyyyYYYY;
  vmacf $v25, $v25, $v26.h2                          ## L:859  |    263 | vlcol = vlcol:sfract +* vlpos:sfract.zzzzZZZZ;
  vmulf $v24, $v24, $v23.v                           ## L:862  |    264 | vlambient = vlambient:sfract * vambient:sfract;
  vge $v25, $v25, $v00                               ## L:860  |  **267 | vlcol = max(vlcol, VZERO);
  addiu $fp, $fp, 65535                              ## L:869  |      ^ | light_count -= 1;
  vmudh $v29, $v17, $v30.e7                          ## L:864  |    268 | VTEMP = vrgba:sint * 1;
  vmadh $v29, $v24, $v30.e7                          ## L:865  |    269 | VTEMP = vlambient:sint +* 1;
  bne $fp, $zero, LIGHT_LOOP                         ## L:870  |      ^ | if (light_count != 0) goto LIGHT_LOOP;
  vmadh $v17, $v25, $v30.e7                          ## L:866  |  **272 | vrgba = vlcol:sint +* 1;
  LIGHT_END:
  addu $s4, $s4, $t9                                 ## L:978  |    273 | vtx_in0_ptr += vtx_size2;
  vmov $v17.e3, $v22.e3                              ## L:874  |      ^ | vrgba.w = vdiffuse.w;
  vmov $v17.e7, $v22.e7                              ## L:875  |    274 | vrgba.W = vdiffuse.W;
  lbu $s1, %lo(FOG_MASK + 0)                         ## L:881  |      ^ | u8 fog_mask = load(FOG_MASK);
  ctc2 $s1, $vcc                                     ## L:882  |  **277 | set_vcc(fog_mask);
  ori $s1, $zero, %lo(MG_MATRIX_MVP)                 ## L:890  |    278 | u16 addr = MG_MATRIX_MVP;
  vmrg $v17, $v17, $v21.h2                           ## L:883  |      ^ | vrgba = select(vrgba, vfog.zzzzZZZZ);
  vmudh $v22, $v14, $v14.v                           ## L:894  |    279 | vec32 vsqdist = vpos * vpos;
  ori $at, $zero, %lo(TEXTURE_SIZE)                  ## L:968  |      ^ | vtex_size.xy = load(TEXTURE_SIZE).xy;
  vsar $v22, COP2_ACC_MD                             ## L:894  |    280 | vec32 vsqdist = vpos * vpos;
  vsar $v21, COP2_ACC_HI                             ## L:894  |    281 | vec32 vsqdist = vpos * vpos;
  ldv $v03, 8, 8, $s1                                ## L:534  |      ^ | m1:sint   = load(address, 0x08).xyzwxyzw;
  addu $t0, $t0, $t9                                 ## L:979  |    282 | vtx_in1_ptr += vtx_size2;
  ldv $v07, 8, 24, $s1                               ## L:538  |    283 | m3:sint   = load(address, 0x18).xyzwxyzw;
  LOAD_COLOR988: llv $v18, 4, 0, $t0                 ## L:988  |    284 | @AttrLoader("COLOR") vrgba_in.zw = load(vtx_in1_ptr).xy;
  vaddc $v24, $v22, $v22.h1                          ## L:895  |      ^ | vec32 vtmp = vsqdist + vsqdist.yyyyYYYY;
  vadd $v23, $v21, $v21.h1                           ## L:895  |    285 | vec32 vtmp = vsqdist + vsqdist.yyyyYYYY;
  ldv $v04, 8, 40, $s1                               ## L:535  |      ^ | m1:ufract = load(address, 0x28).xyzwxyzw;
  or $t3, $zero, $t1                                 ## L:977  |    286 | prev_out1 = vtx_out1_ptr;
  ldv $v05, 0, 16, $s1                               ## L:536  |   *288 | m2:sint   = load(address, 0x10).xyzwxyzw;
  vaddc $v22, $v24, $v22.h2                          ## L:896  |      ^ | vsqdist = vtmp + vsqdist.zzzzZZZZ;
  ldv $v06, 0, 48, $s1                               ## L:537  |    289 | m2:ufract = load(address, 0x30).xyzwxyzw;
  vadd $v21, $v23, $v21.h2                           ## L:896  |      ^ | vsqdist = vtmp + vsqdist.zzzzZZZZ;
  vrsqh $v23.e0, $v21.e0                             ## L:898  | ***293 | vtmp.x = invert_half_sqrt(vsqdist).x;
  or $t2, $zero, $s7                                 ## L:976  |      ^ | prev_out0 = vtx_out0_ptr;
  vrsql $v24.e0, $v22.e0                             ## L:898  |    294 | vtmp.x = invert_half_sqrt(vsqdist).x;
  ldv $v06, 8, 48, $s1                               ## L:537  |      ^ | m2:ufract = load(address, 0x30).xyzwxyzw;
  ldv $v03, 0, 8, $s1                                ## L:534  |    295 | m1:sint   = load(address, 0x08).xyzwxyzw;
  vrsqh $v23.e0, $v21.e4                             ## L:899  |      ^ | vtmp.X = invert_half_sqrt(vsqdist).X;
  vrsql $v24.e4, $v22.e4                             ## L:899  |    296 | vtmp.X = invert_half_sqrt(vsqdist).X;
  LOAD_COLOR987: llv $v18, 0, 0, $s4                 ## L:987  |      ^ | @AttrLoader("COLOR") vrgba_in.xy = load(vtx_in0_ptr).xy;
  vrsqh $v23.e4, $v00.e0                             ## L:899  |    297 | vtmp.X = invert_half_sqrt(vsqdist).X;
  ldv $v07, 0, 24, $s1                               ## L:538  |      ^ | m3:sint   = load(address, 0x18).xyzwxyzw;
  vmudm $v29, $v14, $v24.h0                          ## L:901  |  **300 | vpos *= vtmp.xxxxXXXX;
  addiu $t1, $t1, 80                                 ## L:981  |      ^ | vtx_out1_ptr += 80;
  vmadh $v14, $v14, $v23.h0                          ## L:901  |    301 | vpos *= vtmp.xxxxXXXX;
  ldv $v08, 0, 56, $s1                               ## L:539  |      ^ | m3:ufract = load(address, 0x38).xyzwxyzw;
  vmulf $v23, $v14, $v15.v                           ## L:904  | ***305 | vec16 vdot = vpos:sfract * vnorm:sfract;
  ldv $v02, 8, 32, $s1                               ## L:533  |      ^ | m0:ufract = load(address, 0x20).xyzwxyzw;
  ldv $v08, 8, 56, $s1                               ## L:539  | ***309 | m3:ufract = load(address, 0x38).xyzwxyzw;
  vadd $v24, $v23, $v23.h1                           ## L:905  |      ^ | vec16 vtmp:sint = vdot + vdot.yyyyYYYY;
  vadd $v23, $v24, $v23.h2                           ## L:906  | ***313 | vdot:sint = vtmp + vdot.zzzzZZZZ;
  vor $v24, $v00, $v00                               ## L:911  |    314 | vec16 vzunit = VZERO;
  vlt $v23, $v23, $v00                               ## L:908  |  **317 | vdot = min(vdot, VZERO);
  vsubc $v23, $v00, $v23.v                           ## L:909  | ***321 | vdot = VZERO - vdot;
  vmov $v24.e2, $v12.e3                              ## L:912  |    322 | vzunit.z = vnormmask.w;
  vmov $v24.e6, $v12.e3                              ## L:913  |    323 | vzunit.Z = vnormmask.w;
  vmulf $v29, $v15, $v23.h0                          ## L:915  |   *325 | VTEMP = vnorm:sfract  * vdot.xxxxXXXX;
  vmacf $v29, $v15, $v23.h0                          ## L:916  |    326 | VTEMP = vnorm:sfract +* vdot.xxxxXXXX;
  vmadh $v29, $v14, $v30.e7                          ## L:917  |    327 | VTEMP = vpos:sint +* 1;
  LOAD_POSITION985: ldv $v14, 0, 0, $s4              ## L:985  |      ^ | @AttrLoader("POSITION") vpos.xyzw = load(vtx_in0_ptr).xyzw;
  LOAD_POSITION986: ldv $v14, 8, 0, $t0              ## L:986  |    328 | @AttrLoader("POSITION") vpos.XYZW = load(vtx_in1_ptr).xyzw;
  vmadh $v29, $v24, $v30.e7                          ## L:918  |      ^ | VTEMP = vzunit:sint +* 1;
  vsar $v24, COP2_ACC_MD                             ## L:921  |    329 | vec32 vrefl = get_acc();
  vsar $v23, COP2_ACC_HI                             ## L:921  |    330 | vec32 vrefl = get_acc();
  vmudl $v29, $v24, $v24.v                           ## L:923  |  **333 | vsqdist = vrefl * vrefl;
  vmadm $v29, $v23, $v24.v                           ## L:923  |    334 | vsqdist = vrefl * vrefl;
  vmadn $v22, $v24, $v23.v                           ## L:923  |    335 | vsqdist = vrefl * vrefl;
  vmadh $v21, $v23, $v23.v                           ## L:923  |    336 | vsqdist = vrefl * vrefl;
  vaddc $v26, $v22, $v22.h1                          ## L:924  |  **339 | vec32 vtmp = vsqdist + vsqdist.yyyyYYYY;
  vadd $v25, $v21, $v21.h1                           ## L:924  |    340 | vec32 vtmp = vsqdist + vsqdist.yyyyYYYY;
  vxor $v16, $v00, $v30.e0                           ## L:930  |    341 | vtex = 0x80;
  ldv $v04, 0, 40, $s1                               ## L:535  |      ^ | m1:ufract = load(address, 0x28).xyzwxyzw;
  ldv $v05, 8, 16, $s1                               ## L:536  |   *343 | m2:sint   = load(address, 0x10).xyzwxyzw;
  vaddc $v22, $v26, $v22.h2                          ## L:925  |      ^ | vsqdist = vtmp + vsqdist.zzzzZZZZ;
  vadd $v21, $v25, $v21.h2                           ## L:925  |    344 | vsqdist = vtmp + vsqdist.zzzzZZZZ;
  LOAD_NORMAL983: lsv $v15, 0, 0, $s4                ## L:983  |      ^ | @AttrLoader("NORMAL") vnorm.x = load(vtx_in0_ptr).x;
  LOAD_NORMAL984: lsv $v15, 8, 0, $t0                ## L:984  | ***348 | @AttrLoader("NORMAL") vnorm.X = load(vtx_in1_ptr).x;
  vrsqh $v25.e0, $v21.e0                             ## L:927  |      ^ | vtmp.x = invert_half_sqrt(vsqdist).x;
  vrsql $v26.e0, $v22.e0                             ## L:927  |    349 | vtmp.x = invert_half_sqrt(vsqdist).x;
  vrsqh $v25.e0, $v21.e4                             ## L:928  |    350 | vtmp.X = invert_half_sqrt(vsqdist).X;
  vrsql $v26.e4, $v22.e4                             ## L:928  |    351 | vtmp.X = invert_half_sqrt(vsqdist).X;
  vrsqh $v25.e4, $v00.e0                             ## L:928  |    352 | vtmp.X = invert_half_sqrt(vsqdist).X;
  ldv $v02, 0, 32, $s1                               ## L:533  |      ^ | m0:ufract = load(address, 0x20).xyzwxyzw;
  vmudh $v29, $v16, $v30.e7                          ## L:931  |    353 | VTEMP = vtex:sint * 1;
  ldv $v01, 0, 0, $s1                                ## L:532  |      ^ | m0:sint   = load(address, 0x00).xyzwxyzw;
  vmadl $v29, $v24, $v26.h0                          ## L:932  |   *355 | vtex:sint = vrefl +* vtmp.xxxxXXXX;
  ldv $v01, 8, 0, $s1                                ## L:532  |      ^ | m0:sint   = load(address, 0x00).xyzwxyzw;
  vmadm $v29, $v23, $v26.h0                          ## L:932  |    356 | vtex:sint = vrefl +* vtmp.xxxxXXXX;
  vmadn $v29, $v24, $v25.h0                          ## L:932  |    357 | vtex:sint = vrefl +* vtmp.xxxxXXXX;
  vmadh $v16, $v23, $v25.h0                          ## L:932  |    358 | vtex:sint = vrefl +* vtmp.xxxxXXXX;
  llv $v23, 0, 0, $at                                ## L:968  |      ^ | vtex_size.xy = load(TEXTURE_SIZE).xy;
  llv $v23, 8, 0, $at                                ## L:969  |    359 | vtex_size.XY = load(TEXTURE_SIZE).xy;
  ori $at, $zero, %lo(TEXTURE_OFFSET)                ## L:970  |    360 | vtex_offset.xy = load(TEXTURE_OFFSET).xy;
  llv $v24, 0, 0, $at                                ## L:970  |    361 | vtex_offset.xy = load(TEXTURE_OFFSET).xy;
  llv $v24, 8, 0, $at                                ## L:971  |    362 | vtex_offset.XY = load(TEXTURE_OFFSET).xy;
  vor $v22, $v00, $v00                               ## L:964  |      ^ | vtex_transformed = vtex;
  vor $v21, $v00, $v16                               ## L:964  |    363 | vtex_transformed = vtex;
  sltu $at, $s4, $s6                                 ## L:990  |      ^ | if (vtx_in0_ptr < vtx_in_end) goto VERTEX_LOOP;
  vmudh $v29, $v24, $v30.e7                          ## L:973  |  **366 | VTEMP = vtex_offset:sint * 1;
  addiu $s7, $s7, 80                                 ## L:980  |      ^ | vtx_out0_ptr += 80;
  vmadn $v29, $v22, $v23.v                           ## L:974  |    367 | vtex = vtex_transformed +* vtex_size;
  bne $at, $zero, VERTEX_LOOP                        ## L:990  |      ^ | if (vtx_in0_ptr < vtx_in_end) goto VERTEX_LOOP;
  vmadh $v16, $v21, $v23.v                           ## L:974  |   *369 | vtex = vtex_transformed +* vtex_size;
  sdv $v19, 0, 0, $t2                                ## L:992  |    370 | @Barrier("st_c0") @Barrier("st_tr0") store(vpos_clip:sint.xyzw, prev_out0, 0); ## Barrier: 0xC
  suv $v17, 4, 8, $t3                                ## L:1001 |    371 | @Barrier("st_tex1") store_vec_u8(vrgba.X, prev_out1, 8); ## Barrier: 0x80
  suv $v17, 0, 8, $t2                                ## L:1000 |    372 | @Barrier("st_tex0") store_vec_u8(vrgba.x, prev_out0, 8); ## Barrier: 0x40
  slv $v16, 8, 12, $t3                               ## L:1004 |    373 | @Barrier("st_tex1") store(vtex.XY, prev_out1, 12); ## Barrier: 0x80
  sb $t6, 7($t2)                                     ## L:997  |    374 | @Barrier("st_tr0") store(tr0, prev_out0, 7); ## Barrier: 0x8
  sdv $v19, 8, 0, $t3                                ## L:993  |    375 | @Barrier("st_c1") @Barrier("st_tr1") store(vpos_clip:sint.XYZW, prev_out1, 0); ## Barrier: 0x30
  sb $t5, 6($t3)                                     ## L:996  |    376 | @Barrier("st_c1") store(c1, prev_out1, 6); ## Barrier: 0x10
  sb $t7, 7($t3)                                     ## L:998  |    377 | @Barrier("st_tr1") store(tr1, prev_out1, 7); ## Barrier: 0x20
  slv $v16, 0, 12, $t2                               ## L:1003 |    378 | @Barrier("st_tex0") store(vtex.xy, prev_out0, 12); ## Barrier: 0x40
  j RSPQ_Loop                                        ## L:1005 |    379 | }
  sb $t4, 6($t2)                                     ## L:995  |   *381 | @Barrier("st_c0") store(c0, prev_out0, 6); ## Barrier: 0x4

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