# MoneyTrack — Pertemuan 1: Foundation & Setup

Aplikasi manajemen keuangan pribadi & keluarga berbasis Flutter.
Zip ini berisi hasil pengerjaan **Modul Praktikum MoneyTrack Pertemuan 1**
(Langkah 1–8 + Tugas Rumah 1, 2, 3).

## Cara menjalankan

Zip ini hanya berisi kode sumber (`lib/`, `test/`, `pubspec.yaml`).
Folder platform (`android/`, `ios/`, `web/`) dan file `app_database.g.dart`
dibuat oleh tool Flutter di komputer Anda.

**Cara cepat (Windows):** ekstrak zip, buka CMD di folder `moneytrack`, lalu:

```bat
setup.bat
```

Script akan menjalankan `flutter create`, `flutter pub get`,
`dart run build_runner build --delete-conflicting-outputs`, dan `flutter analyze`.
(macOS/Linux: `./setup.sh`)

**Cara manual:**

```bash
flutter create --org com.moneytrack --project-name moneytrack --platforms=android,ios,web,windows .
# jika ditanya menimpa file, pertahankan file dari zip ini (lib/, pubspec.yaml, test/)
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter analyze
flutter run -d chrome
```

## Smoke test database (Langkah 6)

Drift `NativeDatabase` memakai `dart:ffi`/`dart:io`, jadi **tidak bisa dijalankan di Chrome**
(hanya di Android, iOS, atau desktop). Karena itu smoke test punya entry point sendiri:

```bash
flutter run -t lib/main_smoke.dart -d windows
# atau Android emulator:
flutter run -t lib/main_smoke.dart -d emulator-5554
```

Tekan **Jalankan Test** → harus muncul `✓ SEMUA TEST PASSED`.
Aplikasi utama (`lib/main.dart`) tetap memakai `PlaceholderScreen` di tab Home
sesuai Langkah 6.6, jadi `flutter run -d chrome` untuk 5 tab tetap aman.

## Yang dikerjakan

| Langkah | Isi | File utama |
|---|---|---|
| 1–2 | Proyek, dependency, struktur folder Clean Architecture | `pubspec.yaml`, `lib/**` |
| 3 | Design token & theme (Material 3) | `lib/app/theme/*` |
| 4 | GoRouter + `StatefulShellRoute` 5 tab, Riverpod `ProviderScope` | `lib/app/router/app_router.dart`, `lib/app/app.dart`, `lib/main.dart` |
| 5 | Drift: tabel `AppProfiles` & `Workspaces`, migrasi | `lib/core/database/*` |
| 6 | `appDatabaseProvider` + smoke test screen | `database_provider.dart`, `db_smoke_test_screen.dart`, `main_smoke.dart` |
| 7 | Data seed kategori (rencana, aktif di Pertemuan 3) | `lib/core/database/seed.dart` |
| 8 | `flutter analyze` bersih + widget test 5 tab | `test/widget_test.dart` |
| Tugas 1 | Laporan | `laporan_pertemuan_1.md` |
| Tugas 2 | `darkTheme()` + `themeMode: ThemeMode.system` | `app_theme.dart`, `app.dart` |
| Tugas 3 | Telaah kode Drift | `catatan_drift.md` |

## Perbedaan kecil dari teks modul (disengaja)

- **Flutter 3.50.1 / Dart 3.14** (versi di mesin Anda) → `environment` di `pubspec.yaml` dinaikkan
  ke `sdk >=3.6.0` dan `flutter >=3.27.0`. Konsekuensinya `CardTheme` diganti `CardThemeData`
  dan `withOpacity(0.12)` diganti `withValues(alpha: 0.12)` (API lama sudah deprecated).
- `custom_lint` dan `riverpod_lint` di-comment di `pubspec.yaml` karena belum dipakai di
  Pertemuan 1 dan rawan bentrok versi `analyzer` dengan `drift_dev`. Aktifkan nanti bila perlu.
- Builder route memakai `(context, state)` bukan `(_, __)` agar bebas dari lint
  `unnecessary_underscores` di Dart baru.
- `seed.dart`: fungsi `seedDefaultCategories` di-comment karena tabel `categories` belum ada;
  kalau tidak, `flutter analyze` akan menampilkan error (padahal Langkah 8 meminta "No issues found").
- Modul menulis "Chrome: database tersimpan di IndexedDB" — itu tidak berlaku untuk
  `NativeDatabase`; lihat bagian Smoke test di atas.

## Tugas yang perlu Anda lengkapi sendiri

Screenshot tidak bisa dibuat dari sini. Setelah aplikasi jalan, simpan gambar ke folder
`screenshots/` dengan nama `5_tab.png`, `5_tab_dark.png`, dan `smoke_test_passed.png`
(sudah dirujuk di `laporan_pertemuan_1.md`), lalu isi nama/NPM di laporan.
