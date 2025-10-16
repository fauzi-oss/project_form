# Copilot Instructions for AI Agents

## Project Overview
This is a Flutter application located in the `project_form` directory. The project follows standard Flutter conventions, with platform-specific code in `android/`, `ios/`, `linux/`, `macos/`, `web/`, and `windows/` directories, and Dart source code in `lib/`.

## Key Directories and Files
- `lib/`: Main Dart source code. Entry point is `lib/main.dart`. UI screens are organized under `lib/ui/` (e.g., `produk_detail.dart`).
- `test/`: Contains widget and unit tests (e.g., `widget_test.dart`).
- `pubspec.yaml`: Declares dependencies and assets.
- `README.md`: Basic project info (minimal, see below for workflow details).

## Build & Run Workflows
- **Build/Run App:** Use standard Flutter commands:
  - `flutter run` to launch the app on a connected device/emulator.
  - `flutter build <platform>` to build for a specific platform (e.g., `apk`, `ios`, `web`).
- **Testing:**
  - Run all tests: `flutter test`
  - Widget tests are in `test/widget_test.dart`.
- **Dependencies:**
  - Add or update: `flutter pub get` (after editing `pubspec.yaml`).

## Project-Specific Patterns
- **UI Structure:**
  - UI screens/components are placed in `lib/ui/`.
  - Each screen (e.g., `produk_detail.dart`) typically defines a `StatelessWidget` or `StatefulWidget` as the main entry for that screen.
- **No custom architectural patterns** (e.g., BLoC, Provider) are enforced by default. Follow idiomatic Flutter unless otherwise specified in future updates.

## Integration Points
- **Platform Integration:**
  - Native code for Android/iOS is in respective folders. No custom platform channels detected by default.
- **Assets:**
  - Managed via `pubspec.yaml` and placed under `assets/` or `lib/` as needed.

## Conventions
- **Naming:**
  - Dart files use `snake_case`. Classes use `UpperCamelCase`.
- **Organization:**
  - Group related UI code in `lib/ui/`.
  - Keep business logic in the same file as the widget unless complexity requires splitting.

## Examples
- To add a new screen, create a Dart file in `lib/ui/`, define a widget, and register it in your navigation logic (typically in `main.dart`).
- To add a dependency, update `pubspec.yaml` and run `flutter pub get`.

---

If you add new architectural patterns, custom build steps, or non-standard workflows, update this file to keep AI agents productive.
