import 'package:flutter/material.dart';

/// Halaman utama latihan 007.
///
/// Isi halaman berasal dari latihan di `contoh/listview.dart`.
/// Tiap baris menampilkan nama sebagai judul dan email sebagai isi.
class EmailListPage extends StatelessWidget {
  const EmailListPage({super.key});

  static const List<({String nama, String email})> _kontak = [
    (nama: 'Azriel', email: 'Azriel@gmail.com'),
    (nama: 'Danu', email: 'Danu@gmail.com'),
    (nama: 'Elyas', email: 'Elyas@gmail.com'),
    (nama: 'Ilham', email: 'Ilham@gmail.com'),
    (nama: 'Cihuy', email: 'Cihuy@gmail.com'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Daftar Email')),
      body: ListView.builder(
        itemCount: _kontak.length,
        itemBuilder: (context, index) {
          final kontak = _kontak[index];
          return InfoRow(
            ikon: Icons.email_rounded,
            label: kontak.nama,
            value: kontak.email,
          );
        },
      ),
    );
  }
}

class InfoRow extends StatelessWidget {
  const InfoRow({
    super.key,
    required this.ikon,
    required this.label,
    required this.value,
  });

  final IconData ikon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(ikon),
      title: Text(label),
      subtitle: Text(value),
    );
  }
}
