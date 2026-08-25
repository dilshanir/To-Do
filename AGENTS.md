# Agent Instructions

This file is for the AI coding agent (GitHub Copilot Agent, Claude Code, or similar) working in this repo. Read this, `concept.md`, `design-v2.md`, and `roadmap-week2.md` before writing any code, every session.

## Role of the other files
- `concept.md` — what the app is and its feature scope.
- `design.md` — the original v1 design. **Superseded visually by `design-v2.md`** — read v2 for anything about appearance or the data model.
- `design-v2.md` — the current design system: colors, spacing, type, motion, screen layout, data model.
- `roadmap.md` — week 1, complete. All milestones ticked, shipped as v1.0.
- `roadmap-week2.md` — the current plan. Work on the lowest unchecked milestone only; don't jump ahead.

## Tech stack
- Flutter (Dart), stable channel, Material 3
- State management: plain `StatefulWidget` + `setState` — this app is still small enough that Provider/Riverpod/Bloc would be overkill
- Storage: `shared_preferences`
- Target: Android (`flutter build apk --release`)

## Dependency rule
Only `shared_preferences` and `cupertino_icons`. Do not add packages without asking, and specifically:

- **No `google_fonts`** — it downloads font files over the network at runtime. This app must work fully offline.
- **No `intl`** — its version is pinned by `flutter_localizations` and routinely causes "version solving failed". Date formatting lives in `lib/utils/date_format.dart` instead; extend that file rather than adding the package.

## Project structure
```
lib/
  main.dart                      # app entry, MaterialApp, theme mode state
  models/task.dart               # Task + TaskCategory
  theme/app_theme.dart           # light/dark themes and design tokens
  utils/date_format.dart         # relative date strings, greeting
  services/storage_service.dart  # tasks + theme persistence
  screens/home_screen.dart       # the single screen: header, search, filters, list
  widgets/
    task_tile.dart               # one task card
    task_sheet.dart              # add/edit modal bottom sheet
    progress_header.dart         # "3 of 7 done" card
    empty_state.dart             # the three empty states
```
Keep files small and single-purpose.

## Things not to break
1. **`Task.fromJson` must stay defensive.** Tasks saved by v1 have no `dueDate` or `category` keys. If that method starts assuming those exist, every user upgrading from v1 loses their whole list on first launch. Don't "clean it up".
2. **`StorageService.loadTasks` must keep its try/catch.** Corrupted stored data should yield an empty list, not a crash loop on every launch.
3. **Colors come from `Theme.of(context).colorScheme`**, not hardcoded values — otherwise dark mode breaks. The only exceptions are the fixed category colors in `TaskCategory`.
4. Every mutation of the task list must be followed by a save. There is no explicit "save" anywhere in the UI.

## Workflow rules
1. Work one roadmap milestone at a time. When it's done and tested, tick it in `roadmap-week2.md` and commit.
2. Commit after every working change with a short descriptive message.
3. If a build or run command fails, read and report the full error output rather than guessing at a fix.
4. Prefer the simplest implementation that satisfies `design-v2.md` — no premature abstraction, no extra screens.

## Common commands
```bash
export PATH="$PATH:/tmp/flutter/bin"   # needed in each new terminal unless it's in ~/.bashrc
flutter pub get
flutter analyze                 # check for errors without building — much faster than a build
flutter build apk --release     # output: build/app/outputs/flutter-apk/app-release.apk
```

## Definition of done for each milestone
- The feature works when tested on a real device.
- `flutter analyze` reports no errors.
- Code is committed and pushed.
- The matching checkbox in `roadmap-week2.md` is ticked.
