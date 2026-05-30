@echo off
REM ==========================================
REM AI Interview Practice - Quick Start Script
REM ==========================================

echo.
echo ================================================
echo  🚀 AI Interview Practice - Development Server
echo ================================================
echo.

REM Get to the correct directory
cd /d "AI-Powered-Interview-and-Analysis-main"

REM Check if we're in the right location
if not exist "backend\package.json" (
    echo ❌ Error: Cannot find backend folder
    echo Make sure you run this script from the parent directory
    pause
    exit /b 1
)

echo ✓ Found backend folder
echo ✓ Found frontend folder

echo.
echo ================================================
echo  📋 Instructions:
echo ================================================
echo.
echo This script will start BOTH servers:
echo   - Backend: http://localhost:5000
echo   - Frontend: http://localhost:5173
echo.
echo BEFORE RUNNING:
echo 1. Make sure you have BOTH terminal windows ready
echo 2. Update backend\.env with:
echo    - GEMINI_API_KEY (from makersuite.google.com)
echo    - MONGODB_URI (from MongoDB Atlas)
echo.

echo.
echo ================================================
echo  🎯 Choose what to start:
echo ================================================
echo.
echo 1. Start BACKEND only (npm run dev)
echo 2. Start FRONTEND only (npm run dev)
echo 3. Exit
echo.

set /p choice="Enter your choice (1-3): "

if "%choice%"=="1" (
    echo.
    echo Starting Backend Server...
    echo.
    cd backend
    npm run dev
) else if "%choice%"=="2" (
    echo.
    echo Starting Frontend Development Server...
    echo.
    cd frontend
    npm run dev
) else (
    echo Exiting...
    exit /b 0
)
