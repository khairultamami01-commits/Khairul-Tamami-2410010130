import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app/theme/app_theme.dart';
import 'features/dashboard/presentation/db_smoke_test_screen.dart';

/// Entry point KHUSUS untuk menjalankan DB Smoke Test (Langkah 6).
///
/// Jalankan di Android / Windows (Drift native tidak jalan di Chrome):
///   flutter run -t lib/main_smoke.dart -d windows
///   flutter run -t lib/main_smoke.dart -d emulator-5554
void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    ProviderScope(
      child: MaterialApp(
        title: 'MoneyTrack — DB Smoke Test',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light(),
        darkTheme: AppTheme.darkTheme(),
        themeMode: ThemeMode.system,
        home: const DbSmokeTestScreen(),
      ),
    ),
  );
}
