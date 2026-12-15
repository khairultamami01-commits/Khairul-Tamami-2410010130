@echo off
rem ============================================================
rem  MoneyTrack - setup otomatis (Windows)
rem  Jalankan dengan double-click atau dari CMD di folder ini.
rem ============================================================
setlocal
cd /d "%~dp0"

where flutter >nul 2>nul
if errorlevel 1 (
  echo [ERROR] Flutter tidak ditemukan di PATH.
  echo Tambahkan C:\Users\ASUS\develop\flutter\bin ke System variables Path.
  exit /b 1
)

if exist android goto :deps

echo [1/4] Membuat platform folder dengan flutter create...
mkdir _bak
xcopy /E /I /Y lib _bak\lib >nul
xcopy /E /I /Y test _bak\test >nul
copy /Y pubspec.yaml _bak\pubspec.yaml >nul
copy /Y analysis_options.yaml _bak\analysis_options.yaml >nul

call flutter create --org com.moneytrack --project-name moneytrack --platforms=android,ios,web,windows .

rem Kembalikan file modul (flutter create bisa menimpa main.dart / pubspec / test)
xcopy /E /I /Y _bak\lib lib >nul
xcopy /E /I /Y _bak\test test >nul
copy /Y _bak\pubspec.yaml pubspec.yaml >nul
copy /Y _bak\analysis_options.yaml analysis_options.yaml >nul
rmdir /S /Q _bak

:deps
echo [2/4] flutter pub get...
call flutter pub get
if errorlevel 1 exit /b 1

echo [3/4] build_runner (generate app_database.g.dart)...
call dart run build_runner build --delete-conflicting-outputs
if errorlevel 1 exit /b 1

echo [4/4] flutter analyze...
call flutter analyze

echo.
echo Selesai. Jalankan aplikasi:   flutter run -d chrome
echo Smoke test database:          flutter run -t lib/main_smoke.dart -d windows
endlocal
