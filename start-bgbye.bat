@echo off
REM BGBye Launcher Script
REM This script starts both the frontend and backend servers and opens the browser

REM Change to the script's directory (where the batch file is located)
cd /d "%~dp0"

REM Set default port if not specified
if "%PORT%"=="" set PORT=7881

echo Frontend will run on port: %PORT%
echo (Set PORT environment variable to change, e.g., set PORT=3000)
echo.

REM Check if Node.js is installed
where node >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo Error: Node.js is not installed or not in PATH.
    echo Please install Node.js from https://nodejs.org/
    pause
    exit /b 1
)

REM Check if npm dependencies are installed
if not exist "node_modules" (
    echo Installing npm dependencies...
    call npm install
    if %ERRORLEVEL% NEQ 0 (
        echo Error: Failed to install npm dependencies.
        pause
        exit /b 1
    )
)

REM Check if Python virtual environment exists
if not exist "server\venv\Scripts\activate.bat" (
    echo Warning: Python virtual environment not found.
    echo Please run 'npm run setup-server' first to set up the backend.
    pause
    exit /b 1
)

REM Start npm start in a new window so the browser opening doesn't block
echo Starting BGBye application...
start "BGBye Server" cmd /k "set PORT=%PORT% && npm start"

REM Wait for the servers to start (checking the configured port)
echo Waiting for servers to start...
:wait_loop
timeout /t 2 /nobreak >nul
netstat -an | findstr ":%PORT%.*LISTENING" >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    goto wait_loop
)

REM Wait a bit more to ensure everything is ready
timeout /t 3 /nobreak >nul

REM Open the browser
echo Opening browser...
start http://localhost:%PORT%

echo.
echo BGBye is now running!
echo Frontend: http://localhost:%PORT%
echo Backend API: http://localhost:9876
echo.
echo The server window will remain open. Close it to stop the application.
echo.
pause


