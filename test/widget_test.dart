import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:mobile8/main.dart';

void main() {
  testWidgets('Halaman utama menampilkan daftar email latihan', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Daftar Email'), findsOneWidget);
    expect(find.byType(ListTile), findsNWidgets(5));

    for (final nama in ['Azriel', 'Danu', 'Elyas', 'Ilham', 'Cihuy']) {
      expect(find.text(nama), findsOneWidget);
      expect(find.text('$nama@gmail.com'), findsOneWidget);
    }

    // Aplikasi counter template sudah tidak dipakai.
    expect(find.byIcon(Icons.add), findsNothing);
    expect(find.text('Flutter Demo'), findsNothing);
  });
}
