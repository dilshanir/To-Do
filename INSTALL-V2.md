# How to install v2 into your Codespace

Follow these in order.

## 1. Open your Codespace

1. Go to `github.com/codespaces`
2. Start "turbo-space-garbanzo" again

## 2. Commit your v1 work first (so you can always go back)

3. Open the Terminal
4. Run:
   ```
   cd /workspaces/To-Do
   git status
   ```
5. If anything is uncommitted, run:
   ```
   git add -A && git commit -m "v1.0 final" && git tag v1.0
   ```

## 3. Drop in the new files

6. Extract `todo-v2.zip` on your computer
7. Drag these onto the Explorer panel, letting them **overwrite** the old ones:
   - `AGENTS.md`
   - `pubspec.yaml`
   - the whole `lib` folder
8. Drag these in as **new** files:
   - `design-v2.md`
   - `roadmap-week2.md`
   - `INSTALL-V2.md`

Keep `concept.md`, `design.md`, and `roadmap.md` — they're your week-1 history.

## 4. Check it compiles

9. Run:
   ```
   export PATH="$PATH:/tmp/flutter/bin"
   ```
10. Run:
    ```
    flutter pub get
    ```
11. Run:
    ```
    flutter analyze
    ```
12. If it says "No issues found", you're good — skip to step 15.

## 5. If `flutter analyze` reports errors

Two errors are possible depending on your exact Flutter version. Both are one-line fixes:

13. **"The argument type 'CardThemeData' can't be assigned to 'CardTheme'"** — your Flutter is slightly older. In `lib/theme/app_theme.dart`, change `CardThemeData(` to `CardTheme(`.

14. **"The method 'withValues' isn't defined for the type 'Color'"** — also an older Flutter. Run this to swap it for the older API:
    ```
    grep -rl "withValues(alpha:" lib/ | xargs sed -i 's/withValues(alpha: \([^)]*\))/withOpacity(\1)/g'
    ```

    Then run `flutter analyze` again.

    Easier alternative: paste the error into Copilot Agent and ask it to fix it.

## 6. Build and install

15. Run:
    ```
    flutter build apk --release
    ```
16. Download `build/app/outputs/flutter-apk/app-release.apk` from the Explorer
17. Install it on your phone over the top of v1 — **your existing tasks will be preserved**, they'll just show up as "Personal" with no due date

## 7. Commit

18. Run:
    ```
    git add -A && git commit -m "v2.0 modern redesign" && git push
    ```

## What changed in v2

- Complete visual redesign — rounded cards, custom animated checkbox, category color stripes, smooth entry animations
- Dark mode with a toggle in the header (light → dark → follow system)
- Edit a task by tapping it
- Due dates, with overdue tasks highlighted in red
- Categories (Personal / Work / Study / Other) with filter chips
- Search
- Smart sorting: unfinished first, then soonest due, then newest
- Progress card showing how many you've finished
- Undo after deleting
- Three different empty states depending on why the list is empty

## Note on the roadmap

`roadmap-week2.md` breaks this into 7 daily milestones. The code in this zip already implements all of them — so you can either:

- **Ship it now:** install, test, tick all the boxes, tag `v2.0`. Fastest.
- **Learn it properly:** keep your v1 `lib/` folder, and work through the milestones one at a time with Copilot Agent (each milestone has a ready-made prompt), using this code only when you get stuck. Slower, but you'll actually understand what you built.

Given that week 1 took you a day, option 2 is probably the better use of week 2.
