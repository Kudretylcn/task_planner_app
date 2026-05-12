import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/note.dart';
import '../../data/repositories/note_repository_impl.dart';

class NoteCubit extends Cubit<List<Note>> {

  final NoteRepositoryImpl repository;

  NoteCubit(this.repository) : super([]);

  void addNote(String title) {

    repository.addNote(
      Note(title: title),
    );

    emit(List.from(repository.getNotes()));
  }

  void deleteNote(int index) {

    repository.deleteNote(index);

    emit(List.from(repository.getNotes()));
  }

  void toggleDone(int index) {

    repository.getNotes()[index].isDone =
    !repository.getNotes()[index].isDone;

    emit(List.from(repository.getNotes()));
  }
}