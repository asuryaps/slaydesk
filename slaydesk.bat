@echo off
title slaydesk Launcher
cd /d "%~dp0"

set "EXE="
if exist "slaydesk-windows-x64.exe" set "EXE=slaydesk-windows-x64.exe"
if exist "slaydesk-windows-x86.exe" if not defined EXE set "EXE=slaydesk-windows-x86.exe"

if not defined EXE (
    echo [ERROR] slaydesk executable not found in this folder.
    echo Keep slaydesk.bat and slaydesk-windows-x64.exe ^(or x86^) in the same folder.
    echo.
    pause
    exit /b 1
)

if not exist "mpv.exe" (
    where mpv >nul 2>&1
    if errorlevel 1 (
        echo [slaydesk] mpv not found. Installing automatically via winget...
        winget install --id mpv.mpv -e --accept-source-agreements --accept-package-agreements
        echo.
        timeout /t 2 >nul
    )
)

:menu
cls
echo ========================================
echo           slaydesk - Windows
echo ========================================
echo  File: %EXE%
echo.
echo  [1] Set wallpaper ^(drag and drop .mp4^)
echo  [2] Start wallpaper
echo  [3] Restart wallpaper
echo  [4] Stop wallpaper
echo  [5] Show saved wallpaper path
echo  [0] Exit
echo ========================================
set "CHOICE="
set /p "CHOICE=Choose option (0-5): "

if "%CHOICE%"=="1" goto opt_set
if "%CHOICE%"=="2" goto opt_start
if "%CHOICE%"=="3" goto opt_restart
if "%CHOICE%"=="4" goto opt_stop
if "%CHOICE%"=="5" goto opt_get
if "%CHOICE%"=="0" exit /b 0
goto menu

:opt_set
echo.
set "WPATH="
set /p "WPATH=Drag and drop .mp4 file here, then press Enter: "
if defined WPATH (
    set "WPATH=%WPATH:"=%"
    ".\%EXE%" set "%WPATH%"
) else (
    echo No path entered.
)
echo.
pause
goto menu

:opt_start
start "" cmd /k ".\%EXE% wallpaper"
timeout /t 1 >nul
goto menu

:opt_restart
taskkill /F /IM "%EXE%" >nul 2>&1
taskkill /F /IM "mpv.exe" >nul 2>&1
timeout /t 1 >nul
start "" cmd /k ".\%EXE% wallpaper"
timeout /t 1 >nul
goto menu

:opt_stop
taskkill /F /IM "%EXE%" >nul 2>&1
taskkill /F /IM "mpv.exe" >nul 2>&1
timeout /t 1 >nul
goto menu

:opt_get
echo.
".\%EXE%" get
echo.
pause
goto menu
