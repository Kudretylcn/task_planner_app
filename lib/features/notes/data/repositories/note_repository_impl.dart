import '../../domain/entities/note.dart';
import '../../domain/repositories/note_repository.dart';

class NoteRepositoryImpl implements NoteRepository {

  final List<Note> notes = [];

  @override
  List<Note> getNotes() {
    return notes;
  }

  @override
  void addNote(Note note) {
    notes.add(note);
  }

  @override
  void deleteNote(int index) {
    notes.removeAt(index);
  }
}