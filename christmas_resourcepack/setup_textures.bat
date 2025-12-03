@echo off
REM Christmas Chest Texture Extractor for Windows
REM This script extracts the built-in Christmas chest textures from your Minecraft jar

echo.
echo === Christmas Chest Texture Extractor ===
echo.

set "MINECRAFT_DIR=%APPDATA%\.minecraft\versions"
set "TEXTURE_DIR=%~dp0assets\minecraft\textures\entity\chest"

if not exist "%TEXTURE_DIR%" mkdir "%TEXTURE_DIR%"

echo Looking for Minecraft in: %MINECRAFT_DIR%
echo.

REM Find a jar file
for /r "%MINECRAFT_DIR%" %%f in (*.jar) do (
    set "LATEST_JAR=%%f"
    goto :found
)

echo Could not find Minecraft jar automatically.
set /p LATEST_JAR="Please enter the full path to your Minecraft .jar file: "

:found
echo Using: %LATEST_JAR%
echo.
echo Extracting Christmas textures...

REM Use PowerShell to extract from jar (which is a zip file)
powershell -Command "Expand-Archive -Path '%LATEST_JAR%' -DestinationPath '%TEMP%\mc_extract' -Force"

copy "%TEMP%\mc_extract\assets\minecraft\textures\entity\chest\christmas.png" "%TEXTURE_DIR%\christmas.png"
copy "%TEMP%\mc_extract\assets\minecraft\textures\entity\chest\christmas_left.png" "%TEXTURE_DIR%\christmas_left.png"
copy "%TEMP%\mc_extract\assets\minecraft\textures\entity\chest\christmas_right.png" "%TEXTURE_DIR%\christmas_right.png"

REM Copy to override normal textures
copy "%TEXTURE_DIR%\christmas.png" "%TEXTURE_DIR%\normal.png"
copy "%TEXTURE_DIR%\christmas_left.png" "%TEXTURE_DIR%\normal_left.png"
copy "%TEXTURE_DIR%\christmas_right.png" "%TEXTURE_DIR%\normal_right.png"

REM Cleanup
rmdir /s /q "%TEMP%\mc_extract"

echo.
echo Done! Christmas textures extracted and configured.
echo.
echo Copy the entire 'christmas_resourcepack' folder to your resourcepacks folder.
echo.
pause
