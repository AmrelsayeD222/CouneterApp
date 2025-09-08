import 'package:flutter/material.dart';

ThemeData lightTheme = ThemeData(
  // خلفية عامة
  scaffoldBackgroundColor: const Color(0xFFFAFAFA), // ✅ لون أفتح وهادئ

  // AppBar
  appBarTheme: const AppBarTheme(
    backgroundColor: Color(0xFF1565C0), // ✅ أزرق غامق أنعم
    foregroundColor: Colors.white,
    centerTitle: true,
    elevation: 2, // ✅ شوية ظل خفيف
    titleTextStyle: TextStyle(
      fontSize: 22,
      fontWeight: FontWeight.bold,
      color: Colors.white,
    ),
  ),

  // أزرار
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12), // ✅ زوايا أنعم
      ),
      backgroundColor: const Color(0xFF42A5F5), // ✅ أزرق فاتح جميل
      foregroundColor: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      textStyle: const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w600,
      ),
    ),
  ),

  // النصوص
  textTheme: const TextTheme(
    displayMedium: TextStyle(
      fontSize: 24,
      color: Color(0xFF37474F), // ✅ رمادي غامق مريح
      fontWeight: FontWeight.w600,
    ),
    displayLarge: TextStyle(
      fontSize: 120,
      color: Color(0xFF0D47A1), // ✅ أزرق غامق للأرقام
      fontWeight: FontWeight.bold,
    ),
  ),

  // Divider (زي الفيرتيكال اللي في النص)
  dividerTheme: DividerThemeData(
    color: Colors.grey.shade400,
    thickness: 2,
    space: 20,
  ),
);
