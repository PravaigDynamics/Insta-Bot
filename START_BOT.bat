@echo off
REM ========================================
REM Instagram Bot - Quick Start
REM ========================================

echo.
echo ========================================
echo  Instagram Bot - Starting...
echo ========================================
echo.

REM Check if virtual environment exists
if not exist "venv\Scripts\python.exe" (
    echo ERROR: Virtual environment not found!
    echo Please run SETUP_AND_RUN.bat first to set up the bot.
    echo.
    pause
    exit /b 1
)

REM Set UTF-8 encoding for emoji support
chcp 65001 >nul 2>&1
set PYTHONIOENCODING=utf-8

REM Activate virtual environment
call venv\Scripts\activate.bat

REM ========================================
REM EDIT THIS LINE TO CHANGE WHAT THE BOT DOES
REM ========================================
REM
REM Examples:
REM   Test login:
REM     venv\Scripts\python run_bot.py login
REM
REM   Like 10 fitness posts:
REM     venv\Scripts\python run_bot.py hashtag fitness --max 10
REM
REM   Like and comment on 5 travel posts:
REM     venv\Scripts\python run_bot.py hashtag travel --max 5 --comment
REM
REM   Check statistics:
REM     venv\Scripts\python run_bot.py stats
REM
REM   Test mode (no actual actions):
REM     venv\Scripts\python run_bot.py --dry-run hashtag fitness --max 10
REM
REM ========================================

REM Default: Test login
venv\Scripts\python run_bot.py login

REM ========================================

echo.
echo ========================================
echo  Bot Finished!
echo ========================================
echo.
pause
