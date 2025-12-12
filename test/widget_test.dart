import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_application_1/main.dart';

void main() {
  testWidgets('App loads successfully', (WidgetTester tester) async {
    // Build the app
    await tester.pumpWidget(const MyApp());

    // Pastikan aplikasi berhasil build tanpa error
    expect(find.byType(MaterialApp), findsOneWidget);

    // Tunggu frame selesai
    await tester.pumpAndSettle();

    // Cek apakah ada teks apa saja di layar (artinya UI tampil)
    expect(find.byType(Scaffold), findsOneWidget);
  });
}
