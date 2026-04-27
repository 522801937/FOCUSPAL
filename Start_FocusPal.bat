@echo off
title FocusPal Setup

echo.
echo  ============================================
echo   FocusPal - Checking Node.js...
echo  ============================================
echo.

where node >nul 2>&1
if %errorlevel% neq 0 (
    echo  [ERROR] Node.js not found!
    echo.
    echo  Please visit https://nodejs.org to download LTS version
    echo  Install it, then double-click this script again.
    echo.
    echo  Press any key to open nodejs.org in browser...
    pause >nul
    start https://nodejs.org
    exit /b 1
)

for /f "tokens=*" %%i in ('node -v') do set NODE_VER=%%i
echo  [OK] Node.js %NODE_VER% detected

echo.
echo  Installing dependencies...
echo  (First time: ~2-5 minutes, please wait)
echo.

cd /d "%~dp0"
call npm install
if %errorlevel% neq 0 (
    echo.
    echo  Retrying with China mirror (npmmirror.com)...
    call npm install --registry https://registry.npmmirror.com
    if %errorlevel% neq 0 (
        echo  [ERROR] Install failed. Check network and retry.
        pause
        exit /b 1
    )
)

echo.
echo  [OK] Done! Starting FocusPal...
echo  (First launch may take ~10 seconds)
echo.

call npm start

if %errorlevel% neq 0 (
    echo.
    echo  [ERROR] Launch failed. Code: %errorlevel%
    pause
)
