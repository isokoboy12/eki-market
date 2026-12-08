# Eki Market - Apple App Store Deployment Guide

## 🎯 Your Credentials (Pre-configured)
- **Bundle ID:** `com.eki.market`
- **Apple ID:** `info@8pm.ng`
- **API Key ID:** `LL3F5F7RBM`
- **Issuer ID:** `eeef922f-ef4d-4abb-8504-f5f5bd9194a9`

## ⚠️ What You Need to Provide
- **Team ID:** Your 10-character Apple Team ID (find at https://developer.apple.com/account/team/)

---

## 🚀 Quick Deploy Command

```bash
cd /Sessions/.../eki-flutter

# Install dependencies (once)
flutter pub get
cd fastlane && bundle install

# Authenticate (2FA required once)
fastlane spaceauth -u info@8pm.ng

# Deploy
fastlane ios deploy
```

---

## 🔧 Step-by-Step Setup

### Step 1: Download API Key (.p8 file)

1. Go to https://appstoreconnect.apple.com
2. Users → Developer Roles → "App Store Connect API"
3. Click your key → "Download"
4. Save to: `eki-flutter/fastlane/AuthKey_LL3F5F7RBM.p8`

### Step 2: Get Team ID

1. Go to https://developer.apple.com/account/team/
2. Note your **"Team ID"** (10 characters, e.g., `ABCDE12345`)
3. Edit `fastlane/Appfile` and replace `TEAM_ID_HERE`

### Step 3: Deploy

```bash
# Terminal 1: Authenticate
fastlane spaceauth -u info@8pm.ng
# Copy session key

# Terminal 2: Build & Upload
export FASTLANE_SESSION="your_session_key"
fastlane ios deploy
```

---

## 📋 What fastlane Does

1. ✅ Increments build number
2. ✅ Runs Flutter build
3. ✅ Signs app with certificates
4. ✅ Uploads to App Store Connect
5. ✅ Prepares for release

---

## 🛡️ Security Notes

- You control the `.p8` file - never uploaded
- Session auth expires after 1 hour
- No passwords stored in files
- Team ID in version control (public info)

---

## ⚡ One-Command After Setup

```bash
fastlane ios deploy
```

**Ready to deploy once you provide your Team ID!**