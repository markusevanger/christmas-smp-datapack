# 🎄 Minecraft Christmas Server Pack 🎄

> Ai slop alert - men har laga dette for mc serveren min, e bare litt tulling rundt med world gen osv

This package includes TWO packs for your Christmas-themed server:

## Contents

### 1. christmas_datapack (Snowy World Generation)

Makes snowy biomes **much more common** while keeping all biomes available:
**Common (snowy):**

- Snowy Plains, Snowy Taiga, Ice Spikes
- Grove, Snowy Slopes, Frozen Peaks
- Frozen Rivers, Beaches & Oceans

**Rare (for variety & resources):**

- Plains, Forests, Jungles, Deserts
- Badlands, Savannas, Swamps
- All other vanilla biomes

Players can still find cacti, bamboo, coral, etc. — they'll just need to travel!

### 2. christmas_resourcepack (Present Chests)

Makes all chests display as wrapped presents year-round!

---

## Installation

### Datapack (Server-Side)

1. Copy the `christmas_datapack` folder to:

   ```
   your_server/world/datapacks/
   ```

2. **IMPORTANT**: This only affects newly generated chunks!

   - For a new server: Just start it up
   - For existing server: Generate a new world, or delete chunks you want regenerated

3. Verify it's loaded with `/datapack list`

### Resource Pack (Client-Side or Server-Enforced)

**Option A: Client-Side (Players install manually)**

1. Run the setup script first:

   - **Windows**: Double-click `setup_textures.bat`
   - **Mac/Linux**: Run `./setup_textures.sh` in terminal

2. Copy the `christmas_resourcepack` folder to:

   - **Windows**: `%APPDATA%\.minecraft\resourcepacks\`
   - **Mac**: `~/Library/Application Support/minecraft/resourcepacks/`
   - **Linux**: `~/.minecraft/resourcepacks/`

3. Enable in Minecraft: Options → Resource Packs → Select the pack

**Option B: Server-Enforced (Recommended)**

1. Run the setup script to generate textures
2. Zip the `christmas_resourcepack` folder
3. Host the zip file somewhere (Dropbox, your website, etc.)
4. In `server.properties`, set:
   ```
   resource-pack=https://your-url.com/christmas_resourcepack.zip
   resource-pack-prompt=Join the Christmas fun! 🎄
   require-resource-pack=true
   ```

---

## Manual Texture Setup (If Scripts Don't Work)

If the automatic scripts don't work:

1. Find your Minecraft jar file (e.g., `1.21.jar` in `.minecraft/versions/1.21/`)

2. Open it with any zip program (7-Zip, WinRAR, etc.)

3. Navigate to: `assets/minecraft/textures/entity/chest/`

4. Copy these files to `christmas_resourcepack/assets/minecraft/textures/entity/chest/`:
   - `christmas.png` → also copy as `normal.png`
   - `christmas_left.png` → also copy as `normal_left.png`
   - `christmas_right.png` → also copy as `normal_right.png`

---

## Version Compatibility

- **Datapack**: Minecraft 1.21+ (pack_format 48)
- **Resource Pack**: Minecraft 1.21+ (pack_format 34)

For older versions, you may need to adjust the pack_format numbers in the `pack.mcmeta` files.

| MC Version  | Datapack Format | Resource Pack Format |
| ----------- | --------------- | -------------------- |
| 1.21+       | 48              | 34                   |
| 1.20.5-6    | 41              | 32                   |
| 1.20.3-4    | 26              | 22                   |
| 1.20-1.20.2 | 15              | 15                   |

---

## Tips for Your Christmas Server

- Add snow layers with commands: `/fill ~-10 ~ ~-10 ~10 ~1 ~10 snow`
- Spawn polar bears and snow golems for ambiance
- Use structure blocks to place Christmas trees/decorations
- Consider adding a Christmas-themed texture pack for blocks too!

---

🎅 Happy Holidays! 🎁
