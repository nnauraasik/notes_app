import 'package:flutter_bloc/flutter_bloc.dart';

import '../models/note.dart';
import '../repositories/note_repository.dart';

class NotesCubit extends Cubit<List<Note>> {
  final NoteRepository repository;

  NotesCubit(this.repository) : super([]);

  // READ
  void loadNotes() {
    emit(repository.getNotes());
  }

  // CREATE
  Future<void> addNote(String title, String content) async {
    final note = Note(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      title: title,
      content: content,
      createdAt: DateTime.now(),
    );

    await repository.addNote(note);
    loadNotes();
  }

  // UPDATE
  Future<void> updateNote(String id, String title, String content) async {
    final existing = state.firstWhere((note) => note.id == id);
    final updatedNote = Note(
      id: existing.id,
      title: title,
      content: content,
      createdAt: existing.createdAt,
    );

    await repository.updateNote(updatedNote);
    loadNotes();
  }

  // DELETE
  Future<void> deleteNote(String id) async {
    await repository.deleteNote(id);
    loadNotes();
  }
}
    