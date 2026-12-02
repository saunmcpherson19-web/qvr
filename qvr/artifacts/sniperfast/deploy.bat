@echo off
REM SniperFast Deployment Script for Windows
REM Usage: deploy.bat [platform]

setlocal enabledelayedexpansion

set PLATFORM=%1
if "%PLATFORM%"=="" set PLATFORM=vercel

echo 🚀 Deploying SniperFast to %PLATFORM%...

if "%PLATFORM%"=="vercel" (
    echo 📦 Deploying to Vercel...
    vercel --prod >nul 2>&1
    if !ERRORLEVEL! equ 0 (
        echo ✅ Vercel deployment started!
    ) else (
        echo ❌ Vercel CLI not installed or failed.
        echo 📝 Install with: npm i -g vercel
        echo 📝 Or deploy manually at: https://vercel.com/new
    )
) else if "%PLATFORM%"=="render" (
    echo 📦 Deploying to Render...
    echo 📝 Deploy manually at: https://render.com/deploy
    echo 📋 Use configuration:
    echo    - Build Command: npm install
    echo    - Start Command: node serve.cjs
    echo    - Environment: Node 18
) else if "%PLATFORM%"=="railway" (
    echo 📦 Deploying to Railway...
    railway up >nul 2>&1
    if !ERRORLEVEL! equ 0 (
        echo ✅ Railway deployment started!
    ) else (
        echo ❌ Railway CLI not installed or failed.
        echo 📝 Install with: npm i -g @railway/cli
        echo 📝 Or deploy manually at: https://railway.app/new
    )
) else if "%PLATFORM%"=="docker" (
    echo 📦 Building Docker image...
    docker build -t sniperfast .
    if !ERRORLEVEL! equ 0 (
        echo 🐳 Running container...
        docker run -p 3000:3000 --env-file .env sniperfast
    ) else (
        echo ❌ Docker build failed. Make sure Docker is installed and running.
    )
) else if "%PLATFORM%"=="local" (
    echo 📦 Running locally...
    if not exist ".env" (
        echo ⚠️  Creating .env file from template...
        copy .env.example .env >nul
        echo 📝 Please edit .env file with your configuration
    )
    node serve.cjs
) else (
    echo ❌ Unknown platform: %PLATFORM%
    echo 📋 Available platforms: vercel, render, railway, docker, local
    exit /b 1
)

echo ✅ Deployment process completed!
endlocal