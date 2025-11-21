import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:library_app/controllers/splash_controller.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:library_app/core/color/app_color.dart';
import '../core/fonts/app_text_style.dart';

class SplashScreen extends GetView<SplashController> {
  const SplashScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.secondary,
      body: Center(
        child: Text(
          'Library App',
          style: GoogleFonts.kavoon(textStyle: AppTextStyle.headerThird),
        ),
      ),
    );
  }
}
