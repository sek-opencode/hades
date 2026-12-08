@echo off
setlocal EnableExtensions
title Hades 2.6 Setup

set "MODEL=sek-opencode/hades2.6:1.3b"

echo.
echo  ========================================
echo              HADES 2.6
echo               SEK OpenCODE
echo  ========================================
echo.

:: Check internet connection
echo [1/4] Checking requirements...

:: Check Ollama
where ollama >nul 2>&1
if %errorlevel% neq 0 (
    echo.
    echo Ollama is not installed.
    echo Attempting installation with Windows Package Manager...
    echo.

    where winget >nul 2>&1
    if %errorlevel% neq 0 (
        echo ERROR: winget is not available.
        echo Install Ollama manually from:
        echo https://ollama.com/download
        pause
        exit /b 1
    )

    winget install --id Ollama.Ollama -e --accept-package-agreements --accept-source-agreements

    if %errorlevel% neq 0 (
        echo.
        echo ERROR: Ollama installation failed.
        echo Install it manually from https://ollama.com/download
        pause
        exit /b 1
    )

    :: Refresh PATH for this process
    set "PATH=%PATH%;%LOCALAPPDATA%\Programs\Ollama"
)

:: Verify Ollama
where ollama >nul 2>&1
if %errorlevel% neq 0 (
    echo.
    echo ERROR: Ollama was installed but cannot be found.
    echo Restart this terminal and run setup.bat again.
    pause
    exit /b 1
)

echo [2/4] Ollama detected.
echo.

:: Start Ollama if its API is not responding
echo [3/4] Starting Ollama...

powershell -NoProfile -ExecutionPolicy Bypass -Command ^
 "try { Invoke-RestMethod -Uri 'http://localhost:11434/api/tags' -TimeoutSec 2 | Out-Null; exit 0 } catch { exit 1 }"

if %errorlevel% neq 0 (
    start "" /b ollama serve
)

:: Wait for Ollama API
set /a COUNT=0

:WAIT_OLLAMA
powershell -NoProfile -ExecutionPolicy Bypass -Command ^
 "try { Invoke-RestMethod -Uri 'http://localhost:11434/api/tags' -TimeoutSec 2 | Out-Null; exit 0 } catch { exit 1 }"

if %errorlevel% equ 0 goto DOWNLOAD_MODEL

set /a COUNT+=1
if %COUNT% geq 30 (
    echo.
    echo ERROR: Ollama did not start in time.
    pause
    exit /b 1
)

timeout /t 2 /nobreak >nul
goto WAIT_OLLAMA

:DOWNLOAD_MODEL
echo.
echo Ollama is ready.
echo.

echo Downloading Hades 2.6...
echo Model: %MODEL%
echo.

ollama pull %MODEL%

if %errorlevel% neq 0 (
    echo.
    echo ERROR: Could not download Hades 2.6.
    echo Check your internet connection and model availability.
    pause
    exit /b 1
)

echo.
echo [4/4] Installation completed.
echo.
echo Starting Hades 2.6...
echo.

ollama run %MODEL%

echo.
echo Hades session ended.
pause
endlocal
