@echo off
setlocal
cd /d "%~dp0"
title Universal Website Image ^& Caption Crawler

if not exist "requirements.txt" (
    echo ERROR: requirements.txt was not found in "%cd%".
    echo Please make sure you extracted the entire ZIP folder before running this script.
    pause
    exit /b 1
)

where python >nul 2>&1
if errorlevel 1 (
    echo ERROR: Python was not found in PATH.
    echo Please install Python 3.10+ from https://www.python.org/downloads/ and check "Add Python to PATH".
    pause
    exit /b 1
)

echo Working folder: "%cd%"
echo Installing/verifying virtual environment...
if not exist ".venv\Scripts\python.exe" (
    python -m venv .venv
    if errorlevel 1 (
        echo ERROR: Failed to create virtual environment.
        pause
        exit /b 1
    )
)

call ".venv\Scripts\activate.bat"
python -m pip install --upgrade pip
python -m pip install -r requirements.txt
if errorlevel 1 (
    echo ERROR: Failed to install required Python packages.
    pause
    exit /b 1
)

echo Ensuring Playwright Chromium browser is installed...
python -m playwright install chromium
if errorlevel 1 (
    echo WARNING: Playwright Chromium install did not finish cleanly. JS-rendered pages may fall back to standard HTTP.
)

echo Starting desktop application...
python main.py
pause
