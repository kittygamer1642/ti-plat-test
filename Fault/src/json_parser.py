import json
import os
from PIL import Image # Built into standard Python environments

TYPE_MAPPING = {
    "Solid": 0,
    "Danger": 1,
    "Coin": 2,
    "Goal": 3
}

def resize_icon():
    """Finds your Canva icon in the src folder and forces it down to exactly 16x16 pixels."""
    script_dir = os.path.dirname(os.path.abspath(__file__))
    icon_path = os.path.join(script_dir, "src", "icon.png")
    
    if os.path.exists(icon_path):
        with Image.open(icon_path) as img:
            # Force the canvas dimensions down to 16x16
            resized_img = img.resize((16, 16), Image.Resampling.LANCZOS)
            resized_img.save(icon_path)
            print("SUCCESS: Automatically resized Canva icon down to a perfect 16x16 grid!")


def hex_to_xlibc(hex_str):
    """Converts a standard HTML hex string into a TI-84 Plus CE 8-bit color index."""
    hex_str = hex_str.lstrip('#').strip()
    
    try:
        r = int(hex_str[0:2], 16)
        g = int(hex_str[2:4], 16)
        b = int(hex_str[4:6], 16)
    except (ValueError, IndexError):
        return 0 
        
    # The default xLIBC system palette converts 24-bit RGB into 8-bit (RRRGGGBB)
    r_3bit = (r * 7) // 255
    g_3bit = (g * 7) // 255
    b_2bit = (b * 3) // 255
    
    color_index = (r_3bit << 5) | (g_3bit << 2) | b_2bit
    return color_index

def generate_c_levels():
    # FORCE ABSOLUTE PATHS: This grabs the exact directory where THIS script sits
    script_dir = os.path.dirname(os.path.abspath(__file__))
    json_path = os.path.join(script_dir, "levels.json")
    output_c_path = os.path.join(script_dir, "levels.c")

    with open(json_path, 'r') as f:
        data = json.load(f)
    
    levels = data.get("levels", [])
    
    c_code = []
    c_code.append('#include <stdbool.h>')
    c_code.append('#include "levels.h"')
    c_code.append('#include <stddef.h>\n')
    
    for i, lvl in enumerate(levels):
        obj_count = len(lvl.get("objects", []))
        if obj_count > 0:
            c_code.append(f"static const LevelObject level_{i}_objects[{obj_count}] = {{")
            for obj in lvl["objects"]:
                type_id = TYPE_MAPPING.get(obj["type"], 0)
                is_looping = "true" if obj.get("loop", False) else "false"
                
                raw_hex = obj.get("color", "#E00000" if type_id == 0 else "#00001A")
                color_index = hex_to_xlibc(raw_hex)
                
                s = obj["start"]
                e = obj["end"]
                
                c_code.append("    {")
                c_code.append(f"        .type = {type_id}, .start_time = {obj['start_time']}, .end_time = {obj['end_time']}, .loop = {is_looping}, .color = {color_index},")
                c_code.append(f"        .start_x = {s['x']}.0f, .start_y = {s['y']}.0f, .start_w = {s['w']}, .start_h = {s['h']},")
                c_code.append(f"        .end_x = {e['x']}.0f, .end_y = {e['y']}.0f, .end_w = {e['w']}, .end_h = {e['h']}")
                c_code.append("    },")
            c_code.append("};\n")
            
    c_code.append(f"const uint16_t total_levels = {len(levels)};")
    c_code.append("const Level game_levels[] = {")
    for i, lvl in enumerate(levels):
        spawn = lvl["spawn_pos"]
        obj_count = len(lvl.get("objects", []))
        obj_array = f"level_{i}_objects" if obj_count > 0 else "NULL"
        
        # PARSER UPDATE: Extract caption text straight out of the Level layer
        # If it doesn't exist, default to NULL
        raw_caption = lvl.get("caption", None)
        caption_val = f'"{raw_caption}"' if raw_caption is not None else '""'
        
        c_code.append("    {")
        c_code.append(f'        .name = "{lvl["name"]}",')
        c_code.append(f"        .caption = {caption_val},") # <-- Output to your C struct array
        c_code.append(f"        .spawn_x = {spawn['x']}.0f, .spawn_y = {spawn['y']}.0f,")
        c_code.append(f"        .object_count = {obj_count},")
        c_code.append(f"        .objects = {obj_array}")
        c_code.append("    },")
    c_code.append("};")
    
    with open(output_c_path, 'w') as f:
        f.write("\n".join(c_code))
    print(f"SUCCESS: Force wrote to {output_c_path}")

if __name__ == "__main__":
    resize_icon()
    generate_c_levels()
