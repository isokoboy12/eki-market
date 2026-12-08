@echo off
title Eki Windows Build
cd /d "%~dp0"

echo ============================================
echo Eki Windows EXE Build
echo ============================================
echo.

REM Check Flutter
flutter --version >nul 2>&1
if errorlevel 1 (
    echo ERROR: Flutter not found!
    echo Install from https://flutter.dev/docs/get-started/install
    pause
    exit /b 1
)

echo Getting dependencies...
flutter pub get

echo.
echo Building Windows Release EXE...
flutter build windows --release

echo.
echo ============================================
echo Build Complete!
echo ============================================
echo EXE: build\windows\runner.exe
echo.
echo The EXE is standalone - no Python required on target machine!
echo.
pause