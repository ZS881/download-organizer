@echo off
echo ========================================
echo Download Folder Auto-Organize Tool
echo ========================================
echo.
echo Options:
echo 1. Run organize (with backup)
echo 2. Dry run (preview only)
echo 3. Exit
echo.
set /p choice="Enter your choice (1-3): "

if "%choice%"=="1" (
    echo.
    echo Running organize with backup...
    powershell -ExecutionPolicy Bypass -File "%~dp0organize_downloads_en.ps1"
    echo.
    pause
) else if "%choice%"=="2" (
    echo.
    echo Running dry run (preview only)...
    powershell -ExecutionPolicy Bypass -File "%~dp0organize_downloads_en.ps1" -DryRun
    echo.
    pause
) else if "%choice%"=="3" (
    exit
) else (
    echo Invalid choice!
    pause
)