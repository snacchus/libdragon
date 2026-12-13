#include "magma_math.h"
#include "mgfx.h"
#include "mgfx_model.h"
#include "mgfx_model_internal.h"
#include "asset.h"
#include "dragonfs.h"
#include "magma_internal.h"
#include "hashtable_internal.h"
#include "fnv1a.h"
#include "sprite.h"

typedef uint32_t pipeline_key;

// TODO: better name
typedef struct mgfx_registry_s {
    hashtable_t pipelines;
} mgfx_registry_t;

typedef struct mgfx_submesh_state_s {
    rspq_block_t *block;
    pipeline_key pipeline_key;
    mg_pipeline_t *pipeline;
} mgfx_submesh_state_t;

typedef struct mgfx_mesh_state_s {
    mgfx_submesh_state_t *submeshes;
} mgfx_mesh_state_t;

typedef struct mgfx_material_state_s {
    rdpq_mat_t *rdpq_mat;
    mg_geometry_flags_t geom_flags;
    mgfx_texturing_t *texturing;
} mgfx_material_state_t;

typedef struct mgfx_model_state_s {
    mgfx_material_state_t *materials;
    mgfx_mesh_state_t *meshes;
} mgfx_model_state_t;

typedef struct mgfx_drawing_state_s {
    int material_filter;
    pipeline_key current_pipeline;
    int current_material;
} mgfx_drawing_state_t;

static mgfx_registry_t global_registry;
static mg_uniform_t texturing_uniform = {0};

#define PTR_DECODE(model, ptr)    ((void*)(((uint8_t*)(model)) + (uint32_t)(ptr)))
#define PTR_ENCODE(model, ptr)    ((void*)(((uint8_t*)(ptr)) - (uint32_t)(model)))

static const mg_uniform_t *get_texturing_uniform()
{
    if (texturing_uniform.size == 0) {
        mg_shader_metadata_t *metadata = mg_shader_metadata_extract(mgfx_get_shader_ucode(0));
        texturing_uniform = *mg_shader_metadata_find_uniform(metadata, MGFX_BINDING_TEXTURING);
        mg_shader_metadata_free(metadata);
    }

    return &texturing_uniform;
}

static void load_meshes(mgfx_model_t *model)
{
    model->meshes = PTR_DECODE(model, model->meshes);
    for (size_t i = 0; i < model->meshes_count; i++) {
        mgfx_mesh_t *mesh = &model->meshes[i];
        if (mesh->name) {
            mesh->name = PTR_DECODE(model, mesh->name);
        }
        mesh->submeshes = PTR_DECODE(model, mesh->submeshes);
        for (size_t j = 0; j < mesh->submesh_count; j++) {
            mgfx_submesh_t *submesh = &mesh->submeshes[j];
            submesh->vertex_layout.attributes = PTR_DECODE(model, submesh->vertex_layout.attributes);
            submesh->vertices = PTR_DECODE(model, submesh->vertices);
            submesh->indices = PTR_DECODE(model, submesh->indices);
            if (submesh->mtx_indices) {
                submesh->mtx_indices = PTR_DECODE(model, submesh->mtx_indices);
            }
        }
    }
}

static void load_nodes(mgfx_model_t *model)
{
    model->nodes = PTR_DECODE(model, model->nodes);
    for (size_t i = 0; i < model->nodes_count; i++) {
        mgfx_node_data_t *node = &model->nodes[i];
        if (node->name) {
            node->name = PTR_DECODE(model, node->name);
        }
        node->children_indices = PTR_DECODE(model, node->children_indices);
    }
}

static void load_materials(mgfx_model_t *model)
{
    model->materials = PTR_DECODE(model, model->materials);
    for (size_t i = 0; i < model->materials_count; i++) {
        model->materials[i] = PTR_DECODE(model, model->materials[i]);
    }
    
    model->matdb = PTR_DECODE(model, model->matdb);
}

static void load_animations(mgfx_model_t *model) 
{
    model->animations = PTR_DECODE(model, model->animations);
    for (size_t i = 0; i < model->animations_count; i++) {
        mgfx_animation_t *animation = &model->animations[i];
        if (animation->name) {
            animation->name = PTR_DECODE(model, animation->name);
        }
        animation->tracks = PTR_DECODE(model, animation->tracks);
        if (animation->keyframes) {
            animation->keyframes = PTR_DECODE(model, animation->keyframes);
        }
    }
}

static void load_skins(mgfx_model_t *model)
{
    model->skins = PTR_DECODE(model, model->skins);    
}

static mgfx_model_t *load_model(void *buf, int sz, const char* fn)
{
    mgfx_model_t *model = buf;
    assertf(sz >= sizeof(mgfx_model_t), "mgfx model buffer is too small: %d", sz);
    assertf(memcmp(model->id, MGFX_MODEL_ID, MGFX_MODEL_ID_LEN) == 0, "Invalid mgfx model header: %s", fn);
    assertf(model->version == MGFX_MODEL_VERSION, "Invalid mgfx model version (%d): %s", model->version, fn);

    load_meshes(model);
    load_nodes(model);
    load_materials(model);
    load_animations(model);
    load_skins(model);

    data_cache_hit_writeback(model, sz);

    return model;
}

static void mark_model_as_owned(mgfx_model_t *model)
{
    model->id[2] = 'O';
}

static bool is_model_owned(mgfx_model_t *model)
{
    return model->id[2] == 'O';
}

mgfx_model_t *mgfx_model_load(const char *fn)
{
    int sz;
    void *buf = asset_load(fn, &sz);
    mgfx_model_t *model = load_model(buf, sz, fn);

    if (model->animation_stream) {
        assertf(strncmp(fn, "rom:/", 5) == 0, "Cannot open %s: models with streamed animations must be stored in ROM (rom:/)", fn);
        char anim_name[strlen(fn)+6];
        sprintf(anim_name, "%s.anim", fn);
        model->animation_stream = dfs_rom_addr(anim_name+5);
    }

    mark_model_as_owned(model);
    return model;
}

mgfx_model_t *mgfx_model_load_buf(void *buf, int sz)
{
    mgfx_model_t *model = load_model(buf, sz, "<buffer>");
    assertf(!model->animation_stream, "Streaming animations not supported when loading model from buffer");
    return model;
}

static void free_state(mgfx_model_state_t *state, mgfx_model_t *model)
{
    for (size_t i = 0; i < model->meshes_count; i++) {
        for (size_t j = 0; j < model->meshes[i].submesh_count; j++) {
            if (state->meshes[i].submeshes[j].block)
                rspq_block_free(state->meshes[i].submeshes[j].block);
        }
    }
    for (size_t i = 0; i < model->materials_count; i++) {
        if (state->materials[i].rdpq_mat)
            rdpq_mat_free(state->materials[i].rdpq_mat);

        if (state->materials[i].texturing)
            free_uncached(state->materials[i].texturing);
    }
    
    free(state);
}

static void unload_meshes(mgfx_model_t *model)
{
    for (size_t i = 0; i < model->meshes_count; i++) {
        mgfx_mesh_t *mesh = &model->meshes[i];
        for (size_t j = 0; j < mesh->submesh_count; j++) {
            mgfx_submesh_t *submesh = &mesh->submeshes[j];
            submesh->vertex_layout.attributes = PTR_ENCODE(model, submesh->vertex_layout.attributes);
            submesh->vertices = PTR_ENCODE(model, submesh->vertices);
            submesh->indices = PTR_ENCODE(model, submesh->indices);
            if (submesh->mtx_indices) {
                submesh->mtx_indices = PTR_ENCODE(model, submesh->mtx_indices);
            }
        }
        mesh->submeshes = PTR_ENCODE(model, mesh->submeshes);
        if (mesh->name) {
            mesh->name = PTR_ENCODE(model, mesh->name);
        }
    }
    model->meshes = PTR_ENCODE(model, model->meshes);
}

static void unload_nodes(mgfx_model_t *model)
{
    for (size_t i = 0; i < model->nodes_count; i++) {
        mgfx_node_data_t *node = &model->nodes[i];
        if (node->name) {
            node->name = PTR_ENCODE(model, node->name);
        }
        node->children_indices = PTR_ENCODE(model, node->children_indices);
    }
    model->nodes = PTR_ENCODE(model, model->nodes);
}

static void unload_materials(mgfx_model_t *model)
{
    for (size_t i = 0; i < model->materials_count; i++) {
        model->materials[i] = PTR_ENCODE(model, model->materials[i]);
    }
    model->materials = PTR_ENCODE(model, model->materials);
    model->matdb = PTR_ENCODE(model, model->matdb);
}

static void unload_animations(mgfx_model_t *model)
{
    for (size_t i = 0; i < model->animations_count; i++) {
        mgfx_animation_t *animation = &model->animations[i];
        if (animation->name) {
            animation->name = PTR_ENCODE(model, animation->name);
        }
        animation->tracks = PTR_ENCODE(model, animation->tracks);
        if (animation->keyframes) {
            animation->keyframes = PTR_ENCODE(model, animation->keyframes);
        }
    }
    model->animations = PTR_ENCODE(model, model->animations);
}

static void unload_skins(mgfx_model_t *model)
{
    model->skins = PTR_ENCODE(model, model->skins);    
}

static void unload_model(mgfx_model_t *model)
{
    unload_meshes(model);
    unload_nodes(model);
    unload_materials(model);
    unload_animations(model);
    unload_skins(model);
}

void mgfx_model_free(mgfx_model_t *model)
{
    if (model->state) {
        free_state(model->state, model);
    }

    unload_model(model);

    if (is_model_owned(model)) {
        free(model);
    }
}

static uint32_t get_buffer_count(mgfx_instance_config_t *config)
{
    assertf(config->buffer_count <= MGFX_MAX_BUFFER_COUNT, "Cannot instantiate model with %ld buffers (max %d)!", config->buffer_count, MGFX_MAX_BUFFER_COUNT);

    return config->buffer_count > 0 ? config->buffer_count : 1;
}

static size_t get_model_state_size(mgfx_model_t *model)
{
    size_t size = sizeof(mgfx_model_state_t);
    size += sizeof(mgfx_material_state_t) * model->materials_count;
    size += sizeof(mgfx_mesh_state_t) * model->meshes_count;
    for (size_t i = 0; i < model->meshes_count; i++) {
        size += sizeof(mgfx_submesh_state_t) * model->meshes[i].submesh_count;
    }
    return size;
}

static void draw_submesh(const mgfx_submesh_t *submesh)
{
    mg_input_assembly_parms_t assembly_parms = {
        .primitive_topology = submesh->primitive_topology,
        .primitive_restart_enabled = submesh->primitive_restart_enabled
    };

    // TODO: skinned

    if (submesh->indices != NULL) {
        mg_draw_indexed(&assembly_parms, submesh->indices, submesh->indices_count, 0);
    } else  {
        mg_draw(&assembly_parms, submesh->vertices_count, 0);
    }
}

static mgfx_features_t get_pipeline_features(mgfx_material_state_t *material)
{
    mgfx_features_t features = 0;
    bool env;
    if (rdpq_mat_ext_get_bool(material->rdpq_mat, "mgfx.env", &env) && env) {
        features |= MGFX_FEATURE_ENV_MAP;
    }
    return features;
}

static pipeline_key get_pipeline_key(mgfx_submesh_t *submesh, mgfx_features_t features)
{
    pipeline_key key = mg_vertex_layout_get_hash(&submesh->vertex_layout);
    fnv1a_step(&key, features);
    return key;
}

static mg_pipeline_t *get_submesh_pipeline(mgfx_submesh_t *submesh, mgfx_features_t features, pipeline_key *key)
{
    *key = get_pipeline_key(submesh, features);

    mg_pipeline_t *pipeline = hashtable_lookup(&global_registry.pipelines, *key);
    if (pipeline == NULL) {
        pipeline = mg_pipeline_create(&(mg_pipeline_parms_t) {
            .vertex_layout = submesh->vertex_layout,
            .vertex_shader_ucode = mgfx_get_shader_ucode(features)
        });
        hashtable_insert(&global_registry.pipelines, *key, pipeline);
    }

    return pipeline;
}

static void init_mesh_state(mgfx_mesh_state_t *mesh_state, mgfx_submesh_state_t *submeshes, mgfx_mesh_t *mesh, mgfx_material_state_t *materials)
{
    mesh_state->submeshes = submeshes;

    for (size_t i = 0; i < mesh->submesh_count; i++) {
        mgfx_submesh_state_t *submesh_state = &mesh_state->submeshes[i];
        mgfx_submesh_t *submesh = &mesh->submeshes[i];

        mgfx_features_t pipeline_features = 0;
        if (submesh->material_index >= 0) {
            mgfx_material_state_t *material = &materials[submesh->material_index];
            pipeline_features = get_pipeline_features(material);
        }

        submesh_state->pipeline = get_submesh_pipeline(submesh, pipeline_features, &submesh_state->pipeline_key);

        rspq_block_begin();
        draw_submesh(submesh);
        submesh_state->block = rspq_block_end();
    }
}

static mg_geometry_flags_t get_geom_flags(rdpq_mat_t *mat)
{
    uint32_t flags;
    if (rdpq_mat_ext_get_int(mat, "mg.geometry_flags", &flags)) {
        return (mg_geometry_flags_t)flags;
    } else {
        return MG_GEOMETRY_FLAGS_SHADE_ENABLED | MG_GEOMETRY_FLAGS_Z_ENABLED | MG_GEOMETRY_FLAGS_TEX_ENABLED;
    }
}

static sprite_t *get_main_texture(rdpq_mat_t *material)
{
    sprite_t *tex0 = NULL;
    sprite_t *tex1 = NULL;
    rdpq_mat_get_textures(material, &tex0, &tex1);
    if (tex0) return tex0;
    return tex1;
}

static mgfx_texturing_t *get_texturing(rdpq_mat_t *material)
{
    sprite_t *main_texture = get_main_texture(material);
    if (main_texture == NULL) return NULL;

    // TODO: Pre-scale tex coords offline in mkmodel
    mgfx_texturing_parms_t parms = {
        .scale = {
            main_texture->width,
            main_texture->height
        }
        // TODO: offset for bilinear filtering?
    };

    mgfx_texturing_t *texturing = malloc_uncached(sizeof(mgfx_texturing_t));
    mgfx_get_texturing(texturing, &parms);
    return texturing;
}

static void init_material_state(mgfx_material_state_t *material_state, const char *material_name, rdpq_matdb_t *matdb)
{
    material_state->rdpq_mat = rdpq_matdb_load(matdb, material_name);
    material_state->geom_flags = get_geom_flags(material_state->rdpq_mat);
    material_state->texturing = get_texturing(material_state->rdpq_mat);
}

static mgfx_model_state_t *create_model_state(mgfx_model_t *model)
{
    size_t state_size = get_model_state_size(model);
    mgfx_model_state_t *state = calloc(1, state_size);

    state->materials = (mgfx_material_state_t*)&state[1];
    for (size_t i = 0; i < model->materials_count; i++) {
        init_material_state(&state->materials[i], model->materials[i], model->matdb);
    }

    state->meshes = (mgfx_mesh_state_t*)&state->materials[model->materials_count];
    mgfx_submesh_state_t *next_submesh_ptr = (mgfx_submesh_state_t*)&state->meshes[model->meshes_count];
    for (size_t i = 0; i < model->meshes_count; i++) {
        init_mesh_state(&state->meshes[i], next_submesh_ptr, &model->meshes[i], state->materials);
        next_submesh_ptr += model->meshes[i].submesh_count;
    }
    
    return state;
}

static void mark_matrix_dirty(mgfx_node_t *node)
{
    node->flags |= MGFX_ALL_MTX_DIRTY_FLAGS;
}

mgfx_instance_t *mgfx_model_instantiate(mgfx_model_t *model, mgfx_instance_config_t *config)
{
    size_t instance_size = sizeof(mgfx_instance_t) + model->nodes_count * sizeof(mgfx_node_t);
    mgfx_instance_t *instance = calloc(1, instance_size);

    instance->model = model;
    instance->nodes = (mgfx_node_t*)&instance[1];
    instance->buffer_count = get_buffer_count(config);

    for (size_t i = 0; i < model->nodes_count; i++) {
        mgfx_node_t *node = &instance->nodes[i];
        node->data = &model->nodes[i];
        node->instance = instance;
        memcpy(&node->transform, &node->data->transform, sizeof(mgfx_transform_t));
        node->rsp_matrices = malloc_uncached(sizeof(mg_matrix_t) * instance->buffer_count);
        mark_matrix_dirty(node);
    }

    if (model->state == NULL) {
        model->state = create_model_state(model);
    }
    
    return instance;
}

static void free_node(mgfx_node_t *node)
{
    if (node->rsp_matrices) {
        free_uncached(node->rsp_matrices);
    }
}

void mgfx_instance_free(mgfx_instance_t *instance)
{
    for (size_t i = 0; i < instance->model->nodes_count; i++) {
        free_node(&instance->nodes[i]);
    }
    
    free(instance);
}

mgfx_model_t *mgfx_instance_get_model(mgfx_instance_t *instance)
{
    return instance->model;
}

mgfx_node_t *mgfx_instance_get_root_node(mgfx_instance_t *instance)
{
    mgfx_model_t *model = mgfx_instance_get_model(instance);
    return &instance->nodes[model->root_node_index];
}

mgfx_node_t *mgfx_instance_find_node(mgfx_instance_t *instance, const char *name)
{
    for (size_t i = 0; i < instance->model->nodes_count; i++) {
        if (strcmp(instance->model->nodes[i].name, name) == 0) {
            return &instance->nodes[i];
        }
    }
    return NULL;
}

static mg_matrix_t *get_current_rsp_matrix(mgfx_node_t *node)
{
    return node->rsp_matrices + node->instance->current_buffer;
}

static void update_node_matrix(mgfx_node_t *node)
{
    uint32_t dirty_flag = 1 << node->instance->current_buffer;

    if ((node->flags & dirty_flag) == 0) return;

    fm_mat4_t matrix;
    fm_mat4_from_srt(&matrix, 
        &node->transform.scale, 
        &node->transform.rotation, 
        &node->transform.position);
    
    mg_matrix_convert(get_current_rsp_matrix(node), &matrix);

    node->flags &= ~dirty_flag;
}

static void update_matrices(mgfx_instance_t *instance)
{
    for (size_t i = 0; i < instance->model->nodes_count; i++) {
        mgfx_node_t *node = &instance->nodes[i];
        update_node_matrix(node);
    }

    instance->current_buffer = (instance->current_buffer + 1) % instance->buffer_count;
}

static void material_begin(mgfx_material_state_t *material)
{
    // TODO: block?
    if (material->rdpq_mat != NULL)
        rdpq_mat_draw_begin(material->rdpq_mat);

    mg_set_geometry_flags(material->geom_flags);

    if (material->texturing)
        mg_uniform_load(get_texturing_uniform(), material->texturing);

    mg_draw_begin();
}

static void material_end(mgfx_material_state_t *material)
{
    mg_draw_end();

    if (material->rdpq_mat != NULL)
        rdpq_mat_draw_end(material->rdpq_mat);
}

static void draw_mesh(mgfx_mesh_t *mesh, mgfx_mesh_state_t *mesh_state, mgfx_drawing_state_t *drawing_state, mgfx_model_state_t *model_state)
{
    for (size_t i = 0; i < mesh->submesh_count; i++) {
        mgfx_submesh_t *submesh = &mesh->submeshes[i];
        int32_t material_index = submesh->material_index;
        bool is_applying_material = false;

        if (drawing_state->material_filter < 0) {
            if (material_index >= 0) {
                if (material_index != drawing_state->current_material) {
                    material_begin(&model_state->materials[material_index]);
                    drawing_state->current_material = material_index;
                    is_applying_material = true;
                }
            }
        } else if (material_index != drawing_state->material_filter) {
            continue;
        }

        mgfx_submesh_state_t *submesh_state = &mesh_state->submeshes[i];

        if (submesh_state->pipeline_key != drawing_state->current_pipeline) {
            mg_pipeline_bind(submesh_state->pipeline);
            drawing_state->current_pipeline = submesh_state->pipeline_key;
        }

        mg_bind_vertex_buffer(submesh->vertices);
        rspq_block_run(submesh_state->block);

        if (is_applying_material) {
            material_end(&model_state->materials[material_index]);
        }
    }
}

static void draw_node(mgfx_node_t *node, mgfx_drawing_state_t *drawing_state)
{
    if (node->data->mesh_index < 0)
        return;
        
    mgfx_mesh_t *mesh = &node->instance->model->meshes[node->data->mesh_index];
    mgfx_mesh_state_t *mesh_state = &node->instance->model->state->meshes[node->data->mesh_index];

    draw_mesh(mesh, mesh_state, drawing_state, node->instance->model->state);
}

static uint32_t draw_node_tree(mgfx_node_t *node, mgfx_drawing_state_t *drawing_state, bool skip_pop)
{
    mg_matrix_push_multiply(get_current_rsp_matrix(node));

    draw_node(node, drawing_state);

    uint32_t pop_count = 0;

    for (size_t i = 0; i < node->data->children_count; i++) {
        mgfx_node_t *child_node = &node->instance->nodes[node->data->children_indices[i]];
        pop_count = draw_node_tree(child_node, drawing_state, i == node->data->children_count-1);
    }

    pop_count += 1;

    if (skip_pop) {
        return pop_count;
    }

    mg_matrix_pop_count(pop_count);
    return 0;
}

void mgfx_instance_draw(mgfx_instance_t *instance)
{
    mgfx_drawing_state_t drawing_state = {
        .material_filter = -1,
        .current_material = -1
    };

    update_matrices(instance);
    mgfx_node_t *root_node = &instance->nodes[instance->model->root_node_index];
    draw_node_tree(root_node, &drawing_state, false);

    // TODO: Alternative code path that sorts by materials first
}

void mgfx_instance_update(mgfx_instance_t *instance, float deltatime)
{
    // TODO
}

mgfx_node_t *mgfx_node_get_parent(mgfx_node_t *node)
{
    if (node->data->parent_index)
        return NULL;
    
    return &node->instance->nodes[node->data->parent_index];
}

uint32_t mgfx_node_get_children_count(const mgfx_node_t *node)
{
    return node->data->children_count;
}

mgfx_node_t *mgfx_node_get_child(mgfx_node_t *node, uint32_t index)
{
    uint32_t children_count = mgfx_node_get_children_count(node);
    assertf(index < children_count, "Child index %ld is out of range: node has %ld children", index, children_count);
    uint32_t child_index = node->data->children_indices[index];
    return &node->instance->nodes[child_index];
}

const fm_vec3_t *mgfx_node_get_pos(mgfx_node_t *node)
{
    return &node->transform.position;
}

void mgfx_node_set_pos(mgfx_node_t *node, const fm_vec3_t *pos)
{
    node->transform.position = *pos;
    mark_matrix_dirty(node);
}

const fm_quat_t *mgfx_node_get_rot(mgfx_node_t *node)
{
    return &node->transform.rotation;
}

void mgfx_node_set_rot(mgfx_node_t *node, const fm_quat_t *rot)
{
    node->transform.rotation = *rot;
    mark_matrix_dirty(node);
}

const fm_vec3_t *mgfx_node_get_scale(mgfx_node_t *node)
{
    return &node->transform.scale;
}

void mgfx_node_set_scale(mgfx_node_t *node, const fm_vec3_t *scale)
{
    node->transform.scale = *scale;
    mark_matrix_dirty(node);
}

uint32_t mgfx_model_get_meshes_count(const mgfx_model_t *model)
{
    return model->meshes_count;
}

mgfx_mesh_t *mgfx_model_get_mesh(mgfx_model_t *model, uint32_t index)
{
    assertf(index < model->meshes_count, "Mesh index %ld is out of range: model has %ld meshes", index, model->meshes_count);
    return &model->meshes[index];
}

mgfx_mesh_t *mgfx_model_find_mesh(mgfx_model_t *model, const char *name)
{
    for (size_t i = 0; i < model->meshes_count; i++) {
        mgfx_mesh_t *mesh = &model->meshes[i];
        if (mesh->name != NULL && strcmp(mesh->name, name) == 0) {
            return mesh;
        }
    }
    return NULL;
}

/** Constructor to initialize the texture cache */
__attribute__((constructor))
void __mgfx_model_init(void)
{
    // Initialize the texture cache
    hashtable_init(&global_registry.pipelines, 16, NULL);
}
