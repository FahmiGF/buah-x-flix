@echo off
title Universal Video Hub - Peach Finder & My Netflix
color 0D
chcp 65001 >nul

echo ===============================================================================
echo                🎬 SELAMAT DATANG DI UNIVERSAL VIDEO HUB 🎬
echo         Peach Finder (Media Discovery) & My Netflix (Video Player)
echo ===============================================================================
echo.

cd /d "%~dp0"
if exist "universal-video-hub\" (
    cd universal-video-hub
)

echo [PILIHAN]:
echo 1. Jalankan Peach Finder (Port 3000/3002)
echo 2. Jalankan My Netflix (Port 3001)
echo 3. Jalankan Docker Compose (Postgres + Redis)
echo.
set /p choice="Pilih opsi (1/2/3): "

if "%choice%"=="1" (
    start "" "http://localhost:3000"
    pnpm dev:finder
) else if "%choice%"=="2" (
    start "" "http://localhost:3001"
    pnpm dev:netflix
) else if "%choice%"=="3" (
    docker compose -f infrastructure/docker-compose.yml up -d
) else (
    echo Pilihan tidak valid.
)

pause
