#include <graphx.h>
#include <keypadc.h>
#include <tice.h>
#include <stdlib.h>
#include <sys/util.h>
#include <time.h>
#include <math.h>
#include <string.h>
#include <fileioc.h>

#include "levels.h"
#include "menu.h"

int gameState;
bool running = true;

int selected = 0;
bool keyHold;


MenuItem play;
MenuItem levels;
MenuItem options;
MenuItem quit;

MenuItem* menuItems[4];

int score = 0;
int deaths = 0;

uint8_t cubeColor = gfx_pink;  // Magenta/Pink color
int colorIdx;

uint8_t colors[6] = {gfx_pink, gfx_blue, gfx_green, gfx_orange, gfx_purple, gfx_red};

uint8_t white;

int move_x = 0;
int move_y = 0;
float speed = 0.1;
float jumpPower = 2.5;

bool allowX = true;
bool allowY = true;

float playerVelX = 0;
float playerVelY = 0;

int newPosition[2];

int gameTimer;

// Track the current level index
int current_level_idx = 0;
int highest_level;

// Temporary pointers to access level parameters easily
const Level* active_level = NULL;

// Active data pool for current obstacles (allows things to move/change states)
LevelObject active_objects[30]; // Set this to the max number of objects a level can have
uint16_t active_object_count = 0;
// Dynamic positioning cache layout
int cached_x[30];
int cached_y[30];
int cached_w[30];
int cached_h[30];
float cached_x_vel[30];
float cached_y_vel[30];
bool object_active[30]; // Tracks if the object's start_time has arrived


char* caption;

typedef struct {
    int current_level;
    int highest_level;
    int deaths;
    uint8_t playerColor;
} SaveData;

#define SAVE_APPVAR_NAME "FAULTSV"

void SaveGame(void);
void LoadGame(void);
void LoadLevel(int level_index);

void SaveGame(void) {
    ti_var_t file;
    SaveData data;

    data.current_level = current_level_idx;
    data.highest_level = highest_level;
    data.deaths = deaths;
    data.playerColor = cubeColor;

    file = ti_Open(SAVE_APPVAR_NAME, "w");
    
    if (file) {
        ti_Write(&data, sizeof(SaveData), 1, file);
        
        ti_SetArchiveStatus(true, file);
        
        ti_Close(file);
    }
}

void LoadGame(void) {
    ti_var_t file = ti_Open(SAVE_APPVAR_NAME, "r");

    if (file) {
        SaveData data;

        ti_Read(&data, sizeof(SaveData), 1, file);
        ti_Close(file);

        current_level_idx = data.current_level;
        highest_level = data.highest_level;
        deaths = data.deaths;
        cubeColor = data.playerColor;
        
        if (current_level_idx >= total_levels) current_level_idx = 0;
    } else {
        current_level_idx = 0;
        score = 0;
        deaths = 0;
        cubeColor = gfx_pink;
    }
    
    LoadLevel(current_level_idx);
}



// function prototypes
void MainMenu();
void GameLoop();
void LevelSelect();
void Options();
void playerControls();

// struct for defining rectangles
typedef struct {
    int x;
    int y;
    int w;
    int h;
} Rect;


// rect functions
void RectInit(Rect* self, int x, int y, int w, int h);
void SetRectPos(Rect* self, int x, int y);
void ChangeRectPos(Rect* self, int x, int y);
bool rectCollision(const Rect* rect1, const Rect* rect2);
void DrawRect(Rect* self, uint8_t color);
void DrawOutlineRect(Rect* self, uint8_t color);

void RectInit(Rect* self, int x, int y, int w, int h) {
    self->x = x;
    self->y = y;
    self->w = w;
    self->h = h;
}

void SetRectPos(Rect* self, int x, int y) {
    self->x = x;
    self->y = y;
}

void ChangeRectPos(Rect* self, int x, int y) {
    self->x += x;
    self->y += y;
}

void DrawRect(Rect* self, uint8_t color) {
    gfx_SetColor(color);
    gfx_FillRectangle(self->x, self->y, self->w, self->h);
}

void DrawOutlineRect(Rect* self, uint8_t color) {
    gfx_SetColor(color);
    gfx_Rectangle(self->x, self->y, self->w, self->h);
}

bool rectCollision(const Rect* rect1, const Rect* rect2) {
    return gfx_CheckRectangleHotspot(rect1->x, rect1->y, rect1->w, rect1->h, 
                                      rect2->x, rect2->y, rect2->w, rect2->h);
}

void tryMove();


int max_dist = 300;

// define player
Rect player;
int collision;
int cycle[30];

void InitMenuItem(MenuItem* self, char* text, int id, uint8_t color);
void DrawMenuItems(MenuItem** menuItems, int startX, int startY, int count, uint8_t selectColor);

void InitMenuItem(MenuItem* self, char* text, int id, uint8_t color) {
    self->text = text;
    self->menuID = id;
    self->color = color;
}

void DrawMenuItems(MenuItem** menuItems, int startX, int startY, int count, uint8_t selectColor) {
    int x = startX;
    int y = startY;
    for (int i = 0; i < count; i++) {
        MenuItem* item = menuItems[i];
        
        if (i == selected) {
            gfx_SetTextBGColor(selectColor);
        } else {
            gfx_SetTextBGColor(gfx_white);
        }
        gfx_PrintStringXY(item->text, x, y);
        
        y += 24; // Dynamic spacing layout
    }

    gfx_SetTextBGColor(gfx_white);
}

void DrawLevelObjects(void);
void checkObjectCollisions(void);

void killPlayer(void);

void LoadLevel(int level_index) {
    if (level_index < 0 || level_index >= total_levels) return;
    
    current_level_idx = level_index;
    
    active_level = &game_levels[level_index];
    
    player.x = active_level->spawn_x;
    player.y = active_level->spawn_y;

    caption = active_level->caption;
    
    active_object_count = active_level->object_count;
    
    for (int i = 0; i < active_object_count; i++) {
        active_objects[i] = active_level->objects[i];
    }
}

void DrawLevelObjects(void) {
    for (int i = 0; i < active_object_count; i++) {
        if (!object_active[i]) continue;

        gfx_SetColor(active_objects[i].color);
        gfx_FillRectangle(cached_x[i], cached_y[i], cached_w[i], cached_h[i]);
    }
}

bool checkSolidCollision(void) {
    for (int i = 0; i < active_object_count; i++) {
        // Double ampersand short-circuit logic runs lightning fast!
        if (!object_active[i] || active_objects[i].type != 0) continue;

        Rect rect;
        RectInit(&rect, (float)cached_x[i], (float)cached_y[i], cached_w[i], cached_h[i]);
        
        if (rectCollision(&player, &rect)) {
            collision = i;
            return true;
        }
    }
    return false;
}


void checkObjectCollisions(void) {
    for (int i = 0; i < active_object_count; i++) {
        if (!object_active[i]) continue;

        Rect rect;
        RectInit(&rect, (float)cached_x[i], (float)cached_y[i], cached_w[i], cached_h[i]);

        if (rectCollision(&player, &rect)) {
            switch (active_objects[i].type) {
                case (1): // Danger
                    killPlayer();
                    return;
                case (2): // Coin
                    active_objects[i].end_time = 0; 
                    score++; 
                    return;
                case (3): // Goal
                    if (current_level_idx < (total_levels - 1)) {
                        current_level_idx++;
                    } else {
                        highest_level = current_level_idx;
                    }
                    if (current_level_idx > highest_level) {
                        highest_level = current_level_idx;
                    }
                    gameTimer = 0;
                    LoadLevel(current_level_idx);
                    return;
            }
        }
    }
}

void killPlayer() {
    score = 0; 
    if (active_level != NULL) {
        SetRectPos(&player, active_level->spawn_x, active_level->spawn_y);
    } else {
        SetRectPos(&player, 50, 50);
    }
    gameTimer = 0; 
    deaths++;
}


void UpdateObjects(void) {
    for (int i = 0; i < active_object_count; i++) {
        LevelObject* obj = &active_objects[i];
        
        // Check if the object is alive in the current timeline frame
        if (gameTimer < obj->start_time) {
            object_active[i] = false;
            continue;
        }
        
        int duration = obj->end_time - obj->start_time;
        
        if (duration <= 0) {
            object_active[i] = false;
            continue;
        }

        int local_time;
        cached_x_vel[i] = (obj->end_x - obj->start_x) / duration;
        cached_y_vel[i] = (obj->end_y - obj->start_y) / duration;

        if (obj->loop) {
            int total_cycle = duration * 2;
            local_time = (gameTimer - obj->start_time) % total_cycle;
            if (local_time < 0) local_time += total_cycle;
            if (local_time > duration) {
                local_time = total_cycle - local_time;
                cached_x_vel[i] = -cached_x_vel[i];
                cached_y_vel[i] = -cached_y_vel[i];
            }
            cycle[i] = local_time;
        } else {
            if (gameTimer > obj->end_time) {
                object_active[i] = false;
                continue;
            }
            local_time = gameTimer - obj->start_time;
        }

        // Cache positions safely using raw eZ80 integer scaling math
        cached_x[i] = obj->start_x + ((obj->end_x - obj->start_x) * local_time) / duration;
        cached_y[i] = obj->start_y + ((obj->end_y - obj->start_y) * local_time) / duration;
        cached_w[i] = obj->start_w + ((obj->end_w - obj->start_w) * local_time) / duration;
        cached_h[i] = obj->start_h + ((obj->end_h - obj->start_h) * local_time) / duration;
        object_active[i] = true;
    }
}

bool onFloor = false;

#pragma region main loop
int main(void) {
    RectInit(&player, 50, 50, 10, 10);

    gfx_Begin();
    gfx_SetDefaultPalette(gfx_8bpp);

    gfx_palette[28] = gfx_RGBTo1555(0, 255, 0);
    gfx_palette[73] = gfx_RGBTo1555(92, 92, 92);
    white = gfx_RGBTo1555(240, 240, 240);

    gfx_SetDrawBuffer();

    LoadLevel(0);

    while (true) {
        if (kb_Data[1] & kb_2nd) break;
        if (kb_Data[2] & kb_Alpha) killPlayer();

        playerControls();

        tryMove();

        playerVelY -= 0.1;
        playerVelX *= 0.9;

        if (player.y > 250) killPlayer();

        UpdateObjects();
        checkObjectCollisions();

        gfx_FillScreen(73);
        DrawLevelObjects();

        // Draw the player
        DrawRect(&player, cubeColor);
        DrawOutlineRect(&player, white);

        gfx_SetTextScale(1, 1);
        gfx_SetTextFGColor(white);

        char xStr[20];
        char yStr[20];

        sprintf(xStr, "X Vel: %.2f", playerVelX);
        gfx_PrintStringXY(xStr, 10, 10);

        sprintf(yStr, "Y Vel: %.2f", playerVelY);
        gfx_PrintStringXY(yStr, 10, 20);

        gfx_PrintStringXY("On Floor: ", 10, 30);
        gfx_PrintUInt(onFloor, 1);

        // gfx_PrintStringXY("Collision: ", 10, 40);
        // gfx_PrintUInt(collision, 1);

        // sprintf(xStr, "x: %.2f", cached_x_vel[collision]);
        // gfx_PrintStringXY(xStr, 10, 50);

        // sprintf(yStr, "y: %.2f", cached_y_vel[collision]);
        // gfx_PrintStringXY(yStr, 10, 60);

        // gfx_PrintStringXY("Cycle: ", 10, 70);
        // gfx_PrintUInt(cycle[collision], 1);

        gfx_SwapDraw();

        gameTimer++;
    }

    gfx_End();
    return 0;
}
#pragma endregion

#pragma region physics and player controls
void playerControls(void) {
    kb_Scan();
    
    // --- PHASE 1: PROCESS X-AXIS MOVEMENT ---
    if (kb_Data[7] & kb_Left) {
        if(allowX) playerVelX = -1;
    }
    if (kb_Data[7] & kb_Right) {
        if(allowX) playerVelX = 1;
    }

    // --- PHASE 2: PROCESS Y-AXIS MOVEMENT ---
    if (kb_Data[7] & kb_Up) {
        if (onFloor) {
            playerVelY = jumpPower;
            onFloor = false;
        }
    }
    // if (kb_Data[7] & kb_Down) {
    //     ChangeRectPos(&player, 0, 1);
    //     if (checkSolidCollision()) {
    //         ChangeRectPos(&player, 0, -1); // Undo if hitting a wall below
    //     }
    // }

    // --- PHASE 3: SCREEN BOUNDARY CLAMPING ---
    // if (player.x < 0) {
    //     player.x = 0;
    // } else if (player.x + player.w > 320) {
    //     player.x = 320 - player.w;
    // }

    // if (player.y < 0) {
    //     player.y = 0;
    // } else if (player.y + player.h > 240) {
    //     player.y = 240 - player.h;
    // }
}

void tryMove() {
    allowX = true;
    allowY = true;
    ChangeRectPos(&player, round(playerVelX), 0);
    if (checkSolidCollision()) {
        allowX = false;
        if (cached_x_vel[collision] != 0) {
            float xStep = player.x - cached_x[collision];
            // if (xStep > 0 && xStep < 1) xStep = -1;
            // if (xStep < 0 && xStep > -1) xStep = 1;
            ChangeRectPos(&player, round(xStep / 10), 0);
            playerVelX = xStep / 10;
        } else {
            ChangeRectPos(&player, -round(playerVelX), 0);
            playerVelX = 0;
        }
    }
    
    ChangeRectPos(&player, 0, -round(playerVelY));
    if (checkSolidCollision()) {
        allowY = false;
        if (-playerVelY > 0) onFloor = true;

        if (cached_y_vel[collision] != 0) {
            float yStep = cached_y[collision] - player.y;
            ChangeRectPos(&player, 0, -round(yStep / 10));
            playerVelY = yStep / 10;
        } else {
            ChangeRectPos(&player, 0, round(playerVelY));
            playerVelY = 0;
        }
    } else {
        if (playerVelY > 0) onFloor = false;
    }
}
#pragma endregion

// int main(void)
// {
//     srandom((unsigned int)time(NULL));  // Seed random number generator with current time

//     InitMenuItem(&play, "Play", 0, 0);
//     InitMenuItem(&levels, "Levels", 1, 0);
//     InitMenuItem(&options, "Options", 2, 0);
//     InitMenuItem(&quit, "Quit", 3, 0);

//     menuItems[0] = &play;
//     menuItems[1] = &levels;
//     menuItems[2] = &options;
//     menuItems[3] = &quit;

//     gameState = 0;

//     // initalize player rect
//     RectInit(&player, 50, 50, 10, 10);

//     LoadGame();
    
//     // initalize graphics library
//     gfx_Begin();
//     gfx_SetDefaultPalette(gfx_8bpp);

//     gfx_palette[28] = gfx_RGBTo1555(0, 255, 0);
//     gfx_palette[73] = gfx_RGBTo1555(92, 92, 92);
//     white = gfx_RGBTo1555(240, 240, 240);

//     gfx_SetDrawBuffer();
    
//     // wait until enter key is released to prevent game from instantly starting
//     kb_Scan();
//     while (kb_Data[6] & kb_Enter) {
//         kb_Scan();
//     }
//     kb_Scan();

//     // main loop
//     while (running) {
//         if (kb_IsDown(kb_KeyClear)) {
//             running = false;
//         }
//         switch (gameState) {
//             case (0):
//             {
//                 MainMenu();
//                 break;
//             }
//             case (1):
//             {
//                 GameLoop();
//                 break;
//             }
//             case (2):
//             {
//                 LevelSelect();
//                 break;
//             }
//             case (3):
//             {
//                 Options();
//                 break;
//             }
//         }
//     }

//     SaveGame();
    
//     gfx_End();
//     return 0;
// }

// main menu
void MainMenu() {
    kb_Scan();
    if (kb_Data[7] & kb_Up) {
        if (selected > 0 & !keyHold) {
            selected--;
        }
        keyHold = true;
    } else if (kb_Data[7] & kb_Down) {
        if (selected < 4 & !keyHold) {
            selected++;
        }
        keyHold = true;
    } else {
        keyHold = false;
    }

    if (kb_Data[6] & kb_Enter) {
        switch (selected) {
            case (0):
            {
                gameState = 1;
                LoadLevel(current_level_idx);
                break;
            }
            case (1):
            {
                gameState = 2;
                break;
            }
            case (2):
            {
                gameState = 3;
                break;
            }
            case (3):
            {
                running = false;
                break;
            }
        }
    }

    gfx_FillScreen(255);

    gfx_SetColor(cubeColor);
    gfx_FillRectangle(180, 120, 10, 10);

    gfx_SetColor(gfx_black);
    gfx_FillRectangle(270, 0, 50, 240);

    gfx_SetColor(gfx_red);
    gfx_FillRectangle(200, 180, 20, 40);

    gfx_SetTextScale(5, 5);
    gfx_SetTextFGColor(gfx_red);
    gfx_PrintStringXY("FAULT", 5, 5);

    gfx_SetTextFGColor(gfx_black);
    gfx_SetTextScale(2, 2);
    DrawMenuItems(menuItems, 5, 100, 4, gfx_red);

    gfx_SwapDraw();
}

// level selection menu
void LevelSelect() {
    kb_Scan();
    if (kb_Data[1] & kb_2nd) {
        gameState = 0;
        return;
    }

    if (kb_Data[7] & kb_Up) {
        if (current_level_idx < highest_level & !keyHold) {
            current_level_idx++;
        }
        keyHold = true;
    } else if (kb_Data[7] & kb_Down) {
        if (current_level_idx > 0 & !keyHold) {
            current_level_idx--;
        }
        keyHold = true;
    } else {
        keyHold = false;
    }

    gfx_FillScreen(255);
    gfx_SetTextScale(2, 2);
    gfx_SetTextFGColor(gfx_black);
    gfx_PrintStringXY("Level Select", 3, 3);

    gfx_SetTextScale(2, 2);
    gfx_SetTextXY(5, 50);
    gfx_PrintUInt(current_level_idx + 1, 1);
    gfx_PrintStringXY("Highest level: ", 5, 70);
    gfx_PrintUInt(highest_level + 1, 1);

    Level* selected_level = &game_levels[current_level_idx];
    gfx_PrintStringXY(selected_level->name, 5, 90);

    gfx_SwapDraw();
}

// main game loop
// void GameLoop() {
//     if (kb_Data[1] & kb_2nd) {
//         gameState = 0;
//         return;
//     }

//     UpdateObjects();

//     movePlayer(); // Handles player movement and reads cached solid blocks
//     checkObjectCollisions(); // Reads cached interaction items

//     gfx_FillScreen(73); 
//     DrawLevelObjects();

//     // Draw the player
//     DrawRect(&player, cubeColor);
//     DrawOutlineRect(&player, white);
    
//     // Draw the score and death counter
//     gfx_SetTextScale(1, 1);
//     gfx_SetTextFGColor(white);

//     gfx_PrintStringXY("Level: ", 10, 10);
//     gfx_PrintUInt(current_level_idx + 1, 1);
//     gfx_PrintStringXY("Deaths: ", 10, 20);
//     gfx_PrintUInt(deaths, 1);

//     // draw level caption
//     gfx_PrintStringXY(caption, 10, 220);

//     // Display the buffer
//     gfx_SwapDraw();
//     gameTimer++; // increment game timer
// }

// void Options() {
//     kb_Scan();
//     if (kb_Data[1] & kb_2nd) {
//         gameState = 0;
//         return;
//     }

//     if (kb_Data[7] & kb_Up) {
//         if (colorIdx < 5 & !keyHold) {
//             colorIdx++;
//         }
//         keyHold = true;
//     } else if (kb_Data[7] & kb_Down) {
//         if (colorIdx > 0 & !keyHold) {
//             colorIdx--;
//         }
//         keyHold = true;
//     } else {
//         keyHold = false;
//     }

//     cubeColor = colors[colorIdx];

//     gfx_FillScreen(255);
//     gfx_SetTextScale(2, 2);
//     gfx_SetTextFGColor(gfx_black);
//     gfx_PrintStringXY("Options:", 3, 3);

//     gfx_SetTextScale(1, 1);
//     gfx_PrintStringXY("Cube color: ", 5, 50);
//     gfx_SetColor(cubeColor);
//     gfx_FillRectangle(120, 50, 10, 10);

//     gfx_SwapDraw();
// }