# Eki - Inventory, Bookkeeping and Audit System

**Tagline:** Know what sold, what's left, and what's missing.

Cross-platform retail management application built with Flutter.

## 📱 Platform Support

| Platform | Build Type | Output File |
|----------|------------|-------------|
| Android | APK/AAB | `build/app/outputs/flutter-apk/app-release.apk` |
| iOS | IPA | `build/ios/ipa/*.ipa` |
| Windows | EXE | `build/windows/runner.exe` |
| macOS | APP | `build/macos/Build/Products/Release/Eki.app` |
| Web | PWA | `build/web/` |

## 🚀 Quick Build

```bash
cd eki-flutter/ekiplatform

# Get dependencies
flutter pub get

# Build for specific platform
flutter build apk --release        # Android APK
flutter build appbundle --release  # Google Play AAB
flutter build windows --release    # Windows EXE
flutter build web --release        # Web PWA
```

## 📦 Build Scripts

| Script | Purpose |
|--------|---------|
| `build_android.bat` | Builds APK + AAB for Android |
| `build_windows.bat` | Builds standalone EXE for Windows |
| `build_web.bat` | Builds PWA for web deployment |
| `build_all.bat` | Builds all platforms at once |
| `build_mac.sh` | Builds for macOS (requires macOS) |
| `build_ios.sh` | Archives for iOS (requires macOS + Xcode) |

## 🏗️ Project Structure

```
eki-flutter/
├── lib/
│   ├── main.dart           # App entry point
│   ├── services/
│   │   └── api_service.dart # API client
│   ├── ui/
│   │   ├── screens/       # Dashboard, Products, Inventory, Sales, Accounting
│   │   └── widgets/       # Reusable UI components
│   └── theme/             # App theme and styling
├── android/               # Android project files
├── ios/                   # iOS project files
├── web/                   # Web configuration
├── windows/               # Windows project files
├── macos/                 # macOS project files
├── pubspec.yaml           # Dependencies
└── README.md              # This file
```

## 🌐 API Integration

The app connects to a REST API backend:

```dart
// Example API usage
final api = ApiService(baseUrl: 'https://api.yourserver.com', token: 'jwt-token');

// Get dashboard stats
final stats = await api.get('/dashboard/stats', DashboardStats.fromJson);

// Create invoice
await api.post('/sales', {
  'customer_id': 1,
  'items': [{'product_id': 1, 'quantity': 5, 'price': 10.0}]
}, (data) => Invoice.fromJson(data));
```

### Required API Endpoints

| Endpoint | Method | Description |
|----------|--------|-------------|
| `/api/auth/login` | POST | User authentication |
| `/api/products` | GET | List products |
| `/api/products` | POST | Create product |
| `/api/dashboard/stats` | GET | Dashboard statistics |
| `/api/sales` | POST | Create sale/invoice |
| `/api/inventory` | GET | Inventory levels |
| `/api/accounts` | GET | Chart of accounts |
| `/api/reports/profit-loss` | GET | P&L statement |
| `/api/reports/balance-sheet` | GET | Balance sheet |
| `/api/audit` | GET | Audit log |

## 📊 Features

### Dashboard
- Real-time statistics
- Sales charts
- Inventory overview

### Inventory
- Product catalog with SKU
- Barcode scanning
- Low stock alerts
- Category & supplier management

### Sales (POS)
- Point of sale interface
- Customer management
- Multiple payment methods
- Receipt generation

### Accounting
- Double-entry bookkeeping
- Journal entries
- Chart of accounts
- Financial reports

### Audit
- Complete audit trail
- User action tracking
- Change history

## 🛠️ Development Setup

### Prerequisites

1. **Flutter SDK 3.5+**
   ```bash
   # macOS/Linux
   git clone https://github.com/flutter/flutter.git -b stable
   export PATH="$PATH:`pwd`/flutter/bin"
   
   # Windows
   # Download from https://flutter.dev/docs/get-started/install
   ```

2. **Platform Setup**
   - **Android:** Android Studio + Android SDK
   - **iOS:** macOS + Xcode + Apple Developer Account
   - **Windows:** Visual Studio 2022 + C++ tools
   - **Web:** No additional setup needed

3. **Fonts**
   ```bash
   # Download Inter font (optional, Flutter uses system fonts by default)
   mkdir -p fonts
   # Place font files in fonts/ directory
   ```

## 🚀 Release Process

### Android (Play Store)

```bash
flutter build appbundle --release
# Upload app-release.aab to Google Play Console
```

### iOS (App Store)

```bash
flutter build ios --release
# Open Xcode, archive, and upload
```

### Windows (Microsoft Store)

```bash
flutter build windows --release
# Create .appxmanifest and submit to Store
```

### macOS (App Store)

```bash
flutter build macos --release
# Embed in .app bundle and submit to App Store
```

### Web (Static Host)

```bash
flutter build web --release
# Deploy build/web/ to your server
```

## 📦 Distribution Package

Run the build script:

```cmd
build_all.bat
```

This creates a `dist/` folder with all platform builds ready for distribution.

## 🔧 Configuration

### API Base URL

Edit in `lib/services/api_service.dart`:

```dart
static const baseUrl = String.fromEnvironment(
  'API_URL',
  defaultValue: 'http://localhost:8000',
);
```

### App Branding

Update in `pubspec.yaml`:

```yaml
name: eki_inventory_manager
description: Eki - Inventory, Bookkeeping and Audit System
```

## 🌟 Key Features by Platform

| Feature | Windows | macOS | Android | iOS | Web |
|---------|---------|-------|---------|-----|-----|
| Offline Mode | ✅ | ✅ | ✅ | ✅ | Limited |
| Sync | LAN | LAN | LAN/Cloud | LAN/Cloud | Cloud |
| Touch Support | ❌ | ❌ | ✅ | ✅ | ✅ |
| Barcode Scanner | Camera | Camera | Camera | Camera | Camera |
| Native Look | ✅ | ✅ | ✅ | ✅ | Web |

## 📚 Documentation

- **Developer Guide:** See inline code comments
- **API Docs:** See backend FastAPI documentation
- **User Guide:** Available in-app via Help menu

## 🤝 Contributing

1. Fork repository
2. Create feature branch
3. Run tests: `flutter test`
4. Submit pull request

## 📄 License

MIT License - See LICENSE file for details.

---

**Eki** - Streamlining retail operations, one store at a time.