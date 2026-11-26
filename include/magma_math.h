/**
 * @file magma_math.h
 * @author Dennis Heinze <dennis.heinze@mailbox.org>
 * @brief Math helper functions for magma
 * @ingroup magma
 */

#ifndef __MAGMA_MATH
#define __MAGMA_MATH

#include "preview.h"
#include "fgeom.h"
#include "magma_types.h"

#ifdef __cplusplus
extern "C" {
#endif

/**
 * @brief Converts a 4x4 matrix to a RSP-compatible format.
 * @preview
 * 
 * @see #fm_mat4_t
 * @see #mg_matrix_t
 */
LIBDRAGON_PREVIEW_API
void mg_matrix_convert(mg_matrix_t *out, fm_mat4_t *mat);

/**
 * @brief Create a magma-compatible perspective projection matrix.
 * @preview
 * 
 * The resulting view space coordinate system is right handed, with positive X pointing right,
 * positive Y pointing up, and positive Z pointing towards the camera (out of the screen).
 */
LIBDRAGON_PREVIEW_API
void mg_mat4_perspective(fm_mat4_t *out, float fovy, float aspect, float z_near, float z_far);

/**
 * @brief Create a magma-compatible orthographic projection matrix.
 * @preview
 * 
 * The resulting view space coordinate system is right handed, with positive X pointing right,
 * positive Y pointing up, and positive Z pointing towards the camera (out of the screen).
 */
LIBDRAGON_PREVIEW_API
void mg_mat4_ortho(fm_mat4_t *out, float l, float r, float b, float t, float n, float f);

#ifdef __cplusplus
}
#endif

#endif
