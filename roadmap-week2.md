# Roadmap — Week 2: Modern Redesign + Power Features

Week 1 shipped a working APK (v1.0). Week 2 turns it into something that looks and feels like a real, modern app.

Milestones continue the numbering from `roadmap.md`. Work one at a time. Tick the boxes, commit after each.

**How to use this with Copilot Agent:** each milestone has a "Prompt" line — paste that into the Agent chat box to do that milestone.

---

## Milestone 8 — Day 8: Design system foundation
Build the visual foundation everything else sits on. Nothing looks different yet except colors.

- [ ] Add `lib/theme/app_theme.dart` with the light and dark themes from `design-v2.md`
- [ ] Wire `main.dart` to hold a `ThemeMode` in state and pass both themes to `MaterialApp`
- [ ] Add theme-mode persistence to `StorageService` (save/load light vs dark)
- [ ] Test: app still runs, colors changed, no crashes
- [ ] Commit: "add design system and dark mode support"

**Prompt:** `Implement Milestone 8 from roadmap-week2.md using the design tokens in design-v2.md.`

**Done when:** the app runs with the new color scheme and can be switched between light and dark.

---

## Milestone 9 — Day 9: Redesigned task card
The single biggest visual upgrade. This is where it stops looking like a tutorial app.

- [ ] Replace `ListTile` with a custom rounded card (`widgets/task_tile.dart`)
- [ ] Add the custom animated circular checkbox (not Flutter's default square one)
- [ ] Add the category color stripe down the left edge
- [ ] Add press feedback and a smooth fade/slide-in animation per card
- [ ] Commit: "redesign task card"

**Prompt:** `Implement Milestone 9 from roadmap-week2.md.`

**Done when:** the list looks like the card spec in `design-v2.md`.

---

## Milestone 10 — Day 10: Add/Edit bottom sheet
Replaces the cramped inline text field with a proper modal sheet — and finally lets you edit a task.

- [ ] Build `widgets/task_sheet.dart` as a modal bottom sheet
- [ ] Wire the FAB to open it in "add" mode
- [ ] Wire tapping a task's title to open it in "edit" mode, pre-filled
- [ ] Remove the old inline add row from the home screen
- [ ] Commit: "add task creation and editing bottom sheet"

**Prompt:** `Implement Milestone 10 from roadmap-week2.md.`

**Done when:** you can create a task and edit an existing one's title from the sheet.

---

## Milestone 11 — Day 11: Due dates
- [ ] Add `dueDate` (nullable) to the `Task` model — make sure `fromJson` still reads week-1 saved data without crashing
- [ ] Add a date picker button inside the task sheet
- [ ] Show a due-date chip on the card, styled red when overdue
- [ ] Add the relative date formatter ("Today", "Tomorrow", "Fri")
- [ ] Commit: "add due dates"

**Prompt:** `Implement Milestone 11 from roadmap-week2.md.`

**Done when:** you can set a due date, see it on the card, and overdue tasks look visibly urgent.

---

## Milestone 12 — Day 12: Categories + filtering
- [ ] Add `category` to the `Task` model (default "Personal")
- [ ] Add category picker chips inside the task sheet
- [ ] Add the horizontal filter chip row to the home screen (All / Personal / Work / Study / Other)
- [ ] Filter the visible list by the selected chip
- [ ] Commit: "add categories and filtering"

**Prompt:** `Implement Milestone 12 from roadmap-week2.md.`

**Done when:** tapping "Work" shows only work tasks.

---

## Milestone 13 — Day 13: Search, sort, and undo
The small things that make it feel finished.

- [ ] Add a search field that filters tasks by title as you type
- [ ] Sort: incomplete first, then by due date (soonest first), then newest
- [ ] Add undo-delete via a SnackBar action
- [ ] Add the progress header ("3 of 7 done" + progress bar)
- [ ] Polish empty states — different message when the list is empty vs. when a filter/search matches nothing
- [ ] Commit: "add search, sort, undo, and progress header"

**Prompt:** `Implement Milestone 13 from roadmap-week2.md.`

**Done when:** you can find a task by typing part of its name, and an accidental delete is recoverable.

---

## Milestone 14 — Day 14: Ship v2.0
- [ ] Test on your phone: create/edit/complete/delete, set due dates, switch categories, search, toggle dark mode
- [ ] Confirm week-1 tasks saved on your phone still load after upgrading (no data loss)
- [ ] Try edge cases: 50+ tasks, very long titles, a task due last month, screen rotation
- [ ] Fix anything broken
- [ ] Run `flutter build apk --release`
- [ ] Install on your phone and confirm
- [ ] Update `README.md` with the v2 feature list
- [ ] Tag the commit `v2.0`

**Prompt:** `Implement Milestone 14 from roadmap-week2.md — run the build and fix anything that fails.`

**Done when:** v2.0 is installed on your phone and you'd be happy showing it to someone.

---

## If you finish early

Ideas parked for a possible v3, roughly easiest first:

- Reorder tasks by dragging (`ReorderableListView`)
- A "Completed" section that collapses at the bottom of the list
- Local notifications for due dates (`flutter_local_notifications` — this one is a real step up in difficulty)
- Subtasks / checklists inside a task
- Recurring tasks ("every Monday")
- Home screen widget

Don't start any of these until Milestone 14 is ticked. Shipping beats adding.
