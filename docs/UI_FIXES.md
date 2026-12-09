# UI Fixes Guide

Goal: make the app look like `temp/session10` **without adding or removing any
content** (same texts, buttons, icons, routes). Only colours, shapes, sizes and
spacing changed.

Every fix has a number. Search the code for `UI FIX <number>` to find it
(in VS Code: `Ctrl+Shift+F`). To undo a fix, put back the "Before" line.

| # | File | What it fixes |
|---|------|---------------|
| 1 | `lib/main.dart` | Hide the red DEBUG banner |
| 2 | all 3 screens in `lib/Views/` | Pale-yellow, centered app bar |
| 3 | `home_view.dart`, `todo_view.dart` | Quote box and task cards get the session10 colours and rounded corners |
| 4 | `todo_view.dart` | Task card layout uses `ListTile` |
| 5 | `todo_view.dart` | Finished tasks get a line through the title |
| 6 | `home_view.dart` | Less empty space above the avatar |
| 7 | `home_view.dart` | "Welcome" is bold, with a gap under the avatar |
| 8 | `home_view.dart` | Normal-sized buttons with a gap between them |
| 9 | `counter_view.dart` | The counter number is large and bold |
| 10 | `counter_view.dart` | The add button is a filled round button |

---

## Fix 1 — Hide the DEBUG banner
In `MaterialApp(...)` add one line.
```dart
MaterialApp(
  debugShowCheckedModeBanner: false,   // <-- add
  home: homeScreen(),
```

## Fix 2 — App bar colour and centered title
In every `AppBar(...)`:
```dart
// Before
backgroundColor: Colors.yellow,
// After
backgroundColor: Colors.yellow[200],
centerTitle: true,
```
`yellow[200]` means "the light shade (200) of yellow". Smaller number = lighter.

## Fix 3 — Card colours and corners
Colours are `Color.fromARGB(alpha, red, green, blue)`; alpha 255 = fully solid.
`BorderRadius.circular(n)` rounds corners; bigger `n` = rounder.
```dart
// Quote box (home_view.dart)
// Before: BoxDecoration(color: Colors.lightBlue)
BoxDecoration(
  color: const Color.fromARGB(255, 143, 240, 193),   // mint green
  borderRadius: BorderRadius.circular(16),
)

// Task card (todo_view.dart)
// Before: radius 5, margin 10, custom light blue
margin: EdgeInsets.all(12),
decoration: BoxDecoration(
  borderRadius: BorderRadius.circular(12),
  color: Colors.blue,
),
```
Also in the quote box: quote text is `fontSize: 18` + `FontWeight.bold`, the
author is `FontWeight.w200` (thin), with `SizedBox(height: 10)` between them.

## Fix 4 — Task card layout with `ListTile`
`ListTile` is a ready-made row: `title` on top, `subtitle` below, `trailing`
on the right. It replaces our hand-made `Row` + `Column` + `SizedBox(width: 50)`.
```dart
// Before
child: Row(children: [Column(children: [Text(name), Text(notes)]),
                      SizedBox(width: 50), IconButton(...)])
// After
child: ListTile(
  title: Text(tasks[index].name, style: TextStyle(fontWeight: FontWeight.bold)),
  subtitle: Text(tasks[index].notes),
  trailing: IconButton(...),   // same checkbox button as before
),
```
The container's `padding:` line was removed because `ListTile` has its own.

## Fix 5 — Line through finished tasks
Inside the title's `TextStyle`:
```dart
decoration: tasks[index].done ? TextDecoration.lineThrough : null,
```
Read it as: "if done, draw a line through it, otherwise do nothing".

## Fix 6 — Less empty space (home)
```dart
SizedBox(height: 200),  // Before
SizedBox(height: 40),   // After
```
`SizedBox(height: n)` is just an invisible gap of `n` pixels.

## Fix 7 — "Welcome" text
```dart
SizedBox(height: 10),
Text("Welcome", style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold)),
```

## Fix 8 — Buttons
Remove the huge `fontSize: 30` so the text uses the normal button size, and
put a gap between the two buttons.
```dart
// Before
child: Text("Go to To-DO List", style: TextStyle(fontSize: 30)),
// After
child: Text("Go to To-DO List"),
SizedBox(height: 10),   // between the two ElevatedButtons
```

## Fix 9 — Counter number
```dart
Text("$counter", style: TextStyle(fontSize: 50, fontWeight: FontWeight.bold)),
```
(was `fontSize: 20`, smaller than the "Counter:" label above it).

## Fix 10 — Filled add button
```dart
IconButton(...)         // Before: plain icon
IconButton.filled(...)  // After: icon on a coloured circle
```

---

## How to apply a fix (beginner steps)
1. Open the file named in the table.
2. Press `Ctrl+F`, search `UI FIX <number>` (or the "Before" line above).
3. Change the code to match "After".
4. Save. With `flutter run` active press `r` (hot reload) to see it.

## Tips for tweaking
- Different colour: `Colors.green`, `Colors.green[100]` (light), `Colors.green[900]` (dark).
- Rounder/squarer: change the number in `BorderRadius.circular(...)`.
- More/less space: change the numbers in `EdgeInsets.all(...)` / `SizedBox(height: ...)`.
