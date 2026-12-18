#ifndef MENU_H
#define MENU_H

#include <graphx.h>
#include <string.h>

extern int selected;
extern int cursorPos[2] = {0, 0};

// Marking variables as static limits their scope to prevent variable definition collisions
static int charWidth = 8;
static int charHeight = 10;

typedef struct {
    char* text;
    int menuID;
    uint8_t color;
} MenuItem;

void InitMenuItem(MenuItem* self, char* text, int id, uint8_t color);
void GetCursorPos(MenuItem** menuItems);
void DrawMenuItems(MenuItem** menuItems, int count, int startX, int startY);

void InitMenuItem(MenuItem* self, char* text, int id, uint8_t color) {
    self->text = text;
    self->menuID = id;
    self->color = color; // Assign the color parameter!
}

void GetCursorPos(MenuItem** menuItems) {
    // FIX: Access the item safely as a double pointer
    MenuItem* currentItem = menuItems[selected];
    
    char* itemText = currentItem->text;
    int length = strlen(itemText);

    int x = length * charWidth;
    int y = selected * charHeight;

    cursorPos[0] = x;
    cursorPos[1] = y;
}

// FIX: Changed MenuItem* to MenuItem** to match your fault.c setup perfectly,
// and added an explicit 'count' parameter instead of using broken sizeof() checks.
void DrawMenuItems(MenuItem** menuItems, int count, int startX, int startY) {
    int x = startX;
    int y = startY;
    
    for (int i = 0; i < count; i++) {
        MenuItem* item = menuItems[i];
        
        // Print menu option text cleanly
        gfx_SetColor(item->color);
        gfx_PrintStringXY(item->text, x, y);
        y += charHeight;
    }
}

#endif
