import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hive/hive.dart';
import 'package:library_app/controllers/book_controller.dart';
import 'package:library_app/controllers/bottom_nav/bottom_nav_controller.dart';
import 'package:library_app/controllers/home/home_controller.dart';
import 'package:library_app/core/color/app_color.dart';
import 'package:library_app/core/fonts/app_text_style.dart';
import 'package:library_app/core/utils/size_extension.dart';
import 'package:library_app/core/widget/bottom_nav.dart';
import 'package:library_app/core/widget/dialog.dart';
import 'package:library_app/models/user_model.dart';
import 'package:library_app/routes/route_name.dart';
import 'package:library_app/widget/listview_all_book.dart';
import 'package:library_app/widget/lisview_personal_book.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});
  final controller = Get.find<HomeController>();
  final bookController = Get.find<BookController>();
  final nav = Get.put(BottomNavController());
  final Box<UserModel> userBox = Hive.box<UserModel>("user");

  @override
  Widget build(BuildContext context) {
    final user = userBox.get("currentUser");
    nav.pages.value = 0;

    return Scaffold(
      backgroundColor: AppColor.white,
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
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  user!.name,
                  style: GoogleFonts.lato(
                    textStyle: AppTextStyle.headerPrimary2,
                  ),
                ),
                Text(
                  "User",
                  style: GoogleFonts.lato(
                    textStyle: AppTextStyle.bodyPrimarySmall,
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
          scrollDirection: Axis.vertical,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Your Personal Books",
                  style: GoogleFonts.lato(
                    textStyle: AppTextStyle.bodyPrimaryBold,
                  ),
                ),
                TextButton(
                  child: Text(
                    "New Book",
                    style: GoogleFonts.lato(
                      textStyle: AppTextStyle.bodyPrimarySmall,
                    ),
                  ),
                  onPressed: () {
                    Get.toNamed(RouteName.addbook);
                  },
                ),
              ],
            ),
            SizedBox(height: 71.h),
            LisviewPersonalBook(),
            SizedBox(height: 92.h),
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: AppColor.primary,
                border: Border(
                  bottom: BorderSide(color: AppColor.primary, width: 2.w),
                ),
              ),
            ),
            SizedBox(height: 107.h),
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
