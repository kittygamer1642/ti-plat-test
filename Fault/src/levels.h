#ifndef LEVELS_H
#define LEVELS_H

#include <stdint.h>
#include <stdbool.h>

// Matches your JSON "objects" structure
typedef struct {
    uint8_t type;         // 0 for Danger, etc.
    uint16_t start_time;
    uint16_t end_time;

    bool loop;
    uint8_t color;
    
    // Bounds: x, y, w, h
    float start_x;
    float start_y;
    int start_w;
    int start_h;
    
    float end_x;
    float end_y;
    int end_w;
    int end_h;
} LevelObject;

typedef struct {
    const char* name;
    float spawn_x;
    float spawn_y;
    const char* caption;
    uint16_t object_count;
    const LevelObject* objects;
} Level;

// Expose the levels array to main game loop
extern const Level game_levels[];
extern const uint16_t total_levels;

#endif
