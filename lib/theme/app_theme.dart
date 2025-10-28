// Salin dan ganti seluruh file ini
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart'; // <-- IMPORT PAKET

class AppTheme {
  static const Color primary = Color(0xFF0E2A47);
  static const Color secondary = Color(0xFF112B44);
  static const Color card = Color(0xFF153A57);
  static const Color accent = Color(0xFF2B7A78);

  static ThemeData darkTheme = ThemeData.dark().copyWith(
    scaffoldBackgroundColor: primary,
    appBarTheme: const AppBarTheme(
      backgroundColor: secondary,
      elevation: 0,
      centerTitle: false,
    ),
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: secondary,
      selectedItemColor: Colors.white,
      unselectedItemColor: Colors.white70,
    ),
    cardColor: card,
    
    // --- MODIFIKASI BLOK INI ---
    textTheme: GoogleFonts.poppinsTextTheme(
      // Ambil TextTheme default dari dark theme
      ThemeData.dark().textTheme,
    ).copyWith(
      // Kita tetap bisa menimpa style spesifik yang kita inginkan
      titleMedium: GoogleFonts.poppins( // Gunakan Poppins secara eksplisit
        color: Colors.white, 
        fontWeight: FontWeight.w600
      ),
      bodyMedium: GoogleFonts.poppins( // Gunakan Poppins secara eksplisit
        color: Colors.white70
      ),
      // Semua style lain (bodySmall, titleLarge, dll.)
      // akan otomatis menggunakan Poppins dari .poppinsTextTheme()
    ),
    // --- AKHIR MODIFIKASI ---
  );
}