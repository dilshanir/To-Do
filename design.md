# Design

## Screens (v1 — just one)
**Home / Task List screen**
- App bar: title "My Tasks"
- A text field + "Add" button pinned near the top (or a floating "+" button that opens a small inline input)
- Below it: a scrollable list of tasks
- Each row (`TaskTile`): checkbox — task title (strikethrough + greyed out when done) — delete icon on the right, and swipe-to-delete on the row itself
- Empty state: when there are zero tasks, show centered text like "No tasks yet — add your first one above" instead of a blank screen

That's the whole app for v1. No second screen, no settings, no login — this keeps the whole build achievable in a week.

## Navigation flow
```
[App launch] → Home/Task List screen (only screen)
  ├─ type + tap "Add"      → new TaskTile appears at top of list
  ├─ tap checkbox on a row → row toggles done/not-done, text strikes through
  └─ swipe a row left      → row is removed from the list and storage
```

## Visual style
- Keep it plain Material Design (Flutter's default `MaterialApp` theme) — don't spend week-1 time on a custom design system.
- One accent color for the checkbox/button (e.g. a single `ColorScheme.seed`).
- System default font, standard spacing (8/16dp paddings).
- Optional polish pass on Day 5 (see roadmap.md): rounded task cards, subtle divider lines, empty-state illustration/text.

## Data model
```dart
class Task {
  String id;        // generated, e.g. timestamp-based
  String title;
  bool isDone;
  DateTime createdAt;
}
```

## Storage
- **v1:** `shared_preferences` — serialize the task list to a JSON string and save/load it under one key (e.g. `"tasks"`). Simple, no schema migrations, enough for a single-user local list.
- **v2 (later, not this week):** migrate to `sqflite` if the list grows large or you add due dates/tags that benefit from querying.

## Interaction rules
- Adding a task with an empty title does nothing (button/submit is a no-op, or disabled, when the text field is blank).
- Tapping the checkbox toggles `isDone` and re-renders immediately — no confirmation dialog.
- Swiping a row deletes it immediately (no undo needed for v1 — keep it simple; add "undo via SnackBar" as a v2 nice-to-have if there's time).
- New tasks are added to the top of the list.
