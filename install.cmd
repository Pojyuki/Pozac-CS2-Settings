@echo off
setlocal enabledelayedexpansion
echo ============================================
echo   Pozac CS2 Settings - Installer
echo ============================================
echo.

REM Detect Steam CS2 cfg path
set "CFG_DIR="

REM Default Steam path
if exist "C:\Program Files (x86)\Steam\steamapps\common\Counter-Strike Global Offensive\game\csgo\cfg" (
    set "CFG_DIR=C:\Program Files (x86)\Steam\steamapps\common\Counter-Strike Global Offensive\game\csgo\cfg"
)

REM Alternative drive
for %%D in (D E F G H) do (
    if not defined CFG_DIR (
        if exist "%%D:\Steam\steamapps\common\Counter-Strike Global Offensive\game\csgo\cfg" (
            set "CFG_DIR=%%D:\Steam\steamapps\common\Counter-Strike Global Offensive\game\csgo\cfg"
        )
    )
)

if not defined CFG_DIR (
    echo [ERROR] CS2 cfg directory not found!
    echo Please manually copy files to your CS2 cfg folder.
    pause
    exit /b 1
)

echo [OK] Found: !CFG_DIR!
echo.

REM Create backup timestamp
set "BACKUP_DIR=!CFG_DIR!\backup_%date:~0,4%%date:~5,2%%date:~8,2%_%time:~0,2%%time:~3,2%%time:~6,2%"
set "BACKUP_DIR=!BACKUP_DIR: =0!"
mkdir "!BACKUP_DIR!" 2>nul

REM Backup existing files
if exist "!CFG_DIR!\autoexec.cfg" (
    copy "!CFG_DIR!\autoexec.cfg" "!BACKUP_DIR!\autoexec.cfg" >nul
    echo [BACKUP] autoexec.cfg
)
if exist "!CFG_DIR!\yoshino" (
    xcopy "!CFG_DIR!\yoshino" "!BACKUP_DIR!\yoshino\" /E /I /Q >nul
    echo [BACKUP] yoshino/ folder
)

REM Install autoexec
copy /Y "autoexec.cfg" "!CFG_DIR!\autoexec.cfg" >nul
echo [INSTALL] autoexec.cfg

REM Install yoshino modules
if not exist "!CFG_DIR!\yoshino" mkdir "!CFG_DIR!\yoshino"
xcopy "yoshino" "!CFG_DIR!\yoshino\" /E /Y /Q >nul
echo [INSTALL] yoshino/ (all modules)

echo.
echo ============================================
echo   Install Complete!
echo   Backup saved to: !BACKUP_DIR!
echo.
echo   Launch CS2, open console, type:
echo     exec autoexec
echo ============================================
pause
