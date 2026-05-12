import '../entities/note.dart';

abstract class NoteRepository {
  List<Note> getNotes();
  void addNote(Note note);
  void deleteNote(int index);
}