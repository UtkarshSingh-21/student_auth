@echo off
REM MERN Student Auth System - Quick Start Script for Windows

echo ================================
echo MERN Student Auth System Setup
echo ================================

REM Check if Node.js is installed
echo.
echo Checking Node.js installation...
node --version >nul 2>&1
if errorlevel 1 (
    echo Error: Node.js not found. Please install Node.js v14 or higher.
    pause
    exit /b 1
)
echo Node.js found: 
node --version

REM Check if npm is installed
echo.
echo Checking npm installation...
npm --version >nul 2>&1
if errorlevel 1 (
    echo Error: npm not found. Please install npm.
    pause
    exit /b 1
)
echo npm found:
npm --version

REM Setup Backend
echo.
echo ================================
echo Setting up Backend...
echo ================================

cd backend

REM Check if .env exists
if not exist .env (
    echo Creating .env file with default values...
    (
        echo MONGODB_URI=mongodb://localhost:27017/student-auth
        echo JWT_SECRET=your_jwt_secret_key_here_change_in_production
        echo PORT=5000
        echo NODE_ENV=development
    ) > .env
    echo .env created
)

REM Install backend dependencies
echo Installing backend dependencies...
call npm install
if errorlevel 1 (
    echo Error: Failed to install backend dependencies
    pause
    exit /b 1
)
echo Backend dependencies installed

cd ..

REM Setup Frontend
echo.
echo ================================
echo Setting up Frontend...
echo ================================

cd frontend

REM Check if .env exists
if not exist .env (
    echo Creating .env file with default values...
    (
        echo REACT_APP_API_URL=http://localhost:5000
    ) > .env
    echo .env created
)

REM Install frontend dependencies
echo Installing frontend dependencies...
call npm install
if errorlevel 1 (
    echo Error: Failed to install frontend dependencies
    pause
    exit /b 1
)
echo Frontend dependencies installed

cd ..

REM Setup Complete
echo.
echo ================================
echo Setup Complete!
echo ================================
echo.
echo Next steps:
echo 1. Ensure MongoDB is running:
echo    - Local: Start MongoDB service
echo    - Atlas: Verify connection string in backend\.env
echo.
echo 2. Start the backend (in one terminal):
echo    cd backend
echo    npm start
echo.
echo 3. Start the frontend (in another terminal):
echo    cd frontend
echo    npm start
echo.
echo 4. Open browser: http://localhost:3000
echo 5. Register and test the application
echo.
echo ================================
echo For detailed instructions, see SETUP_GUIDE.md
echo ================================
echo.
pause
