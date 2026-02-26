# Nalmen Seller App - Build Instructions

This is a React Native WebView wrapper for the Nalmen Seller Portal.

## Features
- Full WebView integration of the Seller Portal.
- Deep Linking support: `nalmen://seller/...`
- Handles Android hardware back button.
- Message bridge for payment and onboarding status.

## Prerequisites
- Node.js v20+
- JDK 17
- Android SDK (API 34+)

## Local Development
1. Clone the repository.
2. Install dependencies:
   ```bash
   npm install
   ```
3. Start the Metro Bundler:
   ```bash
   npm start
   ```
4. Run on Android:
   ```bash
   npx react-native run-android
   ```

## Building the APK
To generate a debug APK:
1. Navigate to the android directory:
   ```bash
   cd android
   ```
2. Run the assemble task:
   ```bash
   ./gradlew assembleDebug
   ```
3. The APK will be generated at:
   `android/app/build/outputs/apk/debug/app-debug.apk`

To generate a release APK:
1. Generate a signing key (if you haven't already).
2. Run:
   ```bash
   ./gradlew assembleRelease
   ```
3. The APK will be generated at:
   `android/app/build/outputs/apk/release/app-release.apk`

## Deep Linking Configuration
The app responds to `nalmen://seller`.
Example routes:
- `nalmen://seller/onboarding`
- `nalmen://seller/payments`

You can test deep links using:
```bash
adb shell am start -W -a android.intent.action.VIEW -d "nalmen://seller/some-route" com.nalmensellerapp
```
