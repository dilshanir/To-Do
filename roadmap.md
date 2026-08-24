# Roadmap — 7 Days to an Installable APK

Each milestone builds on the last. Don't start a day's work until the previous day's checkboxes are all ticked and committed. See `concept.md` for scope and `design.md` for what to build.

## Milestone 1 — Day 1: Environment + scaffold
- [x] Install Git, VS Code, Flutter SDK; run `flutter doctor` with no blocking errors
- [x] Create the GitHub repo, clone it locally
- [x] Add `concept.md`, `design.md`, `agents.md`, `roadmap.md` to the repo root, commit
- [x] Run `flutter create .` inside the repo
- [x] Run the default Flutter starter app on an emulator or your phone — confirm it launches
- [x] Commit: "project scaffolded"

**Done when:** a blank/default Flutter app runs on a device.

## Milestone 2 — Day 2: Static task list UI
- [x] Build the Home screen layout from `design.md`: app bar, text field + Add button, empty scrollable list area
- [x] Build the `TaskTile` widget (checkbox, title text, delete icon) using hardcoded sample tasks
- [x] Confirm the UI matches `design.md` visually on-device
- [x] Commit: "static task list UI"

**Done when:** the screen looks right with fake data, nothing is wired up yet.

## Milestone 3 — Day 3: Working state (in-memory)
- [x] Create the `Task` model class
- [x] Wire "Add" to append a new `Task` to a list in `setState`
- [x] Wire the checkbox to toggle `isDone` and update the UI (strikethrough)
- [x] Wire swipe-to-delete to remove a task from the list
- [x] Add the empty-state message when the list is empty
- [x] Commit: "add/complete/delete tasks working in memory"

**Done when:** you can add, check off, and delete tasks — but they vanish on app restart (expected, no persistence yet).

## Milestone 4 — Day 4: Persistence
- [x] Add `shared_preferences` to `pubspec.yaml`, run `flutter pub get`
- [x] Write `storage_service.dart`: save the task list as JSON on every change, load it on app start
- [x] Test: add tasks, force-close the app, reopen — tasks are still there
- [x] Commit: "persist tasks with shared_preferences"

**Done when:** the MVP feature list in `concept.md` is fully satisfied.

## Milestone 5 — Day 5: Polish
- [x] Set the app name and a simple launcher icon
- [x] Apply the visual polish from `design.md` (spacing, accent color, empty-state wording)
- [x] Handle the empty-title edge case (Add does nothing / button disabled on blank input)
- [x] Commit: "polish UI and edge cases"

**Done when:** the app feels finished, not just functional.

## Milestone 6 — Day 6: Test and fix
- [ ] Test on a real Android phone, not just an emulator
- [ ] Try edge cases: very long task titles, 30+ tasks in the list, rapid add/delete, rotating the phone
- [ ] Fix anything that crashes or looks broken
- [ ] Commit: "bug fixes from device testing"

**Done when:** you can't break it with normal use.

## Milestone 7 — Day 7: Ship the APK
- [ ] Run `flutter build apk --release`
- [ ] Copy the APK from `build/app/outputs/flutter-apk/app-release.apk` to your phone and install it
- [ ] Confirm it installs and runs standalone (not from `flutter run`)
- [ ] Write a short `README.md` (what it is, how to build it) and push a final commit
- [ ] Tag the commit `v1.0` on GitHub

**Done when:** you have a working `.apk` file on your phone, installed outside of dev tools — the week-1 goal from `concept.md`.
