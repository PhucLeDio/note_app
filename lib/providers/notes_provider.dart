import 'package:flutter/foundation.dart';
import '../models/note.dart';

class NotesProvider extends ChangeNotifier {
  final List<Note> _notes = [];

  List<Note> get notes => List.unmodifiable(_notes);

  String _generateId() => DateTime.now().microsecondsSinceEpoch.toString();

  void addNote({required String title, required String body}) {
    final note = Note(id: _generateId(), title: title, body: body);
    _notes.insert(0, note);
    notifyListeners();
  }

  void updateNote(String id, {String? title, String? body}) {
    final idx = _notes.indexWhere((n) => n.id == id);
    if (idx == -1) return;
    final note = _notes[idx];
    if (title != null) note.title = title;
    if (body != null) note.body = body;
    note.touch();
    notifyListeners();
  }

  void deleteNote(String id) {
    _notes.removeWhere((n) => n.id == id);
    notifyListeners();
  }

  Note? getById(String id) {
    final idx = _notes.indexWhere((n) => n.id == id);
    if (idx == -1) return null;
    return _notes[idx];
  }
}
