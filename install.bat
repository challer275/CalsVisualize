@echo off
echo ========================================
echo CalcVisualize Installation Script
echo ========================================
echo.

echo Step 0: Checking Node.js and NPM...
where node >nul 2>&1
if %errorlevel% neq 0 (
    echo ERROR: Node.js is not installed or not on PATH.
    echo Install Node.js LTS from https://nodejs.org/ and reopen this terminal.
    start https://nodejs.org/en
    pause
    exit /b 1
)
where npm >nul 2>&1
if %errorlevel% neq 0 (
    echo ERROR: NPM is not installed or not on PATH.
    echo Ensure Node.js installation added "C:\Program Files\nodejs" to PATH, then reopen this terminal.
    pause
    exit /b 1
)
call npm -v >nul 2>&1
if %errorlevel% neq 0 (
    echo ERROR: Unable to execute "npm". Check your Node.js installation.
    pause
    exit /b 1
)
echo Node.js and NPM detected.
echo.

echo Step 1: Installing Backend Dependencies...
cd backend
call npm install
if errorlevel 1 (
    echo ERROR: Backend installation failed!
    pause
    exit /b 1
)
echo Backend dependencies installed successfully!
echo.

echo Step 2: Setting up Backend Environment...
if not exist .env (
    copy .env.example .env
    echo .env file created. Please edit it with your MongoDB URI.
) else (
    echo .env file already exists.
)
echo.

cd ..

echo Step 3: Installing Frontend Dependencies...
cd frontend
call npm install
if errorlevel 1 (
    echo ERROR: Frontend installation failed!
    pause
    exit /b 1
)
echo Frontend dependencies installed successfully!
echo.

echo Step 4: Setting up Frontend Environment...
if not exist .env (
    copy .env.example .env
    echo .env file created for frontend.
) else (
    echo .env file already exists.
)
echo.

cd ..

echo ========================================
echo Installation Complete!
echo ========================================
echo.
echo Next steps:
echo 1. Edit backend\.env with your MongoDB connection string
echo 2. Edit frontend\.env if needed (default is http://localhost:5000/api)
echo 3. Run start-dev.bat to start both servers
echo.
echo For more information, see SETUP.md
echo.
pause
