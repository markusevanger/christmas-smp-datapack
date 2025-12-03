# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

This is a Minecraft Christmas-themed server pack containing two components:

1. **christmas_datapack** - A datapack that modifies world generation to make snowy biomes more common while keeping all vanilla biomes available
2. **christmas_resourcepack** - A resource pack that replaces chest textures with wrapped present textures

## Architecture

### Datapack Structure
```
christmas_datapack/
├── pack.mcmeta                           # Pack metadata (format 48 for MC 1.21+)
└── data/minecraft/dimension/
    └── overworld.json                    # Custom biome configuration
```

The datapack uses Minecraft's multi_noise biome source to control biome generation. Biomes are configured with parameter ranges (temperature, humidity, continentalness, erosion, weirdness, depth) and an **offset** value that controls rarity:
- `offset: 0.0` = very common (snowy biomes)
- `offset: 0.35-0.6` = rare (non-snowy biomes)

### Resource Pack Structure
```
christmas_resourcepack/
├── pack.mcmeta                           # Pack metadata (format 34 for MC 1.21+)
├── setup_textures.sh                     # Linux/Mac texture setup script
├── setup_textures.bat                    # Windows texture setup script
└── assets/minecraft/textures/entity/chest/  # Chest textures go here
```

The resource pack requires running `setup_textures.sh` or `setup_textures.bat` to copy christmas chest textures from the Minecraft jar.

## Version Compatibility

| MC Version  | Datapack Format | Resource Pack Format |
|-------------|-----------------|----------------------|
| 1.21+       | 48              | 34                   |
| 1.20.5-6    | 41              | 32                   |
| 1.20.3-4    | 26              | 22                   |
| 1.20-1.20.2 | 15              | 15                   |

When updating for different Minecraft versions, modify `pack_format` in both `pack.mcmeta` files.
