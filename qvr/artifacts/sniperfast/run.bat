@echo off
title SniperFast + Ngrok + Telegram Bot
echo ============================================
echo  SniperFast - Starting Server + Ngrok Tunnel
echo ============================================
echo.

:: Set NODE_PATH to use api-server node_modules
set NODE_PATH=C:\Users\Rex Lotsu\Desktop\Onelash.dev\sniperfast\sniperfast\artifacts\api-server\node_modules

:: Start the server in a new window
start "SniperFast Server" cmd /c "cd /d C:\Users\Rex Lotsu\Desktop\Onelash.dev\sniperfast\sniperfast\artifacts\sniperfast && node serve.cjs"

:: Wait for server to start
timeout /t 3 /nobreak >nul

:: Check if ngrok is available
where ngrok >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo [WARNING] ngrok not found in PATH.
    echo.
    echo To install ngrok:
    echo   1. Download from https://ngrok.com/download
    echo   2. Extract ngrok.exe to a folder
    echo   3. Add that folder to your PATH
    echo   4. Run: ngrok config add-authtoken YOUR_TOKEN
    echo.
    echo Server is running at: http://localhost:3000
    echo.
    echo To expose with ngrok manually, run in a new terminal:
    echo   ngrok http http://localhost:3000
) else (
    echo [OK] ngrok found. Starting tunnel...
    echo.
    start "Ngrok Tunnel" cmd /c "ngrok http http://localhost:3000 --log=stdout"
    timeout /t 5 /nobreak >nul
)

echo.
echo ============================================
echo  Setup Complete!
echo ============================================
echo.
echo  Local URL:    http://localhost:3000
echo  Ngrok URL:    Check the Ngrok window for the public URL
echo.
echo  Set your .env file:
echo    TELEGRAM_BOT_TOKEN=your_bot_token
echo    TELEGRAM_CHAT_ID=your_chat_id
echo.
echo  Press any key to open the local server in your browser...
pause >nul

start http://localhost:3000
echo.
echo  Browser opened. Close this window when done.
echo.
pause