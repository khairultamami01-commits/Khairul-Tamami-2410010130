import 'package:flutter/material.dart';

/// Design token warna MoneyTrack.
///
/// Sumber: MoneyTrack Development Blueprint §7.2
/// Semua warna di aplikasi HARUS mengambil dari class ini,
/// tidak boleh hardcode di widget.
class AppColors {
  AppColors._(); // Private constructor: class ini tidak untuk diinstansiasi

  // --- Brand ---
  static const Color primary = Color(0xFF2563EB); // Biru — aksi utama
  static const Color secondary = Color(0xFF6366F1); // Indigo — aksen

  // --- Semantic ---
  static const Color success = Color(0xFF16A34A); // Hijau — pemasukan, aman
  static const Color danger = Color(0xFFDC2626); // Merah — pengeluaran, error
  static const Color warning = Color(0xFFF59E0B); // Amber — peringatan

  // --- Surface ---
  static const Color background = Color(0xFFF8FAFC); // Background screen
  static const Color surface = Color(0xFFFFFFFF); // Card, dialog

  // --- Text ---
  static const Color textPrimary = Color(0xFF0F172A);
  static const Color textSecondary = Color(0xFF64748B);
  static const Color textDisabled = Color(0xFF94A3B8);

  // --- Border ---
  static const Color border = Color(0xFFE2E8F0);

  // ===========================================================
  // Dark mode (Tugas 2) — varian gelap dari token di atas
  // ===========================================================

  // --- Brand (dinaikkan terangnya supaya kontras di background gelap) ---
  static const Color primaryDark = Color(0xFF60A5FA);
  static const Color secondaryDark = Color(0xFF818CF8);

  // --- Semantic ---
  static const Color successDark = Color(0xFF4ADE80);
  static const Color dangerDark = Color(0xFFF87171);
  static const Color warningDark = Color(0xFFFBBF24);

  // --- Surface ---
  static const Color backgroundDark = Color(0xFF0F172A);
  static const Color surfaceDark = Color(0xFF1E293B);

  // --- Text ---
  static const Color textPrimaryDark = Color(0xFFF1F5F9);
  static const Color textSecondaryDark = Color(0xFF94A3B8);
  static const Color textDisabledDark = Color(0xFF64748B);

  // --- Border ---
  static const Color borderDark = Color(0xFF334155);
}
