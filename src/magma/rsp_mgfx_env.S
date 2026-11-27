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
  MgEndVertexAttribute

MgEndVertexInput

MgBeginShader
  ori $at, $zero, %lo(MG_VERTEX_SIZE)                ## L:287  |      ^ | vec16 vvtx_size = load(MG_VERTEX_SIZE).xyzw;
  addiu $t0, $gp, %lo(RSPQ_DMEM_BUFFER)  -6          ## L:286  |      2 | u32 inputs_ptr = get_cmd_address(0x2);
  ldv $v02, 0, 0, $t0                                ## L:288  |      3 | vec16 vinputs = load(inputs_ptr).xyzw;
  ldv $v01, 0, 0, $at                                ## L:287  |      4 | vec16 vvtx_size = load(MG_VERTEX_SIZE).xyzw;
  vmudh $v04, $v02, $v01.v                           ## L:290  |   ***8 | vec32 vproducts = vinputs * vvtx_size;
  ori $at, $zero, %lo(RSPQ_SCRATCH_MEM)              ## L:291  |      ^ | @Barrier("inputs0") store(vproducts:ufract.xyzw, RSPQ_SCRATCH_MEM); ## Barrier: 0x1
  vsar $v04, COP2_ACC_MD                             ## L:290  |      9 | vec32 vproducts = vinputs * vvtx_size;
  lw $s0, %lo(MG_VERTEX_BUFFER + 0)                  ## L:304  |      ^ | u32<$s0> vtx_buffer = load(MG_VERTEX_BUFFER);
  ori $s4, $zero, %lo(MG_VERTEX_CACHE_END)           ## L:312  |     10 | vtx_in0_ptr = MG_VERTEX_CACHE_END;
  vsar $v03, COP2_ACC_HI                             ## L:290  |      ^ | vec32 vproducts = vinputs * vvtx_size;
  sdv $v04, 0, 0, $at                                ## L:291  |   **13 | @Barrier("inputs0") store(vproducts:ufract.xyzw, RSPQ_SCRATCH_MEM); ## Barrier: 0x1
  ssv $v03, 0, 8, $at                                ## L:292  |     14 | @Barrier("inputs1") store(vproducts.x, RSPQ_SCRATCH_MEM, 0x8); ## Barrier: 0x2
  ssv $v04, 0, 10, $at                               ## L:292  |     15 | @Barrier("inputs1") store(vproducts.x, RSPQ_SCRATCH_MEM, 0x8); ## Barrier: 0x2
  lw $t2, %lo(RSPQ_SCRATCH_MEM + 8)                  ## L:302  |     16 | @Barrier("inputs1") buffer_offset = load(RSPQ_SCRATCH_MEM, 0x8); ## Barrier: 0x2
  lhu $s7, %lo(RSPQ_SCRATCH_MEM + 2)                 ## L:298  |     17 | @Barrier("inputs0") vtx_out0_ptr = load(RSPQ_SCRATCH_MEM, 0x2); ## Barrier: 0x1
  lhu $t1, %lo(RSPQ_SCRATCH_MEM + 4)                 ## L:300  |     18 | @Barrier("inputs0") vertices_size = load(RSPQ_SCRATCH_MEM, 0x4); ## Barrier: 0x1
  andi $t3, $t2, 7                                   ## L:307  |     19 | u32 misalignment = buffer_offset & 0x7;
  addu $s0, $s0, $t2                                 ## L:305  |     20 | vtx_buffer += buffer_offset;
  addu $t0, $t1, $t3                                 ## L:308  |     21 | dma_size = vertices_size + misalignment;
  addiu $t0, $t0, 7                                  ## L:309  |     22 | dma_size += 0x7;
  andi $t0, $t0, 4088                                ## L:310  |     23 | dma_size &= 0xFF8;
  subu $s4, $s4, $t0                                 ## L:313  |     24 | vtx_in0_ptr -= dma_size;
  addiu $t0, $t0, -1                                 ## L:315  |     25 | dma_in(vtx_in0_ptr, vtx_buffer, dma_size);
  jal DMAExec                                        ## L:315  |     26 | dma_in(vtx_in0_ptr, vtx_buffer, dma_size); ## Args: $t0, $t1, $s0, $s4, $t2
  addiu $t2, $zero, 12                               ## L:315  |    *28 | dma_in(vtx_in0_ptr, vtx_buffer, dma_size);
  ori $at, $zero, %lo(MG_MATRIX_NORMAL)              ## L:334  |     29 | vmn0 = load(MG_MATRIX_NORMAL, 0x00).xyzwxyzw;
  ori $t0, $zero, %lo(MG_MATRIX_MVP)                 ## L:329  |     30 | u16 mvpaddr = MG_MATRIX_MVP;
  addu $s6, $s4, $t1                                 ## L:320  |     31 | vtx_in_end = vtx_in0_ptr + vertices_size;
  addiu $s7, $s7, %lo(MG_VERTEX_CACHE)               ## L:321  |     32 | vtx_out0_ptr += MG_VERTEX_CACHE;
  ldv $v10, 0, 8, $at                                ## L:335  |     33 | vmn1 = load(MG_MATRIX_NORMAL, 0x08).xyzwxyzw;
  ldv $v01, 0, 0, $t0                                ## L:267  |     34 | m0:sint   = load(address, 0x00).xyzwxyzw;
  ldv $v11, 0, 16, $at                               ## L:336  |     35 | vmn2 = load(MG_MATRIX_NORMAL, 0x10).xyzwxyzw;
  ldv $v06, 0, 48, $t0                               ## L:272  |     36 | m2:ufract = load(address, 0x30).xyzwxyzw;
  ldv $v09, 0, 0, $at                                ## L:334  |     37 | vmn0 = load(MG_MATRIX_NORMAL, 0x00).xyzwxyzw;
  ldv $v10, 8, 8, $at                                ## L:335  |     38 | vmn1 = load(MG_MATRIX_NORMAL, 0x08).xyzwxyzw;
  ldv $v09, 8, 0, $at                                ## L:334  |     39 | vmn0 = load(MG_MATRIX_NORMAL, 0x00).xyzwxyzw;
  ldv $v11, 8, 16, $at                               ## L:336  |     40 | vmn2 = load(MG_MATRIX_NORMAL, 0x10).xyzwxyzw;
  ori $at, $zero, %lo(MG_NORMAL_MASK)                ## L:338  |     41 | vec16 vnormmask = load(MG_NORMAL_MASK,0x0).xyzwxyzw;
  ldv $v12, 0, 0, $at                                ## L:338  |     42 | vec16 vnormmask = load(MG_NORMAL_MASK,0x0).xyzwxyzw;
  ldv $v13, 0, 8, $at                                ## L:339  |     43 | vec16 vnormfactor = load(MG_NORMAL_MASK,0x8).xyzwxyzw;
  ldv $v03, 0, 8, $t0                                ## L:269  |     44 | m1:sint   = load(address, 0x08).xyzwxyzw;
  LOAD_COLOR385: llv $v19, 0, 0, $s4                 ## L:385  |     45 | @AttrLoader("COLOR") vrgba_in.xy = load(vtx_in0_ptr).xy;
  ldv $v02, 0, 32, $t0                               ## L:268  |     46 | m0:ufract = load(address, 0x20).xyzwxyzw;
  ldv $v13, 8, 8, $at                                ## L:339  |     47 | vec16 vnormfactor = load(MG_NORMAL_MASK,0x8).xyzwxyzw;
  ori $t3, $zero, %lo(MG_SCRATCH_MEM)                ## L:369  |     48 | u16 prev_out0 = MG_SCRATCH_MEM;
  ldv $v12, 8, 0, $at                                ## L:338  |     49 | vec16 vnormmask = load(MG_NORMAL_MASK,0x0).xyzwxyzw;
  ldv $v05, 0, 16, $t0                               ## L:271  |     50 | m2:sint   = load(address, 0x10).xyzwxyzw;
  lhu $t8, %lo(MG_VERTEX_SIZE + 0)                   ## L:317  |     51 | vtx_size = load(MG_VERTEX_SIZE);
  ldv $v08, 0, 56, $t0                               ## L:274  |     52 | m3:ufract = load(address, 0x38).xyzwxyzw;
  ori $at, $zero, %lo(TEXTURING_SCALE)               ## L:342  |     53 | vtexscale.xy = load(TEXTURING_SCALE).xy;
  ldv $v07, 0, 24, $t0                               ## L:273  |     54 | m3:sint   = load(address, 0x18).xyzwxyzw;
  ldv $v04, 0, 40, $t0                               ## L:270  |     55 | m1:ufract = load(address, 0x28).xyzwxyzw;
  ldv $v04, 8, 40, $t0                               ## L:270  |     56 | m1:ufract = load(address, 0x28).xyzwxyzw;
  llv $v14, 0, 0, $at                                ## L:342  |     57 | vtexscale.xy = load(TEXTURING_SCALE).xy;
  llv $v14, 8, 0, $at                                ## L:343  |     58 | vtexscale.XY = load(TEXTURING_SCALE).xy;
  ldv $v01, 8, 0, $t0                                ## L:267  |     59 | m0:sint   = load(address, 0x00).xyzwxyzw;
  ldv $v08, 8, 56, $t0                               ## L:274  |     60 | m3:ufract = load(address, 0x38).xyzwxyzw;
  addu $t1, $s4, $t8                                 ## L:366  |     61 | u16 vtx_in1_ptr = vtx_in0_ptr + vtx_size;
  ori $at, $zero, %lo(MG_SCRATCH_MEM)                ## L:348  |     62 | store(vtexscale2, MG_SCRATCH_MEM, 0x80);
  vmudm $v15, $v14, $v31.e2                          ## L:347  |      ^ | vec32 vtexscale2 = vtexscale >> 3;
  vmadn $v16, $v00, $v00                             ## L:347  |     63 | vec32 vtexscale2 = vtexscale >> 3;
  ldv $v07, 8, 24, $t0                               ## L:273  |      ^ | m3:sint   = load(address, 0x18).xyzwxyzw;
  ldv $v06, 8, 48, $t0                               ## L:272  |     64 | m2:ufract = load(address, 0x30).xyzwxyzw;
  ldv $v05, 8, 16, $t0                               ## L:271  |     65 | m2:sint   = load(address, 0x10).xyzwxyzw;
  LOAD_COLOR386: llv $v19, 4, 0, $t1                 ## L:386  |     66 | @AttrLoader("COLOR") vrgba_in.zw = load(vtx_in1_ptr).xy;
  addiu $t2, $s7, 40                                 ## L:367  |     67 | u16 vtx_out1_ptr = vtx_out0_ptr + 40;
  ori $t4, $zero, %lo(MG_SCRATCH_MEM)                ## L:370  |     68 | u16 prev_out1 = MG_SCRATCH_MEM;
  sqv $v15, 0, 128, $at                              ## L:348  |     69 | store(vtexscale2, MG_SCRATCH_MEM, 0x80);
  LOAD_POSITION383: ldv $v15, 0, 0, $s4              ## L:383  |     70 | @AttrLoader("POSITION") vpos.xyzw = load(vtx_in0_ptr).xyzw;
  sqv $v16, 0, 144, $at                              ## L:348  |     71 | store(vtexscale2, MG_SCRATCH_MEM, 0x80);
  LOAD_NORMAL381: lsv $v16, 0, 0, $s4                ## L:381  |     72 | @AttrLoader("NORMAL") vnorm.x = load(vtx_in0_ptr).x;
  LOAD_POSITION384: ldv $v15, 8, 0, $t1              ## L:384  |     73 | @AttrLoader("POSITION") vpos.XYZW = load(vtx_in1_ptr).xyzw;
  ori $at, $zero, %lo(FOG_PARAMS)                    ## L:363  |     74 | vfog_parms = load(FOG_PARAMS).xyzwxyzw;
  ldv $v02, 8, 32, $t0                               ## L:268  |     75 | m0:ufract = load(address, 0x20).xyzwxyzw;
  LOAD_NORMAL382: lsv $v16, 8, 0, $t1                ## L:382  |     76 | @AttrLoader("NORMAL") vnorm.X = load(vtx_in1_ptr).x;
  ldv $v03, 8, 8, $t0                                ## L:269  |     77 | m1:sint   = load(address, 0x08).xyzwxyzw;
  lbu $t0, %lo(FOG_MASK + 0)                         ## L:364  |     78 | u8 fog_mask = load(FOG_MASK);
  ldv $v14, 0, 0, $at                                ## L:363  |     79 | vfog_parms = load(FOG_PARAMS).xyzwxyzw;
  ldv $v14, 8, 0, $at                                ## L:363  |     80 | vfog_parms = load(FOG_PARAMS).xyzwxyzw;
  sll $t9, $t8, 1                                    ## L:318  |     81 | vtx_size2 = vtx_size * 2;
  VERTEX_LOOP:
  ori $at, $zero, %lo(RSPQ_SCRATCH_MEM)              ## L:408  |     82 | @Barrier("unpack_col") store(vrgba_in.xyzw, RSPQ_SCRATCH_MEM); ## Barrier: 0x100
  vand $v16, $v12, $v16.h0                           ## L:420  |      ^ | vnorm = vnormmask & vnorm.xxxxXXXX;
  sdv $v20, 0, 0, $t3                                ## L:394  |     83 | @Barrier("st_c0") @Barrier("st_tr0") store(vpos_clip:sint.xyzw, prev_out0, 0); ## Barrier: 0xC
  sdv $v19, 0, 0, $at                                ## L:408  |     84 | @Barrier("unpack_col") store(vrgba_in.xyzw, RSPQ_SCRATCH_MEM); ## Barrier: 0x100
  suv $v18, 0, 8, $t3                                ## L:402  |     85 | @Barrier("st_tex0") store_vec_u8(vrgba.x, prev_out0, 8); ## Barrier: 0x40
  suv $v18, 4, 8, $t4                                ## L:403  |     86 | @Barrier("st_tex1") store_vec_u8(vrgba.X, prev_out1, 8); ## Barrier: 0x80
  vmudn $v16, $v16, $v13.v                           ## L:421  |      ^ | vnorm *= vnormfactor;
  vmudn $v29, $v02, $v15.h0                          ## L:424  |     87 | VTEMP = vmvp0  * vpos.xxxxXXXX;
  sb $t7, 7($t3)                                     ## L:399  |      ^ | @Barrier("st_tr0") store(tr0, prev_out0, 7); ## Barrier: 0x8
  sdv $v20, 8, 0, $t4                                ## L:395  |     88 | @Barrier("st_c1") @Barrier("st_tr1") store(vpos_clip:sint.XYZW, prev_out1, 0); ## Barrier: 0x30
  vmadh $v29, $v01, $v15.h0                          ## L:424  |      ^ | VTEMP = vmvp0  * vpos.xxxxXXXX;
  vmadn $v29, $v06, $v15.h2                          ## L:425  |     89 | VTEMP = vmvp2 +* vpos.zzzzZZZZ;
  luv $v19, 0, 0, $at                                ## L:409  |      ^ | @Barrier("unpack_col") vrgba_in = load_vec_u8(RSPQ_SCRATCH_MEM); ## Barrier: 0x100
  vmadh $v29, $v05, $v15.h2                          ## L:425  |     90 | VTEMP = vmvp2 +* vpos.zzzzZZZZ;
  ori $at, $zero, %lo(LIGHTING_AMBIENT)              ## L:433  |      ^ | vrgba = load(LIGHTING_AMBIENT).xyzwxyzw;
  ldv $v18, 0, 0, $at                                ## L:433  |     91 | vrgba = load(LIGHTING_AMBIENT).xyzwxyzw;
  vmadn $v29, $v04, $v15.h1                          ## L:426  |      ^ | VTEMP = vmvp1 +* vpos.yyyyYYYY;
  ldv $v18, 8, 0, $at                                ## L:433  |     92 | vrgba = load(LIGHTING_AMBIENT).xyzwxyzw;
  vmadh $v29, $v03, $v15.h1                          ## L:426  |      ^ | VTEMP = vmvp1 +* vpos.yyyyYYYY;
  ori $at, $zero, %lo(MG_CLIP_FACTORS)               ## L:452  |     93 | vec16 vclip_factors = load(MG_CLIP_FACTORS).xyzwxyzw;
  vmadn $v21, $v08, $v30.e7                          ## L:427  |      ^ | vpos_clip = vmvp3 +* 1;
  vmadh $v20, $v07, $v30.e7                          ## L:427  |     94 | vpos_clip = vmvp3 +* 1;
  ldv $v22, 0, 0, $at                                ## L:452  |      ^ | vec16 vclip_factors = load(MG_CLIP_FACTORS).xyzwxyzw;
  ldv $v22, 8, 0, $at                                ## L:452  |     95 | vec16 vclip_factors = load(MG_CLIP_FACTORS).xyzwxyzw;
  vmulf $v29, $v09, $v16.h0                          ## L:429  |      ^ | VTEMP = vmn0:sfract  * vnorm:sfract.xxxxXXXX;
  vmacf $v29, $v10, $v16.h1                          ## L:430  |     96 | VTEMP = vmn1:sfract +* vnorm:sfract.yyyyYYYY;
  vmacf $v16, $v11, $v16.h2                          ## L:431  |     97 | vnorm = vmn2:sfract +* vnorm:sfract.zzzzZZZZ;
  ori $at, $zero, %lo(MG_VIEWPORT)                   ## L:476  |      ^ | vec16 vviewscale = load(MG_VIEWPORT, 0).xyzwxyzw;
  sb $k0, 7($t4)                                     ## L:400  |     98 | @Barrier("st_tr1") store(tr1, prev_out1, 7); ## Barrier: 0x20
  sdv $v20, 8, 24, $t2                               ## L:463  |     99 | @Barrier("st_cp1") store(vpos_clip.XYZW, vtx_out1_ptr, 24); ## Barrier: 0x400
  vmudn $v24, $v21, $v22.v                           ## L:453  |      ^ | vec32 vguard = vpos_clip * vclip_factors;
  vmadh $v23, $v20, $v22.v                           ## L:453  |    100 | vec32 vguard = vpos_clip * vclip_factors;
  slv $v17, 8, 12, $t4                               ## L:406  |      ^ | @Barrier("st_tex1") store(vtex.XY, prev_out1, 12); ## Barrier: 0x80
  sdv $v20, 0, 24, $s7                               ## L:462  |    101 | @Barrier("st_cp0") store(vpos_clip.xyzw, vtx_out0_ptr, 24); ## Barrier: 0x200
  slv $v17, 0, 12, $t3                               ## L:405  |    102 | @Barrier("st_tex0") store(vtex.xy, prev_out0, 12); ## Barrier: 0x40
  sb $t5, 6($t3)                                     ## L:397  |    103 | @Barrier("st_c0") store(c0, prev_out0, 6); ## Barrier: 0x4
  sdv $v21, 0, 32, $s7                               ## L:462  |    104 | @Barrier("st_cp0") store(vpos_clip.xyzw, vtx_out0_ptr, 24); ## Barrier: 0x200
  vch $v29, $v23, $v23.h3                            ## L:454  |      ^ | u16 clip_codes = clip(vguard, vguard.wwwwWWWW);
  vcl $v29, $v24, $v24.h3                            ## L:454  |    105 | u16 clip_codes = clip(vguard, vguard.wwwwWWWW);
  sb $t6, 6($t4)                                     ## L:398  |      ^ | @Barrier("st_c1") store(c1, prev_out1, 6); ## Barrier: 0x10
  sdv $v21, 8, 32, $t2                               ## L:463  |    106 | @Barrier("st_cp1") store(vpos_clip.XYZW, vtx_out1_ptr, 24); ## Barrier: 0x400
  cfc2 $sp, $vcc                                     ## L:454  |    107 | u16 clip_codes = clip(vguard, vguard.wwwwWWWW);
  vch $v29, $v20, $v20.h3                            ## L:458  |      ^ | u16 tr_codes = clip(vpos_clip, vpos_clip.wwwwWWWW);
  vcl $v29, $v21, $v21.h3                            ## L:458  |    108 | u16 tr_codes = clip(vpos_clip, vpos_clip.wwwwWWWW);
  ldv $v24, 0, 8, $at                                ## L:477  |      ^ | vec16 vviewoff = load(MG_VIEWPORT, 8).xyzwxyzw;
  ldv $v24, 8, 8, $at                                ## L:477  |    109 | vec16 vviewoff = load(MG_VIEWPORT, 8).xyzwxyzw;
  vaddc $v23, $v21, $v14.h1                          ## L:467  |      ^ | vec16 vtmp:ufract = vpos_clip:ufract + vfog_parms:ufract.yyyyYYYY;
  vadd $v22, $v20, $v14.h0                           ## L:468  |    110 | vfog:sint = vpos_clip:sint + vfog_parms:sint.xxxxXXXX;
  srl $fp, $sp, 4                                    ## L:253  |      ^ | u16 codes2 = codes >> 4;
  andi $s0, $sp, 1799                                ## L:233  |    111 | t0 = codes & 0x707;
  ori $sp, $zero, %lo(MG_MATRIX_MV)                  ## L:509  |    112 | u16 addr = MG_MATRIX_MV;
  srl $s1, $s0, 5                                    ## L:234  |    113 | t1 = t0 >> 5;
  vmudn $v29, $v23, $v14.h2                          ## L:470  |      ^ | VTEMP = vtmp:ufract * vfog_parms:sint.zzzzZZZZ;
  vmadh $v22, $v22, $v14.h2                          ## L:471  |    114 | vfog = vfog:sint +* vfog_parms:sint.zzzzZZZZ;
  ldv $v23, 0, 0, $at                                ## L:476  |      ^ | vec16 vviewscale = load(MG_VIEWPORT, 0).xyzwxyzw;
  ldv $v23, 8, 0, $at                                ## L:476  |    115 | vec16 vviewscale = load(MG_VIEWPORT, 0).xyzwxyzw;
  or $t5, $s0, $s1                                   ## L:241  |    116 | result = t0 | t1;
  andi $s0, $fp, 1799                                ## L:233  |    117 | t0 = codes & 0x707;
  cfc2 $fp, $vcc                                     ## L:458  |    118 | u16 tr_codes = clip(vpos_clip, vpos_clip.wwwwWWWW);
  vge $v22, $v00, $v22.h2                            ## L:472  |      ^ | vfog = max(VZERO, vfog.zzzzZZZZ);
  vmudl $v21, $v21, $v23.h3                          ## L:480  |    119 | vpos_clip *= vviewscale:sfract.wwwwWWWW;
  lbu $k1, %lo(LIGHTING_COUNT + 0)                   ## L:434  |      ^ | u8 light_count = load(LIGHTING_COUNT);
  ldv $v06, 0, 48, $sp                               ## L:272  |    120 | m2:ufract = load(address, 0x30).xyzwxyzw;
  vmadm $v20, $v20, $v23.h3                          ## L:480  |      ^ | vpos_clip *= vviewscale:sfract.wwwwWWWW;
  srl $s1, $s0, 5                                    ## L:234  |    121 | t1 = t0 >> 5;
  vmadn $v21, $v00, $v00                             ## L:480  |      ^ | vpos_clip *= vviewscale:sfract.wwwwWWWW;
  ldv $v01, 0, 0, $sp                                ## L:267  |    122 | m0:sint   = load(address, 0x00).xyzwxyzw;
  ldv $v04, 0, 40, $sp                               ## L:270  |    123 | m1:ufract = load(address, 0x28).xyzwxyzw;
  ldv $v02, 0, 32, $sp                               ## L:268  |    124 | m0:ufract = load(address, 0x20).xyzwxyzw;
  vrcph $v25.e3, $v20.e3                             ## L:487  |      ^ | vinvw.w = invert_half(vpos_clip).w;
  or $t6, $s0, $s1                                   ## L:241  |    125 | result = t0 | t1;
  ldv $v06, 8, 48, $sp                               ## L:272  |    126 | m2:ufract = load(address, 0x30).xyzwxyzw;
  vrcpl $v26.e3, $v21.e3                             ## L:487  |      ^ | vinvw.w = invert_half(vpos_clip).w;
  ldv $v01, 8, 0, $sp                                ## L:267  |    127 | m0:sint   = load(address, 0x00).xyzwxyzw;
  vrcph $v25.e3, $v20.e7                             ## L:488  |      ^ | vinvw.W = invert_half(vpos_clip).W;
  vrcpl $v26.e7, $v21.e7                             ## L:488  |    128 | vinvw.W = invert_half(vpos_clip).W;
  andi $s1, $fp, 1799                                ## L:233  |      ^ | t0 = codes & 0x707;
  vrcph $v25.e7, $v00.e7                             ## L:488  |    129 | vinvw.W = invert_half(vpos_clip).W;
  ldv $v03, 0, 8, $sp                                ## L:269  |      ^ | m1:sint   = load(address, 0x08).xyzwxyzw;
  ssv $v20, 6, 16, $s7                               ## L:483  |    130 | @Barrier("st_w0") store(vpos_clip.w, vtx_out0_ptr, 16); ## Barrier: 0x800
  ldv $v07, 0, 24, $sp                               ## L:273  |    131 | m3:sint   = load(address, 0x18).xyzwxyzw;
  ssv $v21, 6, 18, $s7                               ## L:483  |    132 | @Barrier("st_w0") store(vpos_clip.w, vtx_out0_ptr, 16); ## Barrier: 0x800
  srl $s2, $s1, 5                                    ## L:234  |    133 | t1 = t0 >> 5;
  ssv $v20, 14, 16, $t2                              ## L:484  |    134 | @Barrier("st_w1") store(vpos_clip.W, vtx_out1_ptr, 16); ## Barrier: 0x1000
  vmudl $v29, $v21, $v26.h3                          ## L:493  |      ^ | vpos_clip *= vinvw.wwwwWWWW;
  vmadm $v29, $v20, $v26.h3                          ## L:493  |    135 | vpos_clip *= vinvw.wwwwWWWW;
  srl $s0, $fp, 4                                    ## L:260  |      ^ | u16 codes2 = codes >> 4;
  ldv $v08, 0, 56, $sp                               ## L:274  |    136 | m3:ufract = load(address, 0x38).xyzwxyzw;
  ssv $v21, 14, 18, $t2                              ## L:484  |    137 | @Barrier("st_w1") store(vpos_clip.W, vtx_out1_ptr, 16); ## Barrier: 0x1000
  ldv $v03, 8, 8, $sp                                ## L:269  |    138 | m1:sint   = load(address, 0x08).xyzwxyzw;
  vmadn $v21, $v21, $v25.h3                          ## L:493  |      ^ | vpos_clip *= vinvw.wwwwWWWW;
  ldv $v02, 8, 32, $sp                               ## L:268  |    139 | m0:ufract = load(address, 0x20).xyzwxyzw;
  vmadh $v20, $v20, $v25.h3                          ## L:493  |      ^ | vpos_clip *= vinvw.wwwwWWWW;
  ldv $v04, 8, 40, $sp                               ## L:270  |    140 | m1:ufract = load(address, 0x28).xyzwxyzw;
  ldv $v07, 8, 24, $sp                               ## L:273  |    141 | m3:sint   = load(address, 0x18).xyzwxyzw;
  ldv $v05, 0, 16, $sp                               ## L:271  |    142 | m2:sint   = load(address, 0x10).xyzwxyzw;
  vmudh $v29, $v24, $v30.e7                          ## L:497  |      ^ | VTEMP = vviewoff:sint * 1;
  nor $t7, $s1, $s2                                  ## L:248  |    143 | result = t0 ~| t1;
  vmadn $v21, $v21, $v23.v                           ## L:498  |      ^ | vpos_clip = vpos_clip +* vviewscale;
  vmadh $v20, $v20, $v23.v                           ## L:498  |    144 | vpos_clip = vpos_clip +* vviewscale;
  ldv $v08, 8, 56, $sp                               ## L:274  |      ^ | m3:ufract = load(address, 0x38).xyzwxyzw;
  vmudn $v29, $v02, $v15.h0                          ## L:512  |    145 | VTEMP = vmvp0  * vpos.xxxxXXXX;
  ssv $v25, 14, 20, $t2                              ## L:491  |      ^ | @Barrier("st_iw1") store(vinvw.W, vtx_out1_ptr, 20); ## Barrier: 0x4000
  andi $s1, $s0, 1799                                ## L:233  |    146 | t0 = codes & 0x707;
  ldv $v05, 8, 16, $sp                               ## L:271  |    147 | m2:sint   = load(address, 0x10).xyzwxyzw;
  vmadh $v29, $v01, $v15.h0                          ## L:512  |      ^ | VTEMP = vmvp0  * vpos.xxxxXXXX;
  ori $sp, $zero, %lo(LIGHTING_LIGHTS)               ## L:518  |    148 | u16 light_ptr = LIGHTING_LIGHTS;
  vmadn $v29, $v04, $v15.h1                          ## L:513  |      ^ | VTEMP = vmvp1 +* vpos.yyyyYYYY;
  srl $s2, $s1, 5                                    ## L:234  |    149 | t1 = t0 >> 5;
  vmadh $v29, $v03, $v15.h1                          ## L:513  |      ^ | VTEMP = vmvp1 +* vpos.yyyyYYYY;
  vmadn $v29, $v06, $v15.h2                          ## L:514  |    150 | VTEMP = vmvp2 +* vpos.zzzzZZZZ;
  nor $k0, $s1, $s2                                  ## L:248  |      ^ | result = t0 ~| t1;
  ssv $v26, 14, 22, $t2                              ## L:491  |    151 | @Barrier("st_iw1") store(vinvw.W, vtx_out1_ptr, 20); ## Barrier: 0x4000
  vmadh $v29, $v05, $v15.h2                          ## L:514  |      ^ | VTEMP = vmvp2 +* vpos.zzzzZZZZ;
  vmadn $v29, $v08, $v30.e7                          ## L:515  |    152 | vpos = vmvp3 +* 1;
  ssv $v25, 6, 20, $s7                               ## L:490  |      ^ | @Barrier("st_iw0") store(vinvw.w, vtx_out0_ptr, 20); ## Barrier: 0x2000
  vmadh $v15, $v07, $v30.e7                          ## L:515  |    153 | vpos = vmvp3 +* 1;
  beq $k1, $zero, LIGHT_END                          ## L:519  |      ^ | if (light_count == 0) goto LIGHT_END;
  ssv $v26, 6, 22, $s7                               ## L:490  |   *155 | @Barrier("st_iw0") store(vinvw.w, vtx_out0_ptr, 20); ## Barrier: 0x2000
  LIGHT_LOOP:
  ldv $v23, 0, 8, $sp                                ## L:522  |    156 | vec16 vlcol = load(light_ptr, 8).xyzwxyzw;
  lh $fp, 6($sp)                                     ## L:525  |    157 | s16 light_w = load(light_ptr, 6);
  ldv $v24, 0, 0, $sp                                ## L:523  |    158 | vec16 vlpos = load(light_ptr, 0).xyzwxyzw;
  ldv $v24, 8, 0, $sp                                ## L:523  |    159 | vec16 vlpos = load(light_ptr, 0).xyzwxyzw;
  beq $fp, $zero, LABEL_mgfx_0002                    ## L:526  |    160 | if (light_w != 0)
  ldv $v23, 8, 8, $sp                                ## L:522  |   *162 | vec16 vlcol = load(light_ptr, 8).xyzwxyzw;
  vsubc $v24, $v24, $v15.v                           ## L:534  |    163 | vlpos -= vpos;
  vmudh $v02, $v24, $v24.v                           ## L:535  | ***167 | vec32 vsqdist = vlpos * vlpos;
  vsar $v02, COP2_ACC_MD                             ## L:535  |    168 | vec32 vsqdist = vlpos * vlpos;
  vsar $v01, COP2_ACC_HI                             ## L:535  |    169 | vec32 vsqdist = vlpos * vlpos;
  vaddc $v04, $v02, $v02.h1                          ## L:536  |  **172 | vec32 vtmp = vsqdist + vsqdist.yyyyYYYY;
  vadd $v03, $v01, $v01.h1                           ## L:536  |    173 | vec32 vtmp = vsqdist + vsqdist.yyyyYYYY;
  vaddc $v02, $v04, $v02.h2                          ## L:537  |  **176 | vsqdist = vtmp + vsqdist.zzzzZZZZ;
  vadd $v01, $v03, $v01.h2                           ## L:537  |    177 | vsqdist = vtmp + vsqdist.zzzzZZZZ;
  vrsqh $v03.e0, $v01.e0                             ## L:539  | ***181 | vtmp.x = invert_half_sqrt(vsqdist).x;
  vrsql $v04.e0, $v02.e0                             ## L:539  |    182 | vtmp.x = invert_half_sqrt(vsqdist).x;
  vrsqh $v03.e0, $v01.e4                             ## L:540  |    183 | vtmp.X = invert_half_sqrt(vsqdist).X;
  vrsql $v04.e4, $v02.e4                             ## L:540  |    184 | vtmp.X = invert_half_sqrt(vsqdist).X;
  vrsqh $v03.e4, $v00.e0                             ## L:540  |    185 | vtmp.X = invert_half_sqrt(vsqdist).X;
  vmudm $v29, $v24, $v04.h0                          ## L:542  |  **188 | vlpos *= vtmp.xxxxXXXX;
  vmadh $v24, $v24, $v03.h0                          ## L:542  |    189 | vlpos *= vtmp.xxxxXXXX;
  vmudn $v29, $v04, $v23.h3                          ## L:543  |    190 | vec16 vatten = vtmp * vlcol.wwwwWWWW;
  vmadh $v05, $v03, $v23.h3                          ## L:543  |    191 | vec16 vatten = vtmp * vlcol.wwwwWWWW;
  vmulf $v05, $v05, $v05.v                           ## L:544  | ***195 | vatten:sfract *= vatten:sfract;
  vmulf $v23, $v23, $v05.h0                          ## L:545  | ***199 | vlcol:sfract *= vatten:sfract.xxxxXXXX;
  LABEL_mgfx_0002:
  addiu $k1, $k1, 65535                              ## L:568  |      ^ | light_count -= 1;
  addiu $sp, $sp, 16                                 ## L:567  |    200 | light_ptr += 16;
  vmulf $v24, $v24, $v16.v                           ## L:559  |      ^ | vlpos *= vnorm:sfract;
  vmulf $v29, $v23, $v24.h0                          ## L:560  | ***204 | VTEMP = vlcol:sfract  * vlpos:sfract.xxxxXXXX;
  vmacf $v29, $v23, $v24.h1                          ## L:561  |    205 | VTEMP = vlcol:sfract +* vlpos:sfract.yyyyYYYY;
  vmacf $v23, $v23, $v24.h2                          ## L:562  |    206 | vlcol = vlcol:sfract +* vlpos:sfract.zzzzZZZZ;
  vge $v23, $v23, $v00                               ## L:563  | ***210 | vlcol = max(vlcol, VZERO);
  bne $k1, $zero, LIGHT_LOOP                         ## L:569  |      ^ | if (light_count != 0) goto LIGHT_LOOP;
  vadd $v18, $v18, $v23.v                            ## L:565  | ****215 | vrgba:sint += vlcol;
  LIGHT_END:
  ctc2 $t0, $vcc                                     ## L:577  |    216 | set_vcc(fog_mask);
  vmov $v18.e3, $v12.e3                              ## L:573  |      ^ | vrgba.w = vnormmask.w;
  or $t4, $zero, $t2                                 ## L:640  |    217 | prev_out1 = vtx_out1_ptr;
  vmov $v18.e7, $v12.e3                              ## L:574  |      ^ | vrgba.W = vnormmask.w;
  PATCH_COLOR575: vmulf $v18, $v18, $v19.v           ## L:575  | ***221 | @AttrPatch("COLOR:vnop") vrgba:sfract *= vrgba_in:sfract;
  addu $s4, $s4, $t9                                 ## L:641  |      ^ | vtx_in0_ptr += vtx_size2;
  vmrg $v18, $v18, $v22.h2                           ## L:578  | ***225 | vrgba = select(vrgba, vfog.zzzzZZZZ);
  ori $fp, $zero, %lo(MG_MATRIX_MVP)                 ## L:583  |      ^ | u16 addr = MG_MATRIX_MVP;
  or $t3, $zero, $s7                                 ## L:639  |    226 | prev_out0 = vtx_out0_ptr;
  vmudh $v23, $v15, $v15.v                           ## L:587  |      ^ | vec32 vsqdist = vpos * vpos;
  ldv $v07, 8, 24, $fp                               ## L:273  |    227 | m3:sint   = load(address, 0x18).xyzwxyzw;
  vsar $v23, COP2_ACC_MD                             ## L:587  |      ^ | vec32 vsqdist = vpos * vpos;
  vsar $v22, COP2_ACC_HI                             ## L:587  |    228 | vec32 vsqdist = vpos * vpos;
  ldv $v08, 0, 56, $fp                               ## L:274  |      ^ | m3:ufract = load(address, 0x38).xyzwxyzw;
  ldv $v03, 8, 8, $fp                                ## L:269  |  **231 | m1:sint   = load(address, 0x08).xyzwxyzw;
  vaddc $v25, $v23, $v23.h1                          ## L:588  |      ^ | vec32 vtmp = vsqdist + vsqdist.yyyyYYYY;
  addiu $t2, $t2, 80                                 ## L:644  |    232 | vtx_out1_ptr += 80;
  vadd $v24, $v22, $v22.h1                           ## L:588  |      ^ | vec32 vtmp = vsqdist + vsqdist.yyyyYYYY;
  vaddc $v23, $v25, $v23.h2                          ## L:589  |  **235 | vsqdist = vtmp + vsqdist.zzzzZZZZ;
  ldv $v04, 0, 40, $fp                               ## L:270  |      ^ | m1:ufract = load(address, 0x28).xyzwxyzw;
  ldv $v07, 0, 24, $fp                               ## L:273  |    236 | m3:sint   = load(address, 0x18).xyzwxyzw;
  vadd $v22, $v24, $v22.h2                           ## L:589  |      ^ | vsqdist = vtmp + vsqdist.zzzzZZZZ;
  ldv $v06, 8, 48, $fp                               ## L:272  | ***240 | m2:ufract = load(address, 0x30).xyzwxyzw;
  vrsqh $v24.e0, $v22.e0                             ## L:591  |      ^ | vtmp.x = invert_half_sqrt(vsqdist).x;
  vrsql $v25.e0, $v23.e0                             ## L:591  |    241 | vtmp.x = invert_half_sqrt(vsqdist).x;
  ldv $v02, 8, 32, $fp                               ## L:268  |      ^ | m0:ufract = load(address, 0x20).xyzwxyzw;
  vrsqh $v24.e0, $v22.e4                             ## L:592  |    242 | vtmp.X = invert_half_sqrt(vsqdist).X;
  vrsql $v25.e4, $v23.e4                             ## L:592  |    243 | vtmp.X = invert_half_sqrt(vsqdist).X;
  ldv $v02, 0, 32, $fp                               ## L:268  |      ^ | m0:ufract = load(address, 0x20).xyzwxyzw;
  vrsqh $v24.e4, $v00.e0                             ## L:592  |    244 | vtmp.X = invert_half_sqrt(vsqdist).X;
  addiu $s7, $s7, 80                                 ## L:643  |      ^ | vtx_out0_ptr += 80;
  vmudm $v29, $v15, $v25.h0                          ## L:594  |  **247 | vpos *= vtmp.xxxxXXXX;
  addu $t1, $t1, $t9                                 ## L:642  |      ^ | vtx_in1_ptr += vtx_size2;
  vmadh $v15, $v15, $v24.h0                          ## L:594  |    248 | vpos *= vtmp.xxxxXXXX;
  vmulf $v24, $v15, $v16.v                           ## L:597  | ***252 | vec16 vdot = vpos:sfract * vnorm:sfract;
  vadd $v25, $v24, $v24.h1                           ## L:598  | ***256 | vec16 vtmp:sint = vdot + vdot.yyyyYYYY;
  vadd $v24, $v25, $v24.h2                           ## L:599  | ***260 | vdot:sint = vtmp + vdot.zzzzZZZZ;
  ldv $v05, 8, 16, $fp                               ## L:271  |      ^ | m2:sint   = load(address, 0x10).xyzwxyzw;
  ldv $v05, 0, 16, $fp                               ## L:271  |    261 | m2:sint   = load(address, 0x10).xyzwxyzw;
  vor $v25, $v00, $v00                               ## L:604  |      ^ | vec16 vzunit = VZERO;
  vmov $v25.e6, $v12.e3                              ## L:606  |    262 | vzunit.Z = vnormmask.w;
  vlt $v24, $v24, $v00                               ## L:601  |   *264 | vdot = min(vdot, VZERO);
  vsubc $v24, $v00, $v24.v                           ## L:602  | ***268 | vdot = VZERO - vdot;
  vmov $v25.e2, $v12.e3                              ## L:605  |    269 | vzunit.z = vnormmask.w;
  vmulf $v29, $v16, $v24.h0                          ## L:608  |  **272 | VTEMP = vnorm:sfract  * vdot.xxxxXXXX;
  vmacf $v29, $v16, $v24.h0                          ## L:609  |    273 | VTEMP = vnorm:sfract +* vdot.xxxxXXXX;
  vmadh $v29, $v15, $v30.e7                          ## L:610  |    274 | VTEMP = vpos:sint +* 1;
  LOAD_POSITION649: ldv $v15, 8, 0, $t1              ## L:649  |      ^ | @AttrLoader("POSITION") vpos.XYZW = load(vtx_in1_ptr).xyzw;
  vmadh $v29, $v25, $v30.e7                          ## L:611  |    275 | VTEMP = vzunit:sint +* 1;
  vsar $v25, COP2_ACC_MD                             ## L:614  |    276 | vec32 vrefl = get_acc();
  LOAD_NORMAL646: lsv $v16, 0, 0, $s4                ## L:646  |      ^ | @AttrLoader("NORMAL") vnorm.x = load(vtx_in0_ptr).x;
  LOAD_POSITION648: ldv $v15, 0, 0, $s4              ## L:648  |    277 | @AttrLoader("POSITION") vpos.xyzw = load(vtx_in0_ptr).xyzw;
  vsar $v24, COP2_ACC_HI                             ## L:614  |      ^ | vec32 vrefl = get_acc();
  vmudl $v29, $v25, $v25.v                           ## L:616  |  **280 | vsqdist = vrefl * vrefl;
  vmadm $v29, $v24, $v25.v                           ## L:616  |    281 | vsqdist = vrefl * vrefl;
  LOAD_NORMAL647: lsv $v16, 8, 0, $t1                ## L:647  |      ^ | @AttrLoader("NORMAL") vnorm.X = load(vtx_in1_ptr).x;
  ldv $v08, 8, 56, $fp                               ## L:274  |    282 | m3:ufract = load(address, 0x38).xyzwxyzw;
  vmadn $v23, $v25, $v24.v                           ## L:616  |      ^ | vsqdist = vrefl * vrefl;
  vmadh $v22, $v24, $v24.v                           ## L:616  |    283 | vsqdist = vrefl * vrefl;
  vaddc $v27, $v23, $v23.h1                          ## L:617  |  **286 | vec32 vtmp = vsqdist + vsqdist.yyyyYYYY;
  LOAD_COLOR651: llv $v19, 4, 0, $t1                 ## L:651  |      ^ | @AttrLoader("COLOR") vrgba_in.zw = load(vtx_in1_ptr).xy;
  LOAD_COLOR650: llv $v19, 0, 0, $s4                 ## L:650  |    287 | @AttrLoader("COLOR") vrgba_in.xy = load(vtx_in0_ptr).xy;
  vadd $v26, $v22, $v22.h1                           ## L:617  |      ^ | vec32 vtmp = vsqdist + vsqdist.yyyyYYYY;
  vaddc $v23, $v27, $v23.h2                          ## L:618  |  **290 | vsqdist = vtmp + vsqdist.zzzzZZZZ;
  ldv $v01, 8, 0, $fp                                ## L:267  |      ^ | m0:sint   = load(address, 0x00).xyzwxyzw;
  ori $at, $zero, %lo(MG_SCRATCH_MEM)                ## L:630  |    291 | vtexscale = load(MG_SCRATCH_MEM, 0x80);
  vadd $v22, $v26, $v22.h2                           ## L:618  |      ^ | vsqdist = vtmp + vsqdist.zzzzZZZZ;
  vxor $v17, $v00, $v30.e0                           ## L:623  |    292 | vtex = 0x80;
  ldv $v03, 0, 8, $fp                                ## L:269  |      ^ | m1:sint   = load(address, 0x08).xyzwxyzw;
  vrsqh $v26.e0, $v22.e0                             ## L:620  |  **295 | vtmp.x = invert_half_sqrt(vsqdist).x;
  vrsql $v27.e0, $v23.e0                             ## L:620  |    296 | vtmp.x = invert_half_sqrt(vsqdist).x;
  vrsqh $v26.e0, $v22.e4                             ## L:621  |    297 | vtmp.X = invert_half_sqrt(vsqdist).X;
  vrsql $v27.e4, $v23.e4                             ## L:621  |    298 | vtmp.X = invert_half_sqrt(vsqdist).X;
  lqv $v23, 0, 144, $at                              ## L:630  |      ^ | vtexscale = load(MG_SCRATCH_MEM, 0x80);
  vrsqh $v26.e4, $v00.e0                             ## L:621  |    299 | vtmp.X = invert_half_sqrt(vsqdist).X;
  lqv $v22, 0, 128, $at                              ## L:630  |      ^ | vtexscale = load(MG_SCRATCH_MEM, 0x80);
  vmudh $v29, $v17, $v30.e7                          ## L:624  |    300 | VTEMP = vtex:sint * 1;
  ori $at, $zero, %lo(TEXTURING_OFFSET)              ## L:631  |      ^ | vtexoffset.xy = load(TEXTURING_OFFSET).xy;
  vmadl $v29, $v25, $v27.h0                          ## L:625  |   *302 | vtex:sint = vrefl +* vtmp.xxxxXXXX;
  ldv $v01, 0, 0, $fp                                ## L:267  |      ^ | m0:sint   = load(address, 0x00).xyzwxyzw;
  vmadm $v29, $v24, $v27.h0                          ## L:625  |    303 | vtex:sint = vrefl +* vtmp.xxxxXXXX;
  ldv $v06, 0, 48, $fp                               ## L:272  |      ^ | m2:ufract = load(address, 0x30).xyzwxyzw;
  vmadn $v29, $v25, $v26.h0                          ## L:625  |    304 | vtex:sint = vrefl +* vtmp.xxxxXXXX;
  ldv $v04, 8, 40, $fp                               ## L:270  |      ^ | m1:ufract = load(address, 0x28).xyzwxyzw;
  vmadh $v17, $v24, $v26.h0                          ## L:625  |    305 | vtex:sint = vrefl +* vtmp.xxxxXXXX;
  llv $v24, 0, 0, $at                                ## L:631  |      ^ | vtexoffset.xy = load(TEXTURING_OFFSET).xy;
  llv $v24, 8, 0, $at                                ## L:632  |    306 | vtexoffset.XY = load(TEXTURING_OFFSET).xy;
  sltu $at, $s4, $s6                                 ## L:653  | ***310 | if (vtx_in0_ptr < vtx_in_end) goto VERTEX_LOOP;
  vmudh $v29, $v24, $v30.e7                          ## L:636  |      ^ | VTEMP = vtexoffset:sint * 1;
  vmadm $v29, $v17, $v23.v                           ## L:637  |    311 | vtex:sint = vtex:sint +* vtexscale;
  bne $at, $zero, VERTEX_LOOP                        ## L:653  |      ^ | if (vtx_in0_ptr < vtx_in_end) goto VERTEX_LOOP;
  vmadh $v17, $v17, $v22.v                           ## L:637  |   *313 | vtex:sint = vtex:sint +* vtexscale;
  suv $v18, 4, 8, $t4                                ## L:668  |    314 | @Barrier("st_tex1") store_vec_u8(vrgba.X, prev_out1, 8); ## Barrier: 0x80
  suv $v18, 0, 8, $t3                                ## L:667  |    315 | @Barrier("st_tex0") store_vec_u8(vrgba.x, prev_out0, 8); ## Barrier: 0x40
  sdv $v20, 8, 0, $t4                                ## L:660  |    316 | @Barrier("st_c1") @Barrier("st_tr1") store(vpos_clip:sint.XYZW, prev_out1, 0); ## Barrier: 0x30
  slv $v17, 8, 12, $t4                               ## L:671  |    317 | @Barrier("st_tex1") store(vtex.XY, prev_out1, 12); ## Barrier: 0x80
  sb $t6, 6($t4)                                     ## L:663  |    318 | @Barrier("st_c1") store(c1, prev_out1, 6); ## Barrier: 0x10
  slv $v17, 0, 12, $t3                               ## L:670  |    319 | @Barrier("st_tex0") store(vtex.xy, prev_out0, 12); ## Barrier: 0x40
  sdv $v20, 0, 0, $t3                                ## L:659  |    320 | @Barrier("st_c0") @Barrier("st_tr0") store(vpos_clip:sint.xyzw, prev_out0, 0); ## Barrier: 0xC
  sb $k0, 7($t4)                                     ## L:665  |    321 | @Barrier("st_tr1") store(tr1, prev_out1, 7); ## Barrier: 0x20
  sb $t7, 7($t3)                                     ## L:664  |    322 | @Barrier("st_tr0") store(tr0, prev_out0, 7); ## Barrier: 0x8
  j RSPQ_Loop                                        ## L:672  |    323 | }
  sb $t5, 6($t3)                                     ## L:662  |   *325 | @Barrier("st_c0") store(c0, prev_out0, 6); ## Barrier: 0x4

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