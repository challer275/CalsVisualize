@echo off
echo ========================================
echo Node.js Environment Check
echo ========================================
echo.

echo Checking Node.js...
where node >nul 2>&1
if %errorlevel% equ 0 (
    echo [OK] Node.js found:
    node -v
    where node
) else (
    echo [FAIL] Node.js NOT found on PATH
    echo Install from: https://nodejs.org/
)
echo.

echo Checking NPM...
where npm >nul 2>&1
if %errorlevel% equ 0 (
    echo [OK] NPM found:
    npm -v
    where npm
) else (
    echo [FAIL] NPM NOT found on PATH
)
echo.

echo Checking PATH variable...
echo Current PATH includes:
echo %PATH% | findstr /i "nodejs"
if %errorlevel% equ 0 (
    echo [OK] nodejs found in PATH
) else (
    echo [WARN] nodejs not in PATH - add C:\Program Files\nodejs to PATH
)
echo.

echo ========================================
echo Environment Check Complete
echo ========================================
echo.
echo If any checks failed:
echo 1. Install Node.js from https://nodejs.org/
echo 2. Ensure "Add to PATH" is checked during install
echo 3. Restart your terminal
echo 4. Run this script again
echo.
pause
