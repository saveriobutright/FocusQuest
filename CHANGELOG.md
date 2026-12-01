# Changelog

## [1.0.0] - 2026-12-01

Initial Android-focused release of FocusQuest.

### Features

- Start study sessions near the configured university location.
- Earn XP at regular intervals, with a bonus when the device is face down.
- Store study progress locally in SQLite.

### Verification

- Added automated tests for XP rewards, progress persistence, and session timer cleanup.
- Pinned Flutter 3.47.4 and Java 17 in CI for analysis, tests, and Android debug builds.
- Verified that progress survives an app restart on a Pixel 9 emulator.
