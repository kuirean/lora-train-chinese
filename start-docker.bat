@echo off
chcp 65001 >nul 2>&1
title AI Toolkit - Docker
echo ============================================
echo   AI Toolkit - One Click Docker Launch
echo ============================================
echo.

REM 1. Check Docker
docker --version >nul 2>&1
if %errorlevel% neq 0 (
    echo [ERROR] Docker not installed!
    echo Please install Docker Desktop:
    echo https://www.docker.com/products/docker-desktop
    pause
    exit /b 1
)

REM 2. Check Docker is running
docker info >nul 2>&1
if %errorlevel% neq 0 (
    echo [ERROR] Docker is not running! Please start Docker Desktop first.
    pause
    exit /b 1
)
echo [OK] Docker is running.

REM 3. Check docker-compose.yml
if not exist "%~dp0docker-compose.yml" (
    echo [ERROR] docker-compose.yml not found in %~dp0
    pause
    exit /b 1
)

REM 4. Create required folders
if not exist "%~dp0datasets" mkdir "%~dp0datasets"
if not exist "%~dp0output"   mkdir "%~dp0output"
if not exist "%~dp0config"   mkdir "%~dp0config"

REM 5. Stop old containers if any
echo.
echo [1/4] Cleaning up old containers...
docker compose down >nul 2>&1

REM 6. Pull latest image
echo [2/4] Pulling AI Toolkit image (first time may take a while)...
docker compose pull
if %errorlevel% neq 0 (
    echo [ERROR] Failed to pull image. Check your internet connection.
    pause
    exit /b 1
)

REM 7. Start
echo [3/4] Starting AI Toolkit...
docker compose up -d
if %errorlevel% neq 0 (
    echo [ERROR] Failed to start. Check if port 8675 is available.
    docker compose logs --tail 20
    pause
    exit /b 1
)

REM 8. Open browser
echo [4/4] Opening browser...
timeout /t 5 /nobreak >nul
start "" http://localhost:8675

echo.
echo ============================================
echo   AI Toolkit running at http://localhost:8675
echo.
echo   Commands:
echo     docker compose logs -f    (view logs)
echo     docker compose down       (stop)
echo     docker compose restart    (restart)
echo ============================================
pause
