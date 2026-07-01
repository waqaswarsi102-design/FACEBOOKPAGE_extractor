@echo off
title Facebook Page Extractor
cd /d "%~dp0"

echo ============================================
echo   Facebook Page Extractor
echo ============================================
echo.

where python >nul 2>&1
if errorlevel 1 (
    echo ERROR: Python is not installed or not in PATH.
    echo Install Python from https://www.python.org/downloads/
    echo Make sure to check "Add Python to PATH" during setup.
    echo.
    pause
    exit /b 1
)

echo Checking dependencies...
python -m pip install -r requirements.txt -q
if errorlevel 1 (
    echo ERROR: Failed to install required packages.
    echo.
    pause
    exit /b 1
)

echo Logs will be saved to the logs folder.
echo Share logs\latest_run.log if you need troubleshooting help.
echo.
echo Starting GUI...
echo.
python main.py
if errorlevel 1 (
    echo.
    echo The application exited with an error.
    pause
)
