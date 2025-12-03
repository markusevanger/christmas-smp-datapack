#!/bin/bash
# Christmas Chest Texture Extractor
# This script extracts the built-in Christmas chest textures from your Minecraft jar
# and sets them up to display year-round

echo "🎄 Christmas Chest Texture Extractor 🎄"
echo ""

# Try to find Minecraft jar
MINECRAFT_DIR=""
if [[ "$OSTYPE" == "darwin"* ]]; then
    MINECRAFT_DIR="$HOME/Library/Application Support/minecraft/versions"
elif [[ "$OSTYPE" == "msys" ]] || [[ "$OSTYPE" == "cygwin" ]] || [[ "$OSTYPE" == "win32" ]]; then
    MINECRAFT_DIR="$APPDATA/.minecraft/versions"
else
    MINECRAFT_DIR="$HOME/.minecraft/versions"
fi

echo "Looking for Minecraft in: $MINECRAFT_DIR"
echo ""

# Find the latest version jar
if [ -d "$MINECRAFT_DIR" ]; then
    LATEST_JAR=$(find "$MINECRAFT_DIR" -name "*.jar" -type f | head -1)
    if [ -n "$LATEST_JAR" ]; then
        echo "Found: $LATEST_JAR"
    else
        echo "No jar found. Please specify the path to your Minecraft jar:"
        read -r LATEST_JAR
    fi
else
    echo "Minecraft directory not found. Please enter the full path to your Minecraft .jar file:"
    read -r LATEST_JAR
fi

if [ ! -f "$LATEST_JAR" ]; then
    echo "Error: Could not find Minecraft jar file."
    exit 1
fi

# Get script directory (where resource pack should be)
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TEXTURE_DIR="$SCRIPT_DIR/assets/minecraft/textures/entity/chest"

mkdir -p "$TEXTURE_DIR"

echo ""
echo "Extracting Christmas textures..."

# Extract the Christmas textures and rename them to override normal chests
unzip -j -o "$LATEST_JAR" "assets/minecraft/textures/entity/chest/christmas.png" -d "$TEXTURE_DIR"
unzip -j -o "$LATEST_JAR" "assets/minecraft/textures/entity/chest/christmas_left.png" -d "$TEXTURE_DIR"
unzip -j -o "$LATEST_JAR" "assets/minecraft/textures/entity/chest/christmas_right.png" -d "$TEXTURE_DIR"

# Copy Christmas textures to override normal chest textures
cp "$TEXTURE_DIR/christmas.png" "$TEXTURE_DIR/normal.png"
cp "$TEXTURE_DIR/christmas_left.png" "$TEXTURE_DIR/normal_left.png"
cp "$TEXTURE_DIR/christmas_right.png" "$TEXTURE_DIR/normal_right.png"

echo ""
echo "✅ Done! Christmas textures extracted and configured."
echo ""
echo "The resource pack is ready. Copy the entire 'christmas_resourcepack' folder"
echo "to your server's resource pack location or your .minecraft/resourcepacks folder."
echo ""
echo "🎁 Merry Christmas! 🎄"
