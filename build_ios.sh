#!/bin/bash
# Eki iOS Build Script
# Run on macOS with Xcode installed

echo "============================================"
echo "Eki iOS Build"
echo "============================================"
echo

# Check Flutter
if ! command -v flutter &> /dev/null; then
    echo "ERROR: Flutter not found!"
    echo "Install from https://docs.flutter.dev/get-started/install/macos"
    exit 1
fi

echo "Getting dependencies..."
flutter pub get

echo
echo "Building iOS Release..."
flutter build ios --release --no-codesign

echo
echo "============================================"
echo "Build Complete!"
echo "============================================"
echo "IPA: build/ios/ipa/*.ipa"
echo
echo "To upload to App Store Connect:"
echo "  1. Open build/ios/Runner.xcworkspace in Xcode"
echo "  2. Archive the project"
echo "  3. Upload to App Store Connect"
echo
read -p "Press Enter to open Xcode project..."
open build/ios/Runner.xcworkspace