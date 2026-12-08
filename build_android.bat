@echo off
title Eki Android Build
cd /d "%~dp0"

echo ============================================
echo Eki Android App Build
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
echo Building APK...
flutter build apk --release

echo.
echo Building App Bundle (for Play Store)...
flutter build appbundle --release

echo.
echo ============================================
echo Build Complete!
echo ============================================
echo APK: build\app\outputs\flutter-apk\app-release.apk
echo AAB: build\app\outputs\bundle\release\app-release.aab
echo.
pause