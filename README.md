# Expense Tracker

[![Flutter](https://img.shields.io/badge/Flutter-3.x-02569B?logo=flutter&logoColor=white)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-3.9+-0175C2?logo=dart&logoColor=white)](https://dart.dev)
[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)
[![State Management](https://img.shields.io/badge/State%20Management-setState-blue)](https://docs.flutter.dev/data-and-backend/state-mgmt/options)
[![Platforms](https://img.shields.io/badge/Platforms-Android%20%7C%20iOS%20%7C%20Web%20%7C%20Desktop-orange)](https://docs.flutter.dev/platform-integration)

A clean, responsive Flutter app for tracking personal expenses, visualizing category spending, and managing entries with smooth UX patterns such as swipe actions, undo delete, adaptive dialogs, and system theme support.

## Table of Contents

- [Features](#features)
- [Tech Stack](#tech-stack)
- [Project Structure](#project-structure)
- [Getting Started](#getting-started)
- [How to Use](#how-to-use)
- [Roadmap](#roadmap)
- [Contributing](#contributing)
- [License](#license)

## Features

- Add expenses with title, amount, date, and category.
- Input validation with platform-adaptive error dialogs.
- Category-based spending chart with proportional bars.
- Responsive layout for phone and tablet/desktop widths.
- Swipe actions in expense list:
	- Swipe right for edit flow hook.
	- Swipe left for confirmed delete.
- Undo delete via SnackBar action.
- Light and dark themes with system theme mode.

## Tech Stack

- Flutter SDK
- Dart SDK (`^3.9.2`)
- Material 3 UI
- `intl` for date formatting
- `uuid` for expense identifiers
- `google_fonts` for typography

## Project Structure

```text
lib/
	main.dart
	models/
		expense_model.dart
	themes/
		dark_theme.dart
		light_theme.dart
	widgets/
		expense.dart
		message_text.dart
		new_expense.dart
		chart/
			chart.dart
			chart_bar.dart
		expenses_list/
			expense_item.dart
			expenses_list.dart
```

## Getting Started

### Prerequisites

- Flutter 3.x installed
- Dart 3.9+ (bundled with recent Flutter versions)
- Android Studio, Xcode, or another target platform toolchain

Verify setup:

```bash
flutter doctor
```

### Installation

```bash
git clone <your-repository-url>
cd expense_tracker
flutter pub get
```

### Run the App

```bash
flutter run
```

To list available devices:

```bash
flutter devices
```

### Build for Release

```bash
# Android
flutter build apk

# iOS (macOS only)
flutter build ios

# Web
flutter build web

# Windows
flutter build windows
```

## How to Use

1. Tap the floating action button (`+`) to add a new expense.
2. Enter title, amount, date, and category.
3. Save to add the entry to the list and chart.
4. Swipe a list item:
	 - Left to delete (with confirmation).
	 - Right to trigger edit behavior (extension point already wired).
5. Use the SnackBar **Undo** action to restore deleted entries.

## Roadmap

- Complete the edit expense flow in the swipe-right action.
- Persist data locally (Hive / SQLite / SharedPreferences).
- Add recurring expenses and budget limits.
- Add tests for widget behavior and model logic.
- Export reports (CSV/PDF).

## Contributing

Contributions are welcome.

1. Fork the repository.
2. Create a feature branch.
3. Commit your changes.
4. Open a pull request with a clear summary.

## License

This project is licensed under the MIT License. See [LICENSE](LICENSE).
