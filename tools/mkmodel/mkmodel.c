/*
    mkmodel: convert glTF 2.0 models into the mgfx format for libdragon
    Written by Dennis Heinze <dennisjp.heinze@gmail.com>

    This tool is part of the Libdragon SDK.

    This is free and unencumbered software released into the public domain.

    For more information, please refer to <http://unlicense.org/>
*/
#define _GNU_SOURCE
#include <stdio.h>
#include <stdbool.h>
#include <stdint.h>
#include <math.h>
#include "../common/binout.c"
#include "../common/binout.h"
#include "../common/polyfill.h"
#include "../common/subprocess.h"
#include "../common/utils.h"

// Compression library
#include <sys/stat.h>
#include "../common/assetcomp.h"

#include "../../src/magma/mgfx_model_internal.h"
#include "../../src/catmull.h"


#define CGLTF_IMPLEMENTATION
#include "convert_mesh.h"

#define ANIM_MAX_FPS 60.0f

#define RSP_PRECISION       (1.0f/65536.0f)
#define POS_SCALE           (1<<6)

#define MIN_KEYFRAME_DT (1.0f/80.0f)

typedef struct gltf_keyframe_s {
    float time;
    float time_req;
    float data[4];
} gltf_keyframe_t;

typedef struct gltf_keyframe_samples_s {
    gltf_keyframe_t *keyframes;
    size_t num_keyframes;
} gltf_keyframe_samples_t;

typedef struct gltf_anim_channel_s {
    float *time;
    float *output;
    float output_min[4];
    float output_max[4];
    float max_error;
    gltf_keyframe_samples_t samples;
    size_t out_count;
    size_t out_num_components;
    size_t num_keyframes;
    cgltf_interpolation_type interpolation;
    cgltf_animation_path_type target_path;
    size_t node_index;
} gltf_anim_channel_t;

typedef struct ordered_keyframe_s {
    size_t orig_index;
    mgfx_keyframe_t keyframe;
} ordered_keyframe_t;

typedef struct ordered_keyframe_array_s {
    uint32_t count;
    ordered_keyframe_t *data;
} ordered_keyframe_array_t;

int flag_anim_stream = 1;
int flag_verbose = 0;
const char *n64_inst = NULL;

void print_args( char * name )
{
    fprintf(stderr, "mkmodel -- Convert glTF 2.0 models into the mgfx format for libdragon\n\n");
    fprintf(stderr, "Usage: %s [flags] <input files...>\n", name);
    fprintf(stderr, "\n");
    fprintf(stderr, "Command-line flags:\n");
    fprintf(stderr, "   -o/--output <dir>       Specify output directory (default: .)\n");
    fprintf(stderr, "   --anim-no-stream        Disable animation streaming\n");
    fprintf(stderr, "   -c/--compress <level>   Compress output files (default: %d)\n", DEFAULT_COMPRESSION);
    fprintf(stderr, "   -v/--verbose            Verbose output\n");
    fprintf(stderr, "\n");
}

mgfx_model_t* mgfx_alloc()
{
    mgfx_model_t *model = calloc(1, sizeof(mgfx_model_t));
    memcpy(model->id, MGFX_MODEL_ID, sizeof(model->id));
    model->version = MGFX_MODEL_VERSION;
    return model;
}

void node_free(mgfx_node_data_t *node)
{
    if(node->name) {
        free(node->name);
    }
    if(node->children_indices) {
        free(node->children_indices);
    }
}

void anim_free(mgfx_animation_t *anim)
{
    if(anim->name) {
        free(anim->name);
    }
    if(anim->tracks) {
        free(anim->tracks);
    }
    if(anim->keyframes) {
        free(anim->keyframes);
    }
}

void mgfx_free(mgfx_model_t *model)
{
    for (size_t i = 0; i < model->nodes_count; i++) {
        node_free(&model->nodes[i]);
    }  
    for (size_t i = 0; i < model->meshes_count; i++) {
        mesh_free(&model->meshes[i]);
    }
    for (size_t i = 0; i < model->animations_count; i++) {
        anim_free(&model->animations[i]);
    }
    for (size_t i = 0; i < model->materials_count; i++) {
        free(model->materials[i]);
    }
    if (model->meshes) {
        free(model->meshes);
    }
    if (model->skins) {
        free(model->skins);
    }
    if (model->nodes) {
        free(model->nodes);
    }
    if (model->animations) {
        free(model->animations);
    }
    if (model->materials) {
        free(model->materials);
    }
    if (model->matdb) {
        free(model->matdb);
    }
    free(model);
}

void mgfx_write_header(mgfx_model_t *model, FILE *out)
{
    fwrite(MGFX_MODEL_ID, MGFX_MODEL_ID_LEN, 1, out);
    w8(out, model->version);
    w32(out, model->meshes_count);
    w32_placeholderf(out, "meshes");
    w32(out, model->nodes_count);
    w32_placeholderf(out, "nodes");
    w32(out, model->root_node_index);
    w32(out, model->max_node_depth);
    w32(out, model->materials_count);
    w32_placeholderf(out, "materials");
    w32_placeholderf(out, "matdb");
    w32(out, model->matdb_size);
    w32(out, model->animations_count);
    w32_placeholderf(out, "animations");
    w32(out, model->skins_count);
    w32_placeholderf(out, "skins");
    if(flag_anim_stream) { // animation_stream
        w32(out, 1);
    } else {
        w32(out, 0);
    }
    w32(out, 0); // state
}

void mgfx_write_meshes(mgfx_model_t *model, FILE *out)
{
    walign(out, 4);
    placeholder_set(out, "meshes");
    for (uint32_t i = 0; i < model->meshes_count; i++) {
        mgfx_mesh_t *mesh = &model->meshes[i];
        w32_placeholderf(out, "mesh_name%d", i);
        w32(out, mesh->submesh_count);
        w32_placeholderf(out, "submeshes%d", i);
    }

    for (uint32_t i = 0; i < model->meshes_count; i++) {
        mgfx_mesh_t *mesh = &model->meshes[i];
        placeholder_set(out, "submeshes%d", i);
        for(uint32_t j = 0; j < mesh->submesh_count; j++) {
            mgfx_submesh_t *submesh = &mesh->submeshes[j];
            w32(out, submesh->vertex_layout.stride);
            w32(out, submesh->vertex_layout.attribute_count);
            w32_placeholderf(out, "vtx_attributes%d_%d", i, j);

            w32(out, submesh->primitive_topology);
            w8(out, submesh->primitive_restart_enabled);

            walign(out, sizeof(submesh->vertices_count));
            w32(out, submesh->vertices_count);
            w32(out, submesh->indices_count);
            w32_placeholderf(out, "vertices%d_%d", i, j);
            if (submesh->indices != NULL) {
                w32_placeholderf(out, "indices%d_%d", i, j);
            } else {
                w32(out, 0);
            }
            if (submesh->mtx_indices != NULL) {
                w32_placeholderf(out, "mtx_indices%d_%d", i, j);
            } else {
                w32(out, 0);
            }
            w32(out, submesh->material_index);
        }
    }

    for (uint32_t i = 0; i < model->meshes_count; i++) {
        mgfx_mesh_t *mesh = &model->meshes[i];
        for(uint32_t j = 0; j < mesh->submesh_count; j++) {
            mgfx_submesh_t *submesh = &mesh->submeshes[j];
            walign(out, sizeof(uint32_t));
            placeholder_set(out, "vtx_attributes%d_%d", i, j);
            for (size_t j = 0; j < submesh->vertex_layout.attribute_count; j++) {
                mg_vertex_attribute_t *attr = &submesh->vertex_layout.attributes[j];
                w32(out, attr->input);
                w32(out, attr->offset);
            }
            size_t vertices_size = submesh->vertex_layout.stride * submesh->vertices_count;
            walign(out, 8);
            placeholder_set(out, "vertices%d_%d", i, j);
            fwrite(submesh->vertices, vertices_size, 1, out);

            if (submesh->indices_count > 0) {
                walign(out, sizeof(uint16_t));
                placeholder_set(out, "indices%d_%d", i, j);
                for (size_t j = 0; j < submesh->indices_count; j++)
                {
                    w16(out, submesh->indices[j]);
                }
            }

            if (submesh->mtx_indices != NULL) {
                placeholder_set(out, "mtx_indices%d_%d", i, j);
                fwrite(submesh->mtx_indices, submesh->vertices_count, 1, out);
            }
        }
    }

    for (uint32_t i = 0; i < model->meshes_count; i++) {
        mgfx_mesh_t *mesh = &model->meshes[i];
        if (mesh->name) {
            placeholder_set(out, "mesh_name%d", i);
            fwrite(mesh->name, strlen(mesh->name)+1, 1, out);
        }
    }
}

void write_node_transform(mgfx_transform_t *transform, FILE *out)
{
    for(int i = 0; i < 3; i++) {
        wf32approx(out, transform->position.v[i], RSP_PRECISION);
    }
    for(int i = 0; i < 4; i++) {
        wf32approx(out, transform->rotation.v[i], RSP_PRECISION);
    }
    for(int i = 0; i < 3; i++) {
        wf32approx(out, transform->scale.v[i], RSP_PRECISION);
    }
}

void mgfx_write_node(mgfx_node_data_t *node, FILE *out, uint32_t index)
{
    w32_placeholderf(out, "node%d_name", index);
    w32(out, node->parent_index);
    w32(out, node->children_count);
    w32_placeholderf(out, "node%d_children", index);
    w32(out, node->mesh_index);
    w32(out, node->skin_index);
    write_node_transform(&node->transform, out);
}

void mgfx_write_nodes(mgfx_model_t *model, FILE *out)
{
    walign(out, 4);
    placeholder_set(out, "nodes");
    for(uint32_t i = 0; i < model->nodes_count; i++) {
        mgfx_write_node(&model->nodes[i], out, i);
    }
    for(uint32_t i = 0; i < model->nodes_count; i++) {
        if(model->nodes[i].name) {
            placeholder_set(out, "node%d_name", i);
            fwrite(model->nodes[i].name, strlen(model->nodes[i].name)+1, 1, out);
        }
    }
    walign(out, 4);
    for(uint32_t i = 0; i < model->nodes_count; i++) {
        if (model->nodes[i].children_count) {
            placeholder_set(out, "node%d_children", i);
            for(uint32_t j = 0; j < model->nodes[i].children_count; j++) {
                w32(out, model->nodes[i].children_indices[j]);
            }
        }
    }
}

void mgfx_write_materials(mgfx_model_t *model, FILE *out)
{
    walign(out, 4);
    placeholder_set(out, "materials");
    for (size_t i = 0; i < model->materials_count; i++) {
        w32_placeholderf(out, "material%d", i);
    }
    for (size_t i = 0; i < model->materials_count; i++) {
        placeholder_set(out, "material%d", i);
        fputs(model->materials[i], out);
        w8(out, 0);
    }
    walign(out, 2);
    placeholder_set(out, "matdb");
    wa(out, model->matdb, model->matdb_size);
}

void mgfx_write_anim_data(mgfx_animation_t *anim, FILE *out)
{
    for(uint32_t i = 0; i < anim->keyframes_count; i++) {
        wf32(out, anim->keyframes[i].time);
        wf32(out, anim->keyframes[i].time_req);
        w16(out, anim->keyframes[i].track);
        w16(out, anim->keyframes[i].data[0]);
        w16(out, anim->keyframes[i].data[1]);
        w16(out, anim->keyframes[i].data[2]);
    }
}

void mgfx_write_animations(mgfx_model_t *model, FILE *out, FILE *anim_out)
{
    if(!anim_out) {
        anim_out = out;
    }
    walign(out, 4);
    placeholder_set(out, "animations");
    for(uint32_t i = 0; i < model->animations_count; i++) {
        w32_placeholderf(out, "anim%d_name", i);
        float pos_scale = (model->animations[i].pos_f2-model->animations[i].pos_f1)/65535.0f;
        float scale_scale = (model->animations[i].scale_f2-model->animations[i].scale_f1)/65535.0f;
        wf32approx(out, pos_scale, RSP_PRECISION/65535.0f);
        wf32approx(out, model->animations[i].pos_f1, RSP_PRECISION);
        wf32approx(out, scale_scale, RSP_PRECISION/65535.0f);
        wf32approx(out, model->animations[i].scale_f1, RSP_PRECISION);
        wf32(out, model->animations[i].duration);
        w32(out, model->animations[i].keyframes_count);
        w32_placeholderf(out, "anim%d_keyframes", i);
        w32(out, model->animations[i].tracks_count);
        w32_placeholderf(out, "anim%d_tracks", i);
    }
    for(uint32_t i = 0; i < model->animations_count; i++) {
        placeholder_set(out, "anim%d_tracks", i);
        for(uint32_t j = 0; j < model->animations[i].tracks_count; j++) {
            w16(out, model->animations[i].tracks[j]);
        }
    }
    for(uint32_t i = 0; i < model->animations_count; i++) {
        char *anim_name = model->animations[i].name;
        if(anim_name) {
            placeholder_set(out, "anim%d_name", i);
            fwrite(anim_name, strlen(anim_name)+1, 1, out);
        }
    }
    for(uint32_t i = 0; i < model->animations_count; i++) {
        walign(anim_out, 4);
        placeholder_set_offset(out, ftell(anim_out), "anim%d_keyframes", i);
        mgfx_write_anim_data(&model->animations[i], anim_out);
    }
}

void mgfx_write_skins(mgfx_model_t *model, FILE *out)
{
    walign(out, 4);
    placeholder_set(out, "skins");
    for(uint32_t i = 0; i < model->skins_count; i++) {
        placeholder_set(out, "skin%d", i);
        w32(out, model->skins[i].joints_count);
        w32_placeholderf(out, "skin%d_joints", i);
    }
    for(uint32_t i = 0; i < model->skins_count; i++) {
        placeholder_set(out, "skin%d_joints", i);
        for(uint32_t j = 0; j < model->skins[i].joints_count; j++) {
            w32(out, model->skins[i].joint_indices[j]);
        }
    }
}

void mgfx_write(mgfx_model_t *model, FILE *out, FILE *anim_out)
{
    mgfx_write_header(model, out);
    mgfx_write_meshes(model, out);
    mgfx_write_nodes(model, out);
    mgfx_write_materials(model, out);
    mgfx_write_animations(model, out, anim_out);
    mgfx_write_skins(model, out);
    placeholder_clear();
}

void make_node_idx_list(cgltf_data *data, cgltf_node **node_list, cgltf_size nodes_count, uint32_t **idx_list)
{
    uint32_t *list = calloc(nodes_count, sizeof(uint32_t));
    for (size_t i = 0; i < nodes_count; i++) {
        list[i] = cgltf_node_index(data, node_list[i]);
    }
    *idx_list = list;
}

void convert_node(cgltf_data *data, mgfx_model_t *model, cgltf_node *in_node, mgfx_node_data_t *out_node)
{
    if (in_node->name && in_node->name[0] != '\0') {
        out_node->name = strdup(in_node->name);
    }
    if (in_node->parent) {
        out_node->parent_index = cgltf_node_index(data, in_node->parent);
    } else {
        out_node->parent_index = MGFX_INDEX_MISSING;
    }
    out_node->children_count = in_node->children_count;
    if(in_node->children_count > 0) {
        make_node_idx_list(data, in_node->children, in_node->children_count, &out_node->children_indices);
    }
    if (in_node->mesh) {
        out_node->mesh_index = cgltf_mesh_index(data, in_node->mesh);
    } else {
        out_node->mesh_index = MGFX_INDEX_MISSING;
    }
    if (in_node->skin) {
        out_node->skin_index = cgltf_skin_index(data, in_node->skin);
    } else {
        out_node->skin_index = MGFX_INDEX_MISSING;
    }

    //Copy translation
    out_node->transform.position.v[0] = in_node->translation[0] * POS_SCALE;
    out_node->transform.position.v[1] = in_node->translation[1] * POS_SCALE;
    out_node->transform.position.v[2] = in_node->translation[2] * POS_SCALE;
    //Copy rotation
    out_node->transform.rotation.v[0] = in_node->rotation[0];
    out_node->transform.rotation.v[1] = in_node->rotation[1];
    out_node->transform.rotation.v[2] = in_node->rotation[2];
    out_node->transform.rotation.v[3] = in_node->rotation[3];
    //Copy scale
    out_node->transform.scale.v[0] = in_node->scale[0];
    out_node->transform.scale.v[1] = in_node->scale[1];
    out_node->transform.scale.v[2] = in_node->scale[2];
}

void convert_root_node(cgltf_scene *scene, cgltf_data *data, mgfx_model_t *model)
{
    if(scene->nodes_count > 1) {
        //Generate a node for grouping the scene
        model->root_node_index = data->nodes_count;
        mgfx_node_data_t *root_node = &model->nodes[model->root_node_index];
        root_node->name = strdup("ROOT");
        root_node->parent_index = MGFX_INDEX_MISSING;
        root_node->children_count = scene->nodes_count;
        root_node->children_indices = calloc(scene->nodes_count, sizeof(uint32_t));
        make_node_idx_list(data, scene->nodes, scene->nodes_count, &root_node->children_indices);
        root_node->mesh_index = MGFX_INDEX_MISSING;
        root_node->skin_index = MGFX_INDEX_MISSING;
        //Initialize rotation to identity quaternion
        fm_quat_identity(&root_node->transform.rotation);
        //Initialize scale to default
        root_node->transform.scale.v[0] = 1.0f;
        root_node->transform.scale.v[1] = 1.0f;
        root_node->transform.scale.v[2] = 1.0f;
        //Reassign parent nodes of scene nodes to generated node
        for(uint32_t i = 0; i < scene->nodes_count; i++) {
            model->nodes[cgltf_node_index(data, scene->nodes[i])].parent_index = model->root_node_index;
        }
    } else {
        model->root_node_index = cgltf_node_index(data, scene->nodes[0]);
    }
}

int convert_skin(cgltf_data *data, cgltf_skin *in_skin, mgfx_skin_t *out_skin)
{
    out_skin->joints_count = in_skin->joints_count;
    out_skin->joint_indices = calloc(in_skin->joints_count, sizeof(uint32_t));
    for(uint32_t i = 0; i < out_skin->joints_count; i++) {
        out_skin->joint_indices[i] = cgltf_node_index(data, in_skin->joints[i]);
    }
    return 0;
}

void normalize_vector(float *vec, size_t num_elements)
{
    float mag2 = 0.0f;
    for(size_t i = 0; i < num_elements; i++) {
        mag2 += vec[i]*vec[i];
    }
    float scale = 1.0f/sqrtf(mag2);
    for(size_t i = 0; i < num_elements; i++) {
        vec[i] *= scale;
    }
}

void lerp_vector(float *out, float *in1, float *in2, size_t num_elements, float time)
{
    for(size_t i = 0; i < num_elements; i++) {
        out[i] = ((1-time)*in1[i])+(time*in2[i]);
    }
}

void lerp_quat(float *out, float *in1, float *in2, float time)
{
    float dot = (in1[0]*in2[0])+(in1[1]*in2[1])+(in1[2]*in2[2])+(in1[3]*in2[3]);
    float out_scale  = (dot >= 0) ? 1.0f : -1.0f;
    for(size_t i = 0; i < 4; i++) {
        out[i] = ((1-time)*in1[i])+(out_scale*time*in2[i]);
    }
    normalize_vector(out, 4);
}

void slerp_vector(float *out, float *in1, float *in2, float time)
{
    float cosTheta = (in1[0]*in2[0])+(in1[1]*in2[1])+(in1[2]*in2[2])+(in1[3]*in2[3]);
    if(fabs(cosTheta) >= 1.0f) {
        memcpy(out, in1, 4*sizeof(float));
        return;
    }
    float alpha = acosf(fabsf(cosTheta));
    float sign = 1;
    if(cosTheta < 0) {
        sign = -1;
    }
    if(sqrtf(1-(cosTheta*cosTheta)) < 0.001f) {
        lerp_vector(out, in1, in2, 4, time);
        return;
    }
    for(int i = 0; i < 4; i++) {
        float outvk = (sinf(alpha*(1-time))/sinf(alpha))*in1[i];
        float outvk_next = sign*(sinf(alpha*time)/sinf(alpha))*in2[i];
        out[i] = outvk+outvk_next;
    }
}

void spline_interpolate_vector(float *out, float *in1, float *in2, float *in_tangent, float *out_tangent, size_t num_elements, float time, float duration)
{
    float t2 = time*time;
    float t3 = t2*time;
    for(size_t i = 0; i < num_elements; i++) {
        float term1, term2, term3, term4;
        term1 = ((2*t3)-(3*t2)+1)*in1[i];
        term2 = duration*(t3-(2*t2)+time)*out_tangent[i];
        term3 = ((-2*t3)+(3*t2))*in2[i];
        term4 = duration*(t3-t2)*in_tangent[i];
        out[i] = term1+term2+term3+term4;
    }
}

int read_anim_channel(cgltf_data *data, cgltf_animation_channel *in_channel, gltf_anim_channel_t *out_channel)
{
    cgltf_accessor *time_accessor = in_channel->sampler->input;
    cgltf_accessor *output_accessor = in_channel->sampler->output;
    size_t num_values = time_accessor->count;
    out_channel->num_keyframes = time_accessor->count;
    out_channel->time = calloc(time_accessor->count, sizeof(float));
    if(cgltf_accessor_unpack_floats(time_accessor, out_channel->time, time_accessor->count) == 0) {
        fprintf(stderr, "Error: failed reading channel time accessor.\n");
        return 1;
    }
    out_channel->interpolation = in_channel->sampler->interpolation;
    out_channel->target_path = in_channel->target_path;
    out_channel->node_index = cgltf_node_index(data, in_channel->target_node);
    out_channel->out_num_components = cgltf_num_components(output_accessor->type);
    if(out_channel->out_num_components != 4 && out_channel->target_path == cgltf_animation_path_type_rotation) {
        fprintf(stderr, "Error: Rotation paths must be made of 4-component vectors.\n");
        return 1;
    }
    num_values *= cgltf_num_components(output_accessor->type);
    out_channel->out_count = 1;
    if(out_channel->interpolation == cgltf_interpolation_type_cubic_spline) {
        out_channel->out_count = 3;
        num_values *= 3;
    }
    out_channel->output = calloc(num_values, sizeof(float));
    if(cgltf_accessor_unpack_floats(output_accessor, out_channel->output, num_values) == 0) {
        fprintf(stderr, "Error: failed reading channel output accessor.\n");
        return 1;
    }
    out_channel->output_min[0] = FLT_MAX;
    out_channel->output_min[1] = FLT_MAX;
    out_channel->output_min[2] = FLT_MAX;
    out_channel->output_min[3] = FLT_MAX;
    out_channel->output_max[0] = -FLT_MAX;
    out_channel->output_max[1] = -FLT_MAX;
    out_channel->output_max[2] = -FLT_MAX;
    out_channel->output_max[3] = -FLT_MAX;
    size_t channel_pitch = out_channel->out_num_components;
    size_t out_read_offset;
    if(out_channel->interpolation == cgltf_interpolation_type_cubic_spline) {
        out_read_offset = out_channel->out_num_components;
        channel_pitch *= 3;
    } else {
        out_read_offset = 0;
    }
    for(size_t i = 0; i < out_channel->num_keyframes; i++) {
        for(size_t j = 0; j < out_channel->out_num_components; j++) {
            if(out_channel->output_min[j] >= out_channel->output[(i*channel_pitch)+j+out_read_offset]) {
                out_channel->output_min[j] = out_channel->output[(i*channel_pitch)+j+out_read_offset];
            }
            if(out_channel->output_max[j] < out_channel->output[(i*channel_pitch)+j+out_read_offset]) {
                out_channel->output_max[j] = out_channel->output[(i*channel_pitch)+j+out_read_offset];
            }
        }
    }
    switch(out_channel->target_path) {
        case cgltf_animation_path_type_translation:
            out_channel->max_error = 0.0001f;
            break;
            
        case cgltf_animation_path_type_rotation:
            out_channel->max_error = 0.00001f;
            break;
            
        case cgltf_animation_path_type_scale:
            out_channel->max_error = 0.0001f;
            break;
            
        default:
            out_channel->max_error = 0;
            break;
    }
    return 0;
}

bool gltf_channel_can_remove(cgltf_data *gltf_data, gltf_anim_channel_t *channel)
{
    cgltf_node *node = &gltf_data->nodes[channel->node_index];
    float *node_xform = NULL;
    switch(channel->target_path) {
        case cgltf_animation_path_type_translation:
            node_xform = node->translation;
            break;
            
        case cgltf_animation_path_type_rotation:
            node_xform = node->rotation;
            break;
            
        case cgltf_animation_path_type_scale:
            node_xform = node->scale;
            break;
            
        default:
            node_xform = NULL;
            break;
    }
    if(!node_xform) {
        return true;
    }
    size_t channel_pitch = channel->out_num_components*channel->out_count;
    size_t channel_offset = 0;
    if(channel->interpolation == cgltf_interpolation_type_cubic_spline) {
        channel_offset = channel->out_num_components;
    }
    for(size_t i = 0; i < channel->num_keyframes; i++) {
        float *data = &channel->output[(i*channel_pitch)+channel_offset];
        for(size_t j = 0; j < channel->out_num_components; j++) {
            if(fabsf(data[j]-node_xform[j]) > 0.5f*RSP_PRECISION) {
                return false;
            }
        }
        
    }
    return true;
}

void sample_anim_channel(gltf_anim_channel_t *channel, float time, float *out)
{
    size_t src_pitch = channel->out_num_components*channel->out_count;
    size_t num_components = channel->out_num_components;
    if(time <= channel->time[0]) {
        float *src = channel->output;
        if(channel->interpolation == cgltf_interpolation_type_cubic_spline) {
            src += num_components;
        }
        memcpy(out, src, num_components*sizeof(float));
        return;
    }
    if(time >= channel->time[channel->num_keyframes-1]) {
        float *src = &channel->output[src_pitch*(channel->num_keyframes-1)];
        if(channel->interpolation == cgltf_interpolation_type_cubic_spline) {
            src += num_components;
        }
        memcpy(out, src, num_components*sizeof(float));
        return;
    }
    for(size_t i = 0; i < channel->num_keyframes-1; i++) {
        if(time >= channel->time[i] && time <= channel->time[i+1]) {
            float *curr = &channel->output[src_pitch*i];
            float *next = &channel->output[src_pitch*(i+1)];
            float duration = channel->time[i+1]-channel->time[i];
            float time_factor = (time-channel->time[i])/duration;
            switch(channel->interpolation) {
                case cgltf_interpolation_type_linear:
                    if(channel->target_path == cgltf_animation_path_type_rotation) {
                        slerp_vector(out, curr, next, time_factor);
                    } else {
                        lerp_vector(out, curr, next, num_components, time_factor);
                    }
                    break;
                    
                case cgltf_interpolation_type_cubic_spline:
                    spline_interpolate_vector(out, curr, next, &curr[2*num_components], next, num_components, time, duration);
                    if(channel->target_path == cgltf_animation_path_type_rotation) {
                        normalize_vector(out, num_components);
                    }
                    break;
                    
                case cgltf_interpolation_type_step:
                default:
                    memcpy(out, curr, num_components*sizeof(float));
                    break;
            }
        }
    }
}

void add_anim_sample(gltf_keyframe_samples_t *samples, float time, float *data, float num_components)
{
    samples->num_keyframes++;
    samples->keyframes = realloc(samples->keyframes, sizeof(gltf_keyframe_t)*samples->num_keyframes);
    memcpy(&samples->keyframes[samples->num_keyframes-1].data, data, num_components*sizeof(float)); 
    samples->keyframes[samples->num_keyframes-1].time = time;
}

void remove_anim_sample(gltf_keyframe_samples_t *samples, size_t index)
{
    if(index >= samples->num_keyframes-1) {
        samples->num_keyframes--;
        return;
    }
    memmove(&samples->keyframes[index], &samples->keyframes[index+1], (samples->num_keyframes-index-1)*sizeof(gltf_keyframe_t)); 
    samples->num_keyframes--;
}

int get_sample_index(gltf_anim_channel_t *channel, int raw_index)
{
    if(raw_index < 0) {
        return 0;
    }
    if(raw_index >= channel->samples.num_keyframes) {
        return channel->samples.num_keyframes-1;
    }
    return raw_index;
}

void approx_removed_keyframe(gltf_anim_channel_t *channel, float *out, int keyframe)
{
    gltf_keyframe_t *frame1 = &channel->samples.keyframes[get_sample_index(channel, keyframe-2)];
    gltf_keyframe_t *frame2 = &channel->samples.keyframes[get_sample_index(channel, keyframe-1)];
    gltf_keyframe_t *frame3 = &channel->samples.keyframes[get_sample_index(channel, keyframe+1)];
    gltf_keyframe_t *frame4  = &channel->samples.keyframes[get_sample_index(channel, keyframe+2)];
    gltf_keyframe_t *frame_removed = &channel->samples.keyframes[get_sample_index(channel, keyframe)];
    float frame_dt = frame3->time-frame2->time;
    float weight = 0;
    if(frame_dt != 0) {
        weight = (frame_removed->time-frame2->time)/frame_dt;
    }
    if(channel->target_path == cgltf_animation_path_type_rotation) {
        lerp_quat(out, frame2->data, frame3->data, weight);
    } else {
        catmull_calc_vec(frame1->data, frame2->data, frame3->data, frame4->data, out, weight, channel->out_num_components);
    }
}

float calc_min_midpoint_error(gltf_anim_channel_t *channel, int *removed_point)
{
    float sample[4] = {0};
    float approx_sample[4] = {0};
    float min_error = FLT_MAX;
    for(size_t i=1; i < channel->samples.num_keyframes-1; i++) {
        memcpy(sample, channel->samples.keyframes[i].data, channel->out_num_components*sizeof(float));
        approx_removed_keyframe(channel, approx_sample, i);
        float mse_error  = 0.0f;
        for(int j = 0; j < channel->out_num_components; j++) {
            float error = (sample[j]-approx_sample[j])*(sample[j]-approx_sample[j]);
            mse_error += error;
        }
        mse_error /= channel->out_num_components;
        if(mse_error < min_error) {
            min_error = mse_error;
            *removed_point = i;
        }
    }
    if(min_error == FLT_MAX) {
        *removed_point = -1;
    }
    return min_error;
}

void make_anim_channel_samples(gltf_anim_channel_t *channel, float duration)
{
    float sample[4] = {0};
    int removed_point;
    size_t num_components = channel->out_num_components;
    size_t num_frames = floorf(duration*ANIM_MAX_FPS);
    for(size_t i = 0; i < num_frames+1; i++) {
        float time = (duration*i)/num_frames;
        sample_anim_channel(channel, time, sample);
        add_anim_sample(&channel->samples, time, sample, num_components);
    }
    size_t start_keyframes = channel->samples.num_keyframes;
    while(calc_min_midpoint_error(channel, &removed_point) < channel->max_error && removed_point != -1) {
        remove_anim_sample(&channel->samples, removed_point);
    }
    if(flag_verbose) {
        printf("Reduced %zd keyframes to %zd keyframes.\n", start_keyframes, channel->samples.num_keyframes);
    }
    for(size_t i = 0; i < channel->samples.num_keyframes-2; i++) {
        channel->samples.keyframes[i+2].time_req = channel->samples.keyframes[i].time;
    }
    channel->samples.keyframes[0].time_req = 0;
    channel->samples.keyframes[1].time_req = 0;
}

void delete_gltf_anim_channel(gltf_anim_channel_t *channel)
{
    if(channel->time) {
        free(channel->time);
    }
    if(channel->output) {
        free(channel->output);
    }
    if(channel->samples.keyframes) {
        free(channel->samples.keyframes);
    }
}

void delete_gltf_anim_channel_array(gltf_anim_channel_t *channels, size_t num_channels)
{
    for(size_t i = 0; i < num_channels; i++) {
        delete_gltf_anim_channel(&channels[i]);
    }
    free(channels);
}

bool anim_build_tracks(cgltf_data *data, gltf_anim_channel_t *channels, size_t num_channels, mgfx_animation_t *out_anim)
{
    for(size_t i = 0; i < num_channels; i++) {
        if(!gltf_channel_can_remove(data, &channels[i])) {
            out_anim->tracks = realloc(out_anim->tracks, sizeof(uint16_t)*(out_anim->tracks_count+1));
            uint32_t component;
            switch(channels[i].target_path) {
                case cgltf_animation_path_type_translation:
                    component = MGFX_ANIM_COMPONENT_POS;
                    break;
                    
                case cgltf_animation_path_type_rotation:
                    component = MGFX_ANIM_COMPONENT_ROT;
                    break;
                    
                case cgltf_animation_path_type_scale:
                    component = MGFX_ANIM_COMPONENT_SCALE;
                    break;
                    
                default:
                    fprintf(stderr, "Error: invalid animation channel target path %d\n", channels[i].target_path);
                    return false;
            }
            out_anim->tracks[out_anim->tracks_count++] = (component << 14)|channels[i].node_index;
        } else {
            if(flag_verbose) {
                printf("Excluding animation channel %zd from animation tracks\n", i);
            }
        }
    }
    return true;
}

void calc_normalized_u16(uint16_t *out, float *in, size_t count, float min, float max)
{
    for(size_t i = 0; i < count; i++) {
        if(fabsf(max-min) > 0.5f*RSP_PRECISION) {
            out[i] = ((in[i]-min)*(65535.0f/(max-min)))+0.5f;
        } else {
            out[i] = 0x7FFF;
        }
    }
}

void quantize_quaternion(uint16_t *out, float *in)
{
    float max_axis_value = -1.0f;
    int max_axis = 0;
    int max_axis_sign = -1;
    float stored_axes[3];
    uint16_t quantized_axes[3];
    for(size_t i = 0; i < 4; i++) {
        float input = in[i];
        float abs_input = fabsf(input);
        
        if(abs_input > max_axis_value) {
            max_axis_value = abs_input;
            if(input < 0) {
                max_axis_sign = 1;
            } else {
                max_axis_sign = 0;
            }
            max_axis = i;
        }
    }
    size_t axis_num = 0;
    for(size_t i = 0; i < 4; i++) {
        if(i != max_axis) {
            stored_axes[axis_num++] = in[i];
        }
    }
    for(size_t i = 0; i < 3; i++) {
        quantized_axes[i] = ((stored_axes[i]+0.70710678f)*23169.767f)+0.5f;
        quantized_axes[i] &= 0x7FFF;
    }
    out[0] = (max_axis << 15)|quantized_axes[0];
    out[1] = ((max_axis & 0x2) << 14)|quantized_axes[1];
    out[2] = (max_axis_sign << 15)|quantized_axes[2];
}

void add_anim_keyframe(mgfx_animation_t *anim, ordered_keyframe_array_t *dst, gltf_anim_channel_t *src_channel, size_t index, size_t track)
{
    dst->count++;
    dst->data = realloc(dst->data, dst->count*sizeof(ordered_keyframe_t));
    gltf_keyframe_t *keyframe = &src_channel->samples.keyframes[index];
    ordered_keyframe_t *out_keyframe = &dst->data[dst->count-1];
    out_keyframe->keyframe.time = keyframe->time;
    out_keyframe->keyframe.time_req = keyframe->time_req;
    out_keyframe->keyframe.track = track;
    switch(src_channel->target_path) {
        case cgltf_animation_path_type_translation:
            calc_normalized_u16(out_keyframe->keyframe.data, keyframe->data, 3, anim->pos_f1, anim->pos_f2);
            break;
            
        case cgltf_animation_path_type_rotation:
            quantize_quaternion(out_keyframe->keyframe.data, keyframe->data);
            break;
            
        case cgltf_animation_path_type_scale:
            calc_normalized_u16(out_keyframe->keyframe.data, keyframe->data, 3, anim->scale_f1, anim->scale_f2);
            break;
            
        default:
            out_keyframe->keyframe.data[0] = 0x8000;
            out_keyframe->keyframe.data[1] = 0x8000;
            out_keyframe->keyframe.data[2] = 0x8000;
            break;
    }
    out_keyframe->orig_index = dst->count-1;
}

int compare_anim_keyframe(const void *a, const void *b)
{
    ordered_keyframe_t *keyframe_a = (ordered_keyframe_t *)a;
    ordered_keyframe_t *keyframe_b = (ordered_keyframe_t *)b;
    if(keyframe_a->keyframe.time_req < keyframe_b->keyframe.time_req) {
        return -1;
    } else if(keyframe_a->keyframe.time_req > keyframe_b->keyframe.time_req) {
        return 1;
    } else {
        int track_diff = keyframe_a->keyframe.track-keyframe_b->keyframe.track;
        if(track_diff != 0) {
            return track_diff;
        }
        return keyframe_a->orig_index-keyframe_b->orig_index;
    }
}

void sort_anim_keyframes(mgfx_animation_t *anim, ordered_keyframe_array_t *keyframes)
{
    qsort(keyframes->data, keyframes->count, sizeof(ordered_keyframe_t), compare_anim_keyframe);
    anim->keyframes = calloc(keyframes->count, sizeof(mgfx_keyframe_t));
    anim->keyframes_count = keyframes->count;
    for(size_t i = 0; i < keyframes->count; i++) {
        anim->keyframes[i] = keyframes->data[i].keyframe;
    }
}

void anim_build_keyframes(cgltf_data *data, gltf_anim_channel_t *channels, size_t num_channels, mgfx_animation_t *out_anim)
{
    uint32_t num_tracks = 0;
    ordered_keyframe_array_t keyframes = {0};
    for(size_t i = 0; i < num_channels; i++) {
        if(!gltf_channel_can_remove(data, &channels[i])) {
            add_anim_keyframe(out_anim, &keyframes, &channels[i], 0, num_tracks);
            for(size_t j = 0; j < channels[i].samples.num_keyframes; j++) {
                add_anim_keyframe(out_anim, &keyframes, &channels[i], j, num_tracks);
            }
            add_anim_keyframe(out_anim, &keyframes, &channels[i], channels[i].samples.num_keyframes-1, num_tracks);
            keyframes.data[keyframes.count-1].keyframe.time_req = channels[i].samples.keyframes[channels[i].samples.num_keyframes-2].time;
            num_tracks++;
        }
    }
    sort_anim_keyframes(out_anim, &keyframes);
}

int cmp_anim_channel_node(const void *a, const void *b)
{
    gltf_anim_channel_t *channel_a = (gltf_anim_channel_t *)a;
    gltf_anim_channel_t *channel_b = (gltf_anim_channel_t *)b;
    if(channel_a->node_index < channel_b->node_index) {
        return -1;
    } else if(channel_a->node_index > channel_b->node_index) {
        return 1;
    } else {
        return 0;
    }
}

int convert_animation(cgltf_data *data, cgltf_animation *in_anim, mgfx_animation_t *out_anim)
{
    gltf_anim_channel_t *channels = calloc(in_anim->channels_count, sizeof(gltf_anim_channel_t));
    float max_time = 0;
    if(in_anim->name && in_anim->name[0] != '\0') {
        out_anim->name = strdup(in_anim->name);
    }
    if(flag_verbose) {
        printf("Reading animation channels\n");
    }
    for(size_t i = 0; i < in_anim->channels_count; i++) {
        if(read_anim_channel(data, &in_anim->channels[i], &channels[i]) != 0) {
            fprintf(stderr, "Error: failed converting animation channel %zd\n", i);
            goto error;
        }
        if(max_time <= channels[i].time[channels[i].num_keyframes-1]) {
            max_time = channels[i].time[channels[i].num_keyframes-1];
        }
    }
    qsort(channels, in_anim->channels_count, sizeof(gltf_anim_channel_t), cmp_anim_channel_node);
    out_anim->pos_f1 = FLT_MAX;
    out_anim->pos_f2 = -FLT_MAX;
    out_anim->scale_f1 = FLT_MAX;
    out_anim->scale_f2 = -FLT_MAX;
    for(uint32_t i = 0; i < in_anim->channels_count; i++) {
        if(channels[i].target_path == cgltf_animation_path_type_translation) {
            for(size_t j = 0; j < 3; j++) {
                if(channels[i].output_min[j] < out_anim->pos_f1) {
                    out_anim->pos_f1 = channels[i].output_min[j];
                }
                if(channels[i].output_max[j] > out_anim->pos_f2) {
                    out_anim->pos_f2 = channels[i].output_max[j];
                }
            }
        } else if(channels[i].target_path == cgltf_animation_path_type_scale) {
            for(size_t j = 0; j < 3; j++) {
                if(channels[i].output_min[j] < out_anim->scale_f1) {
                    out_anim->scale_f1 = channels[i].output_min[j];
                }
                if(channels[i].output_max[j] > out_anim->scale_f2) {
                    out_anim->scale_f2 = channels[i].output_max[j];
                }
            }
        }
    }
    out_anim->duration = max_time;
    for(size_t i = 0; i < in_anim->channels_count; i++) {
        if(flag_verbose) {
            printf("Sampling animation channel %zd\n", i);
        }
        make_anim_channel_samples(&channels[i], max_time);
    }
    if(flag_verbose) {
        printf("Building animation tracks\n");
    }
    if(!anim_build_tracks(data, channels, in_anim->channels_count, out_anim)) {
        fprintf(stderr, "Error: Failed to build tracks\n");
        goto error;
    }
    if(flag_verbose) {
        printf("Building animation keyframes\n");
    }
    anim_build_keyframes(data, channels, in_anim->channels_count, out_anim);
    
    delete_gltf_anim_channel_array(channels, in_anim->channels_count);
    return 0;
    
    error:
    delete_gltf_anim_channel_array(channels, in_anim->channels_count);
    return 1;
}

uint32_t get_anim_max_tracks(mgfx_model_t *model)
{
    uint32_t num_tracks = 0;
    for(uint32_t i = 0; i < model->animations_count; i++) {
        if(model->animations[i].tracks_count >= num_tracks) {
            num_tracks = model->animations[i].tracks_count;
        }
    }
    return num_tracks;
}

int convert_materials(const char *infn, const char *outfn, mgfx_model_t *model)
{
    const char *in_dir = dirname(infn);
    const char *out_dir = dirname(outfn);

    char *mkmaterial = NULL;
    asprintf(&mkmaterial, "%s/bin/mkmaterial", n64_inst);

    struct subprocess_s subp;
    const char *cmd_line[] = {
        mkmaterial,
        "-v",
        "-t",
        out_dir,
        "-I",
        in_dir,
        "-o",
        out_dir,
        infn,
        NULL
    };

    if (subprocess_create(cmd_line, subprocess_option_no_window|subprocess_option_inherit_environment, &subp)) {
        fprintf(stderr, "Error: cannot run: %s\n", mkmaterial);
        free(mkmaterial);
        return 1;
    }

    free(mkmaterial);

    forward_to_stderr(subprocess_stderr(&subp), "[mkmaterial] ");

    int retcode = subprocess_join(&subp, &retcode);
    if (retcode != 0) {
        fprintf(stderr, "Error: mkmaterial failed with return code %d\n", retcode);
        return 1;
    }
    subprocess_destroy(&subp);

    const char *basename = strrchr(infn, '/');
    if (!basename) basename = infn; else basename += 1;
    char* basename_noext = strdup(basename);
    char* ext = strrchr(basename_noext, '.');
    if (ext) *ext = '\0';
    char *mdbfn = NULL;
    asprintf(&mdbfn, "%s/%s.mdb", out_dir, basename_noext);

    int mdb_size;
    uint8_t *mdb = slurp(mdbfn, &mdb_size);
    if (!mdb) {
        fprintf(stderr, "Error: cannot open material file: %s\n", mdbfn);
        free(mdbfn);
        return 1;
    }

    remove(mdbfn);
    free(mdbfn);

    model->matdb_size = mdb_size;
    model->matdb = (rdpq_matdb_t*)mdb;
    return 0;
}

int convert(const char *infn, const char *outfn)
{
    cgltf_options options = {0};
    cgltf_data* data = NULL;
    cgltf_result result = cgltf_parse_file(&options, infn, &data);
    if (result == cgltf_result_file_not_found) {
        fprintf(stderr, "Error: could not find input file: %s\n", infn);
        return 1;
    }
    if (result != cgltf_result_success) {
        fprintf(stderr, "Error: could not parse input file: %s\n", infn);
        return 1;
    }

    if (cgltf_validate(data) != cgltf_result_success) {
        fprintf(stderr, "Error: validation failed\n");
        cgltf_free(data);
        return 1;
    }

    if (data->asset.generator && strstr(data->asset.generator, "Blender") && strstr(data->asset.generator, "v3.4.50")) {
        fprintf(stderr, "Error: Blender version v3.4.1 has buggy glTF export (vertex colors are wrong).\nPlease upgrade Blender and export the model again.\n");
        cgltf_free(data);
        return 1;
    }

    cgltf_load_buffers(&options, data, infn);

    mgfx_model_t *model = mgfx_alloc();

    if (data->meshes_count <= 0) {
        fprintf(stderr, "Error: input file contains no meshes\n");
        goto error;
    }

    // Convert meshes
    const convert_mesh_config config = {
        .verbose = flag_verbose,
        // TODO: add CLI flag for strict mode
        .strict = false,
        .position_scale = POS_SCALE, // TODO: make this configurable
        .texcoord_scale = 1<<MGFX_VTX_TEX_SHIFT,
    };

    model->meshes_count = data->meshes_count;
    model->meshes = calloc(data->meshes_count, sizeof(mgfx_mesh_t));
    for (size_t i = 0; i < data->meshes_count; i++)
    {
        if (flag_verbose) {
            if (data->meshes[i].name != NULL) {
                printf("Converting mesh %s\n", data->meshes[i].name);
            } else {
                printf("Converting mesh %zd\n", i);
            }
        }

        if (convert_mesh(data, &data->meshes[i], &model->meshes[i], &config) != 0) {
            if (data->meshes[i].name != NULL) {
                fprintf(stderr, "Error: failed converting mesh %s\n", data->meshes[i].name);
            } else {
                fprintf(stderr, "Error: failed converting mesh %zd\n", i);
            }
            goto error;
        }
    }
    // Convert skins
    model->skins_count = data->skins_count;
    if(model->skins_count != 0) {
        model->skins = calloc(data->skins_count, sizeof(mgfx_skin_t));
        for(size_t i = 0; i < data->skins_count; i++) {
            if(data->skins[i].joints_count == 0) {
                continue;
            }
            if (flag_verbose) {
                if (data->skins[i].name != NULL) {
                    printf("Converting skin %s\n", data->skins[i].name);
                } else {
                    printf("Converting skin %zd\n", i);
                }
            }
            if(convert_skin(data, &data->skins[i], &model->skins[i]) != 0) {
                if (data->skins[i].name != NULL) {
                    fprintf(stderr, "Error: failed converting skin %s\n", data->skins[i].name);
                } else {
                    fprintf(stderr, "Error: failed converting skin %zd\n", i);
                }
                goto error;
            }
        }
    }
    // Convert nodes
    model->nodes_count = data->nodes_count;
    // Add extra node if scene has multiple root nodes
    if(data->scene->nodes_count > 1) {
        model->nodes_count++;
    }
    if(model->nodes_count != 0) {
        model->nodes = calloc(model->nodes_count, sizeof(mgfx_node_t));
        for(size_t i = 0; i < data->nodes_count; i++) {
            if (flag_verbose) {
                if (data->nodes[i].name != NULL) {
                    printf("Converting node %s\n", data->nodes[i].name);
                } else {
                    printf("Converting node %zd\n", i);
                }
            }
            convert_node(data, model, &data->nodes[i], &model->nodes[i]);
        }
        if (flag_verbose) {
            printf("Converting root node\n");
        }
        convert_root_node(data->scene, data, model);
    }
    model->animations_count = data->animations_count;
    if(model->animations_count != 0) {
        model->animations = calloc(model->animations_count, sizeof(mgfx_animation_t));
        for(size_t i = 0; i < data->animations_count; i++) {
            if (flag_verbose) {
                if (data->animations[i].name != NULL) {
                    printf("Converting animation %s\n", data->animations[i].name);
                } else {
                    printf("Converting animation %zd\n", i);
                }
            }
            if(convert_animation(data, &data->animations[i], &model->animations[i]) != 0) {
                if (data->animations[i].name != NULL) {
                    fprintf(stderr, "Error: failed converting animation %s\n", data->animations[i].name);
                } else {
                    fprintf(stderr, "Error: failed converting animation %zd\n", i);
                }
                goto error;
            }
        }
        //model->max_tracks = get_anim_max_tracks(model);
    }

    if (convert_materials(infn, outfn, model)) {
        goto error;
    }
    model->materials_count = data->materials_count;
    if (model->materials_count != 0) {
        model->materials = calloc(model->materials_count, sizeof(char*));
        for (size_t i = 0; i < data->materials_count; i++)
        {
            model->materials[i] = strdup(data->materials[i].name);
        }
    }
    
    // Write output file
    FILE *out = fopen(outfn, "wb");
    if (!out) {
        fprintf(stderr, "could not open output file: %s\n", outfn);
        goto error;
    }
    FILE *anim_out = NULL;
    if(flag_anim_stream && model->animations_count > 0) {
        char *animfn = NULL;
        asprintf(&animfn, "%s.anim", outfn);
        anim_out = fopen(animfn, "wb");
        if(!anim_out) {
            fprintf(stderr, "could not open output file: %s\n", animfn);
            goto error;
        }
        free(animfn);
    }
    mgfx_write(model, out, anim_out);
    fclose(out);

    mgfx_free(model);
    cgltf_free(data);
    return 0;

error:
    mgfx_free(model);
    cgltf_free(data);
    return 1;
}

int main(int argc, char *argv[])
{
    winconsole_utf8();
    char *infn = NULL, *outdir = ".", *outfn = NULL;
    bool error = false;
    int compression = DEFAULT_COMPRESSION;

    if (argc < 2) {
        print_args(argv[0]);
        return 1;
    }

    for (int i = 1; i < argc; i++) {
        if (argv[i][0] == '-') {
            if (!strcmp(argv[i], "-h") || !strcmp(argv[i], "--help")) {
                print_args(argv[0]);
                return 0;
            } else if (!strcmp(argv[i], "-v") || !strcmp(argv[i], "--verbose")) {
                flag_verbose++;
            } else if (!strcmp(argv[i], "-c") || !strcmp(argv[i], "--compress")) {
                if (++i == argc) {
                    fprintf(stderr, "missing argument for %s\n", argv[i-1]);
                    return 1;
                }
                char extra;
                if (sscanf(argv[i], "%d%c", &compression, &extra) != 1) {
                    fprintf(stderr, "invalid argument for %s: %s\n", argv[i-1], argv[i]);
                    return 1;
                }
                if (compression < 0 || compression > MAX_COMPRESSION) {
                    fprintf(stderr, "invalid compression level: %d\n", compression);
                    return 1;
                }
            } else if (!strcmp(argv[i], "-o") || !strcmp(argv[i], "--output")) {
                if (++i == argc) {
                    fprintf(stderr, "missing argument for %s\n", argv[i-1]);
                    return 1;
                }
                outdir = argv[i];
            } else if (!strcmp(argv[i], "--anim-no-stream")) {
                flag_anim_stream = 0;
            } else {
                fprintf(stderr, "invalid flag: %s\n", argv[i]);
                return 1;
            }
            continue;
        }

        // Find n64 tool directory
        if (!n64_inst) {
            n64_inst = n64_tools_dir();
            if (!n64_inst) {
                fprintf(stderr, "Error: N64_INST environment variable not set\n");
                return 1;
            }
        }

        infn = argv[i];
        char *basename = strrchr(infn, '/');
        if (!basename) basename = infn; else basename += 1;
        char* basename_noext = strdup(basename);
        char* ext = strrchr(basename_noext, '.');
        if (ext) *ext = '\0';

        asprintf(&outfn, "%s/%s.mgfx", outdir, basename_noext);
        if (flag_verbose)
            printf("Converting: %s -> %s\n",
                infn, outfn);
        if (convert(infn, outfn) != 0) {
            error = true;
        }
        if (!error) {
            if (compression) {
                struct stat st_decomp = {0}, st_comp = {0};
                stat(outfn, &st_decomp);
                asset_compress(outfn, outfn, compression, 0);
                stat(outfn, &st_comp);
                if (flag_verbose)
                    printf("compressed: %s (%d -> %d, ratio %.1f%%)\n", outfn,
                    (int)st_decomp.st_size, (int)st_comp.st_size, 100.0 * (float)st_comp.st_size / (float)(st_decomp.st_size == 0 ? 1 :st_decomp.st_size));
            }
        }

        free(outfn);
    }

    return error ? 1 : 0;
}