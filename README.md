# Latihan 007 Aplikasi Mobile

Aplikasi Flutter untuk latihan menampilkan daftar dengan `ListView`.

Halaman utama menampilkan lima kontak. Tiap baris menampilkan nama
sebagai judul dan email sebagai isi. Isi halaman berasal dari latihan
di `contoh/listview.dart`.

## Struktur

- `lib/main.dart` adalah titik masuk aplikasi.
- `lib/pages/email_list_page.dart` adalah halaman daftar email.
- `contoh/` berisi berkas latihan awal.
- `test/widget_test.dart` menguji halaman daftar email.

## Cara menjalankan

Pastikan Flutter sudah terpasang. Lalu jalankan perintah berikut.

```bash
flutter pub get
flutter run
```

## Cara memeriksa

```bash
flutter analyze
flutter test
```
