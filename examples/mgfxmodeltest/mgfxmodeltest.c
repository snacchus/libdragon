#include <libdragon.h>

#include "debug_overlay.h"

#define FB_COUNT    3

#define TICKRATE   60
#define DELTATIME  (1.0f/(double)TICKRATE)

#define STICK_DEADZONE       10
#define IGNORE_DEADZONE(v)   ((v) > STICK_DEADZONE || (v) < -STICK_DEADZONE ? (v) : 0)

#define CAMERA_YAW_SPEED            0.015f
#define CAMERA_PITCH_SPEED          0.015f
#define CAMERA_DISTANCE_SPEED       (0.05f * 64)
#define CAMERA_DISTANCE_SPEED_FAST  (0.5f * 64)
#define CAMERA_MIN_PITCH            (-M_PI_2 * 0.9)
#define CAMERA_MAX_PITCH            (M_PI_2 * 0.9)

typedef struct
{
    mg_matrix_t view;
    mgfx_fog_t fog;
    mgfx_lighting_t lighting;
} scene_raw_data;

static double subtick;
static uint32_t fb_index = 0;

static uint64_t frames = 0;
static bool display_metrics = false;
static bool request_display_metrics = false;
static float last_3d_fps = 0.0f;

static fm_vec3_t camera_position = {{4.47f * 0.051812f * 64, 134.180f * 0.051812f * 64, 124.243f * 0.051812f * 64}};
static float camera_yaw = 0.030796327f;
static float camera_pitch = -0.908407346f;

static surface_t *zbuffer;
static mg_shader_metadata_t *mgfx_shader_metadata;
static mgfx_model_t *model;
static mgfx_instance_t *model_instance;

static mg_viewport_t viewport;
static mg_culling_parms_t culling;
static fm_mat4_t view_matrix;
static mg_matrix_t *projection;
static scene_raw_data *scene_uniform_buffer[FB_COUNT];
static mg_uniform_t *fog_uniform;
static mg_uniform_t *lighting_uniform;

void init()
{
	debug_init(DEBUG_FEATURE_LOG_EMU | DEBUG_FEATURE_LOG_USB);
    dfs_init(DFS_DEFAULT_LOCATION);
    joypad_init();
    resolution_t resolution = RESOLUTION_320x240;
    display_init(resolution, DEPTH_16_BPP, FB_COUNT, GAMMA_NONE, FILTERS_RESAMPLE_ANTIALIAS_DEDITHER);
    zbuffer = display_get_zbuf();
    rdpq_init();
    mg_init();
    //rdpq_debug_start();
    //rdpq_debug_log(true);

    rspq_profile_start();
    debug_overlay_init();

    float near_plane = 100.f;
    float far_plane = 30000.f;

    viewport = (mg_viewport_t) {
        .x = 0,
        .y = 0,
        .width = resolution.width,
        .height = resolution.height,
        .minDepth = 0.0f,
        .maxDepth = 1.0f,
        .z_near = near_plane,
        .z_far = far_plane
    };
    
    culling = (mg_culling_parms_t) {
        .cull_mode = MG_CULL_MODE_BACK
    };
    
    for (size_t i = 0; i < FB_COUNT; i++)
    {
        scene_uniform_buffer[i] = malloc_uncached(sizeof(scene_raw_data));
    }

    fm_mat4_t proj;
    float aspect_ratio = (float)resolution.width / (float)resolution.height;
    mg_mat4_perspective(&proj, FM_DEG2RAD(85.f), aspect_ratio, near_plane, far_plane);
    projection = malloc_uncached(sizeof(mg_matrix_t));
    mg_matrix_convert(projection, &proj);

    mgfx_shader_metadata = mg_shader_metadata_extract(mgfx_get_shader_ucode(0));
    fog_uniform = mg_shader_metadata_find_uniform(mgfx_shader_metadata, MGFX_BINDING_FOG);
    lighting_uniform = mg_shader_metadata_find_uniform(mgfx_shader_metadata, MGFX_BINDING_LIGHTING);

    rdpq_mat_set_texture_path("rom:/");
    model = mgfx_model_load("rom:/test.mgfx");
    model_instance = mgfx_model_instantiate(model, &(mgfx_instance_config_t) { .buffer_count = FB_COUNT });
}

void direction_from_pitch_yaw(fm_vec3_t *out, float pitch, float yaw)
{
    float ys, yc, ps, pc;
    fm_sincosf(yaw, &ys, &yc);
    fm_sincosf(pitch, &ps, &pc);
    *out = (fm_vec3_t){{
        -pc * ys,
        ps,
        -pc * yc
    }};
}

void update_fixed(float deltatime)
{
    joypad_inputs_t inputs = joypad_get_inputs(JOYPAD_PORT_1);

    int8_t stick_x = IGNORE_DEADZONE(inputs.stick_x);
    int8_t stick_y = IGNORE_DEADZONE(inputs.stick_y);
    int8_t cstick_x = IGNORE_DEADZONE(inputs.cstick_x);
    int8_t cstick_y = IGNORE_DEADZONE(inputs.cstick_y);

    camera_yaw -= cstick_x * deltatime * CAMERA_YAW_SPEED;
    camera_pitch -= cstick_y * deltatime * CAMERA_PITCH_SPEED;

    if (camera_yaw > M_TWOPI) camera_yaw -= M_TWOPI;
    if (camera_yaw < 0.0f) camera_yaw += M_TWOPI;

    if (camera_pitch > CAMERA_MAX_PITCH) camera_pitch = CAMERA_MAX_PITCH;
    if (camera_pitch < CAMERA_MIN_PITCH) camera_pitch = CAMERA_MIN_PITCH;

    float distance_speed = deltatime * (inputs.btn.z ? CAMERA_DISTANCE_SPEED : CAMERA_DISTANCE_SPEED_FAST);

    fm_vec3_t up = {{0, 1, 0}};
    fm_vec3_t right;
    fm_vec3_t forward;
    direction_from_pitch_yaw(&forward, camera_pitch, camera_yaw);
    fm_vec3_cross(&right, &forward, &up);
    fm_vec3_scale(&forward, &forward, stick_y);
    fm_vec3_scale(&right, &right, stick_x);
    fm_vec3_add(&forward, &forward, &right);
    fm_vec3_scale(&forward, &forward, distance_speed);
    fm_vec3_add(&camera_position, &camera_position, &forward);
}

void update(float deltatime)
{
    joypad_buttons_t btn = joypad_get_buttons_pressed(JOYPAD_PORT_1);

    // L toggles the debug/profiler overlay on/off
    if (btn.l) {
        request_display_metrics = !request_display_metrics;
        if (!request_display_metrics) display_metrics = false;
    }

    surface_t *framebuffer = display_get();
    rdpq_attach(framebuffer, zbuffer);
    rdpq_clear_z(ZBUF_MAX);
    rdpq_clear(color_from_packed32(0x1A1A1AFF));

    rdpq_mode_begin();
        rdpq_set_mode_standard();
        rdpq_mode_dithering(DITHER_SQUARE_SQUARE);
        rdpq_mode_zbuf(true, true);
        rdpq_mode_persp(true);
        rdpq_mode_filter(FILTER_BILINEAR);
        rdpq_mode_combiner(RDPQ_COMBINER_FLAT);
    rdpq_mode_end();

    rdpq_set_prim_color(color_from_packed32(0x6951c1ff));

    // Set viewport, culling mode and geometry flags
    mg_set_viewport(&viewport);
    mg_set_culling(&culling);
    mg_matrix_load_projection(projection);
    
    fm_vec3_t forward;
    fm_vec3_t up = {{0, 1, 0}};
    direction_from_pitch_yaw(&forward, camera_pitch, camera_yaw);
    fm_mat4_look(&view_matrix, &camera_position, &forward, &up);
    mg_matrix_convert(&scene_uniform_buffer[fb_index]->view, &view_matrix);
    mg_matrix_load(&scene_uniform_buffer[fb_index]->view);

    mgfx_get_fog(&scene_uniform_buffer[fb_index]->fog, &(mgfx_fog_parms_t) { 0 });
    mg_uniform_load(fog_uniform, &scene_uniform_buffer[fb_index]->fog);

    fm_vec4_t light_position = {{ 0.196116f, -0.784465f, -0.588348f, 0.0f }};
    fm_mat4_mul_vec4(&light_position, &view_matrix, &light_position);

    mgfx_light_parms_t light = {
        .color = color_from_packed32(0xFFFFFFFF),
        .position = light_position
    };
    mgfx_get_lighting(&scene_uniform_buffer[fb_index]->lighting, &(mgfx_lighting_parms_t) {
        .ambient_color = color_from_packed32(0x101010ff),
        .light_count = 1,
        .lights = &light
    });
    mg_uniform_load(lighting_uniform, &scene_uniform_buffer[fb_index]->lighting);

    mgfx_instance_draw(model_instance);

    if (display_metrics) {
        debug_draw_perf_overlay(last_3d_fps);
    }

    rdpq_detach_show();

    rspq_profile_next_frame();

    if (frames == 30) {
        if (!display_metrics) {
            last_3d_fps = display_get_fps();
            rspq_wait();
            rspq_profile_get_data(&profile_data);
            if (request_display_metrics) display_metrics = true;
        }

        frames = 0;
        rspq_profile_reset();
    }

    frames++;

    fb_index = (fb_index + 1) % FB_COUNT;
}

int main()
{
    init();

    float accumulator = 0;
    const float dt = DELTATIME;

    while (true)
    {
        joypad_poll();
        
        float frametime = display_get_delta_time();
        
        // In order to prevent problems if the game slows down significantly, we will clamp the maximum timestep the simulation can take
        if (frametime > 0.25f)
            frametime = 0.25f;
        
        // Perform the update in discrete steps (ticks)
        accumulator += frametime;
        while (accumulator >= dt)
        {
            update_fixed(dt);
            accumulator -= dt;
        }

        subtick = ((double)accumulator)/((double)dt);
        update(frametime);
    }
}
