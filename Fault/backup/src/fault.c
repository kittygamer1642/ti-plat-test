#include <graphx.h>
#include <keypadc.h>
#include <tice.h>
#include <stdlib.h>
#include <sys/util.h>
#include <time.h>
#include <math.h>
#include <string.h>

#include "levels.h"
#include "menu.h"

int gameState;

int selected = 0;


MenuItem play;
MenuItem levels;
MenuItem options;
MenuItem quit;

MenuItem* menuItems[4];

unsigned int score = 0;
unsigned int deaths = 0;

uint8_t cubeColor = gfx_pink;  // Magenta/Pink color

int move_x = 0;
int move_y = 0;
float speed = 0.1;

int newPosition[2];

int gameTimer;

// Track the current level index
int current_level_idx = 0;

// Temporary pointers to access level parameters easily
const Level* active_level = NULL;

// Active data pool for current obstacles (allows things to move/change states)
LevelObject active_objects[30]; // Set this to the max number of objects a level can have
uint16_t active_object_count = 0;
char* caption;

// function prototypes
void movePlayer();
void GameLoop();

// struct for defining rectangles
typedef struct {
    float x;
    float y;
    int w;
    int h;
} Rect;

// rect functions
void RectInit(Rect* self, float x, float y, int w, int h);
void SetRectPos(Rect* self, float x, float y);
void ChangeRectPos(Rect* self, float x, float y);
bool rectCollision(const Rect* rect1, const Rect* rect2);

// create a new rect
void RectInit(Rect* self, float x, float y, int w, int h) {
    self->x = x;
    self->y = y;
    self->w = w;
    self->h = h;
}

// set the position of a rect
void SetRectPos(Rect* self, float x, float y) {
    self->x = x;
    self->y = y;
}

// change the position of a rect
void ChangeRectPos(Rect* self, float x, float y) {
    self->x += x;
    self->y += y;
}

// draw a rect
void DrawRect(Rect* self, uint8_t color) {
    gfx_SetColor(color);
    gfx_FillRectangle((int)roundf(self->x), (int)roundf(self->y), self->w, self->h);
}

// check for a collision between 2 rectangles
bool rectCollision(const Rect* rect1, const Rect* rect2) {
    return gfx_CheckRectangleHotspot((int)roundf(rect1->x), (int)roundf(rect1->y), rect1->w, rect1->h, 
                                      (int)roundf(rect2->x), (int)roundf(rect2->y), rect2->w, rect2->h);
}

// define player
Rect player;

void DrawLevelObjects(void);
void checkObjectCollisions(void);

void LoadLevel(int level_index) {
    // 1. Prevent out-of-bounds crashes
    if (level_index < 0 || level_index >= total_levels) return;
    
    current_level_idx = level_index;
    
    // 2. Set our easy-access active pointer template
    active_level = &game_levels[level_index];
    
    // 3. Extract and assign the player's spawn positions
    player.x = active_level->spawn_x;
    player.y = active_level->spawn_y;

    caption = active_level->caption;
    
    // 4. Safely pull out object properties
    active_object_count = active_level->object_count;
    
    for (int i = 0; i < active_object_count; i++) {
        // Copy the read-only template data straight out into our active, mutable array
        active_objects[i] = active_level->objects[i];
    }
}

void DrawLevelObjects(void) {
    for (int i = 0; i < active_object_count; i++) {
        LevelObject* obj = &active_objects[i];
        
        if (gameTimer >= obj->start_time) {
            int duration = obj->end_time - obj->start_time;
            if (duration <= 0) continue; 

            int local_time;

            if (obj->loop) {
                // Double the duration space so we can track the trip forward AND backward
                int total_cycle = duration * 2;
                local_time = (gameTimer - obj->start_time) % total_cycle;
                if (local_time < 0) local_time += total_cycle;

                // If local_time is past the half-way mark, we reverse the travel direction
                if (local_time > duration) {
                    local_time = total_cycle - local_time; // Counts backward down to 0
                }
            } else {
                if (gameTimer > obj->end_time) continue;
                local_time = gameTimer - obj->start_time;
            }

            gfx_SetColor(obj->color);

            // Fixed-point math remains perfect for the eZ80 processor
            int draw_x = obj->start_x + ((obj->end_x - obj->start_x) * local_time) / duration;
            int draw_y = obj->start_y + ((obj->end_y - obj->start_y) * local_time) / duration;
            int draw_w = obj->start_w + ((obj->end_w - obj->start_w) * local_time) / duration;
            int draw_h = obj->start_h + ((obj->end_h - obj->start_h) * local_time) / duration;
            
            gfx_FillRectangle(draw_x, draw_y, draw_w, draw_h);
        }
    }
}

bool checkSolidCollision() {
    for (int i = 0; i < active_object_count; i++) {
        LevelObject* obj = &active_objects[i];
        
        if (gameTimer < obj->start_time) continue;

        int duration = obj->end_time - obj->start_time;
        if (duration <= 0) continue;

        int local_time;

        if (obj->loop) {
            int total_cycle = duration * 2;
            local_time = (gameTimer - obj->start_time) % total_cycle;
            if (local_time < 0) local_time += total_cycle;

            if (local_time > duration) {
                local_time = total_cycle - local_time;
            }
        } else {
            if (gameTimer > obj->end_time) continue;
            local_time = gameTimer - obj->start_time;
        }

        int current_x = obj->start_x + ((obj->end_x - obj->start_x) * local_time) / duration;
        int current_y = obj->start_y + ((obj->end_y - obj->start_y) * local_time) / duration;
        int current_w = obj->start_w + ((obj->end_w - obj->start_w) * local_time) / duration;
        int current_h = obj->start_h + ((obj->end_h - obj->start_h) * local_time) / duration;

        Rect rect;
        RectInit(&rect, (float)current_x, (float)current_y, (float)current_w, (float)current_h);

        if (rectCollision(&player, &rect)) {
            if (obj->type == 0) {
                return true;
            }
        }
    }
    return false;
}

void checkObjectCollisions(void) {
    for (int i = 0; i < active_object_count; i++) {
        LevelObject* obj = &active_objects[i];
        
        if (gameTimer < obj->start_time) continue;

        int duration = obj->end_time - obj->start_time;
        if (duration <= 0) continue;

        int local_time;

        if (obj->loop) {
            int total_cycle = duration * 2;
            local_time = (gameTimer - obj->start_time) % total_cycle;
            if (local_time < 0) local_time += total_cycle;

            if (local_time > duration) {
                local_time = total_cycle - local_time;
            }
        } else {
            if (gameTimer > obj->end_time) continue;
            local_time = gameTimer - obj->start_time;
        }

        int current_x = obj->start_x + ((obj->end_x - obj->start_x) * local_time) / duration;
        int current_y = obj->start_y + ((obj->end_y - obj->start_y) * local_time) / duration;
        int current_w = obj->start_w + ((obj->end_w - obj->start_w) * local_time) / duration;
        int current_h = obj->start_h + ((obj->end_h - obj->start_h) * local_time) / duration;

        Rect rect;
        RectInit(&rect, (float)current_x, (float)current_y, (float)current_w, (float)current_h);

        if (rectCollision(&player, &rect)) {
            switch (obj->type) {
                case (1): // Danger
                {
                    score = 0; 
                    if (active_level != NULL) {
                        SetRectPos(&player, active_level->spawn_x, active_level->spawn_y);
                    } else {
                        SetRectPos(&player, 50, 50);
                    }
                    gameTimer = 0; 
                    deaths++;
                    return;
                }
                case (2): // Coin
                {
                    score++; 
                    obj->end_time = 0; 
                    return;
                }
                case (3): // Goal
                {
                    current_level_idx++;
                    gameTimer = 0;
                    LoadLevel(current_level_idx);
                    return;
                }
            }
        }
    }
}


int main(void)
{
    srandom((unsigned int)time(NULL));  // Seed random number generator with current time

    InitMenuItem(&play, "Play", 0, 0);
    InitMenuItem(&levels, "Levels", 1, 0);
    InitMenuItem(&options, "Options", 2, 0);
    InitMenuItem(&quit, "Quit", 3, 0);

    menuItems[0] = &play;
    menuItems[1] = &levels;
    menuItems[2] = &options;
    menuItems[3] = &quit;

    gameState = 0;

    // initalize player rect
    RectInit(&player, 50, 50, 10, 10);

    // load 1st level
    LoadLevel(0);
    
    // initalize graphics library
    gfx_Begin();
    gfx_SetDefaultPalette(gfx_8bpp);

    gfx_palette[28] = gfx_RGBTo1555(0, 255, 0);

    gfx_SetDrawBuffer();
    
    // main loop
    while (!kb_IsDown(kb_KeyClear)) {
        switch (gameState) {
            case (0):
            {
                kb_Scan();
                gfx_FillScreen(255);
                DrawMenuItems(menuItems, 5, 200, 4);
                gfx_SwapDraw();
                break;
            }
            case (1):
            {
                GameLoop();
                break;
            }
        }
    }
    
    gfx_End();
    return 0;
}

void GameLoop() {
    movePlayer(); // player controls & wall collisions

    checkObjectCollisions(); // check collisions with other objects (Danger, Goal, etc)

    // Clear the buffer
    gfx_FillScreen(255); // Assuming white background
    
    // Draw level
    DrawLevelObjects();

    // Draw the player
    DrawRect(&player, cubeColor);
    
    // Draw the score and death counter
    gfx_SetColor(gfx_black);
    gfx_PrintStringXY("Level: ", 10, 10);
    gfx_PrintUInt(current_level_idx + 1, 1);
    gfx_PrintStringXY("Deaths: ", 10, 20);
    gfx_PrintUInt(deaths, 1);

    // draw level caption
    gfx_PrintStringXY(caption, 10, 220);

    // Display the buffer
    gfx_SwapDraw();
    gameTimer++; // increment game timer
}
    
void movePlayer(void) {
    kb_Scan();
    if (kb_Data[7] & kb_Up) {
        ChangeRectPos(&player, 0, -1);
    }
    
    if (kb_Data[7] & kb_Left) {
        ChangeRectPos(&player, -1, 0);
    }
    
    if (kb_Data[7] & kb_Down) {
        ChangeRectPos(&player, 0, 1);
    }
    
    if (kb_Data[7] & kb_Right) {
        ChangeRectPos(&player, 1, 0);
    }

    if (checkSolidCollision()) {
        if (kb_Data[7] & kb_Up) {
            ChangeRectPos(&player, 0, 1);
        }
        
        if (kb_Data[7] & kb_Left) {
            ChangeRectPos(&player, 1, 0);
        }
        
        if (kb_Data[7] & kb_Down) {
            ChangeRectPos(&player, 0, -1);
        }
        
        if (kb_Data[7] & kb_Right) {
            ChangeRectPos(&player, -1, 0);
        }
    }

    if (player.x < 0) {
        player.x = 0;
    } else if (player.x + player.w > 320) {
        player.x = 320 - player.w;
    }

    if (player.y < 0) {
        player.y = 0;
    } else if (player.y + player.h > 240) {
        player.y = 240 - player.h;
    }
}
