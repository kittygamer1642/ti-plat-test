#include <stdbool.h>
#include "levels.h"
#include <stddef.h>

static const LevelObject level_0_objects[8] = {
    {
        .type = 0, .start_time = 0, .end_time = 100, .loop = true, .color = 0,
        .start_x = 29.0f, .start_y = 83.0f, .start_w = 50, .start_h = 10,
        .end_x = 29.0f, .end_y = 83.0f, .end_w = 50, .end_h = 10
    },
    {
        .type = 0, .start_time = 0, .end_time = 100, .loop = true, .color = 0,
        .start_x = 125.0f, .start_y = 83.0f, .start_w = 50, .start_h = 10,
        .end_x = 125.0f, .end_y = 83.0f, .end_w = 50, .end_h = 10
    },
    {
        .type = 0, .start_time = 0, .end_time = 100, .loop = true, .color = 0,
        .start_x = 244.0f, .start_y = 83.0f, .start_w = 50, .start_h = 10,
        .end_x = 244.0f, .end_y = 83.0f, .end_w = 50, .end_h = 10
    },
    {
        .type = 0, .start_time = 0, .end_time = 100, .loop = true, .color = 0,
        .start_x = 29.0f, .start_y = 135.0f, .start_w = 240, .start_h = 10,
        .end_x = 29.0f, .end_y = 135.0f, .end_w = 240, .end_h = 10
    },
    {
        .type = 0, .start_time = 0, .end_time = 100, .loop = true, .color = 0,
        .start_x = 1.0f, .start_y = 110.0f, .start_w = 20, .start_h = 10,
        .end_x = 1.0f, .end_y = 110.0f, .end_w = 20, .end_h = 10
    },
    {
        .type = 0, .start_time = 0, .end_time = 100, .loop = true, .color = 0,
        .start_x = 269.0f, .start_y = 115.0f, .start_w = 10, .start_h = 30,
        .end_x = 244.0f, .end_y = 115.0f, .end_w = 10, .end_h = 30
    },
    {
        .type = 0, .start_time = 0, .end_time = 100, .loop = true, .color = 0,
        .start_x = 142.0f, .start_y = 125.0f, .start_w = 10, .start_h = 10,
        .end_x = 142.0f, .end_y = 125.0f, .end_w = 10, .end_h = 10
    },
    {
        .type = 0, .start_time = 0, .end_time = 100, .loop = true, .color = 0,
        .start_x = 291.0f, .start_y = 134.0f, .start_w = 30, .start_h = 10,
        .end_x = 291.0f, .end_y = 93.0f, .end_w = 30, .end_h = 10
    },
};

const uint16_t total_levels = 1;
const Level game_levels[] = {
    {
        .name = "test_level",
        .caption = "",
        .spawn_x = 50.0f, .spawn_y = 50.0f,
        .object_count = 8,
        .objects = level_0_objects
    },
};