## Auto-generated file, transpiled with RSPL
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
#define SCRATCH_TEXSCALE 0x80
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
    .align 1
    TEXTURING_SCALE: .ds.b 4
    .align 1
    TEXTURING_OFFSET: .ds.b 4
  MgEndUniform

  MgBeginUniform LIGHTING, 1
    LIGHTING_LIGHTS: .ds.b 128
    .align 1
    LIGHTING_AMBIENT: .ds.b 6
    LIGHTING_HAS_POINTS: .ds.b 1
    LIGHTING_COUNT: .ds.b 1
  MgEndUniform

  MgBeginUniform FOG, 2
    .align 1
    FOG_PARAMS: .ds.b 6
    FOG_MASK: .ds.b 1
  MgEndUniform

MgEndShaderUniforms

MgBeginVertexInput
  MgBeginVertexAttribute 0, 0
    MgVertexAttributeLoaders LOAD_POSITION383, LOAD_POSITION384, LOAD_POSITION649, LOAD_POSITION648
  MgEndVertexAttribute

  MgBeginVertexAttribute 1, 1
    MgVertexAttributeLoaders LOAD_NORMAL381, LOAD_NORMAL382, LOAD_NORMAL646, LOAD_NORMAL647
  MgEndVertexAttribute

  MgBeginVertexAttribute 2, 1
    MgVertexAttributeLoaders LOAD_COLOR385, LOAD_COLOR386, LOAD_COLOR651, LOAD_COLOR650
    MgBeginVertexAttributePatch PATCH_COLOR575
      vnop
    MgEndVertexAttributePatch
  MgEndVertexAttribute

  MgBeginVertexAttribute 3, 1
    MgVertexAttributeLoaders LOAD_TEXCOORD413, LOAD_TEXCOORD416
  MgEndVertexAttribute

MgEndVertexInput

MgBeginShader
  ori $at, $zero, %lo(MG_VERTEX_SIZE)                ## L:287  |      ^ | vec16 vvtx_size = load(MG_VERTEX_SIZE).xyzw;
  ldv $v01, 0, 0, $at                                ## L:287  |      2 | vec16 vvtx_size = load(MG_VERTEX_SIZE).xyzw;
  addiu $t0, $gp, %lo(RSPQ_DMEM_BUFFER)  -6          ## L:286  |      3 | u32 inputs_ptr = get_cmd_address(0x2);
  ldv $v02, 0, 0, $t0                                ## L:288  |      4 | vec16 vinputs = load(inputs_ptr).xyzw;
  vmudh $v04, $v02, $v01.v                           ## L:290  |   ***8 | vec32 vproducts = vinputs * vvtx_size;
  ori $s4, $zero, %lo(MG_VERTEX_CACHE_END)           ## L:312  |      ^ | vtx_in0_ptr = MG_VERTEX_CACHE_END;
  lw $s0, %lo(MG_VERTEX_BUFFER + 0)                  ## L:304  |      9 | u32<$s0> vtx_buffer = load(MG_VERTEX_BUFFER);
  vsar $v03, COP2_ACC_HI                             ## L:290  |      ^ | vec32 vproducts = vinputs * vvtx_size;
  vsar $v04, COP2_ACC_MD                             ## L:290  |     10 | vec32 vproducts = vinputs * vvtx_size;
  ori $at, $zero, %lo(RSPQ_SCRATCH_MEM)              ## L:291  |      ^ | @Barrier("inputs0") store(vproducts:ufract.xyzw, RSPQ_SCRATCH_MEM); ## Barrier: 0x1
  ssv $v03, 0, 8, $at                                ## L:292  |   **13 | @Barrier("inputs1") store(vproducts.x, RSPQ_SCRATCH_MEM, 0x8); ## Barrier: 0x2
  sdv $v04, 0, 0, $at                                ## L:291  |     14 | @Barrier("inputs0") store(vproducts:ufract.xyzw, RSPQ_SCRATCH_MEM); ## Barrier: 0x1
  ssv $v04, 0, 10, $at                               ## L:292  |     15 | @Barrier("inputs1") store(vproducts.x, RSPQ_SCRATCH_MEM, 0x8); ## Barrier: 0x2
  lw $t2, %lo(RSPQ_SCRATCH_MEM + 8)                  ## L:302  |     16 | @Barrier("inputs1") buffer_offset = load(RSPQ_SCRATCH_MEM, 0x8); ## Barrier: 0x2
  lhu $s7, %lo(RSPQ_SCRATCH_MEM + 2)                 ## L:298  |     17 | @Barrier("inputs0") vtx_out0_ptr = load(RSPQ_SCRATCH_MEM, 0x2); ## Barrier: 0x1
  lhu $t1, %lo(RSPQ_SCRATCH_MEM + 4)                 ## L:300  |     18 | @Barrier("inputs0") vertices_size = load(RSPQ_SCRATCH_MEM, 0x4); ## Barrier: 0x1
  addu $s0, $s0, $t2                                 ## L:305  |     19 | vtx_buffer += buffer_offset;
  andi $t3, $t2, 7                                   ## L:307  |     20 | u32 misalignment = buffer_offset & 0x7;
  addu $t0, $t1, $t3                                 ## L:308  |     21 | dma_size = vertices_size + misalignment;
  addiu $t0, $t0, 7                                  ## L:309  |     22 | dma_size += 0x7;
  andi $t0, $t0, 4088                                ## L:310  |     23 | dma_size &= 0xFF8;
  subu $s4, $s4, $t0                                 ## L:313  |     24 | vtx_in0_ptr -= dma_size;
  addiu $t2, $zero, 12                               ## L:315  |     25 | dma_in(vtx_in0_ptr, vtx_buffer, dma_size);
  jal DMAExec                                        ## L:315  |     26 | dma_in(vtx_in0_ptr, vtx_buffer, dma_size); ## Args: $t0, $t1, $s0, $s4, $t2
  addiu $t0, $t0, -1                                 ## L:315  |    *28 | dma_in(vtx_in0_ptr, vtx_buffer, dma_size);
  ori $t0, $zero, %lo(MG_MATRIX_MVP)                 ## L:329  |     29 | u16 mvpaddr = MG_MATRIX_MVP;
  ldv $v04, 0, 40, $t0                               ## L:270  |     30 | m1:ufract = load(address, 0x28).xyzwxyzw;
  ldv $v06, 0, 48, $t0                               ## L:272  |     31 | m2:ufract = load(address, 0x30).xyzwxyzw;
  ldv $v02, 0, 32, $t0                               ## L:268  |     32 | m0:ufract = load(address, 0x20).xyzwxyzw;
  addu $s6, $s4, $t1                                 ## L:320  |     33 | vtx_in_end = vtx_in0_ptr + vertices_size;
  ldv $v03, 0, 8, $t0                                ## L:269  |     34 | m1:sint   = load(address, 0x08).xyzwxyzw;
  ori $at, $zero, %lo(MG_MATRIX_NORMAL)              ## L:334  |     35 | vmn0 = load(MG_MATRIX_NORMAL, 0x00).xyzwxyzw;
  ldv $v09, 0, 0, $at                                ## L:334  |     36 | vmn0 = load(MG_MATRIX_NORMAL, 0x00).xyzwxyzw;
  ldv $v02, 8, 32, $t0                               ## L:268  |     37 | m0:ufract = load(address, 0x20).xyzwxyzw;
  ldv $v07, 0, 24, $t0                               ## L:273  |     38 | m3:sint   = load(address, 0x18).xyzwxyzw;
  lbu $t1, %lo(FOG_MASK + 0)                         ## L:364  |     39 | u8 fog_mask = load(FOG_MASK);
  ldv $v04, 8, 40, $t0                               ## L:270  |     40 | m1:ufract = load(address, 0x28).xyzwxyzw;
  ldv $v10, 0, 8, $at                                ## L:335  |     41 | vmn1 = load(MG_MATRIX_NORMAL, 0x08).xyzwxyzw;
  ldv $v08, 0, 56, $t0                               ## L:274  |     42 | m3:ufract = load(address, 0x38).xyzwxyzw;
  ldv $v10, 8, 8, $at                                ## L:335  |     43 | vmn1 = load(MG_MATRIX_NORMAL, 0x08).xyzwxyzw;
  ldv $v11, 0, 16, $at                               ## L:336  |     44 | vmn2 = load(MG_MATRIX_NORMAL, 0x10).xyzwxyzw;
  ldv $v06, 8, 48, $t0                               ## L:272  |     45 | m2:ufract = load(address, 0x30).xyzwxyzw;
  LOAD_POSITION383: ldv $v19, 0, 0, $s4              ## L:383  |     46 | @AttrLoader("POSITION") vpos.xyzw = load(vtx_in0_ptr).xyzw;
  LOAD_COLOR385: llv $v23, 0, 0, $s4                 ## L:385  |     47 | @AttrLoader("COLOR") vrgba_in.xy = load(vtx_in0_ptr).xy;
  addiu $s7, $s7, %lo(MG_VERTEX_CACHE)               ## L:321  |     48 | vtx_out0_ptr += MG_VERTEX_CACHE;
  ldv $v03, 8, 8, $t0                                ## L:269  |     49 | m1:sint   = load(address, 0x08).xyzwxyzw;
  ldv $v09, 8, 0, $at                                ## L:334  |     50 | vmn0 = load(MG_MATRIX_NORMAL, 0x00).xyzwxyzw;
  ldv $v01, 0, 0, $t0                                ## L:267  |     51 | m0:sint   = load(address, 0x00).xyzwxyzw;
  LOAD_NORMAL381: lsv $v20, 0, 0, $s4                ## L:381  |     52 | @AttrLoader("NORMAL") vnorm.x = load(vtx_in0_ptr).x;
  ldv $v05, 0, 16, $t0                               ## L:271  |     53 | m2:sint   = load(address, 0x10).xyzwxyzw;
  ori $t4, $zero, %lo(MG_SCRATCH_MEM)                ## L:369  |     54 | u16 prev_out0 = MG_SCRATCH_MEM;
  lhu $t8, %lo(MG_VERTEX_SIZE + 0)                   ## L:317  |     55 | vtx_size = load(MG_VERTEX_SIZE);
  ldv $v11, 8, 16, $at                               ## L:336  |     56 | vmn2 = load(MG_MATRIX_NORMAL, 0x10).xyzwxyzw;
  ori $at, $zero, %lo(MG_NORMAL_MASK)                ## L:338  |     57 | vec16 vnormmask = load(MG_NORMAL_MASK,0x0).xyzwxyzw;
  ldv $v12, 0, 0, $at                                ## L:338  |     58 | vec16 vnormmask = load(MG_NORMAL_MASK,0x0).xyzwxyzw;
  ldv $v01, 8, 0, $t0                                ## L:267  |     59 | m0:sint   = load(address, 0x00).xyzwxyzw;
  addu $t2, $s4, $t8                                 ## L:366  |     60 | u16 vtx_in1_ptr = vtx_in0_ptr + vtx_size;
  ldv $v13, 0, 8, $at                                ## L:339  |     61 | vec16 vnormfactor = load(MG_NORMAL_MASK,0x8).xyzwxyzw;
  ldv $v13, 8, 8, $at                                ## L:339  |     62 | vec16 vnormfactor = load(MG_NORMAL_MASK,0x8).xyzwxyzw;
  ldv $v12, 8, 0, $at                                ## L:338  |     63 | vec16 vnormmask = load(MG_NORMAL_MASK,0x0).xyzwxyzw;
  ori $at, $zero, %lo(TEXTURING_SCALE)               ## L:342  |     64 | vtexscale.xy = load(TEXTURING_SCALE).xy;
  llv $v14, 0, 0, $at                                ## L:342  |     65 | vtexscale.xy = load(TEXTURING_SCALE).xy;
  llv $v14, 8, 0, $at                                ## L:343  |     66 | vtexscale.XY = load(TEXTURING_SCALE).xy;
  ori $at, $zero, %lo(MG_VIEWPORT)                   ## L:352  |     67 | vec16 vviewscale = load(MG_VIEWPORT, 0).xyzwxyzw;
  sll $t9, $t8, 1                                    ## L:318  |     68 | vtx_size2 = vtx_size * 2;
  ldv $v15, 0, 0, $at                                ## L:352  |     69 | vec16 vviewscale = load(MG_VIEWPORT, 0).xyzwxyzw;
  ldv $v16, 0, 8, $at                                ## L:353  |     70 | vec16 vviewoff = load(MG_VIEWPORT, 8).xyzwxyzw;
  ldv $v15, 8, 0, $at                                ## L:352  |     71 | vec16 vviewscale = load(MG_VIEWPORT, 0).xyzwxyzw;
  ldv $v08, 8, 56, $t0                               ## L:274  |     72 | m3:ufract = load(address, 0x38).xyzwxyzw;
  ldv $v05, 8, 16, $t0                               ## L:271  |     73 | m2:sint   = load(address, 0x10).xyzwxyzw;
  LOAD_POSITION384: ldv $v19, 8, 0, $t2              ## L:384  |     74 | @AttrLoader("POSITION") vpos.XYZW = load(vtx_in1_ptr).xyzw;
  ldv $v16, 8, 8, $at                                ## L:353  |     75 | vec16 vviewoff = load(MG_VIEWPORT, 8).xyzwxyzw;
  ori $t5, $zero, %lo(MG_SCRATCH_MEM)                ## L:370  |     76 | u16 prev_out1 = MG_SCRATCH_MEM;
  ori $at, $zero, %lo(TEXTURING_OFFSET)              ## L:356  |     77 | vtexoffset.xy = load(TEXTURING_OFFSET).xy;
  llv $v17, 0, 0, $at                                ## L:356  |     78 | vtexoffset.xy = load(TEXTURING_OFFSET).xy;
  llv $v17, 8, 0, $at                                ## L:357  |     79 | vtexoffset.XY = load(TEXTURING_OFFSET).xy;
  ori $at, $zero, %lo(FOG_PARAMS)                    ## L:363  |     80 | vfog_parms = load(FOG_PARAMS).xyzwxyzw;
  LOAD_NORMAL382: lsv $v20, 8, 0, $t2                ## L:382  |     81 | @AttrLoader("NORMAL") vnorm.X = load(vtx_in1_ptr).x;
  ldv $v18, 0, 0, $at                                ## L:363  |     82 | vfog_parms = load(FOG_PARAMS).xyzwxyzw;
  ldv $v07, 8, 24, $t0                               ## L:273  |     83 | m3:sint   = load(address, 0x18).xyzwxyzw;
  lbu $t0, %lo(LIGHTING_HAS_POINTS + 0)              ## L:359  |     84 | u8 has_points = load(LIGHTING_HAS_POINTS);
  LOAD_COLOR386: llv $v23, 4, 0, $t2                 ## L:386  |     85 | @AttrLoader("COLOR") vrgba_in.zw = load(vtx_in1_ptr).xy;
  ldv $v18, 8, 0, $at                                ## L:363  |     86 | vfog_parms = load(FOG_PARAMS).xyzwxyzw;
  addiu $t3, $s7, 40                                 ## L:367  |     87 | u16 vtx_out1_ptr = vtx_out0_ptr + 40;
  VERTEX_LOOP:
  ori $at, $zero, %lo(RSPQ_SCRATCH_MEM)              ## L:408  |     88 | @Barrier("unpack_col") store(vrgba_in.xyzw, RSPQ_SCRATCH_MEM); ## Barrier: 0x100
  vand $v20, $v12, $v20.h0                           ## L:420  |      ^ | vnorm = vnormmask & vnorm.xxxxXXXX;
  sdv $v23, 0, 0, $at                                ## L:408  |     89 | @Barrier("unpack_col") store(vrgba_in.xyzw, RSPQ_SCRATCH_MEM); ## Barrier: 0x100
  suv $v22, 4, 8, $t5                                ## L:403  |     90 | @Barrier("st_tex1") store_vec_u8(vrgba.X, prev_out1, 8); ## Barrier: 0x80
  suv $v22, 0, 8, $t4                                ## L:402  |     91 | @Barrier("st_tex0") store_vec_u8(vrgba.x, prev_out0, 8); ## Barrier: 0x40
  luv $v23, 0, 0, $at                                ## L:409  |     92 | @Barrier("unpack_col") vrgba_in = load_vec_u8(RSPQ_SCRATCH_MEM); ## Barrier: 0x100
  vmudn $v20, $v20, $v13.v                           ## L:421  |      ^ | vnorm *= vnormfactor;
  ori $at, $zero, %lo(LIGHTING_AMBIENT)              ## L:433  |     93 | vrgba = load(LIGHTING_AMBIENT).xyzwxyzw;
  vmudn $v29, $v02, $v19.h0                          ## L:424  |      ^ | VTEMP = vmvp0  * vpos.xxxxXXXX;
  ldv $v22, 0, 0, $at                                ## L:433  |     94 | vrgba = load(LIGHTING_AMBIENT).xyzwxyzw;
  vmadh $v29, $v01, $v19.h0                          ## L:424  |      ^ | VTEMP = vmvp0  * vpos.xxxxXXXX;
  sdv $v24, 8, 0, $t5                                ## L:395  |     95 | @Barrier("st_c1") @Barrier("st_tr1") store(vpos_clip:sint.XYZW, prev_out1, 0); ## Barrier: 0x30
  vmadn $v29, $v06, $v19.h2                          ## L:425  |      ^ | VTEMP = vmvp2 +* vpos.zzzzZZZZ;
  ldv $v22, 8, 0, $at                                ## L:433  |     96 | vrgba = load(LIGHTING_AMBIENT).xyzwxyzw;
  vmadh $v29, $v05, $v19.h2                          ## L:425  |      ^ | VTEMP = vmvp2 +* vpos.zzzzZZZZ;
  sdv $v24, 0, 0, $t4                                ## L:394  |     97 | @Barrier("st_c0") @Barrier("st_tr0") store(vpos_clip:sint.xyzw, prev_out0, 0); ## Barrier: 0xC
  vmadn $v29, $v04, $v19.h1                          ## L:426  |      ^ | VTEMP = vmvp1 +* vpos.yyyyYYYY;
  vmadh $v29, $v03, $v19.h1                          ## L:426  |     98 | VTEMP = vmvp1 +* vpos.yyyyYYYY;
  ori $at, $zero, %lo(MG_CLIP_FACTORS)               ## L:452  |      ^ | vec16 vclip_factors = load(MG_CLIP_FACTORS).xyzwxyzw;
  vmadn $v25, $v08, $v30.e7                          ## L:427  |     99 | vpos_clip = vmvp3 +* 1;
  ldv $v26, 0, 0, $at                                ## L:452  |      ^ | vec16 vclip_factors = load(MG_CLIP_FACTORS).xyzwxyzw;
  vmadh $v24, $v07, $v30.e7                          ## L:427  |    100 | vpos_clip = vmvp3 +* 1;
  slv $v21, 0, 12, $t4                               ## L:405  |      ^ | @Barrier("st_tex0") store(vtex.xy, prev_out0, 12); ## Barrier: 0x40
  ldv $v26, 8, 0, $at                                ## L:452  |    101 | vec16 vclip_factors = load(MG_CLIP_FACTORS).xyzwxyzw;
  vmulf $v29, $v09, $v20.h0                          ## L:429  |      ^ | VTEMP = vmn0:sfract  * vnorm:sfract.xxxxXXXX;
  vmacf $v29, $v10, $v20.h1                          ## L:430  |    102 | VTEMP = vmn1:sfract +* vnorm:sfract.yyyyYYYY;
  sb $t7, 6($t5)                                     ## L:398  |      ^ | @Barrier("st_c1") store(c1, prev_out1, 6); ## Barrier: 0x10
  vmacf $v20, $v11, $v20.h2                          ## L:431  |   *104 | vnorm = vmn2:sfract +* vnorm:sfract.zzzzZZZZ;
  sb $k0, 7($t4)                                     ## L:399  |      ^ | @Barrier("st_tr0") store(tr0, prev_out0, 7); ## Barrier: 0x8
  slv $v21, 8, 12, $t5                               ## L:406  |    105 | @Barrier("st_tex1") store(vtex.XY, prev_out1, 12); ## Barrier: 0x80
  vmudn $v28, $v25, $v26.v                           ## L:453  |      ^ | vec32 vguard = vpos_clip * vclip_factors;
  LOAD_TEXCOORD413: llv $v21, 0, 0, $s4              ## L:413  |    106 | @AttrLoader("TEXCOORD") vtex.xy = load(vtx_in0_ptr).xy; ## Barrier: 0x7E00
  vmadh $v27, $v24, $v26.v                           ## L:453  |      ^ | vec32 vguard = vpos_clip * vclip_factors;
  LOAD_TEXCOORD416: llv $v21, 8, 0, $t2              ## L:416  |    107 | @AttrLoader("TEXCOORD") vtex.XY = load(vtx_in1_ptr).xy; ## Barrier: 0x7E00
  sdv $v24, 0, 24, $s7                               ## L:462  |  **110 | @Barrier("st_cp0") store(vpos_clip.xyzw, vtx_out0_ptr, 24); ## Barrier: 0x200
  vch $v29, $v27, $v27.h3                            ## L:454  |      ^ | u16 clip_codes = clip(vguard, vguard.wwwwWWWW);
  sdv $v25, 0, 32, $s7                               ## L:462  |    111 | @Barrier("st_cp0") store(vpos_clip.xyzw, vtx_out0_ptr, 24); ## Barrier: 0x200
  vcl $v29, $v28, $v28.h3                            ## L:454  |      ^ | u16 clip_codes = clip(vguard, vguard.wwwwWWWW);
  cfc2 $fp, $vcc                                     ## L:454  |    112 | u16 clip_codes = clip(vguard, vguard.wwwwWWWW);
  vch $v29, $v24, $v24.h3                            ## L:458  |      ^ | u16 tr_codes = clip(vpos_clip, vpos_clip.wwwwWWWW);
  vcl $v29, $v25, $v25.h3                            ## L:458  |    113 | u16 tr_codes = clip(vpos_clip, vpos_clip.wwwwWWWW);
  sb $t6, 6($t4)                                     ## L:397  |      ^ | @Barrier("st_c0") store(c0, prev_out0, 6); ## Barrier: 0x4
  lbu $sp, %lo(LIGHTING_COUNT + 0)                   ## L:434  |    114 | u8 light_count = load(LIGHTING_COUNT);
  vaddc $v27, $v25, $v18.h1                          ## L:467  |      ^ | vec16 vtmp:ufract = vpos_clip:ufract + vfog_parms:ufract.yyyyYYYY;
  vadd $v26, $v24, $v18.h0                           ## L:468  |    115 | vfog:sint = vpos_clip:sint + vfog_parms:sint.xxxxXXXX;
  andi $s1, $fp, 1799                                ## L:233  |      ^ | t0 = codes & 0x707;
  srl $s2, $s1, 5                                    ## L:234  |    116 | t1 = t0 >> 5;
  or $t6, $s1, $s2                                   ## L:241  |    117 | result = t0 | t1;
  sdv $v24, 8, 24, $t3                               ## L:463  |    118 | @Barrier("st_cp1") store(vpos_clip.XYZW, vtx_out1_ptr, 24); ## Barrier: 0x400
  vmudn $v29, $v27, $v18.h2                          ## L:470  |      ^ | VTEMP = vtmp:ufract * vfog_parms:sint.zzzzZZZZ;
  vmadh $v26, $v26, $v18.h2                          ## L:471  |    119 | vfog = vfog:sint +* vfog_parms:sint.zzzzZZZZ;
  sdv $v25, 8, 32, $t3                               ## L:463  |      ^ | @Barrier("st_cp1") store(vpos_clip.XYZW, vtx_out1_ptr, 24); ## Barrier: 0x400
  srl $s0, $fp, 4                                    ## L:253  |    120 | u16 codes2 = codes >> 4;
  andi $s1, $s0, 1799                                ## L:233  |    121 | t0 = codes & 0x707;
  srl $s2, $s1, 5                                    ## L:234  |    122 | t1 = t0 >> 5;
  cfc2 $s0, $vcc                                     ## L:458  |    123 | u16 tr_codes = clip(vpos_clip, vpos_clip.wwwwWWWW);
  vge $v26, $v00, $v26.h2                            ## L:472  |      ^ | vfog = max(VZERO, vfog.zzzzZZZZ);
  vmudl $v25, $v25, $v15.h3                          ## L:480  |    124 | vpos_clip *= vviewscale:sfract.wwwwWWWW;
  sb $k1, 7($t5)                                     ## L:400  |      ^ | @Barrier("st_tr1") store(tr1, prev_out1, 7); ## Barrier: 0x20
  vmadm $v24, $v24, $v15.h3                          ## L:480  |    125 | vpos_clip *= vviewscale:sfract.wwwwWWWW;
  vmadn $v25, $v00, $v00                             ## L:480  |    126 | vpos_clip *= vviewscale:sfract.wwwwWWWW;
  or $t7, $s1, $s2                                   ## L:241  |      ^ | result = t0 | t1;
  srl $s1, $s0, 4                                    ## L:260  |    127 | u16 codes2 = codes >> 4;
  andi $s2, $s0, 1799                                ## L:233  |    128 | t0 = codes & 0x707;
  ssv $v24, 6, 16, $s7                               ## L:483  |    129 | @Barrier("st_w0") store(vpos_clip.w, vtx_out0_ptr, 16); ## Barrier: 0x800
  vrcph $v27.e3, $v24.e3                             ## L:487  |      ^ | vinvw.w = invert_half(vpos_clip).w;
  vrcpl $v28.e3, $v25.e3                             ## L:487  |    130 | vinvw.w = invert_half(vpos_clip).w;
  ssv $v24, 14, 16, $t3                              ## L:484  |      ^ | @Barrier("st_w1") store(vpos_clip.W, vtx_out1_ptr, 16); ## Barrier: 0x1000
  srl $s3, $s2, 5                                    ## L:234  |    131 | t1 = t0 >> 5;
  vrcph $v27.e3, $v24.e7                             ## L:488  |      ^ | vinvw.W = invert_half(vpos_clip).W;
  ssv $v25, 6, 18, $s7                               ## L:483  |    132 | @Barrier("st_w0") store(vpos_clip.w, vtx_out0_ptr, 16); ## Barrier: 0x800
  vrcpl $v28.e7, $v25.e7                             ## L:488  |      ^ | vinvw.W = invert_half(vpos_clip).W;
  vrcph $v27.e7, $v00.e7                             ## L:488  |    133 | vinvw.W = invert_half(vpos_clip).W;
  nor $k0, $s2, $s3                                  ## L:248  |      ^ | result = t0 ~| t1;
  ssv $v25, 14, 18, $t3                              ## L:484  |    134 | @Barrier("st_w1") store(vpos_clip.W, vtx_out1_ptr, 16); ## Barrier: 0x1000
  andi $s2, $s1, 1799                                ## L:233  |    135 | t0 = codes & 0x707;
  srl $s3, $s2, 5                                    ## L:234  |    136 | t1 = t0 >> 5;
  vmudl $v29, $v25, $v28.h3                          ## L:493  |      ^ | vpos_clip *= vinvw.wwwwWWWW;
  nor $k1, $s2, $s3                                  ## L:248  |    137 | result = t0 ~| t1;
  vmadm $v29, $v24, $v28.h3                          ## L:493  |      ^ | vpos_clip *= vinvw.wwwwWWWW;
  ssv $v27, 6, 20, $s7                               ## L:490  |    138 | @Barrier("st_iw0") store(vinvw.w, vtx_out0_ptr, 20); ## Barrier: 0x2000
  vmadn $v25, $v25, $v27.h3                          ## L:493  |      ^ | vpos_clip *= vinvw.wwwwWWWW;
  ssv $v28, 6, 22, $s7                               ## L:490  |    139 | @Barrier("st_iw0") store(vinvw.w, vtx_out0_ptr, 20); ## Barrier: 0x2000
  vmadh $v24, $v24, $v27.h3                          ## L:493  |      ^ | vpos_clip *= vinvw.wwwwWWWW;
  ssv $v27, 14, 20, $t3                              ## L:491  |    140 | @Barrier("st_iw1") store(vinvw.W, vtx_out1_ptr, 20); ## Barrier: 0x4000
  ssv $v28, 14, 22, $t3                              ## L:491  |    141 | @Barrier("st_iw1") store(vinvw.W, vtx_out1_ptr, 20); ## Barrier: 0x4000
  vmudh $v29, $v16, $v30.e7                          ## L:497  |      ^ | VTEMP = vviewoff:sint * 1;
  vmadn $v25, $v25, $v15.v                           ## L:498  |    142 | vpos_clip = vpos_clip +* vviewscale;
  beq $t0, $zero, LABEL_mgfx_0001                    ## L:506  |      ^ | if (has_points != 0)
  vmadh $v24, $v24, $v15.v                           ## L:498  |   *144 | vpos_clip = vpos_clip +* vviewscale;
  ori $fp, $zero, %lo(MG_MATRIX_MV)                  ## L:509  |    145 | u16 addr = MG_MATRIX_MV;
  ldv $v02, 0, 32, $fp                               ## L:268  |    146 | m0:ufract = load(address, 0x20).xyzwxyzw;
  ldv $v04, 0, 40, $fp                               ## L:270  |    147 | m1:ufract = load(address, 0x28).xyzwxyzw;
  ldv $v02, 8, 32, $fp                               ## L:268  |    148 | m0:ufract = load(address, 0x20).xyzwxyzw;
  ldv $v03, 0, 8, $fp                                ## L:269  |    149 | m1:sint   = load(address, 0x08).xyzwxyzw;
  ldv $v01, 0, 0, $fp                                ## L:267  |    150 | m0:sint   = load(address, 0x00).xyzwxyzw;
  ldv $v01, 8, 0, $fp                                ## L:267  |    151 | m0:sint   = load(address, 0x00).xyzwxyzw;
  ldv $v06, 0, 48, $fp                               ## L:272  |    152 | m2:ufract = load(address, 0x30).xyzwxyzw;
  ldv $v06, 8, 48, $fp                               ## L:272  |    153 | m2:ufract = load(address, 0x30).xyzwxyzw;
  ldv $v08, 0, 56, $fp                               ## L:274  |    154 | m3:ufract = load(address, 0x38).xyzwxyzw;
  ldv $v04, 8, 40, $fp                               ## L:270  |    155 | m1:ufract = load(address, 0x28).xyzwxyzw;
  ldv $v03, 8, 8, $fp                                ## L:269  |    156 | m1:sint   = load(address, 0x08).xyzwxyzw;
  ldv $v05, 0, 16, $fp                               ## L:271  |    157 | m2:sint   = load(address, 0x10).xyzwxyzw;
  ldv $v08, 8, 56, $fp                               ## L:274  |    158 | m3:ufract = load(address, 0x38).xyzwxyzw;
  vmudn $v29, $v02, $v19.h0                          ## L:512  |      ^ | VTEMP = vmvp0  * vpos.xxxxXXXX;
  ldv $v05, 8, 16, $fp                               ## L:271  |    159 | m2:sint   = load(address, 0x10).xyzwxyzw;
  vmadh $v29, $v01, $v19.h0                          ## L:512  |      ^ | VTEMP = vmvp0  * vpos.xxxxXXXX;
  vmadn $v29, $v04, $v19.h1                          ## L:513  |    160 | VTEMP = vmvp1 +* vpos.yyyyYYYY;
  ldv $v07, 0, 24, $fp                               ## L:273  |      ^ | m3:sint   = load(address, 0x18).xyzwxyzw;
  ldv $v07, 8, 24, $fp                               ## L:273  |    161 | m3:sint   = load(address, 0x18).xyzwxyzw;
  vmadh $v29, $v03, $v19.h1                          ## L:513  |      ^ | VTEMP = vmvp1 +* vpos.yyyyYYYY;
  vmadn $v29, $v06, $v19.h2                          ## L:514  |    162 | VTEMP = vmvp2 +* vpos.zzzzZZZZ;
  vmadh $v29, $v05, $v19.h2                          ## L:514  |    163 | VTEMP = vmvp2 +* vpos.zzzzZZZZ;
  vmadn $v29, $v08, $v30.e7                          ## L:515  |    164 | vpos = vmvp3 +* 1;
  vmadh $v19, $v07, $v30.e7                          ## L:515  |    165 | vpos = vmvp3 +* 1;
  LABEL_mgfx_0001:
  beq $sp, $zero, LIGHT_END                          ## L:519  |      ^ | if (light_count == 0) goto LIGHT_END;
  ori $fp, $zero, %lo(LIGHTING_LIGHTS)               ## L:518  |   *167 | u16 light_ptr = LIGHTING_LIGHTS;
  LIGHT_LOOP:
  lh $s0, 6($fp)                                     ## L:525  |    168 | s16 light_w = load(light_ptr, 6);
  ldv $v28, 0, 0, $fp                                ## L:523  |    169 | vec16 vlpos = load(light_ptr, 0).xyzwxyzw;
  ldv $v28, 8, 0, $fp                                ## L:523  |    170 | vec16 vlpos = load(light_ptr, 0).xyzwxyzw;
  ldv $v27, 0, 8, $fp                                ## L:522  |    171 | vec16 vlcol = load(light_ptr, 8).xyzwxyzw;
  beq $s0, $zero, LABEL_mgfx_0003                    ## L:526  |    172 | if (light_w != 0)
  ldv $v27, 8, 8, $fp                                ## L:522  |   *174 | vec16 vlcol = load(light_ptr, 8).xyzwxyzw;
  vsubc $v28, $v28, $v19.v                           ## L:534  |    175 | vlpos -= vpos;
  ori $s1, $zero, %lo(MG_MATRIX_MVP)                 ## L:554  |      ^ | u16 addr = MG_MATRIX_MVP;
  ldv $v07, 0, 24, $s1                               ## L:273  | ***179 | m3:sint   = load(address, 0x18).xyzwxyzw;
  vmudh $v02, $v28, $v28.v                           ## L:535  |      ^ | vec32 vsqdist = vlpos * vlpos;
  vsar $v02, COP2_ACC_MD                             ## L:535  |    180 | vec32 vsqdist = vlpos * vlpos;
  ldv $v06, 0, 48, $s1                               ## L:272  |      ^ | m2:ufract = load(address, 0x30).xyzwxyzw;
  vsar $v01, COP2_ACC_HI                             ## L:535  |    181 | vec32 vsqdist = vlpos * vlpos;
  ldv $v06, 8, 48, $s1                               ## L:272  |      ^ | m2:ufract = load(address, 0x30).xyzwxyzw;
  vaddc $v04, $v02, $v02.h1                          ## L:536  |  **184 | vec32 vtmp = vsqdist + vsqdist.yyyyYYYY;
  vadd $v03, $v01, $v01.h1                           ## L:536  |    185 | vec32 vtmp = vsqdist + vsqdist.yyyyYYYY;
  vaddc $v02, $v04, $v02.h2                          ## L:537  |  **188 | vsqdist = vtmp + vsqdist.zzzzZZZZ;
  vadd $v01, $v03, $v01.h2                           ## L:537  |    189 | vsqdist = vtmp + vsqdist.zzzzZZZZ;
  vrsqh $v03.e0, $v01.e0                             ## L:539  | ***193 | vtmp.x = invert_half_sqrt(vsqdist).x;
  vrsql $v04.e0, $v02.e0                             ## L:539  |    194 | vtmp.x = invert_half_sqrt(vsqdist).x;
  ldv $v08, 0, 56, $s1                               ## L:274  |      ^ | m3:ufract = load(address, 0x38).xyzwxyzw;
  vrsqh $v03.e0, $v01.e4                             ## L:540  |    195 | vtmp.X = invert_half_sqrt(vsqdist).X;
  vrsql $v04.e4, $v02.e4                             ## L:540  |    196 | vtmp.X = invert_half_sqrt(vsqdist).X;
  ldv $v08, 8, 56, $s1                               ## L:274  |      ^ | m3:ufract = load(address, 0x38).xyzwxyzw;
  ldv $v02, 0, 32, $s1                               ## L:268  |    197 | m0:ufract = load(address, 0x20).xyzwxyzw;
  vrsqh $v03.e4, $v00.e0                             ## L:540  |      ^ | vtmp.X = invert_half_sqrt(vsqdist).X;
  ldv $v01, 0, 0, $s1                                ## L:267  |    198 | m0:sint   = load(address, 0x00).xyzwxyzw;
  ldv $v07, 8, 24, $s1                               ## L:273  |   *200 | m3:sint   = load(address, 0x18).xyzwxyzw;
  vmudm $v29, $v28, $v04.h0                          ## L:542  |      ^ | vlpos *= vtmp.xxxxXXXX;
  vmadh $v28, $v28, $v03.h0                          ## L:542  |    201 | vlpos *= vtmp.xxxxXXXX;
  vmudn $v29, $v04, $v27.h3                          ## L:543  |    202 | vec16 vatten = vtmp * vlcol.wwwwWWWW;
  ldv $v04, 8, 40, $s1                               ## L:270  |      ^ | m1:ufract = load(address, 0x28).xyzwxyzw;
  ldv $v02, 8, 32, $s1                               ## L:268  |    203 | m0:ufract = load(address, 0x20).xyzwxyzw;
  vmadh $v05, $v03, $v27.h3                          ## L:543  |      ^ | vec16 vatten = vtmp * vlcol.wwwwWWWW;
  ldv $v01, 8, 0, $s1                                ## L:267  |    204 | m0:sint   = load(address, 0x00).xyzwxyzw;
  ldv $v03, 8, 8, $s1                                ## L:269  |    205 | m1:sint   = load(address, 0x08).xyzwxyzw;
  ldv $v03, 0, 8, $s1                                ## L:269  |    206 | m1:sint   = load(address, 0x08).xyzwxyzw;
  ldv $v04, 0, 40, $s1                               ## L:270  |    207 | m1:ufract = load(address, 0x28).xyzwxyzw;
  vmulf $v05, $v05, $v05.v                           ## L:544  |      ^ | vatten:sfract *= vatten:sfract;
  vmulf $v27, $v27, $v05.h0                          ## L:545  | ***211 | vlcol:sfract *= vatten:sfract.xxxxXXXX;
  ldv $v05, 8, 16, $s1                               ## L:271  |      ^ | m2:sint   = load(address, 0x10).xyzwxyzw;
  ldv $v05, 0, 16, $s1                               ## L:271  |    212 | m2:sint   = load(address, 0x10).xyzwxyzw;
  LABEL_mgfx_0003:
  vmulf $v28, $v28, $v20.v                           ## L:559  |      ^ | vlpos *= vnorm:sfract;
  vmulf $v29, $v27, $v28.h0                          ## L:560  | ***216 | VTEMP = vlcol:sfract  * vlpos:sfract.xxxxXXXX;
  addiu $sp, $sp, 65535                              ## L:568  |      ^ | light_count -= 1;
  vmacf $v29, $v27, $v28.h1                          ## L:561  |    217 | VTEMP = vlcol:sfract +* vlpos:sfract.yyyyYYYY;
  vmacf $v27, $v27, $v28.h2                          ## L:562  |    218 | vlcol = vlcol:sfract +* vlpos:sfract.zzzzZZZZ;
  addiu $fp, $fp, 16                                 ## L:567  |      ^ | light_ptr += 16;
  vge $v27, $v27, $v00                               ## L:563  | ***222 | vlcol = max(vlcol, VZERO);
  bne $sp, $zero, LIGHT_LOOP                         ## L:569  |      ^ | if (light_count != 0) goto LIGHT_LOOP;
  vadd $v22, $v22, $v27.v                            ## L:565  | ****227 | vrgba:sint += vlcol;
  LIGHT_END:
  vmov $v22.e3, $v12.e3                              ## L:573  |    228 | vrgba.w = vnormmask.w;
  or $t4, $zero, $s7                                 ## L:639  |      ^ | prev_out0 = vtx_out0_ptr;
  ctc2 $t1, $vcc                                     ## L:577  |    229 | set_vcc(fog_mask);
  vmov $v22.e7, $v12.e3                              ## L:574  |      ^ | vrgba.W = vnormmask.w;
  addu $t2, $t2, $t9                                 ## L:642  |    230 | vtx_in1_ptr += vtx_size2;
  LOAD_POSITION649: ldv $v19, 8, 0, $t2              ## L:649  |    231 | @AttrLoader("POSITION") vpos.XYZW = load(vtx_in1_ptr).xyzw;
  addu $s4, $s4, $t9                                 ## L:641  |    232 | vtx_in0_ptr += vtx_size2;
  or $t5, $zero, $t3                                 ## L:640  |    233 | prev_out1 = vtx_out1_ptr;
  PATCH_COLOR575: vmulf $v22, $v22, $v23.v           ## L:575  |      ^ | @AttrPatch("COLOR:vnop") vrgba:sfract *= vrgba_in:sfract;
  sltu $at, $s4, $s6                                 ## L:653  |    234 | if (vtx_in0_ptr < vtx_in_end) goto VERTEX_LOOP;
  addiu $s7, $s7, 80                                 ## L:643  |    235 | vtx_out0_ptr += 80;
  LOAD_NORMAL646: lsv $v20, 0, 0, $s4                ## L:646  |    236 | @AttrLoader("NORMAL") vnorm.x = load(vtx_in0_ptr).x;
  LOAD_COLOR651: llv $v23, 4, 0, $t2                 ## L:651  |    237 | @AttrLoader("COLOR") vrgba_in.zw = load(vtx_in1_ptr).xy;
  LOAD_POSITION648: ldv $v19, 0, 0, $s4              ## L:648  |    238 | @AttrLoader("POSITION") vpos.xyzw = load(vtx_in0_ptr).xyzw;
  vmrg $v22, $v22, $v26.h2                           ## L:578  |      ^ | vrgba = select(vrgba, vfog.zzzzZZZZ);
  vmudh $v29, $v17, $v30.e7                          ## L:636  |    239 | VTEMP = vtexoffset:sint * 1;
  LOAD_COLOR650: llv $v23, 0, 0, $s4                 ## L:650  |      ^ | @AttrLoader("COLOR") vrgba_in.xy = load(vtx_in0_ptr).xy;
  LOAD_NORMAL647: lsv $v20, 8, 0, $t2                ## L:647  |    240 | @AttrLoader("NORMAL") vnorm.X = load(vtx_in1_ptr).x;
  vmadh $v21, $v21, $v14.v                           ## L:637  |      ^ | vtex:sint = vtex:sint +* vtexscale;
  bne $at, $zero, VERTEX_LOOP                        ## L:653  |    241 | if (vtx_in0_ptr < vtx_in_end) goto VERTEX_LOOP;
  addiu $t3, $t3, 80                                 ## L:644  |   *243 | vtx_out1_ptr += 80;
  suv $v22, 4, 8, $t5                                ## L:668  |    244 | @Barrier("st_tex1") store_vec_u8(vrgba.X, prev_out1, 8); ## Barrier: 0x80
  sdv $v24, 8, 0, $t5                                ## L:660  |    245 | @Barrier("st_c1") @Barrier("st_tr1") store(vpos_clip:sint.XYZW, prev_out1, 0); ## Barrier: 0x30
  sdv $v24, 0, 0, $t4                                ## L:659  |    246 | @Barrier("st_c0") @Barrier("st_tr0") store(vpos_clip:sint.xyzw, prev_out0, 0); ## Barrier: 0xC
  suv $v22, 0, 8, $t4                                ## L:667  |    247 | @Barrier("st_tex0") store_vec_u8(vrgba.x, prev_out0, 8); ## Barrier: 0x40
  slv $v21, 8, 12, $t5                               ## L:671  |    248 | @Barrier("st_tex1") store(vtex.XY, prev_out1, 12); ## Barrier: 0x80
  sb $t7, 6($t5)                                     ## L:663  |    249 | @Barrier("st_c1") store(c1, prev_out1, 6); ## Barrier: 0x10
  sb $k1, 7($t5)                                     ## L:665  |    250 | @Barrier("st_tr1") store(tr1, prev_out1, 7); ## Barrier: 0x20
  slv $v21, 0, 12, $t4                               ## L:670  |    251 | @Barrier("st_tex0") store(vtex.xy, prev_out0, 12); ## Barrier: 0x40
  sb $t6, 6($t4)                                     ## L:662  |    252 | @Barrier("st_c0") store(c0, prev_out0, 6); ## Barrier: 0x4
  j RSPQ_Loop                                        ## L:672  |    253 | }
  sb $k0, 7($t4)                                     ## L:664  |   *255 | @Barrier("st_tr0") store(tr0, prev_out0, 7); ## Barrier: 0x8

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