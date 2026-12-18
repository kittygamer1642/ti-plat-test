#include <stdbool.h>
#include "levels.h"
#include <stddef.h>

static const LevelObject level_0_objects[4] = {
    {
        .type = 0, .start_time = 0, .end_time = 100, .loop = true, .color = 0,
        .start_x = 77.0f, .start_y = 94.0f, .start_w = 40, .start_h = 10,
        .end_x = 77.0f, .end_y = 94.0f, .end_w = 40, .end_h = 10
    },
    {
        .type = 0, .start_time = 0, .end_time = 100, .loop = true, .color = 0,
        .start_x = 107.0f, .start_y = 64.0f, .start_w = 10, .start_h = 40,
        .end_x = 107.0f, .end_y = 64.0f, .end_w = 10, .end_h = 40
    },
    {
        .type = 0, .start_time = 0, .end_time = 100, .loop = true, .color = 0,
        .start_x = 20.0f, .start_y = 94.0f, .start_w = 10, .start_h = 40,
        .end_x = 20.0f, .end_y = 94.0f, .end_w = 10, .end_h = 40
    },
    {
        .type = 3, .start_time = 0, .end_time = 100, .loop = true, .color = 28,
        .start_x = 257.0f, .start_y = 187.0f, .start_w = 20, .start_h = 20,
        .end_x = 257.0f, .end_y = 187.0f, .end_w = 20, .end_h = 20
    },
};

static const LevelObject level_1_objects[5] = {
    {
        .type = 0, .start_time = 0, .end_time = 100, .loop = true, .color = 0,
        .start_x = 77.0f, .start_y = 93.0f, .start_w = 40, .start_h = 10,
        .end_x = 77.0f, .end_y = 93.0f, .end_w = 40, .end_h = 10
    },
    {
        .type = 0, .start_time = 0, .end_time = 100, .loop = true, .color = 0,
        .start_x = 117.0f, .start_y = 1.0f, .start_w = 10, .start_h = 102,
        .end_x = 117.0f, .end_y = 1.0f, .end_w = 10, .end_h = 102
    },
    {
        .type = 0, .start_time = 0, .end_time = 100, .loop = true, .color = 0,
        .start_x = 1.0f, .start_y = 93.0f, .start_w = 40, .start_h = 10,
        .end_x = 1.0f, .end_y = 93.0f, .end_w = 40, .end_h = 10
    },
    {
        .type = 3, .start_time = 0, .end_time = 100, .loop = true, .color = 28,
        .start_x = 257.0f, .start_y = 187.0f, .start_w = 20, .start_h = 20,
        .end_x = 257.0f, .end_y = 187.0f, .end_w = 20, .end_h = 20
    },
    {
        .type = 1, .start_time = 0, .end_time = 100, .loop = true, .color = 224,
        .start_x = 136.0f, .start_y = 139.0f, .start_w = 10, .start_h = 40,
        .end_x = 136.0f, .end_y = 139.0f, .end_w = 10, .end_h = 40
    },
};

static const LevelObject level_2_objects[7] = {
    {
        .type = 0, .start_time = 0, .end_time = 100, .loop = true, .color = 0,
        .start_x = 80.0f, .start_y = 0.0f, .start_w = 10, .start_h = 100,
        .end_x = 80.0f, .end_y = 0.0f, .end_w = 10, .end_h = 100
    },
    {
        .type = 0, .start_time = 0, .end_time = 100, .loop = true, .color = 0,
        .start_x = 1.0f, .start_y = 147.0f, .start_w = 200, .start_h = 10,
        .end_x = 1.0f, .end_y = 147.0f, .end_w = 200, .end_h = 10
    },
    {
        .type = 0, .start_time = 0, .end_time = 100, .loop = true, .color = 0,
        .start_x = 90.0f, .start_y = 90.0f, .start_w = 110, .start_h = 10,
        .end_x = 90.0f, .end_y = 90.0f, .end_w = 110, .end_h = 10
    },
    {
        .type = 1, .start_time = 0, .end_time = 100, .loop = true, .color = 224,
        .start_x = 105.0f, .start_y = 122.0f, .start_w = 10, .start_h = 25,
        .end_x = 105.0f, .end_y = 122.0f, .end_w = 10, .end_h = 25
    },
    {
        .type = 1, .start_time = 0, .end_time = 100, .loop = true, .color = 224,
        .start_x = 154.0f, .start_y = 100.0f, .start_w = 10, .start_h = 25,
        .end_x = 154.0f, .end_y = 100.0f, .end_w = 10, .end_h = 25
    },
    {
        .type = 0, .start_time = 0, .end_time = 100, .loop = true, .color = 0,
        .start_x = 259.0f, .start_y = 1.0f, .start_w = 10, .start_h = 200,
        .end_x = 259.0f, .end_y = 1.0f, .end_w = 10, .end_h = 200
    },
    {
        .type = 3, .start_time = 0, .end_time = 100, .loop = true, .color = 28,
        .start_x = 24.0f, .start_y = 185.0f, .start_w = 20, .start_h = 20,
        .end_x = 24.0f, .end_y = 185.0f, .end_w = 20, .end_h = 20
    },
};

static const LevelObject level_3_objects[5] = {
    {
        .type = 0, .start_time = 0, .end_time = 100, .loop = true, .color = 0,
        .start_x = 1.0f, .start_y = 147.0f, .start_w = 320, .start_h = 10,
        .end_x = 1.0f, .end_y = 147.0f, .end_w = 320, .end_h = 10
    },
    {
        .type = 0, .start_time = 0, .end_time = 100, .loop = true, .color = 0,
        .start_x = -1.0f, .start_y = 90.0f, .start_w = 320, .start_h = 10,
        .end_x = -1.0f, .end_y = 90.0f, .end_w = 320, .end_h = 10
    },
    {
        .type = 1, .start_time = 0, .end_time = 100, .loop = true, .color = 224,
        .start_x = 105.0f, .start_y = 122.0f, .start_w = 10, .start_h = 25,
        .end_x = 105.0f, .end_y = 100.0f, .end_w = 10, .end_h = 25
    },
    {
        .type = 1, .start_time = 0, .end_time = 100, .loop = true, .color = 224,
        .start_x = 211.0f, .start_y = 100.0f, .start_w = 10, .start_h = 25,
        .end_x = 211.0f, .end_y = 122.0f, .end_w = 10, .end_h = 25
    },
    {
        .type = 3, .start_time = 0, .end_time = 100, .loop = true, .color = 28,
        .start_x = 287.0f, .start_y = 114.0f, .start_w = 20, .start_h = 20,
        .end_x = 287.0f, .end_y = 114.0f, .end_w = 20, .end_h = 20
    },
};

static const LevelObject level_4_objects[9] = {
    {
        .type = 0, .start_time = 0, .end_time = 100, .loop = true, .color = 0,
        .start_x = 0.0f, .start_y = 147.0f, .start_w = 125, .start_h = 10,
        .end_x = 0.0f, .end_y = 147.0f, .end_w = 125, .end_h = 10
    },
    {
        .type = 0, .start_time = 0, .end_time = 100, .loop = true, .color = 0,
        .start_x = 39.0f, .start_y = 90.0f, .start_w = 280, .start_h = 10,
        .end_x = 39.0f, .end_y = 90.0f, .end_w = 280, .end_h = 10
    },
    {
        .type = 1, .start_time = 0, .end_time = 200, .loop = true, .color = 224,
        .start_x = 264.0f, .start_y = 100.0f, .start_w = 10, .start_h = 47,
        .end_x = 0.0f, .end_y = 100.0f, .end_w = 10, .end_h = 47
    },
    {
        .type = 3, .start_time = 0, .end_time = 100, .loop = true, .color = 28,
        .start_x = 287.0f, .start_y = 114.0f, .start_w = 20, .start_h = 20,
        .end_x = 287.0f, .end_y = 114.0f, .end_w = 20, .end_h = 20
    },
    {
        .type = 0, .start_time = 0, .end_time = 100, .loop = true, .color = 0,
        .start_x = 39.0f, .start_y = 0.0f, .start_w = 10, .start_h = 100,
        .end_x = 39.0f, .end_y = 0.0f, .end_w = 10, .end_h = 100
    },
    {
        .type = 0, .start_time = 0, .end_time = 100, .loop = true, .color = 0,
        .start_x = 169.0f, .start_y = 147.0f, .start_w = 150, .start_h = 10,
        .end_x = 169.0f, .end_y = 147.0f, .end_w = 150, .end_h = 10
    },
    {
        .type = 0, .start_time = 0, .end_time = 100, .loop = true, .color = 0,
        .start_x = 115.0f, .start_y = 157.0f, .start_w = 10, .start_h = 30,
        .end_x = 115.0f, .end_y = 157.0f, .end_w = 10, .end_h = 30
    },
    {
        .type = 0, .start_time = 0, .end_time = 100, .loop = true, .color = 0,
        .start_x = 115.0f, .start_y = 187.0f, .start_w = 64, .start_h = 10,
        .end_x = 115.0f, .end_y = 187.0f, .end_w = 64, .end_h = 10
    },
    {
        .type = 0, .start_time = 0, .end_time = 100, .loop = true, .color = 0,
        .start_x = 169.0f, .start_y = 157.0f, .start_w = 10, .start_h = 30,
        .end_x = 169.0f, .end_y = 157.0f, .end_w = 10, .end_h = 30
    },
};

static const LevelObject level_5_objects[19] = {
    {
        .type = 0, .start_time = 0, .end_time = 100, .loop = true, .color = 0,
        .start_x = 1.0f, .start_y = 147.0f, .start_w = 75, .start_h = 10,
        .end_x = 1.0f, .end_y = 147.0f, .end_w = 75, .end_h = 10
    },
    {
        .type = 0, .start_time = 0, .end_time = 100, .loop = true, .color = 0,
        .start_x = 39.0f, .start_y = 90.0f, .start_w = 235, .start_h = 10,
        .end_x = 39.0f, .end_y = 90.0f, .end_w = 235, .end_h = 10
    },
    {
        .type = 1, .start_time = 0, .end_time = 150, .loop = true, .color = 224,
        .start_x = 309.0f, .start_y = 1.0f, .start_w = 10, .start_h = 39,
        .end_x = 115.0f, .end_y = 1.0f, .end_w = 10, .end_h = 39
    },
    {
        .type = 3, .start_time = 0, .end_time = 100, .loop = true, .color = 28,
        .start_x = 287.0f, .start_y = 114.0f, .start_w = 20, .start_h = 20,
        .end_x = 287.0f, .end_y = 114.0f, .end_w = 20, .end_h = 20
    },
    {
        .type = 0, .start_time = 0, .end_time = 100, .loop = true, .color = 0,
        .start_x = 39.0f, .start_y = 0.0f, .start_w = 10, .start_h = 50,
        .end_x = 39.0f, .end_y = 0.0f, .end_w = 10, .end_h = 50
    },
    {
        .type = 0, .start_time = 0, .end_time = 100, .loop = true, .color = 0,
        .start_x = 124.0f, .start_y = 147.0f, .start_w = 150, .start_h = 10,
        .end_x = 124.0f, .end_y = 147.0f, .end_w = 150, .end_h = 10
    },
    {
        .type = 0, .start_time = 0, .end_time = 100, .loop = true, .color = 0,
        .start_x = 115.0f, .start_y = 40.0f, .start_w = 10, .start_h = 60,
        .end_x = 115.0f, .end_y = 40.0f, .end_w = 10, .end_h = 60
    },
    {
        .type = 0, .start_time = 0, .end_time = 100, .loop = true, .color = 0,
        .start_x = 31.0f, .start_y = 157.0f, .start_w = 10, .start_h = 30,
        .end_x = 31.0f, .end_y = 157.0f, .end_w = 10, .end_h = 30
    },
    {
        .type = 0, .start_time = 0, .end_time = 100, .loop = true, .color = 0,
        .start_x = 164.0f, .start_y = 40.0f, .start_w = 155, .start_h = 10,
        .end_x = 164.0f, .end_y = 40.0f, .end_w = 155, .end_h = 10
    },
    {
        .type = 0, .start_time = 0, .end_time = 100, .loop = true, .color = 0,
        .start_x = 124.0f, .start_y = 157.0f, .start_w = 10, .start_h = 50,
        .end_x = 124.0f, .end_y = 157.0f, .end_w = 10, .end_h = 50
    },
    {
        .type = 0, .start_time = 0, .end_time = 100, .loop = true, .color = 0,
        .start_x = 211.0f, .start_y = 200.0f, .start_w = 10, .start_h = 40,
        .end_x = 211.0f, .end_y = 200.0f, .end_w = 10, .end_h = 40
    },
    {
        .type = 0, .start_time = 0, .end_time = 100, .loop = true, .color = 0,
        .start_x = 74.0f, .start_y = 200.0f, .start_w = 10, .start_h = 40,
        .end_x = 74.0f, .end_y = 200.0f, .end_w = 10, .end_h = 40
    },
    {
        .type = 0, .start_time = 0, .end_time = 100, .loop = true, .color = 0,
        .start_x = 261.0f, .start_y = 200.0f, .start_w = 60, .start_h = 10,
        .end_x = 261.0f, .end_y = 200.0f, .end_w = 60, .end_h = 10
    },
    {
        .type = 0, .start_time = 0, .end_time = 100, .loop = true, .color = 0,
        .start_x = 264.0f, .start_y = 100.0f, .start_w = 10, .start_h = 48,
        .end_x = 264.0f, .end_y = 100.0f, .end_w = 10, .end_h = 48
    },
    {
        .type = 1, .start_time = 0, .end_time = 200, .loop = true, .color = 224,
        .start_x = 274.0f, .start_y = 90.0f, .start_w = 45, .start_h = 10,
        .end_x = 274.0f, .end_y = 90.0f, .end_w = 5, .end_h = 10
    },
    {
        .type = 1, .start_time = 0, .end_time = 100, .loop = true, .color = 224,
        .start_x = 221.0f, .start_y = 200.0f, .start_w = 40, .start_h = 10,
        .end_x = 256.0f, .end_y = 200.0f, .end_w = 5, .end_h = 10
    },
    {
        .type = 1, .start_time = 0, .end_time = 100, .loop = true, .color = 224,
        .start_x = 211.0f, .start_y = 157.0f, .start_w = 10, .start_h = 20,
        .end_x = 211.0f, .end_y = 180.0f, .end_w = 10, .end_h = 20
    },
    {
        .type = 1, .start_time = 0, .end_time = 200, .loop = true, .color = 224,
        .start_x = 1.0f, .start_y = 120.0f, .start_w = 40, .start_h = 10,
        .end_x = 224.0f, .end_y = 120.0f, .end_w = 40, .end_h = 10
    },
    {
        .type = 0, .start_time = 0, .end_time = 100, .loop = true, .color = 0,
        .start_x = 124.0f, .start_y = 130.0f, .start_w = 10, .start_h = 18,
        .end_x = 124.0f, .end_y = 130.0f, .end_w = 10, .end_h = 18
    },
};

const uint16_t total_levels = 6;
const Level game_levels[] = {
    {
        .name = "Getting Started",
        .caption = "Arrow keys to move.",
        .spawn_x = 50.0f, .spawn_y = 50.0f,
        .object_count = 4,
        .objects = level_0_objects
    },
    {
        .name = "Danger",
        .caption = "Watch out for courrupted walls!",
        .spawn_x = 50.0f, .spawn_y = 50.0f,
        .object_count = 5,
        .objects = level_1_objects
    },
    {
        .name = "Weave",
        .caption = "",
        .spawn_x = 40.0f, .spawn_y = 50.0f,
        .object_count = 7,
        .objects = level_2_objects
    },
    {
        .name = "Moving Walls",
        .caption = "They can move too...",
        .spawn_x = 40.0f, .spawn_y = 125.0f,
        .object_count = 5,
        .objects = level_3_objects
    },
    {
        .name = "Tunnel Rush",
        .caption = "",
        .spawn_x = 20.0f, .spawn_y = 25.0f,
        .object_count = 9,
        .objects = level_4_objects
    },
    {
        .name = "Maze",
        .caption = "",
        .spawn_x = 20.0f, .spawn_y = 25.0f,
        .object_count = 19,
        .objects = level_5_objects
    },
};