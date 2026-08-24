# My Tasks — To-Do List App

A simple, offline Android to-do list app built in Flutter. See `concept.md`, `design.md`, `agents.md`, and `roadmap.md` for the full plan this was built from.

## Get it running on your machine (do this first)

1. Install [Flutter](https://docs.flutter.dev/get-started/install) and run `flutter doctor` — resolve anything it flags before continuing.
2. Create your GitHub repo and put this whole folder in it (all the `.md` files, `pubspec.yaml`, and `lib/`).
3. From inside the repo folder, run:
   ```bash
   flutter create .
   ```
   This generates the `android/`, `ios/`, and other platform folders Flutter needs — it will NOT overwrite the `lib/` and `pubspec.yaml` already in this folder (Flutter only fills in what's missing).
4. Install dependencies:
   ```bash
   flutter pub get
   ```
5. Run it on an emulator or a phone connected via USB:
   ```bash
   flutter run
   ```

## Build the installable APK

```bash
flutter build apk --release
```
The file lands at `build/app/outputs/flutter-apk/app-release.apk`. Copy it to your phone and open it to install (allow "install from unknown sources" the first time).

## What's implemented

- Add a task
- Mark complete / incomplete
- Delete a task (swipe or the trailing icon)
- Tasks persist locally via `shared_preferences`

## Project structure

```
lib/
  main.dart                    # app entry point
  models/task.dart             # Task data model
  services/storage_service.dart # save/load tasks locally
  widgets/task_tile.dart       # one row in the list
  screens/home_screen.dart     # the single Home/Task List screen
```
