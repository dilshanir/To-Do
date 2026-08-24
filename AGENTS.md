# Agent Instructions

This file is for the AI coding agent (Claude Code or similar) working in this repo. Read this, `concept.md`, `design.md`, and `roadmap.md` before writing any code, every session.

## Role of the other files
- `concept.md` — what the app is and its feature scope. Don't add features not listed there without asking the human first.
- `design.md` — the screens, data model, and storage approach to build against.
- `roadmap.md` — the day-by-day plan. Work on the current unchecked milestone only; don't jump ahead.

## Tech stack
- Flutter (Dart), stable channel
- State management: plain `StatefulWidget` + `setState` — this app is small enough that Provider/Riverpod/Bloc would be overkill for v1
- Storage: `shared_preferences` package
- Target: Android only for v1 (`flutter build apk`)

## Project structure
```
lib/
  main.dart          # app entry point, MaterialApp setup
  models/task.dart   # Task class (+ toJson/fromJson)
  screens/home_screen.dart   # the single Home/Task List screen
  widgets/task_tile.dart     # one row in the list
  services/storage_service.dart  # load/save tasks via shared_preferences
pubspec.yaml
```
Keep files small and single-purpose rather than putting everything in `main.dart`.

## Workflow rules
1. Work one roadmap milestone at a time. When a milestone is done and tested, check it off in `roadmap.md` and commit.
2. Commit after every working change, with a short message describing what changed (e.g. `git commit -m "add task persistence via shared_preferences"`).
3. Don't add a new dependency that isn't already implied by `design.md` without flagging it first.
4. If a build or run command fails, paste the full error output back rather than guessing at a fix blind.
5. Prefer the simplest implementation that satisfies `design.md` — no premature abstraction, no extra screens, no auth.

## Common commands
```bash
flutter create .          # scaffold, run once at the start
flutter pub get           # install dependencies after editing pubspec.yaml
flutter run                # run on a connected device/emulator, hot reload with 'r'
flutter build apk --debug     # fast build, installable APK, not optimized/signed for release
flutter build apk --release   # smaller, optimized APK — use this for the final week-1 deliverable
```

## Definition of done for each milestone
- The feature works when manually tested on an emulator or real device.
- No console errors/warnings introduced.
- Code is committed and pushed to GitHub.
- The matching checkbox in `roadmap.md` is ticked.
