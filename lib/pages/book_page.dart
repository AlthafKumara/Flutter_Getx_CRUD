import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:library_app/controllers/book_controller.dart';
import 'package:library_app/controllers/bottom_nav/bottom_nav_controller.dart';
import 'package:library_app/core/color/app_color.dart';
import 'package:library_app/core/fonts/app_text_style.dart';
import 'package:library_app/core/utils/size_extension.dart';
import 'package:library_app/core/widget/bottom_nav.dart';
import 'package:get/get.dart';
import 'package:library_app/widget/listview_all_book.dart';

class BookPage extends StatelessWidget {
  final nav = Get.put(BottomNavController());
  final bookController = Get.find<BookController>();
  BookPage({super.key});

  @override
  Widget build(BuildContext context) {
    nav.pages.value = 1;
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size(double.infinity, 200.h),
        child: Container(
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(color: AppColor.primary, width: 2.w),
            ),
          ),
          child: Padding(
            padding: EdgeInsets.only(top: 100.h, left: 98.w, right: 98.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Recomendation",
                  style: GoogleFonts.lato(
                    textStyle: AppTextStyle.headerPrimary,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),

      body: Padding(
        padding: EdgeInsetsGeometry.symmetric(horizontal: 71.w, vertical: 90.h),
        child: ListView(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Recomendation For You",
                  style: GoogleFonts.lato(
                    textStyle: AppTextStyle.bodyPrimaryBold,
                  ),
                ),
                TextButton(
                  child: Text(
                    "See All",
                    style: GoogleFonts.lato(
                      textStyle: AppTextStyle.bodyPrimarySmall,
                    ),
                  ),
                  onPressed: () {},
                ),
              ],
            ),
            SizedBox(height: 71.h),
            ListviewAllBook(),
          ],
        ),
      ),
      bottomNavigationBar: BottomNav(),
    );
  }
}
