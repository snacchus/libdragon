##################################################
# RSP_MAGMA.INC - Include file for magma vertex shaders
#
# Authors: Dennis Heinze <dennisjp.heinze@gmail.com>
##################################################
#
# HOW TO WRITE A VERTEX SHADER:
# 
# 1. Put `#include <rsp_magma.inc>` at the top of your file.
# 2. Define the list of uniforms:
#    * All uniforms must be placed between MgBeginShaderUniforms and MgEndShaderUniforms.
#    * Begin each uniform declaration with MgBeginUniform, specifying a label and the binding number.
#    * Place data directives within the uniform.
#    * End a uniform declaration with MgEndUniform.
#    * Only uniform declarations are permitted between MgBeginShaderUniforms and MgEndShaderUniforms.
#    * Alignment of uniforms is handled automatically.
# 3. Define the list of vertex attributes:
#    * All attributes must be placed between MgBeginVertexInput and MgEndVertexInput.
#    * Begin each attribute declaration with MgBeginVertexAttribute, specifying the input number and whether it is optional.
#    * Specify the list of attribute loaders with MgVertexAttributeLoaders.
#    * Optionally specify a list of patches with MgBeginVertexAttributePatch and MgEndVertexAttributePatch.
#    * End an attribute declaration with MgEndVertexAttribute.
#    * MgVertexAttributeLoaders and MgBeginVertexAttributePatch may only be specified once per attribute.
#    * Between MgBeginVertexAttributePatch and MgEndVertexAttributePatch must be exactly one instruction.
#    * Only attribute declarations are permitted between MgBeginVertexInput and MgEndVertexInput.
# 4. Write the shader code:
#    * All shader code must be put between MgBeginShader and MgEndShader.
#    * No other code outside of those directives is permitted.
#    * Shader code may perform any arbitrary computations, but is expected to load the specified input vertices,
#      process them, and write the processed vertices into the vertex cache at the specified location.
#    * See MgCmd_LoadVertices below for how the input arguments are laid out.
#    * The shader code itself is not called in a loop. It is invoked once per vertex load command.
#      The vertex processing loop must be written manually.
#    * When all vertices have been processed, jump back to RSPQ as you would in any command.
#    * You may define custom functions, but they must be placed between MgBeginShader and MgEndShader as well.
#    * The scalar register in attribute loaders is assumed to point to the start of a vertex. The offset
#      will then be automatically patched so that the labeled instruction loads from the correct offset.
#    * Patches will simply replace the labeled instruction with the instruction specified between MgBeginVertexAttributePatch and MgEndVertexAttributePatch.
#
# Put together, here is an example of a vertex shader file:
#
#   #include <rsp_magma.inc>
#   MgBeginShaderUniforms
#       MgBeginUniform UNIFORMLABEL0, 0
#           ...
#       MgEndUniform
#       MgBeginUniform UNIFORMLABEL1, 1
#           ...
#       MgEndUniform
#       ...
#   MgEndShaderUniforms
#   
#   MgBeginVertexInput
#       MgBeginVertexAttribute 0, 0
#           MgVertexAttributeLoaders LOADER0, LOADER1
#       MgEndVertexAttribute
#       MgBeginVertexAttribute 1, 1
#           MgVertexAttributeLoaders LOADER2, LOADER3
#           MgBeginVertexAttributePatch PATCH0
#             vnop
#           MgEndVertexAttributePatch
#       MgEndVertexAttribute
#       ...
#   MgEndVertexInput
#   
#   MgBeginShader
#       ...
#       LOADER0: ldv $v01.e0, 0,s0
#       LOADER1: ldv $v01.e4, 0,s1
#       ...
#       PATCH0: vmulf $v03, $v01, $v20
#       ...
#   MgEndShader
#
##################################################

#include <rsp_queue.inc>
#include <rsp_magma_state.inc>

#define TRIANGLE_SIZE       0xB0

.macro MgBeginShaderUniforms
    .section .meta.mg_uniforms
_MG_META_UNIFORMS:
    .equ _mg_uniform_count, 0
    .data

    RSPQ_BeginSavedState
    
    .align 3
    MG_VERTEX_CACHE:            .dcb.b  MG_VERTEX_CACHE_COUNT * MG_VTX_SIZE
    MG_VERTEX_CACHE_END:        .dcb.b  MG_VTX_SIZE     # Padding for overflow in case of odd-numbered load count

    .align 4
MG_STATE:
    _MgState 1

    .align 3
_MG_VTX_SHADER_UNIFORMS:
.endm

.macro MgEndShaderUniforms
    .align 3
_MG_VTX_SHADER_UNIFORMS_END:
    RSPQ_EndSavedState
.endm

.equ _mg_defining_uniform, 0

.macro MgBeginUniform name binding
    .ifne _mg_defining_uniform
        .error "MgBeginUniform must not be preceded by another MgBeginUniform"
        .exitm
    .endif
    .equ _mg_defining_uniform, 1

    .equ _mg_uniform_count, _mg_uniform_count+1

    .section .meta.mg_uniforms
    .long \binding
    .long \name - _MG_VTX_SHADER_UNIFORMS
    .data
    .align 3
\name:
.endm

.macro MgEndUniform
    .ifeq _mg_defining_uniform
        .error "MgEndUniform must be preceded by MgBeginUniform"
        .exitm
    .endif
    .equ _mg_defining_uniform, 0

    .section .meta.mg_uniforms
    .long _MG_UNIFORM_END\@ - _MG_VTX_SHADER_UNIFORMS
    .data
    .align 3
_MG_UNIFORM_END\@ :
.endm

# Defines the uniform region using the maximum allowable size, but filled with zeroes.
# This is needed to make space for uniforms once in the initial overlay.
# Whenever shaders are loaded, they will be reading/writing from that area automatically.
.macro _MgDefineUniformRegion
    MgBeginShaderUniforms
        .fill MG_MAX_UNIFORMS_SIZE
    MgEndShaderUniforms
.endm

.macro MgBeginVertexInput
    .section .meta.mg_attributes
_MG_META_ATTRIBUTES:
    .equ _mg_attribute_count, 0
.endm

.macro MgEndVertexInput
.endm

.macro MgBeginVertexAttribute input is_optional=0
    .equ _mg_attribute_count, _mg_attribute_count + 1

    .equ _mg_attribute_loader_count, 0
    .equ _mg_attribute_patches_count, 0

    .subsection 0
    .long \input
    .long \is_optional
    .long _MG_ATTRIBUTE_LOADERS\input - _MG_META_ATTRIBUTES
    .long _MG_ATTRIBUTE_PATCHES\input - _MG_META_ATTRIBUTES

    .subsection 1
_MG_ATTRIBUTE_LOADERS\input:

    .subsection 2
_MG_ATTRIBUTE_PATCHES\input:
.endm

.macro MgEndVertexAttribute
    .subsection 0
    .long _mg_attribute_loader_count
    .long _mg_attribute_patches_count
.endm

.macro _MgAttrLoader first rest:vararg
    .ifnb \first
        .equ _mg_attribute_loader_count, _mg_attribute_loader_count + 1
        .long \first - _MG_OVERLAY
        _MgAttrLoader \rest
    .endif
.endm

.macro MgVertexAttributeLoaders loaders:vararg
    .subsection 1
    _MgAttrLoader \loaders
.endm

.macro MgBeginVertexAttributePatch address
    .subsection 2
    .equ _mg_attribute_patches_count, _mg_attribute_patches_count + 1
    .long \address - _MG_OVERLAY
.endm

.macro MgEndVertexAttributePatch
.endm

.macro MgBeginShader
    .section .meta
_MG_META_START:
    .long _mg_uniform_count
    .long _MG_META_UNIFORMS - _MG_META_START
    .long _mg_attribute_count
    .long _MG_META_ATTRIBUTES - _MG_META_START
    _MgBeginShader
.endm

.macro _MgBeginShader
    .section .text.mg_overlay
    .align 3
_MG_OVERLAY:

_MG_CLIPPING:
    # Jump to the actual bootstrapper.
    # This piece of code is kept constant, so that _MG_VTX_SHADER is always at the same address.
    j Mg_Clipping
    nop

_MG_VTX_SHADER:
.endm

.macro MgEndShader
    # Place the clipping code bootstrapper in each shader so it can get loaded when required.
Mg_Clipping:
    # Bootstrap the clipping code.
    lw s0, %lo(MG_CLIPPING_TEXT)
    lw t0, %lo(MG_CLIPPING_TEXT_SIZE)
    jal_and_j Mg_LoadOverlay, _MG_CLIPPING
.endm

# Implementation of the shader code bootstrapper
.macro _MgBootstrapShader
    jal_and_j Mg_LoadShader, _MG_VTX_SHADER
.endm


    .data

	RSPQ_BeginOverlayHeader
        RSPQ_DefineCommand MgCmd_SetByte,       8
        RSPQ_DefineCommand MgCmd_SetShort,      8
        RSPQ_DefineCommand MgCmd_SetWord,       8
        RSPQ_DefineCommand MgCmd_SetQuad,       20
        RSPQ_DefineCommand MgCmd_SetShader,     8
        RSPQ_DefineCommand MgCmd_LoadVertices,  8
        RSPQ_DefineCommand MgCmd_DrawIndices,   8
        RSPQ_DefineCommand MgCmd_DrawEnd,       4
        RSPQ_DefineCommand MgCmd_LoadUniform,   8
        RSPQ_DefineCommand MgCmd_LoadUniform,   MG_INLINE_UNIFORM_HEADER + 8
        RSPQ_DefineCommand MgCmd_LoadUniform,   MG_INLINE_UNIFORM_HEADER + 16
        RSPQ_DefineCommand MgCmd_LoadUniform,   MG_INLINE_UNIFORM_HEADER + 32
        RSPQ_DefineCommand MgCmd_LoadUniform,   MG_INLINE_UNIFORM_HEADER + 64
        RSPQ_DefineCommand MgCmd_LoadUniform,   MG_INLINE_UNIFORM_HEADER + 128
        RSPQ_DefineCommand MgCmd_LoadUniform,   248 # TODO: get rid of magic number
        RSPQ_DefineCommand MgCmd_MatrixStack,   8
	RSPQ_EndOverlayHeader

    .align 4
    .ascii "Dragon RSP Magma"
    .ascii "Code by snacchus"

    .align 4
MG_NORMAL_MASK:                 .half   0xF800, 0x07E0, 0x001F, 0x7FFF, 1, 1<<5, 1<<11, 0
MG_CLIP_CACHE_OFFSETS:          .half   2,4,6,8,10,12,14,16,18

MG_CLIP_PLANES:              
    .half 1, 0, 0,  1
    .half 0, 1, 0,  1
    .half 0, 0, 1,  1
    .half 1, 0, 0, -1
    .half 0, 1, 0, -1
    .half 0, 0, 1, -1

MG_CLIPPING_TEXT:               .word   0
MG_CLIPPING_TEXT_SIZE:          .word   0

    .bss
    .align 4
MG_SCRATCH_MEM:
MG_CLIP_CACHE_USED:             .dcb.w  16

MG_CLIP_CACHE:                  .dcb.b  MG_VTX_SIZE * MG_CLIP_CACHE_SIZE
MG_CLIP_CACHE_END:

MG_CLIP_LIST0:                  .dcb.w  MG_CLIP_CACHE_SIZE
MG_CLIP_LIST1:                  .dcb.w  MG_CLIP_CACHE_SIZE

    .align 3
MG_OUTPUT_BUFFER:               .dcb.b  TRIANGLE_SIZE * 2
    .text

    #############################################################
    # MgCmd_SetByte
    #############################################################
    .func MgCmd_SetByte
MgCmd_SetByte:
    jr ra
    sb a1, %lo(MG_STATE)(a0)
    .endfunc

    #############################################################
    # MgCmd_SetShort
    #############################################################
    .func MgCmd_SetShort
MgCmd_SetShort:
    jr ra
    sh a1, %lo(MG_STATE)(a0)
    .endfunc

    #############################################################
    # MgCmd_SetWord
    #############################################################
    .func MgCmd_SetWord
MgCmd_SetWord:
    jr ra
    sw a1, %lo(MG_STATE)(a0)
    .endfunc

    #############################################################
    # MgCmd_SetQuad
    #############################################################
    .func MgCmd_SetQuad
MgCmd_SetQuad:
    addi s0, rspq_dmem_buf_ptr, %lo(RSPQ_DMEM_BUFFER)
    lqv $v01, -0x10,s0
    lrv $v01,  0x00,s0
    addi a0, %lo(MG_STATE)
    jr ra
    sqv $v01,  0x00,a0
    .endfunc

    #############################################################
    # MgCmd_LoadUniform
    # ARGS:
    #   a0: RDRAM pointer
    #   a1: Bit 31..16: Size
    #       Bit 15..0: Offset into _MG_VTX_SHADER_UNIFORMS
    #############################################################
    .func MgCmd_LoadUniform
MgCmd_LoadUniform:
    move s0, a0
    addi s4, a1, %lo(_MG_VTX_SHADER_UNIFORMS)
    j DMAIn
    srl t0, a1, 16
    
    .endfunc

    .func Mg_MatrixMult
Mg_MatrixMult:
    #define lhs          s4
    #define rhs          s1
    #define dst          s2
    #define v___         $v29
    #define vrhs01_i     $v01
    #define vrhs01_f     $v02
    #define vrhs23_i     $v03
    #define vrhs23_f     $v04
    #define vlhs0_i      $v05
    #define vlhs0_f      $v06
    #define vlhs1_i      $v07
    #define vlhs1_f      $v08
    #define vlhs2_i      $v19
    #define vlhs2_f      $v10
    #define vlhs3_i      $v11
    #define vlhs3_f      $v12

    lqv vrhs01_i, 0x00,rhs
    lqv vrhs01_f, 0x20,rhs
    lqv vrhs23_i, 0x10,rhs
    lqv vrhs23_f, 0x30,rhs

    ldv vlhs0_i.e0,  0x00,lhs
    ldv vlhs0_i.e4,  0x00,lhs
    ldv vlhs1_i.e0,  0x08,lhs
    ldv vlhs1_i.e4,  0x08,lhs
    ldv vlhs2_i.e0,  0x10,lhs
    ldv vlhs2_i.e4,  0x10,lhs
    ldv vlhs3_i.e0,  0x18,lhs
    ldv vlhs3_i.e4,  0x18,lhs
    ldv vlhs0_f.e0,  0x20,lhs
    ldv vlhs0_f.e4,  0x20,lhs
    ldv vlhs1_f.e0,  0x28,lhs
    ldv vlhs1_f.e4,  0x28,lhs
    ldv vlhs2_f.e0,  0x30,lhs
    ldv vlhs2_f.e4,  0x30,lhs
    ldv vlhs3_f.e0,  0x38,lhs
    ldv vlhs3_f.e4,  0x38,lhs

    vmudl v___,     vlhs0_f, vrhs01_f.h0
    vmadm v___,     vlhs0_i, vrhs01_f.h0
    vmadn v___,     vlhs0_f, vrhs01_i.h0
    vmadh v___,     vlhs0_i, vrhs01_i.h0

    vmadl v___,     vlhs1_f, vrhs01_f.h1
    vmadm v___,     vlhs1_i, vrhs01_f.h1
    vmadn v___,     vlhs1_f, vrhs01_i.h1
    vmadh v___,     vlhs1_i, vrhs01_i.h1

    vmadl v___,     vlhs2_f, vrhs01_f.h2
    vmadm v___,     vlhs2_i, vrhs01_f.h2
    vmadn v___,     vlhs2_f, vrhs01_i.h2
    vmadh v___,     vlhs2_i, vrhs01_i.h2

    vmadl v___,     vlhs3_f, vrhs01_f.h3
    vmadm v___,     vlhs3_i, vrhs01_f.h3
    vmadn vrhs01_f, vlhs3_f, vrhs01_i.h3
    vmadh vrhs01_i, vlhs3_i, vrhs01_i.h3

    vmudl v___,     vlhs0_f, vrhs23_f.h0
    vmadm v___,     vlhs0_i, vrhs23_f.h0
    vmadn v___,     vlhs0_f, vrhs23_i.h0
    vmadh v___,     vlhs0_i, vrhs23_i.h0

    vmadl v___,     vlhs1_f, vrhs23_f.h1
    vmadm v___,     vlhs1_i, vrhs23_f.h1
    vmadn v___,     vlhs1_f, vrhs23_i.h1
    vmadh v___,     vlhs1_i, vrhs23_i.h1

    vmadl v___,     vlhs2_f, vrhs23_f.h2
    vmadm v___,     vlhs2_i, vrhs23_f.h2
    vmadn v___,     vlhs2_f, vrhs23_i.h2
    vmadh v___,     vlhs2_i, vrhs23_i.h2

    vmadl v___,     vlhs3_f, vrhs23_f.h3
    vmadm v___,     vlhs3_i, vrhs23_f.h3
    vmadn vrhs23_f, vlhs3_f, vrhs23_i.h3
    vmadh vrhs23_i, vlhs3_i, vrhs23_i.h3

    sqv vrhs01_i, 0x00,dst
    sqv vrhs01_f, 0x20,dst
    sqv vrhs23_i, 0x10,dst
    jr ra
    sqv vrhs23_f, 0x30,dst

    #undef v___
    #undef vrhs01_i
    #undef vrhs01_f
    #undef vrhs23_i
    #undef vrhs23_f
    #undef vlhs0_i
    #undef vlhs0_f
    #undef vlhs1_i
    #undef vlhs1_f
    #undef vlhs2_i
    #undef vlhs2_f
    #undef vlhs3_i
    #undef vlhs3_f
    .endfunc

    #############################################################
    # MgCmd_MatrixStack
    # ARGS:
    #   a0: Matrix RDRAM pointer
    #   a1: Bit 31: Load flag
    #       Bit 30: Multiply flag
    #       Bit 29: Proj flag
    #       Bit 15..0: Stack advance
    #############################################################
    .func MgCmd_MatrixStack
MgCmd_MatrixStack:
    #define stack_advance   v0
    #define stack_ptr       s0
    #define is_proj         t6
    #define multiply        t7
    #define current_ptr     s1
    #define mult_lhs        s4
    #define mult_rhs        s1
    #define mult_dst        s2
    #define normal_ptr      s3
    #define norm_end        s5

    lh stack_advance, CMD_ADDR(6, 8)
    lw stack_ptr, %lo(MG_MATRIX_PTR)
    
    # The current matrix is MG_MATRIX_MV by default. If the proj flag is set, it's MG_MATRIX_P instead.
    and is_proj, a1, MG_MTX_STACK_FLAG_PROJ
    beqz is_proj, 1f
    li current_ptr, %lo(MG_MATRIX_MV)
    li current_ptr, %lo(MG_MATRIX_P)
1:
    move s4, current_ptr
    # Save current matrix to stack if stack advance is greater than zero (push)
    sub t5, zero, stack_advance
    bltzal t5, DMAOutAsync
    li t0, DMA_SIZE(MG_MATRIX_SIZE, 1)

    # Load current matrix from stack if stack advance is less than zero (pop)
    bltzal stack_advance, DMAInAsync
    add stack_ptr, stack_advance

    # If load flag is not set, skip ahead to updating mvp
    bgez a1, update_secondary_matrices
    sw stack_ptr, %lo(MG_MATRIX_PTR)

    # If we are multiplying, load matrix to scratch space. Otherwise, we can just overwrite the current matrix directly.
    and multiply, a1, MG_MTX_STACK_FLAG_MULT
    beqz multiply, 1f
    move s0, a0
    li s4, %lo(MG_SCRATCH_MEM)
1:

    # Load matrix from the address specified by the command
    jal DMAIn
    move mult_dst, current_ptr

    # Mulitply loaded matrix with current matrix if multiply flag is set
    bnez multiply, Mg_MatrixMult
    li ra, %lo(update_secondary_matrices)
    
update_secondary_matrices:
    # Update normal matrix (only if current matrix is MV, since P doesn't affect the normal matrix)
    bnez is_proj, 1f
    addiu norm_end, current_ptr, 0x18

    # Normalize the first three columns of the MV matrix as an approximation for the normal matrix (inverse transpose of MV)
    #define vmvi        $v01
    #define vmvf        $v02
    #define vinvleni    $v03
    #define vinvlenf    $v04
    #define vtmpi       $v05
    #define vtmpf       $v06
    #define v___        $v29

    li normal_ptr, %lo(MG_MATRIX_NORMAL)

normalize_mv_loop:
    ldv vmvi, 0x00,current_ptr
    ldv vmvf, 0x20,current_ptr

    vmadl v___,     vmvf, vmvf
    vmadm v___,     vmvi, vmvf
    vmadn vinvlenf, vmvf, vmvi
    vmadh vinvleni, vmvi, vmvi

    vaddc vtmpf,    vinvlenf, vinvlenf.e1
    vadd  vtmpi,    vinvleni, vinvleni.e1
    vaddc vinvlenf, vtmpf,    vinvlenf.e2
    vadd  vinvleni, vtmpi,    vinvleni.e2

    vrsqh v___.e0,     vinvleni.e0
    vrsql vinvlenf.e0, vinvlenf.e0
    vrsqh vinvleni.e0, vzero.e0

    vmadl v___, vmvf, vinvlenf.e0
    vmadm v___, vmvi, vinvlenf.e0
    vmadn vmvf, vmvf, vinvleni.e0
    vmadh vmvi, vmvi, vinvleni.e0

    sdv vmvf, 0x00,normal_ptr

    addiu current_ptr, 0x8
    blt current_ptr, norm_end, normalize_mv_loop
    addiu normal_ptr,  0x8

1:
    # Update MVP matrix
    li mult_lhs, %lo(MG_MATRIX_P)
    li mult_rhs, %lo(MG_MATRIX_MV)
    li mult_dst, %lo(MG_MATRIX_MVP)
    jal_and_j Mg_MatrixMult, RSPQ_Loop
    .endfunc

    #############################################################
    # MgCmd_SetShader
    # ARGS:
    #   a0: RDRAM pointer to shader ucode text
    #   a1: shader text size
    #############################################################
    .func MgCmd_SetShader
MgCmd_SetShader:
    # TODO: Adjust size of saved data in case the shader uses less DMEM for uniforms.
    #       In theory this could be done by overwriting the state size in the overlay header.
    #       However, this could be problematic because of the profiler buffer that is automatically generated at the end of the state.
    #       There are two potential fixes:
    #       1) Disable this optimization when profiling is enabled.
    #       2) Move the profiler buffer to the beginning of the saved state.
    #       Provided it doesn't break anything, the second option would be preferred.
    sw a0, %lo(MG_SHADER_TEXT)
    sw a1, %lo(MG_SHADER_TEXT_SIZE)
    # fallthrough
    .endfunc

    .func Mg_LoadShader
Mg_LoadShader:
    lw s0, %lo(MG_SHADER_TEXT)
    lw t0, %lo(MG_SHADER_TEXT_SIZE)
    # fallthrough
    .endfunc

    .func Mg_LoadOverlay
Mg_LoadOverlay:
    j DMAIn
    li s4, %lo(_MG_OVERLAY)
    .endfunc

    #############################################################
    # MgCmd_LoadVertices
    # ARGS:
    #   a0: Bit 31..24: Command id
    #       Bit 23..0:  Vertex buffer offset
    #   a1: Bit 31..16: Cache offset
    #       Bit 15..0:  Vertex count
    #############################################################
    .func MgCmd_LoadVertices
MgCmd_LoadVertices:
    # We can't fall through here because RDPQ_Triangle_Send_Async etc. is always placed after the .text segment
    # and we therefore need to put the vertex shader into it's own segment to force it being placed at the end.
    # That means we can't register the command with the shader's address directly because it is not in the .text segment.
    j _MG_VTX_SHADER
    nop
    .endfunc

    #############################################################
    # MgCmd_DrawIndices
    # 
    # ARGS:
    #   a0: Bit 31..24: Command id
    #       Bit 15..0:  Index 0
    #   a1: Bit 31..16: Index 1
    #       Bit 15..0:  Index 2
    #############################################################
    .func MgCmd_DrawIndices
MgCmd_DrawIndices:
    #define vtx1            a0
    #define vtx2            a2
    #define vtx3            a1
    srl a2, a1, 16
    addi s1, rspq_dmem_buf_ptr, %lo(RSPQ_DMEM_BUFFER) - 6
    move s2, s1
    lbu v0, %lo(MG_CULL_MODE)
    lbu t7, %lo(MG_OUTPUT_OFFSET)
    li sp, %lo(RSPQ_Loop)
    lhu a3, %lo(MG_TRI_CMD)
    jal RDPQ_Triangle_Send_Async
    addi s3, t7, %lo(MG_OUTPUT_BUFFER)

    xor t7, TRIANGLE_SIZE
    j RSPQ_Loop
    sb t7, %lo(MG_OUTPUT_OFFSET)
    #undef vtx1
    #undef vtx2
    #undef vtx3
    .endfunc

RDPQ_Triangle_Cull:
    jr sp
    nop

    #############################################################
    # MgCmd_DrawEnd
    #############################################################
    .func MgCmd_DrawEnd
MgCmd_DrawEnd:
    j RDPQ_Triangle_Send_End
    sb zero, %lo(MG_OUTPUT_OFFSET)
    .endfunc

#define RDPQ_TRIANGLE_VTX1      a0
#define RDPQ_TRIANGLE_VTX2      a2
#define RDPQ_TRIANGLE_VTX3      a1
#define RDPQ_TRIANGLE_TRICMD    a3
#define RDPQ_TRIANGLE_VTX1_DMEM 0,s1
#define RDPQ_TRIANGLE_VTX2_DMEM 2,s2
#define RDPQ_TRIANGLE_VTX3_DMEM 4,s2
#define RDPQ_Triangle_Clip      _MG_CLIPPING
#include "rsp_rdpq.inc"
