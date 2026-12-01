# FocusQuest

[![Flutter CI](https://github.com/saveriobutright/FocusQuest/actions/workflows/flutter-ci.yml/badge.svg)](https://github.com/saveriobutright/FocusQuest/actions/workflows/flutter-ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

FocusQuest is an Android-first study app built with Flutter. Start a session at the configured study location, then place your phone face down to earn extra XP while you study.

> The current user interface is in Italian. English localization is planned.

[Try the Android build](#try-the-android-build) · [Emulator walkthrough](#try-the-bonus-on-an-emulator) · [Run from source](#getting-started)

## From study session to XP

| Ready to study | Session running | Face-down bonus |
| :---: | :---: | :---: |
| <img src="docs/images/dashboard.png" width="220" alt="FocusQuest dashboard with the start mission button"> | <img src="docs/images/session.png" width="220" alt="Study session active with the end mission button"> | <img src="docs/images/face-down.png" width="220" alt="Focus bonus active during the session"> |

Captured in the Android app using an emulator with simulated GPS and accelerometer inputs.

## Try the Android build

[Download the Android debug APK](https://github.com/saveriobutright/FocusQuest/releases/download/v1.0.0/app-debug.apk) from the public [v1.0.0 release](https://github.com/saveriobutright/FocusQuest/releases/tag/v1.0.0). Install `app-debug.apk` on an Android device or emulator.

For builds from newer commits, see the `focusquest-android-apk` artifact in recent successful [Flutter CI runs](https://github.com/saveriobutright/FocusQuest/actions/workflows/flutter-ci.yml).

## Try the bonus on an emulator

With FocusQuest open on a running Android emulator, set the emulator location to the University of Calabria. Allow precise location access when the app prompts you.

```bash
adb emu geo fix 16.2251 39.3660
# Tap INIZIA MISSIONE in FocusQuest, then simulate placing the phone face down.
adb emu sensor set acceleration 0:0:-9.81
# After observing the bonus, return the phone to its face-up position.
adb emu sensor set acceleration 0:0:9.81
```

With a session active, the bonus card lights up and each 10-second tick awards **25 XP** instead of **10 XP**. Tap **TERMINA MISSIONE** to stop the session.

## Features

- Location-based validation before starting a study session
- Face-down device detection using the accelerometer
- Automatic XP rewards during active sessions
- Bonus XP for distraction-free study
- Levels, achievements and customizable avatars
- Persistent local data storage with SQLite
- Light and dark themes
- Automated analysis, testing and Android builds with GitHub Actions

## How it works

1. The user attempts to start a study quest.
2. FocusQuest checks whether the device is near the configured study location.
3. During the session, the device orientation is monitored.
4. After the location check passes, XP is awarded every 10 seconds during the session.
5. Placing the phone face down activates an XP bonus.
6. Progress is stored locally and used to update levels and achievements.

## Technology stack

- Flutter
- Dart
- Riverpod
- SQLite
- Geolocator
- Sensors Plus
- Material Design

## Project structure

```text
lib/
├── models/       Data models
├── providers/    Application state and business logic
├── screens/      Main application screens
├── services/     Database, location and sensor services
└── views/        Reusable interface views
```

## Getting started

### Requirements

- Flutter SDK with Dart 3.10.4 or later
- Android Studio or another compatible Android development environment
- An Android emulator or physical device

### Installation

```bash
git clone https://github.com/saveriobutright/FocusQuest.git
cd FocusQuest
flutter pub get
flutter run
```

## Location configuration

The current study location is configured for the University of Calabria.

To use a different location, update the coordinates and permitted radius in:

```text
lib/services/location_service.dart
```

Location is checked only when the user requests it. FocusQuest does not require background location access.

## Testing

Run static analysis and automated tests with:

```bash
flutter analyze
flutter test
```

Create a debug Android build with:

```bash
flutter build apk --debug
```

These checks are also executed automatically by the Flutter CI workflow on GitHub Actions.

## Roadmap

- English and Italian localization
- User-configurable study locations
- Additional achievements and progression mechanics
- Improved test coverage
- Production-ready Android release configuration

## License

This project is distributed under the [MIT License](LICENSE).

## Author

**Saverio Polito**

- [GitHub](https://github.com/saveriobutright)
- [LinkedIn](https://www.linkedin.com/in/saverio-polito)
