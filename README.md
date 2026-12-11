# notes_app

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.

# Notes App (Flutter + BLoC + Hive)

Aplikasi catatan sederhana berbasis Flutter yang menerapkan state management **BLoC (`flutter_bloc`)** dan penyimpanan lokal **Hive** sehingga catatan tetap tersimpan secara offline di perangkat.

## Fitur Utama

- **Melihat Daftar Catatan (Read):** Menampilkan seluruh catatan yang tersimpan secara lokal di perangkat.
- **Tambah Catatan (Create):** Membuat catatan baru dengan judul dan isi catatan.
- **Edit Catatan (Update):** Mengubah judul atau isi catatan yang sudah ada.
- **Hapus Catatan (Delete):** Menghapus catatan yang tidak lagi diperlukan.
- **Penyimpanan Lokal (Hive):** Data disimpan menggunakan box Hive (`notes`) sehingga tidak hilang saat aplikasi ditutup atau dimuat ulang.

## Struktur Folder

- `lib/models/note.dart` — Model data `Note` (`id`, `title`, `content`, `createdAt`).
- `lib/services/note_service.dart` — Layanan inisialisasi dan operasi CRUD ke Hive box.
- `lib/repositories/note_repository.dart` — Abstraksi akses data antara BLoC dan service.
- `lib/blocs/notes_cubit.dart` — State management menggunakan `Cubit<List<Note>>`.
- `lib/screens/home_screen.dart` — Halaman utama daftar catatan.
- `lib/screens/add_edit_note_screen.dart` — Halaman form untuk menambah dan mengedit catatan.
- `lib/main.dart` — Inisialisasi Hive, penyediaan `BlocProvider`, dan konfigurasi `MaterialApp`.

## Cara Menjalankan

1. Pastikan Flutter SDK sudah terinstal dan terkonfigurasi dengan baik.
2. Masuk ke direktori project:
   ```bash
   cd notes_app
   ```
