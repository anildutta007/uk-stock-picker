@echo off
title UK & Global Multi-Market Stock Picker
echo ==============================================================
echo        Starting UK & Global Multi-Market Stock Picker...
echo ==============================================================
echo.
cd /d "%~dp0"

set "PY_CMD="

if exist "%LOCALAPPDATA%\Python\bin\python.exe" (
    set "PY_CMD=%LOCALAPPDATA%\Python\bin\python.exe"
    goto found_python
)

where py >nul 2>nul
if %errorlevel% equ 0 (
    set "PY_CMD=py -3"
    goto found_python
)

where python >nul 2>nul
if %errorlevel% equ 0 (
    set "PY_CMD=python"
    goto found_python
)

:found_python
if "%PY_CMD%"=="" (
    echo [WARN] Python executable not detected. Launching static UI directly...
    start "" "%~dp0static\index.html"
    pause
    exit /b 1
)

echo [INFO] Using Python interpreter: %PY_CMD%
%PY_CMD% server.py

if errorlevel 1 (
    echo.
    echo [WARN] Server stopped. Launching index.html directly in browser...
    start "" "%~dp0static\index.html"
)
pause
