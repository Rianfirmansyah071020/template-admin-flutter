import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../library/app_color.dart';

class AppTheme {
  static ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: AppColor.background,

    textTheme:
        GoogleFonts.interTextTheme(
          const TextTheme(
            bodyLarge: TextStyle(fontSize: 12),
            bodyMedium: TextStyle(fontSize: 12),
            bodySmall: TextStyle(fontSize: 12),
            labelLarge: TextStyle(fontSize: 12),
          ),
        ).apply(
          bodyColor: AppColor.textPrimary,
          displayColor: AppColor.textPrimary,
        ),
  );
}
