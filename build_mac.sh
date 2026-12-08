#!/bin/bash
# Eki macOS Build Script

echo "============================================"
echo "Eki macOS App Build"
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
echo "Building macOS Release..."
flutter build macos --release

echo
echo "============================================"
echo "Build Complete!"
echo "============================================"
echo "APP: build/macos/Build/Products/Release/Eki.app"
echo
echo "To distribute:"
echo "  open build/macos/Build/Products/Release/Eki.app"
echo
read -p "Press Enter to open..."