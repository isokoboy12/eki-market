@echo off
title Eki Web Build
cd /d "%~dp0"

echo ============================================
echo Eki Web PWA Build
echo ============================================
echo.

REM Check Flutter
flutter --version >nul 2>&1
if errorlevel 1 (
    echo ERROR: Flutter not found!
    echo Install from https://docs.flutter.dev/get-started/install
    pause
    exit /b 1
)

echo Getting dependencies...
flutter pub get

echo.
echo Building Web Release...
flutter build web --release

echo.
echo ============================================
echo Build Complete!
echo ============================================
echo Web files: build\web\
echo.
echo To deploy:
echo   - Drag build\web\ contents to any web server
echo   - Or use Firebase Hosting: firebase deploy
echo   - Or use Netlify/Vercel: drag & drop
echo
pause