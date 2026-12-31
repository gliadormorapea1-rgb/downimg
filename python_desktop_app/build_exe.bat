@echo off
setlocal
cd /d "%~dp0"
title Build Windows Executable - Universal Website Image ^& Caption Crawler

if not exist "main.py" (
    echo ERROR: main.py was not found in "%cd%".
    echo Please make sure you extracted the entire ZIP folder before running this script.
    pause
    exit /b 1
)

if not exist ".venv\Scripts\python.exe" (
    echo Creating virtual environment and installing dependencies first...
    python -m venv .venv
    call ".venv\Scripts\activate.bat"
    python -m pip install --upgrade pip
    python -m pip install -r requirements.txt
) else (
    call ".venv\Scripts\activate.bat"
)

python -m PyInstaller --noconfirm --windowed --name "UniversalImageCrawler" ^
  --add-data "gui;gui" ^
  --add-data "crawler;crawler" ^
  --add-data "extractors;extractors" ^
  --add-data "downloader;downloader" ^
  --add-data "database;database" ^
  --add-data "exporters;exporters" ^
  --add-data "utils;utils" ^
  main.py

if errorlevel 1 (
    echo ERROR: PyInstaller build failed.
    pause
    exit /b 1
)

echo.
echo Build complete! Output folder: "%cd%\dist\UniversalImageCrawler\"
echo Note: Run "python -m playwright install chromium" on target machines if JS rendering is enabled.
pause
