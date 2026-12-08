@echo off
title Eki - App Store Build Script
cd /d "%~dp0"

echo ============================================================
echo Eki CROSS-PLATFORM APP STORE BUILD
echo Know what sold, what's left, and what's missing
echo ============================================================
echo.

REM Check Flutter
flutter --version >nul 2>&1
if errorlevel 1 (
    echo ERROR: Flutter not found!
    echo Install from https://docs.flutter.dev/get-started/install
    echo.
    echo For App Store builds you need:
    echo   - Android: Android Studio + SDK
    echo   - iOS: macOS + Xcode + Apple Developer Account
    echo   - Windows: Visual Studio 2022
    echo   - macOS: Xcode
    pause
    exit /b 1
)

echo Flutter Version:
flutter --version | findstr "Flutter"

REM Get dependencies
echo.
echo Getting dependencies...
flutter pub get

REM Clean previous builds
echo.
echo Cleaning previous builds...
flutter clean

REM Build for each platform
echo.
echo ============================================================
echo BUILDING FOR APP STORES
echo ============================================================
echo.

echo 📱 Building Android App Bundle (Google Play)...
flutter build appbundle --release
if exist "build\app\outputs\bundle\release\app-release.aab" (
    echo SUCCESS: app-release.aab created
    copy "build\app\outputs\bundle\release\app-release.aab" "%USERPROFILE%\Desktop\Eki-Android.aab" >nul
    echo Copied to: %USERPROFILE%\Desktop\Eki-Android.aab
)

echo.
echo 🍎 Building iOS Archive (App Store)...
echo.
echo NOTE: This must run on macOS with Xcode!
echo You can cross-compile from Windows using:
echo   flutter build ios --release --no-codesign
echo.
flutter build ios --release --no-codesign
if exist "build\ios\ipa" (
    echo SUCCESS: iOS build complete
)

echo.
echo 🪟 Building Windows MSIX Package (Microsoft Store)...
flutter build windows --release
if exist "build\windows\runner.exe" (
    echo SUCCESS: Windows EXE created
    copy "build\windows\runner.exe" "%USERPROFILE%\Desktop\Eki-Windows.exe" >nul
    echo Copied to: %USERPROFILE%\Desktop\Eki-Windows.exe
)

echo.
echo 🍏 Building macOS App (Mac App Store)...
echo NOTE: Must run on macOS with Xcode!
flutter build macos --release
if exist "build\macos\Build\Products\Release\Eki.app" (
    echo SUCCESS: macOS app bundle created
)

echo.
echo 🌐 Building Web PWA (Deployable)...
flutter build web --release
echo Web files: build\web\

echo.
echo ============================================================
echo BUILD COMPLETE - NEXT STEPS
echo ============================================================
echo.
echo 1. ANDROID (Google Play):
echo    - Upload: %USERPROFILE%\Desktop\Eki-Android.aab
echo    - Console: https://play.google.com/console
echo    - Create new app, upload AAB
echo.
echo 2. iOS (App Store):
echo    - On macOS: Open Xcode, navigate to build/ios/Runner.xcworkspace
echo    - Product -> Archive -> Distribute App
echo    - Or use Transporter to upload .ipa
echo    - Console: https://appstoreconnect.apple.com
echo.
echo 3. WINDOWS (Microsoft Store):
echo    - File: %USERPROFILE%\Desktop\Eki-Windows.exe
echo    - Console: https://devcenter.microsoft.com
echo    - Package as MSIX or upload EXE directly
echo.
echo 4. MACOS (Mac App Store):
echo    - On macOS: Open build/macos/Eki.app in Xcode
echo    - Product -> Archive -> Distribute
echo    - Console: https://appstoreconnect.apple.com
echo.
echo 5. WEB (Any host):
echo    - Upload: build\web\ to your server
echo    - Or use Firebase: firebase deploy
echo    - Or Netlify/Vercel: drag & drop
echo.
echo ============================================================
pause