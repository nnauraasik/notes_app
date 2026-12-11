import 'package:hive_flutter/hive_flutter.dart';
import '../models/note.dart';

class NoteService {
  static const String boxName = 'notes';

  // Membuka penyimpanan Hive
  Future<void> init() async {
    await Hive.initFlutter();
    await Hive.openBox(boxName);
  }

  // Mengambil semua catatan
  List<Note> getNotes() {
    final box = Hive.box(boxName);

    final notes = box.values.map((data) {
      final map = Map<dynamic, dynamic>.from(data as Map);
      return Note(
        id: map['id'].toString(),
        title: map['title'].toString(),
        content: map['content'].toString(),
        createdAt: DateTime.parse(map['createdAt'].toString()),
      );
    }).toList();

    notes.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return notes;
  }

  // Menambahkan catatan
  Future<void> addNote(Note note) async {
    final box = Hive.box(boxName);

    await box.put(note.id, {
      'id': note.id,
      'title': note.title,
      'content': note.content,
      'createdAt': note.createdAt.toIso8601String(),
    });
  }

  // Mengubah catatan
  Future<void> updateNote(Note note) async {
    await addNote(note);
  }

  // Menghapus catatan
  Future<void> deleteNote(String id) async {
    final box = Hive.box(boxName);
    await box.delete(id);
  }
}
