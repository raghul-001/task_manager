import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:task_manager/core/theme/app_pallete.dart';

class AppTheme {
  static final lightThemeMode = ThemeData.dark().copyWith(
    scaffoldBackgroundColor: Color(0xffF5F2F2),
    inputDecorationTheme: InputDecorationTheme(
      fillColor: AppPallete.inputFillColor,
      hintStyle: GoogleFonts.inter(
        color: Color(0xff8391A1),
        fontSize: 15,
        fontWeight: FontWeight.w400,
      ),
      border: OutlineInputBorder(
        borderSide: BorderSide(color: AppPallete.inputBorderColor),
        borderRadius: BorderRadius.circular(8),
      ),
      errorBorder: OutlineInputBorder(
        borderSide: BorderSide(color: AppPallete.errorColor),
        borderRadius: BorderRadius.circular(8),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderSide: BorderSide(color: AppPallete.errorColor),
        borderRadius: BorderRadius.circular(8),
      ),
      errorStyle: TextStyle(fontSize: 0, height: 0),
      focusedBorder: OutlineInputBorder(
        borderSide: BorderSide(color: AppPallete.primaryColor),
        borderRadius: BorderRadius.circular(8),
      ),
    ),
  );
}
