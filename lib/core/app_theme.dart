import 'package:flutter/material.dart';
import 'package:library_app/core/color/app_color.dart';
import 'package:library_app/core/fonts/app_text_style.dart';

class AppTheme {
  AppTheme._();

  static ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    primaryColor: AppColor.primary,
    scaffoldBackgroundColor: AppColor.white,
    textTheme: TextTheme(
      headlineLarge: AppTextStyle.headerPrimary,
      headlineMedium: AppTextStyle.headerPrimary2,
      bodyLarge: AppTextStyle.bodyPrimaryBold,
      bodyMedium: AppTextStyle.bodyPrimaryMedium,
    ),
  );
}
