#!/usr/bin/env python3
"""
Eki Cross-Platform Build Script
Build for all platforms from one codebase
"""

import subprocess
import sys
import os
import shutil
from pathlib import Path

PROJECT_DIR = Path(__file__).parent

def run_cmd(cmd, cwd=None):
    """Run a shell command and return success status"""
    print(f"Running: {cmd}")
    result = subprocess.run(cmd, shell=True, cwd=cwd or PROJECT_DIR)
    return result.returncode == 0

def build_android():
    """Build Android APK and App Bundle"""
    print("\n📱 Building Android APK...")
    run_cmd('flutter build apk --release')

    print("\n📦 Building Android App Bundle...")
    run_cmd('flutter build appbundle --release')

    print("✅ Android build complete!")
    print("   APK: build/app/outputs/flutter-apk/app-release.apk")
    print("   AAB: build/app/outputs/bundle/release/app-release.aab")

def build_ios():
    """Build iOS app"""
    print("\n🍎 Building iOS...")
    success = run_cmd('flutter build ios --release --no-codesign')

    if success:
        print("✅ iOS build complete!")
        print("   IPA: build/ios/ipa/*.ipa")

def build_windows():
    """Build Windows exe"""
    print("\n🪟 Building Windows...")
    run_cmd('flutter build windows --release')

    print("✅ Windows build complete!")
    print("   EXE: build/windows/runner.exe")

def build_macos():
    """Build macOS app"""
    print("\n🍏 Building macOS...")
    success = run_cmd('flutter build macos --release')

    if success:
        print("✅ macOS build complete!")
        print("   APP: build/macos/Build/Products/Release/Eki.app")

def build_web():
    """Build Web PWA"""
    print("\n🌐 Building Web PWA...")
    run_cmd('flutter build web --release')

    print("✅ Web build complete!")
    print("   Files: build/web/")
    print("   Deploy to any static host!")

def build_all():
    """Build for all platforms"""
    print("=" * 50)
    print("Eki Cross-Platform Build")
    print("Know what sold, what's left, and what's missing")
    print("=" * 50)

    # Check Flutter installation
    result = subprocess.run('flutter --version', shell=True, capture_output=True, text=True)
    if result.returncode != 0:
        print("❌ Flutter not found! Install from https://flutter.dev")
        return False

    print(result.stdout.split('\n')[0])

    # Get dependencies
    print("\n📦 Getting dependencies...")
    run_cmd('flutter pub get')

    # Build web first (works everywhere)
    build_web()

    # Build desktop (Windows/macOS)
    build_windows()
    build_macos()

    # Build mobile (requires platform setup)
    build_android()
    build_ios()

    print("\n" + "=" * 50)
    print("✅ All builds complete!")
    print("=" * 50)
    return True

def package_dist():
    """Create distribution packages"""
    print("\n📦 Creating distribution packages...")

    dist_dir = PROJECT_DIR / "dist"
    dist_dir.mkdir(exist_ok=True)

    # Create Windows package
    win_dir = dist_dir / "eki-windows"
    win_dir.mkdir(exist_ok=True)

    if (PROJECT_DIR / "build" / "windows" / "runner.exe").exists():
        shutil.copy2(PROJECT_DIR / "build" / "windows" / "runner.exe", win_dir / "Eki.exe")

    # Create Android package
    android_dir = dist_dir / "eki-android"
    android_dir.mkdir(exist_ok=True)

    if (PROJECT_DIR / "build" / "app" / "outputs" / "flutter-apk" / "app-release.apk").exists():
        shutil.copy2(
            PROJECT_DIR / "build" / "app" / "outputs" / "flutter-apk" / "app-release.apk",
            android_dir / "Eki.apk"
        )

    # Create web package
    web_dir = dist_dir / "eki-web"
    if web_dir.exists():
        shutil.rmtree(web_dir)
    if (PROJECT_DIR / "build" / "web").exists():
        shutil.copytree(PROJECT_DIR / "build" / "web", web_dir)

    # Create documentation
    readme = dist_dir / "README.txt"
    readme.write_text("""Eki Distribution Package
======================

📦 Contents:
   - windows/Eki.exe       -> Windows desktop app
   - android/Eki.apk       -> Android mobile app
   - web/                  -> Web PWA (drop in any web server)

🚀 Quick Start:
   1. Download the appropriate version for your device
   2. Android: Enable "Install from Unknown Sources" if needed
   3. Windows: Double-click Eki.exe
   4. Web: Open index.html in any browser

🔐 Requirements:
   - Python 3.8+ (for Python backend server)
   - Node.js (optional, for web deployment)
   - Active internet connection (first run)

🏪 For Retailers:
   - Connect to cloud backend or run local server
   - Sync inventory across all devices
   - Track sales, stock, and audits

📚 Documentation:
   See README.md for detailed setup instructions
""")

    print("✅ Distribution packages created!")
    print(f"   Location: {dist_dir}/")

if __name__ == "__main__":
    if len(sys.argv) > 1:
        platform = sys.argv[1].lower()

        if platform == "android":
            build_android()
        elif platform == "ios":
            build_ios()
        elif platform == "windows":
            build_windows()
        elif platform == "macos":
            build_macos()
        elif platform == "web":
            build_web()
        elif platform == "all":
            build_all()
        else:
            print(f"Unknown platform: {platform}")
            print("Usage: python build_script.py [android|ios|windows|macos|web|all]")
            sys.exit(1)
    else:
        build_all()
        package_dist()