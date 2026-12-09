@echo off
setlocal
cd /d "%~dp0"
title MyVisuals - Fabric 1.21.11 Build

echo ==========================================
echo       MyVisuals - Minecraft Mod Builder
echo ==========================================
echo.

where java >nul 2>nul
if errorlevel 1 (
    echo ERROR: Java was not found.
    echo Install Java 21, then run this file again.
    echo.
    pause
    exit /b 1
)

echo Checking Java version...
java -version
echo.

echo Building the mod with Gradle...
echo This may take a while on the first run because Gradle downloads dependencies.
echo.

if not exist "gradlew.bat" (
    echo ERROR: gradlew.bat was not found.
    echo Keep buildmod.bat in the root folder of the mod project.
    echo.
    pause
    exit /b 1
)

call gradlew.bat --no-daemon build
if errorlevel 1 goto build_failed

echo.
echo ==========================================
echo BUILD SUCCESSFUL
echo Your JAR files are in:
echo %CD%\build\libs
echo ==========================================
echo.
if exist "build\libs" explorer "%CD%\build\libs"
pause
exit /b 0

:build_failed
echo.
echo ==========================================
echo BUILD FAILED
echo Check the error messages above.
echo Make sure Java 21 is installed and your internet connection works.
echo ==========================================
pause
exit /b 1
