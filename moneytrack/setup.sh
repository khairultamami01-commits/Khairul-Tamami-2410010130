#!/usr/bin/env bash
# MoneyTrack - setup otomatis (macOS / Linux)
set -e
cd "$(dirname "$0")"

command -v flutter >/dev/null || { echo "[ERROR] Flutter tidak ada di PATH"; exit 1; }

if [ ! -d android ]; then
  echo "[1/4] flutter create..."
  mkdir _bak
  cp -r lib test pubspec.yaml analysis_options.yaml _bak/
  flutter create --org com.moneytrack --project-name moneytrack --platforms=android,ios,web .
  rm -rf lib test && cp -r _bak/lib _bak/test . 
  cp _bak/pubspec.yaml _bak/analysis_options.yaml .
  rm -rf _bak
fi

echo "[2/4] flutter pub get"; flutter pub get
echo "[3/4] build_runner";   dart run build_runner build --delete-conflicting-outputs
echo "[4/4] flutter analyze"; flutter analyze
