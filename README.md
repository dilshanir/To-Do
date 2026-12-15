# 📝 My Tasks

**A clean, simple to-do list app for Android.**
It works completely offline, and your tasks are saved on your phone only.

[![Download APK](https://img.shields.io/badge/Download-APK-6366F1?style=for-the-badge&logo=android&logoColor=white)](https://github.com/dilshanir/To-Do/releases/latest/download/MyTasks.apk)
[![Latest release](https://img.shields.io/badge/Version-2.0-0EA5E9?style=for-the-badge)](https://github.com/dilshanir/To-Do/releases/latest)
![Platform](https://img.shields.io/badge/Platform-Android-10B981?style=for-the-badge&logo=android&logoColor=white)
![Built with Flutter](https://img.shields.io/badge/Built%20with-Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)

---

## 📑 Contents

1. [Download & install](#%EF%B8%8F-download--install)
2. [Features](#-features)
3. [How to use](#-how-to-use)
4. [Build it yourself (developers)](#%EF%B8%8F-build-it-yourself-developers)
5. [Release a new version](#-release-a-new-version)
6. [Project structure](#-project-structure)
7. [Project documents](#-project-documents)

---

## ⬇️ Download & install

> **👉 [Download MyTasks.apk](https://github.com/dilshanir/To-Do/releases/latest/download/MyTasks.apk)**
>
> or open the [Releases page](https://github.com/dilshanir/To-Do/releases/latest) and tap **MyTasks.apk** under **Assets**.

**Install on your Android phone in 4 steps:**

| Step | What to do |
|:---:|---|
| 1 | Open the download link above **on your phone** (or copy the `.apk` file to your phone). |
| 2 | Tap the downloaded **MyTasks.apk** file. |
| 3 | If Android asks, allow **"Install unknown apps"** for your browser or file manager. This is needed once, because the app is not from the Play Store. |
| 4 | Tap **Install**, then **Open**. Done ✅ |

> [!NOTE]
> **Android only.** There is no iPhone version.

> [!WARNING]
> **"App not installed" error?** This happens when an older copy of the app, signed differently, is already on the phone.
> Uninstall the old **My Tasks** app first, then install again.
> Uninstalling **deletes the tasks saved in that old copy**, so note down anything important first.

---

## ✨ Features

| | Feature | What it does |
|:---:|---|---|
| ➕ | **Add & edit tasks** | Add or edit a task in a simple pop-up sheet. |
| 📅 | **Due dates** | Give a task a date. Overdue tasks are highlighted. |
| 🏷️ | **Categories** | Personal, Work, Study or Other, each with its own colour. |
| 🔎 | **Filter & search** | Filter by category with one tap, or search by task name. |
| 📊 | **Progress bar** | See how many of your tasks are done. |
| 🗑️ | **Swipe to delete + Undo** | Deleted something by mistake? Tap **Undo**. |
| 🌗 | **Light, dark or system theme** | Switch the look from the theme button at the top. |
| 📴 | **Works offline** | No internet, no account, no sign-up. Tasks are saved on the phone. |

---

## 📱 How to use

| I want to… | Do this |
|---|---|
| Add a task | Tap the **+** button. |
| Edit a task | Tap the task. |
| Mark a task done | Tap its **checkbox**. Tap again to undo. |
| Delete a task | **Swipe the task to the left.** Tap **Undo** if it was a mistake. |
| See one category only | Tap a category chip (Personal, Work, Study, Other). Tap **All** to see everything. |
| Find a task | Use **Search tasks**. |
| Change light/dark mode | Tap the theme icon at the top (☀️ / 🌙 / auto). |

There is no **Save** button. Every change is saved automatically.

---

## 🛠️ Build it yourself (developers)

**You need:** [Flutter](https://docs.flutter.dev/get-started/install) (stable channel), Java 17, and the Android SDK (comes with Android Studio).
Run `flutter doctor` and fix anything it flags before you continue.

```bash
# 1. Get the code
git clone https://github.com/dilshanir/To-Do.git
cd To-Do

# 2. Install packages
flutter pub get

# 3. Run on an emulator or a phone connected by USB
flutter run

# 4. Build the installable APK
flutter build apk --release
```

The APK is created at:

```
build/app/outputs/flutter-apk/app-release.apk
```

---

## 🚀 Release a new version

Releases are built **automatically** by GitHub Actions (`.github/workflows/release.yml`).
You never need to upload the APK by hand.

**To publish a new version:**

1. Update `version:` in `pubspec.yaml` (for example `2.1.0+3`).
2. Commit and push your changes.
3. Create and push a tag that starts with `v`:

   ```bash
   git tag v2.1
   git push origin v2.1
   ```

4. Wait a few minutes. GitHub builds the app and creates a new release with **MyTasks.apk** attached.
   The download link at the top of this page always points to the newest release.

**To build a release for a tag that already exists** (for example `v2.0`):
go to **Actions → Build & Release APK → Run workflow**, type the tag, and click **Run workflow**.

---

## 📂 Project structure

```
lib/
├── main.dart                     # App entry point, holds the theme mode
├── models/
│   └── task.dart                 # Task data model + categories
├── theme/
│   └── app_theme.dart            # Colours, shapes, light & dark themes
├── utils/
│   └── date_format.dart          # Date helpers
├── services/
│   └── storage_service.dart      # Saves and loads tasks on the phone
├── screens/
│   └── home_screen.dart          # The main task list screen
└── widgets/
    ├── task_tile.dart            # One task card in the list
    ├── task_sheet.dart           # Add / edit pop-up sheet
    ├── progress_header.dart      # Progress bar at the top
    └── empty_state.dart          # Messages shown when the list is empty
```

**Tech:** Flutter & Dart · Material 3 · `shared_preferences` for local storage · no extra state-management library.

---

## 📚 Project documents

| File | What's inside |
|---|---|
| [`concept.md`](concept.md) | The idea behind the app |
| [`design.md`](design.md) | Original v1 design |
| [`design-v2.md`](design-v2.md) | v2 design system (colours, spacing, components) |
| [`roadmap.md`](roadmap.md) | Week 1 plan (v1.0) |
| [`roadmap-week2.md`](roadmap-week2.md) | Week 2 plan (v2.0) |
| [`AGENTS.md`](AGENTS.md) | Rules for AI coding agents working on this repo |
| [`INSTALL-V2.md`](INSTALL-V2.md) | How to apply the v2 upgrade |

---

<p align="center">Made with Flutter 💙 by <a href="https://github.com/dilshanir">dilshanir</a></p>
