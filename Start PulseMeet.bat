@echo off
title PulseMeet - AI Meeting Intelligence
cd /d "%~dp0"

echo.
echo ==========================================
echo   PulseMeet - AI Meeting Intelligence
echo ==========================================
echo.

if not exist ".venv\Scripts\python.exe" (
    echo [1/3] Creating Python environment...
    python -m venv .venv
    if errorlevel 1 (
        echo ERROR: Python was not found. Please install Python 3.11+ and try again.
        pause
        exit /b 1
    )
    echo [2/3] Installing packages ^(one-time setup^)...
    ".venv\Scripts\pip.exe" install -r requirements.txt
    if errorlevel 1 (
        echo ERROR: Failed to install packages.
        pause
        exit /b 1
    )
)

if not exist ".env" (
    copy /Y ".env.example" ".env" >nul
)

echo Opening http://127.0.0.1:8000 in your browser...
start "" cmd /c "timeout /t 2 /nobreak >nul && start http://127.0.0.1:8000"

echo.
echo Server is running! Close this window (or press Ctrl+C) to stop PulseMeet.
echo.

".venv\Scripts\python.exe" -m uvicorn app.main:app --host 127.0.0.1 --port 8000
pause
