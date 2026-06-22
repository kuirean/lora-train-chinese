@echo off
title AI Toolkit
echo ============================================
echo   AI Toolkit Start Script
echo ============================================
echo.

echo [1/3] Killing all old node processes...
taskkill /F /IM node.exe >nul 2>&1
timeout /t 3 /nobreak >nul
echo Port ready.

echo [2/3] Activating conda environment...
call conda activate AI-toolkit

echo [3/3] Starting AI Toolkit UI...
cd /d %~dp0ui
call npm run start

pause