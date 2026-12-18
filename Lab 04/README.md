# Lab 4.1 – Flutter: Smart Calculator

- **Student:** Đàm Huỳnh Hoài Nam
- **Student ID:** 24090022
- **Course:** Mobile Programming
- **Language / Stack:** Dart, Flutter (`material_ui`), `ChangeNotifier`, `share_plus`, `url_launcher`

## 1. Project Structure

```text
Lab 04/
├── smart_calculator/
│   ├── lib/
│   │   ├── main.dart                       # MaterialApp, Light/Dark theme & shared CalculatorState
│   │   ├── models/calculation.dart         # Operation enum (+, −, ×, ÷, %, ^) & Calculation model
│   │   ├── state/calculator_state.dart     # ChangeNotifier (single source of truth for history & theme)
│   │   ├── screens/
│   │   │   ├── calculator_screen.dart      # Screen 1: TextFields, static ListView & dynamic ListView.builder
│   │   │   ├── history_screen.dart         # Screen 2: Search, FilterChips, Sort, ListView.builder & Clear All
│   │   │   └── detail_screen.dart          # Screen 3: Details, Reuse (Navigator.pop), Share, Browser & Delete
│   │   └── widgets/
│   │       ├── big_sur_style.dart          # Big Sur gradient background & GlassCard components
│   │       └── calculation_tile.dart       # Custom reusable row (onTap & onLongPress)
│   └── test/
│       └── widget_test.dart                # Unit & widget tests (arithmetic, validation, navigation, reuse)
├── screenshots/
│   ├── android-studio.png
│   ├── calculator-light.png
│   ├── calculator-dark.png
│   ├── history-dark.png
│   ├── detail-dark.png
│   └── lab4-demo.mp4
└── README.md
```

## 2. Setup & Run Instructions

1. Install dependencies:
   ```bash
   cd "Lab 04/smart_calculator"
   flutter pub get
   ```
2. Run static analysis & automated tests:
   ```bash
   flutter analyze
   flutter test
   ```
3. Run on an Android emulator or physical device:
   ```bash
   flutter run
   ```
*(Android `<queries>` for `https` is configured in `android/app/src/main/AndroidManifest.xml` so `url_launcher` opens documentation links on Android 11+.)*

## 3. Implemented Tasks & Features

- **UI Design (Task 1) + Big Sur Glass Styling:** Built all three screens (`CalculatorScreen`, `HistoryScreen`, `DetailScreen`) with `Scaffold`, `Column`, `Row`, `Expanded`, `TextField`, `ElevatedButton`, and frosted `GlassCard` surfaces supporting Light and Dark modes.
- **Calculation & Validation (Task 2):** Supports `+`, `−`, `×`, `÷`, decimals, and negative numbers (`-3 + 1.5 = -1.5`, `10 ÷ 4 = 2.5`) using `StatefulWidget`, `TextEditingController`, `setState`, and `double.tryParse`. Rejects empty input, non-numeric strings (`abc`), non-finite results, and division/modulo by zero without adding history.
- **Static & Dynamic Lists (Task 3):**
  - Static `ListView(children: ...)` displaying supported operations on `CalculatorScreen`.
  - Dynamic `ListView.separated` (`ListView.builder` equivalent) displaying recent calculations from shared `CalculatorState`.
- **Custom List & Events (Task 4):** Reusable `CalculationTile` with `InkWell(onTap: ..., onLongPress: ...)`: tap opens `DetailScreen`, long-press opens a delete confirmation `AlertDialog`; `Clear History` confirms deleting all records; `AC Reset` clears inputs while preserving history.
- **Navigation & Shared State (Tasks 5 & 6):** Supports both `Calculator → History → Detail` and `Calculator → Detail` via `await Navigator.push<Calculation>` and `Navigator.pop(context, calculation)`. `CalculatorState` (`ChangeNotifier`) acts as the single source of truth so deletions synchronize across screens, and `Reuse Calculation` restores inputs/operator without creating a duplicate record until `Calculate` is pressed.
- **External Apps (Task 6):** `Share Result` uses `share_plus` (`SharePlus.instance.share`) and `Open Flutter Reference` uses `url_launcher` (`launchUrl`), both wrapped in `try/catch` with `SnackBar` fallback handling.
- **Individual Extensions (Task 7):**
  1. **Extra Operations:** Modulo (`%`) and Power (`^`).
  2. **Search, Filter & Sort:** Real-time search, operation `FilterChip` filtering, and `Newest` / `Largest` sorting in `HistoryScreen`.
  3. **Dark / Light Mode Toggle:** Synchronized across all three screens.

## 4. Comparison: Flutter (Lab 4.1) vs. Jetpack Compose (Lab 3.2)

| Aspect | Lab 3.2 – Jetpack Compose (Kotlin) | Lab 4.1 – Flutter (Dart) |
| :--- | :--- | :--- |
| **UI Paradigm** | Composable functions (`@Composable`), `Column`, `Row`, `Scaffold` | Widget tree (`StatelessWidget` / `StatefulWidget`), `Column`, `Row`, `Scaffold` |
| **State Management** | `ViewModel` + `mutableStateOf` / `mutableStateListOf` | `ChangeNotifier` + `ListenableBuilder` / `StatefulWidget` (`setState`) |
| **Lists** | `LazyColumn` with `items(..., key = { it.id })` | `ListView(children: ...)` (static) & `ListView.builder` / `ListView.separated` (dynamic) |
| **Navigation & Data** | `NavHost` + route `"detail/{id}"` + `popBackStack` | `Navigator.push` (`MaterialPageRoute`) + `await` + `Navigator.pop(context, result)` |
| **External Sharing / URL** | Native `Intent.ACTION_SEND` & `Intent.ACTION_VIEW` | Cross-platform plugins (`share_plus` & `url_launcher`) |
| **Platform Scope** | Android native (Kotlin) | Single codebase targeting Android, iOS, Web, and Desktop |

## 5. Verification, Screenshots & Demo Video

- **Static Analysis & Tests:** `flutter analyze` (`No issues found!`) and `flutter test` (4/4 unit & widget tests passed).
- **Demo Video:** [lab4-demo.mp4](screenshots/lab4-demo.mp4) (5.3 MB — recorded on `Medium_Phone_API_37.0`, demonstrating arithmetic, validation, Light/Dark mode, History long-press, Detail, and Reuse).

| Android Studio Workspace | Calculator (Light) | Calculator (Dark) |
| :---: | :---: | :---: |
| ![Android Studio](screenshots/android-studio.png) | ![Calculator Light](screenshots/calculator-light.png) | ![Calculator Dark](screenshots/calculator-dark.png) |

| Calculation History | Calculation Details |
| :---: | :---: |
| ![Calculation History](screenshots/history-dark.png) | ![Calculation Details](screenshots/detail-dark.png) |
