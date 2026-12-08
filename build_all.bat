@echo off
title Eki All Platforms Build
cd /d "%~dp0"

echo ============================================
echo Eki All Platforms Build
echo Know what sold, what's left, and what's missing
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
echo Building Web...
flutter build web --release

echo.
echo Building Windows...
flutter build windows --release

echo.
echo Building macOS (requires macOS)...
flutter build macos --release

echo.
echo Building Android...
flutter build apk --release
flutter build appbundle --release

echo.
echo Building iOS (requires macOS + Xcode)...
flutter build ios --release --no-codesign

echo.
echo Creating distribution package...
if not exist "dist" mkdir dist
if not exist "dist\windows" mkdir dist\windows
if not exist "dist\android" mkdir dist\android
if not exist "dist\web" mkdir dist\web
if not exist "dist\ios" mkdir dist\ios
if not exist "dist\macos" mkdir dist\macos

if exist "build\windows\runner.exe" (
    echo Copying Windows...
    copy "build\windows\runner.exe" "dist\windows\Eki.exe" >nul
)

if exist "build\app\outputs\flutter-apk\app-release.apk" (
    echo Copying Android...
    copy "build\app\outputs\flutter-apk\app-release.apk" "dist\android\Eki.apk" >nul
)

if exist "build\app\outputs\bundle\release\app-release.aab" (
    echo Copying Android AAB...
    copy "build\app\outputs\bundle\release\app-release.aab" "dist\android\Eki.aab" >nul
)

if exist "build\web" (
    echo Copying Web...
    robocopy "build\web" "dist\web" /E >nul
)

echo.
echo ============================================
echo ALL BUILDS COMPLETE!
echo ============================================
echo Distribution: dist\
echo   - windows\Eki.exe
echo   - android\Eki.apk  Eki.aab
echo   - web\
echo   - ios\
echo   - macos\
echo.
pause