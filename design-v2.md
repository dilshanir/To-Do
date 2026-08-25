# Design v2 — Modern Redesign

This supersedes the visual sections of `design.md`. The data model section here replaces the v1 one.

Direction: **clean and minimal**. Generous white space, soft rounded cards, one accent color, restrained shadows, and motion that's felt more than seen. The reference points are Things 3 and Apple Reminders, not a dashboard.

---

## Design tokens

### Color
Built on Material 3's `ColorScheme.fromSeed`, so light and dark stay in sync automatically.

- **Seed / accent:** `#6366F1` (indigo)
- **Light surface:** `#F8FAFC` background, `#FFFFFF` cards
- **Dark surface:** `#0F172A` background, `#1E293B` cards

Category colors (used for the card's left stripe and the picker chips):

| Category | Color | Icon |
|---|---|---|
| Personal | `#6366F1` indigo | `person_outline` |
| Work | `#0EA5E9` sky | `work_outline` |
| Study | `#10B981` emerald | `school_outlined` |
| Other | `#F59E0B` amber | `label_outline` |

Overdue state uses the theme's `error` color, never a hardcoded red — so it stays readable in dark mode.

### Shape
- Cards: 16dp corner radius
- Bottom sheet: 28dp top corners
- Chips: fully rounded (stadium)
- Buttons: 14dp

### Spacing
Multiples of 4. Card padding 16, gap between cards 10, screen edge padding 20.

### Type
System font throughout — no `google_fonts` dependency, because it downloads fonts at runtime and this app must work offline.

- Greeting: 28sp, weight 700, tight letter spacing (`-0.5`)
- Card title: 15.5sp, weight 500
- Meta text (dates, counts): 12.5sp, weight 500, muted color

### Motion
- Card entry: 300ms fade + 12px slide up, staggered slightly by index
- Checkbox: 200ms scale + color fill
- Everything else: `Curves.easeOut`, 200–300ms. Nothing bounces.

---

## Screen layout

One screen still, but structured:

```
┌─────────────────────────────────┐
│  Good evening            🌙     │  ← greeting + theme toggle
│  Monday, 25 August              │
│                                 │
│  ┌───────────────────────────┐  │
│  │ 3 of 7 done               │  │  ← progress card
│  │ ▓▓▓▓▓▓░░░░░░░░░░          │  │
│  └───────────────────────────┘  │
│                                 │
│  🔍 Search tasks...             │  ← search field
│                                 │
│  (All)(Personal)(Work)(Study)   │  ← filter chips, scroll sideways
│                                 │
│  ┃ ○  Finish the report      ⋮  │  ← task card, stripe = category
│  ┃    📅 Tomorrow                │
│                                 │
│  ┃ ●  Buy milk                  │  ← done: strikethrough, faded
│                                 │
│                          ( + )  │  ← FAB opens the sheet
└─────────────────────────────────┘
```

### Task card
- Left edge: 4px vertical color stripe in the category color
- Custom circular checkbox — empty ring when open, filled with a check when done
- Title strikes through and fades to ~45% opacity when done
- Due-date chip appears below the title only when a date is set
- Tap the title → opens edit sheet. Swipe left → delete (with undo).

### Add/Edit bottom sheet
Replaces v1's inline text field. Opens over the list, keyboard-aware.

```
┌─────────────────────────────────┐
│            ────                 │  ← drag handle
│  New task                       │
│  ┌───────────────────────────┐  │
│  │ What needs doing?         │  │
│  └───────────────────────────┘  │
│                                 │
│  Category                       │
│  (Personal)(Work)(Study)(Other) │
│                                 │
│  📅  Add due date               │  ← tap opens date picker
│                                 │
│  [        Save task         ]   │
└─────────────────────────────────┘
```

Same sheet handles editing — title becomes "Edit task", fields pre-fill, button says "Save changes".

### Empty states
Three different ones, because a blank screen that says the same thing in every situation feels broken:

- No tasks at all → "Nothing on your plate — tap + to add your first task"
- Filter matches nothing → "No tasks in {category}"
- Search matches nothing → "No tasks matching '{query}'"

---

## Data model (v2)

```dart
class Task {
  final String id;
  String title;
  bool isDone;
  final DateTime createdAt;
  DateTime? dueDate;    // new in v2, nullable
  String category;      // new in v2, defaults to 'Personal'
}
```

**Migration matters here.** Tasks saved by v1 have no `dueDate` or `category` in their JSON. `Task.fromJson` must read those fields defensively (null-check, fall back to defaults) or the app will crash on first launch after the user upgrades and lose their data. This is handled in the shipped code — don't "simplify" it away.

## Storage
Still `shared_preferences`, now with a second key for the theme preference:
- `tasks` → JSON array of tasks
- `theme_mode` → `"light"` / `"dark"` / `"system"`

## Sort order
1. Incomplete before complete
2. Then by due date, soonest first (no due date sorts last)
3. Then newest created first

## Interaction rules
- Empty title → Save button is disabled
- Deleting shows a SnackBar with "Undo" for a few seconds
- Toggling a task saves immediately — no explicit save anywhere in the app
- Search and category filter combine (searching inside a filtered category works)
