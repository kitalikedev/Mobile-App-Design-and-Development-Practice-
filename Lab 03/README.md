# Lab 3.2 – Jetpack Compose: Smart Calculator

- **Student:** Đàm Huỳnh Hoài Nam
- **Student ID:** 24090022
- **Course:** Mobile Programming
- **Language / Stack:** Kotlin, Jetpack Compose, Material 3, Navigation Compose, ViewModel

## 1. Project Structure

```text
Lab 03/
├── SmartCalculator/
│   └── app/src/
│       ├── main/java/com/example/smartcalculator/
│       │   ├── MainActivity.kt
│       │   ├── model/Calculation.kt          # Operation enum & Calculation data model
│       │   └── ui/
│       │       ├── AppNavigation.kt          # 3-screen NavHost (calculator, history, detail/{id})
│       │       ├── BigSurStyle.kt            # Big Sur gradient background & GlassCard components
│       │       ├── CalculationRow.kt         # Custom LazyColumn row (tap & long-press)
│       │       ├── CalculatorScreen.kt       # Screen 1: Inputs, static & dynamic LazyColumns
│       │       ├── CalculatorViewModel.kt    # Shared ViewModel (single source of truth)
│       │       ├── DetailScreen.kt           # Screen 3: Details, Reuse, Share, Browser, Delete
│       │       ├── HistoryScreen.kt          # Screen 2: Full history, search, filter, sort, clear
│       │       └── theme/Theme.kt            # Light & Dark color schemes
│       └── test/java/com/example/smartcalculator/
│           └── CalculatorViewModelTest.kt    # Unit tests covering arithmetic, validation & state
├── screenshots/
│   ├── calculator-light.png
│   ├── calculator-dark.png
│   ├── history-dark.png
│   ├── detail-dark.png
│   └── lab3-demo.mp4
└── README.md
```

## 2. Setup & Run Instructions

1. Open `Lab 03/SmartCalculator` in **Android Studio**.
2. Wait for **Gradle Sync** to finish (`compileSdk = 37`, `minSdk = 24`, Java 11).
3. Select an Android emulator (e.g., `Medium_Phone_API_37.0`) or physical Android device and click **Run**.
4. Run unit tests via terminal:
   ```bash
   cd "Lab 03/SmartCalculator"
   ./gradlew testDebugUnitTest
   ```

## 3. Implemented Tasks & Features

- **UI Design (Task 1) + Big Sur Glass Styling:** Built all three screens (`CalculatorScreen`, `HistoryScreen`, `DetailScreen`) purely in Jetpack Compose with `Scaffold`, `Column`, `Row`, `Box`, `OutlinedTextField`, `Button`, and frosted `GlassCard` surfaces supporting both Light and Dark modes.
- **Calculation & Validation (Task 2):** Supports `+`, `−`, `×`, `÷`, decimals, and negative numbers (`-3 + 1.5 = -1.5`, `10 ÷ 4 = 2.5`) using `toDoubleOrNull()`. Rejects empty inputs, non-numeric input (`abc`), non-finite results, and division/modulo by zero without polluting history.
- **Static & Dynamic Lists (Task 3):**
  - Static `LazyColumn` displaying supported operations.
  - Dynamic `LazyColumn` displaying recent calculations directly on `CalculatorScreen`.
- **Custom List & Events (Task 4):** Reusable `CalculationRow` inside `LazyColumn` with stable `key = { it.id }` and `combinedClickable`: tap opens `DetailScreen`, long-press opens a delete confirmation `AlertDialog`; `Clear History` confirms deleting all records; `AC Reset` clears inputs while preserving history.
- **Navigation & Shared State (Tasks 5 & 6):** `NavHost` supports `Calculator -> History -> Detail` and direct `Calculator -> Detail` with real `calculationId` arguments backed by a shared `CalculatorViewModel`. `Reuse Calculation` restores inputs and operator without adding a duplicate record until `Calculate` is pressed.
- **External Intents (Task 6):** `Share Result` (`Intent.ACTION_SEND` + chooser) and `Open Compose Reference` (`Intent.ACTION_VIEW`) wrapped in `try/catch` to handle missing apps safely.
- **Individual Extensions (Task 7):**
  1. **Extra Operations:** Modulo (`%`) and Power (`^`).
  2. **Search, Filter & Sort:** Real-time keyword search, operation `FilterChip` filtering, and `Newest` / `Largest` sorting in `HistoryScreen`.
  3. **Dark / Light Mode Toggle:** Persistent session theme switch across all three screens.

## 4. Verification & Demo

- **Unit Tests (`./gradlew testDebugUnitTest`):** All tests in `CalculatorViewModelTest` passed (arithmetic operations, locale-independent decimal formatting, error validation, reuse/reset, delete/clear, and dark mode).
- **Demo Video (Android Studio + Emulator):** [lab3-demo.mp4](screenshots/lab3-demo.mp4) (10 MB — demonstrates calculations, validation, Light/Dark mode toggle, History long-press, Detail, and Reuse).

| Calculator (Light) | Calculator (Dark) | Calculation History | Calculation Details |
| :---: | :---: | :---: | :---: |
| ![Calculator Light](screenshots/calculator-light.png) | ![Calculator Dark](screenshots/calculator-dark.png) | ![Calculation History](screenshots/history-dark.png) | ![Calculation Details](screenshots/detail-dark.png) |
