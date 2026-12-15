import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moneytrack/app/app.dart';

void main() {
  testWidgets('App shell menampilkan 5 tab dan bisa pindah tab', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: MoneyTrackApp()));
    await tester.pumpAndSettle();

    // 5 destinasi bottom navigation
    expect(find.byType(NavigationDestination), findsNWidgets(5));
    for (final label in [
      'Home',
      'Transaksi',
      'Anggaran',
      'Laporan',
      'Profil',
    ]) {
      expect(find.text(label), findsWidgets);
    }

    // Tap tab "Anggaran" → AppBar berganti judul
    await tester.tap(find.text('Anggaran'));
    await tester.pumpAndSettle();
    expect(
      find.descendant(
        of: find.byType(AppBar),
        matching: find.text('Anggaran'),
      ),
      findsOneWidget,
    );
  });
}
