# Lab 02: Hello World across Mobile Frameworks

- **Student:** Đàm Huỳnh Hoài Nam
- **Student ID:** 24090022
- **Course:** Mobile Programming
- **Machine:** MacBook Pro 16-inch (2021), Apple M1 Pro (ARM64), macOS 27.2.1

## Repository Structure

```text
Lab02/
├── compose-counter/    # Task 1: Jetpack Compose (Kotlin)
├── flutter_counter/    # Task 2: Flutter (Dart)
├── rn-expo-counter/    # Task 3: React Native with Expo (JavaScript)
├── screenshots/        # App screenshots & screen recording demo
└── README.md           # Environment setup, issues, comparison & verification
```

## 1. Environment Setup

All three projects share a single **Android SDK** (`~/Library/Android/sdk`) and a single **ARM64 Android Emulator** (`Medium_Phone_API_37.0`, Google Play `arm64-v8a`) to keep the workspace clean and minimal.

- **Jetpack Compose (Task 1)**
  - Installed **Android Studio** with Android SDK Platform 36/37, Build-Tools 36.0.0, Android Emulator, Platform-Tools, and Command-line Tools (latest).
  - Created an **Empty Activity (Compose)** project in Kotlin (`remember` + `mutableStateOf` for state management).
- **Flutter (Task 2)**
  - Installed Flutter SDK (with Dart) via Homebrew: `brew install --cask flutter`.
  - Configured `ANDROID_HOME` and SDK tool paths in `~/.zshrc`, accepted Android licenses (`flutter doctor --android-licenses`), and installed the Flutter/Dart extension in Antigravity IDE.
  - Verified with `flutter --version`, `flutter doctor -v`, and `flutter devices`.
- **React Native with Expo (Task 3)**
  - Installed Node.js (`v26.15.0` / LTS `v22.24.0`) and npm via Homebrew.
  - Created a local blank Expo project (`npx create-expo-app@latest rn-expo-counter --template blank`).
  - Verified with `npx expo-doctor` (20/20 checks passed) and ran on the Android emulator via **Expo Go** (`npx expo start --android`).

## 2. Problems Encountered & Solutions

1. **Flutter `impellerc` shader compilation failed with exit code `-9` (and missing binary)**
   - **Cause:** macOS Gatekeeper quarantined binaries inside the Homebrew-installed Flutter SDK cache.
   - **Solution:** Re-fetched Android engine artifacts cleanly and removed the quarantine attribute on `bin/cache`:
     ```bash
     flutter precache --android --force
     xattr -dr com.apple.quarantine /opt/homebrew/share/flutter/bin/cache
     ```
2. **Gradle Sync `SocketTimeoutException: Read timed out` & missing system `JAVA_HOME`**
   - **Cause:** Initial download of `gradle-9.6.0-bin.zip` timed out, and running `./gradlew` from terminal failed because no global JDK was installed on macOS.
   - **Solution:** Reused Android Studio's bundled JBR (`JAVA_HOME="/Applications/Android Studio.app/Contents/jbr/Contents/Home" ./gradlew --version`) to pre-fetch Gradle, then re-synced in Android Studio.
3. **Expo Go did not auto-open to the foreground on the first Android launch**
   - **Cause:** After downloading Expo Go and bundling `index.js`, the emulator stayed on the home screen.
   - **Solution:** Pressed `a` again in the Expo CLI terminal to bring Expo Go directly to the foreground.

## 3. Framework Comparison

| Criteria | Android Java (Lab 01) | Jetpack Compose | Flutter | React Native (Expo) |
| :--- | :--- | :--- | :--- | :--- |
| **Language** | Java | Kotlin | Dart | JavaScript / TypeScript |
| **Tools** | Android Studio, Gradle, XML Editor | Android Studio, Gradle, Compose Preview | Flutter CLI, Antigravity / VS Code / Android Studio | Node.js, npm, Expo CLI, Expo Go, Antigravity / VS Code |
| **Installation difficulty** | Moderate (Android Studio + SDK + Emulator) | Moderate (reuses Android Studio + Gradle) | Moderate (Flutter SDK + `ANDROID_HOME` + Android licenses) | Easy (Node.js + `npx create-expo-app`, Expo Go handles runtime) |
| **Project structure** | `MainActivity.java` + `res/layout/*.xml` + Gradle files | `MainActivity.kt` + `ui/theme/*` + Gradle files (no XML layouts) | `lib/main.dart`, `pubspec.yaml`, `android/`, `ios/` folders | `App.js`, `package.json`, `app.json`, `node_modules/` |
| **UI components** | XML Views (`TextView`, `Button`, `LinearLayout`) | Composable functions (`Text`, `Button`, `Column`, `Row`) | Everything is a Widget (`Scaffold`, `Column`, `FilledButton`) | Native-mapped components (`View`, `Text`, `TouchableOpacity`) |
| **Event handling** | `findViewById` + `setOnClickListener` | `onClick = { ... }` lambda directly on buttons | `onPressed: _handler` callback property | `onPress={() => ...}` prop on pressable components |
| **State management** | Imperative (`textView.setText(...)` after updates) | Declarative (`remember { mutableStateOf(0) }`) | Declarative (`StatefulWidget` with `setState()`) | Declarative (`useState(0)` React hook) |
| **Hot Reload / Fast Refresh** | Slow (requires rebuild/apply changes) | Live Edit (limited compared to Flutter/RN) | Very fast **Hot Reload** (`r`) preserving state | Very fast **Fast Refresh** on file save |
| **Supported platforms** | Android only | Android (and Kotlin Multiplatform) | Android, iOS, Web, macOS, Windows, Linux | Android, iOS, Web (via Expo / React Native Web) |
| **Experience** | Verbose boilerplate, separated Java & XML | Clean, modern declarative Kotlin, tightly integrated with Android | Smooth developer experience, consistent Material 3 UI, fast reload | Familiar React mental model, fastest project setup with Expo Go |

## 4. Reflection Questions

- **Which framework was easiest to install and which was easiest to implement?**
  - **React Native (Expo)** was the easiest to install and start because Node.js + `npx create-expo-app` + Expo Go required no native Gradle build on the first run.
  - **Flutter** and **Jetpack Compose** were equally straightforward to implement thanks to concise declarative UI code (`Column`/`Row`/`Button`) without verbose XML boilerplate.
- **What problems did you encounter and how did you solve them?**
  - Hit macOS Gatekeeper blocking Flutter's `impellerc` (`exit code -9`), fixed with `flutter precache --android --force` and `xattr -dr com.apple.quarantine` on `bin/cache`.
  - Hit a Gradle distribution timeout (`SocketTimeoutException`) and missing terminal `JAVA_HOME` in Compose, fixed by pointing `JAVA_HOME` to Android Studio's bundled JBR and re-syncing.
- **Which framework would you choose for your final project? Why?**
  - **Flutter** (or **Jetpack Compose** for Android-only): Flutter delivers near-native performance from a single codebase, reliable Hot Reload, and a rich built-in Material 3 widget library without relying on external UI packages. If the project only targets Android, **Jetpack Compose** is ideal for direct access to native Android APIs with clean Kotlin syntax.

## 5. Bonus Features Implemented

- **Prevent Negative Counter:** The `−` button is disabled when the counter reaches `0` and guarded in state update logic across all three frameworks.
- **Long-Press Fast Increment / Decrement:** Holding `+` or `−` continuously updates the counter every 100 ms:
  - **Jetpack Compose:** `MutableInteractionSource` + `collectIsPressedAsState()` + `LaunchedEffect` coroutine loop.
  - **Flutter:** `GestureDetector` (`onLongPressStart` / `onLongPressEnd`) + `Timer.periodic`.
  - **React Native (Expo):** `TouchableOpacity` (`onLongPress` / `onPressOut`) + `setInterval`.
- **Debug APK Builds:** Verified `assembleDebug` builds for both Jetpack Compose (`app-debug.apk`) and Flutter (`flutter_counter/build/app/outputs/flutter-apk/app-debug.apk`).

## 6. Environment Verification & Screenshots

- **Flutter Doctor (`flutter doctor -v`):**
  ```text
  [✓] Flutter (Channel stable, 3.50.1, on macOS 27.2.1 26B131 darwin-arm64, locale vi-US)
  [✓] Android toolchain - develop for Android devices (Android SDK version 36.0.0)
  [✓] Chrome - develop for the web
  [✓] Connected device (3 available): emulator-5554 (Android 17 API 37), macOS, Chrome
  [✓] Network resources
  ```
- **Expo Doctor (`npx expo-doctor`):** `20/20 checks passed. No issues detected!`
- **Jetpack Compose (`./gradlew installDebug`):** `BUILD SUCCESSFUL`, installed & launched on `Medium_Phone_API_37.0(AVD) - 17`.
- **Screen Recording Demo:** [lab02-demo.mp4](screenshots/lab02-demo.mp4) (2.7 MB — demonstrates all 3 apps, tap, reset, non-negative guard, and long-press repeat).

| Jetpack Compose | Flutter | React Native (Expo) |
| :---: | :---: | :---: |
| ![Jetpack Compose](screenshots/compose-counter.png) | ![Flutter](screenshots/flutter_counter.png) | ![React Native Expo](screenshots/rn-expo-counter.png) |
