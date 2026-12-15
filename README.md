# My Tasks

A simple to-do list app for Android. It works offline, needs no account, and keeps your tasks on your phone.

## Download

Get the latest APK here: [MyTasks.apk](https://github.com/dilshanir/To-Do/releases/latest/download/MyTasks.apk), or grab it from the [Releases page](https://github.com/dilshanir/To-Do/releases/latest) under Assets.

To install it:

1. Open the link on your phone, or copy the .apk file over from your computer.
2. Tap `MyTasks.apk`.
3. If Android asks, allow "Install unknown apps" for your browser or file manager. You only have to do this once, since the app isn't on the Play Store.
4. Tap Install, then Open.

It's Android only. There's no iPhone version.

If you get an "App not installed" error, there's probably an older copy of the app on the phone that was signed differently. Uninstall it and try again. Uninstalling wipes the tasks stored in that old copy, so write down anything you need first.

## What it does

- Add and edit tasks in a pop-up sheet
- Set a due date; overdue tasks get highlighted
- Put tasks in Personal, Work, Study or Other, each with its own colour
- Filter by category or search by name
- See how many tasks you've finished on the progress bar
- Swipe to delete, with Undo if you change your mind
- Pick a light, dark or system theme

## Using it

Tap **+** to add a task, and tap a task to edit it. Tick the checkbox to mark it done (tap again to undo). Swipe left to delete. Tap a category chip to see just that category, or **All** to see everything. The search box finds tasks by name, and the icon at the top switches between light, dark and auto.

There's no Save button. Changes are saved as you make them.

## Building from source

You'll need [Flutter](https://docs.flutter.dev/get-started/install) (stable channel), Java 17 and the Android SDK, which comes with Android Studio. Run `flutter doctor` first and fix whatever it flags.

```bash
git clone https://github.com/dilshanir/To-Do.git
cd To-Do
flutter pub get
flutter run                    # emulator or USB-connected phone
flutter build apk --release    # installable APK
```

The APK ends up in `build/app/outputs/flutter-apk/app-release.apk`.

## Releasing

GitHub Actions builds the releases (`.github/workflows/release.yml`), so you don't upload APKs by hand.

1. Bump `version:` in `pubspec.yaml` (for example `2.1.0+3`).
2. Commit and push.
3. Tag the commit with a name starting with `v` and push the tag:

   ```bash
   git tag v2.1
   git push origin v2.1
   ```

A few minutes later there's a new release with `MyTasks.apk` attached, and the download link above points to it.

To build a release for a tag that already exists (say `v2.0`), go to **Actions → Build & Release APK → Run workflow**, enter the tag and run it.

## Project layout

```
lib/
├── main.dart                  # entry point, holds the theme mode
├── models/
│   └── task.dart              # task model and categories
├── theme/
│   └── app_theme.dart         # colours, shapes, light and dark themes
├── utils/
│   └── date_format.dart       # date helpers
├── services/
│   └── storage_service.dart   # saves and loads tasks on the phone
├── screens/
│   └── home_screen.dart       # main task list
└── widgets/
    ├── task_tile.dart         # a single task card
    ├── task_sheet.dart        # add/edit sheet
    ├── progress_header.dart   # progress bar at the top
    └── empty_state.dart       # shown when the list is empty
```

Built with Flutter and Dart, Material 3, and `shared_preferences` for local storage. No state-management library.

## Other docs

- [concept.md](concept.md): the idea behind the app
- [design.md](design.md): the original v1 design
- [design-v2.md](design-v2.md): the v2 design system (colours, spacing, components)
- [roadmap.md](roadmap.md): week 1 plan (v1.0)
- [roadmap-week2.md](roadmap-week2.md): week 2 plan (v2.0)
- [AGENTS.md](AGENTS.md): rules for AI coding agents working on this repo
- [INSTALL-V2.md](INSTALL-V2.md): how to apply the v2 upgrade
