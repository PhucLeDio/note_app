## Author

- Name: Le Dinh Phuc
- Class: 22GIT
- From VKU

# Notes App (Provider + ChangeNotifier)

This small Flutter app demonstrates app-wide state management using `provider` and `ChangeNotifier`.

## What I changed / added

- Added `provider` dependency in `pubspec.yaml`.
- `lib/models/note.dart` — a simple `Note` model.
- `lib/providers/notes_provider.dart` — `NotesProvider` extends `ChangeNotifier` and implements in-memory create / update / delete.
- `lib/screens/notes_screen.dart` — UI to list notes, add (via FAB), edit (tap a note), and delete (trash icon). Uses `TextField` for input.
- `lib/main.dart` — wraps the app in `ChangeNotifierProvider` and sets `NotesScreen` as the home.

## Contract (2–4 bullets)

- Inputs: user text via `TextField` in dialog (title + body).
- Outputs: updated notes list displayed instantly across the app.
- Error modes: empty title/body ignored (no note saved). Deletions update listeners immediately.

## How it works (high level)

- `NotesProvider` keeps an in-memory `List<Note>` and exposes methods `addNote`, `updateNote`, `deleteNote`.
- `ChangeNotifier` notifies listeners on each mutation.
- The UI uses `Consumer<NotesProvider>` to rebuild when the notes list changes.

## Running the app

From the project root run:

```powershell
flutter pub get
flutter run
```

If you want to run on a specific device/emulator, use `flutter devices` and `flutter run -d <deviceId>`.

## Files of interest

- `lib/models/note.dart` — note model
- `lib/providers/notes_provider.dart` — ChangeNotifier provider
- `lib/screens/notes_screen.dart` — main notes UI
- `lib/main.dart` — provider wiring and app entry

## Next steps / improvements

- Persist notes to local storage (Hive/SharedPreferences/SQLite).
- Add search and sorting.
- Add timestamps display and formatting.
- Add unit/widget tests for provider and UI.

---

If you want, I can also:
- Add persistence using Hive or shared_preferences.
- Add tests (provider unit tests and widget tests).
- Improve the UI with editing screen instead of dialog.
