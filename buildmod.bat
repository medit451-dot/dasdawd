@echo off
setlocal
cd /d "%~dp0"
title MyVisuals - Fabric 1.21.11 Build

echo ==========================================
echo       MyVisuals - Minecraft Mod Builder
echo ==========================================
echo.

rem ------------------------------------------------------------------
rem Building needs JDK 25 or newer (Fabric Loom requires it).
rem The finished mod still runs on Minecraft 1.21.11's Java 21.
rem ------------------------------------------------------------------

set "JAVAVER="
if defined JAVA_HOME goto :check_javahome

for /f "tokens=3" %%g in ('java -version 2^>^&1 ^| findstr /i "version"') do set "JAVAVER=%%g"
goto :got_ver

:check_javahome
for /f "tokens=3" %%g in ('"%JAVA_HOME%\bin\java.exe" -version 2^>^&1 ^| findstr /i "version"') do set "JAVAVER=%%g"

:got_ver
if not defined JAVAVER goto :java_missing
set "JAVAVER=%JAVAVER:"=%"
set "JAVAMAJOR="
for /f "tokens=1 delims=.-" %%g in ("%JAVAVER%") do set "JAVAMAJOR=%%g"
echo %JAVAMAJOR%| findstr /r "^[0-9][0-9]*$" >nul
if errorlevel 1 goto :java_missing
if %JAVAMAJOR% LSS 25 goto :java_too_old

echo Java %JAVAVER% found. This build needs 25 or newer - OK.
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

:java_missing
echo ERROR: Java was not found, or JAVA_HOME points to a missing JDK.
echo.
echo This build needs JDK 25 or newer.
echo Download Temurin 25 from https://adoptium.net/temurin/releases
echo and pick "version 25" for Windows.
echo In the installer, tick "Set JAVA_HOME", then run this file again.
echo.
pause
exit /b 1

:java_too_old
echo ERROR: Java %JAVAVER% is too old to build this mod.
echo.
echo This build needs JDK 25 or newer - Fabric Loom requires it.
if defined JAVA_HOME echo Your JAVA_HOME points to: %JAVA_HOME%
echo.
echo Download Temurin 25 from https://adoptium.net/temurin/releases
echo and pick "version 25" for Windows.
echo In the installer, tick "Set JAVA_HOME", then run this file again.
echo.
pause
exit /b 1

:build_failed
echo.
echo ==========================================
echo BUILD FAILED
echo Check the error messages above.
echo If it mentions "requires at least JVM runtime version 25",
echo install JDK 25 and make sure JAVA_HOME points to it,
echo then run this file again.
echo Also check your internet connection.
echo ==========================================
pause
exit /b 1
