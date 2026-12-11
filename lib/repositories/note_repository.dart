import '../models/note.dart';
import '../services/note_service.dart';

class NoteRepository {
  final NoteService noteService;

  NoteRepository(this.noteService);

  List<Note> getNotes() {
    return noteService.getNotes();
  }

  Future<void> addNote(Note note) async {
    await noteService.addNote(note);
  }

  Future<void> updateNote(Note note) async {
    await noteService.updateNote(note);
  }

  Future<void> deleteNote(String id) async {
    await noteService.deleteNote(id);
  }
}
