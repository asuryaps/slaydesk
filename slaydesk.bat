@echo off
setlocal EnableDelayedExpansion
title slaydesk Launcher
cd /d "%~dp0"

set "EXE="
if exist "slaydesk-windows-x64.exe" set "EXE=slaydesk-windows-x64.exe"
if exist "slaydesk-windows-x86.exe" if not defined EXE set "EXE=slaydesk-windows-x86.exe"

if not defined EXE (
    echo [ERROR] slaydesk .exe file not found in this folder!
    echo Please keep slaydesk.bat in the same folder as slaydesk-windows-x64.exe or slaydesk-windows-x86.exe.
    echo.
    pause
    exit /b 1
)

powershell -NoProfile -Command "Unblock-File -Path '.\%EXE%'" >nul 2>&1

:menu
cls
echo ========================================
echo           slaydesk - Windows
echo ========================================
echo  Using: %EXE%
echo.
echo  [1] Set wallpaper (drag ^& drop .mp4)
echo  [2] Start / Open wallpaper
echo  [3] Restart wallpaper
echo  [4] Quit wallpaper
echo  [5] Show current wallpaper path
echo  [0] Exit
echo ========================================
set /p "CHOICE=Select option (0-5): "

if "%CHOICE%"=="1" (
    echo.
    set "WPATH="
    set /p "WPATH=Drag and drop your .mp4 file here and press Enter: "
    if defined WPATH (
        set "WPATH=!WPATH:"=!"
        ".\%EXE%" set "!WPATH!"
    ) else (
        echo No file path entered.
    )
    echo.
    pause
    goto menu
)
if "%CHOICE%"=="2" (
    start "" ".\%EXE%" wallpaper
    echo Started slaydesk!
    timeout /t 2 >nul
    goto menu
)
if "%CHOICE%"=="3" (
    taskkill /F /IM "%EXE%" >nul 2>&1
    timeout /t 1 >nul
    start "" ".\%EXE%" wallpaper
    echo Restarted slaydesk!
    timeout /t 2 >nul
    goto menu
)
if "%CHOICE%"=="4" (
    taskkill /F /IM "%EXE%" >nul 2>&1
    echo Stopped slaydesk!
    timeout /t 2 >nul
    goto menu
)
if "%CHOICE%"=="5" (
    echo.
    ".\%EXE%" get
    echo.
    pause
    goto menu
)
if "%CHOICE%"=="0" exit /b 0

echo Invalid option!
timeout /t 1 >nul
goto menu
