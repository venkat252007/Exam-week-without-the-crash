@echo off
title Exam Week Without the Crash
echo ===================================================
echo   Exam Week Without the Crash - Launching App...
echo ===================================================
echo.

cd /d "%~dp0"

echo Checking dependencies...
if not exist "node_modules\" (
    echo Installing required packages (first time only)...
    call npm install
)

echo.
echo Starting development server on http://localhost:3000 ...
echo Press Ctrl+C anytime to stop the server.
echo.

call npm run dev
pause
