@echo off
REM ========================================
REM Instagram Bot - Setup and First Run
REM ========================================

echo.
echo ========================================
echo  Instagram Bot - Easy Setup
echo ========================================
echo.
echo This will:
echo  1. Create a virtual environment
echo  2. Install all required software
echo  3. Test your Instagram login
echo.
echo This may take 2-3 minutes...
echo.
pause

REM Check if Python is installed
echo [1/4] Checking Python installation...
python --version >nul 2>&1
if errorlevel 1 (
    echo.
    echo ERROR: Python is not installed or not in PATH!
    echo.
    echo Please:
    echo  1. Download Python from https://www.python.org/downloads/
    echo  2. Install it with "Add Python to PATH" option checked
    echo  3. Restart your computer
    echo  4. Run this file again
    echo.
    pause
    exit /b 1
)
echo    Python found!

REM Create virtual environment if it doesn't exist
if not exist "venv\" (
    echo.
    echo [2/4] Creating virtual environment...
    python -m venv venv
    if errorlevel 1 (
        echo    ERROR: Failed to create virtual environment!
        pause
        exit /b 1
    )
    echo    Virtual environment created!
) else (
    echo.
    echo [2/4] Virtual environment already exists!
)

REM Activate virtual environment and install requirements
echo.
echo [3/4] Installing required packages...
echo    This may take a few minutes. Please wait...
call venv\Scripts\activate.bat
python -m pip install --upgrade pip --quiet
pip install -r requirements.txt --quiet
if errorlevel 1 (
    echo    ERROR: Failed to install packages!
    pause
    exit /b 1
)
echo    All packages installed successfully!

REM Create necessary folders
if not exist "data\sessions\" mkdir data\sessions
if not exist "data\logs\" mkdir data\logs

REM Test login
echo.
echo [4/4] Testing Instagram login...
echo.
echo ========================================
echo.

REM Set UTF-8 encoding for emoji support
chcp 65001 >nul 2>&1
set PYTHONIOENCODING=utf-8

venv\Scripts\python run_bot.py login

echo.
echo ========================================
echo.
echo Setup complete!
echo.
echo Next steps:
echo  1. Edit .env file with your Instagram username/password
echo  2. Run SETUP_AND_RUN.bat again to test login
echo  3. Run START_BOT.bat to start using the bot
echo.
pause
