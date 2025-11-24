import 'package:flutter/material.dart';
import 'package:library_app/controllers/bottom_nav/bottom_nav_controller.dart';
import 'package:library_app/core/color/app_color.dart';
import 'package:get/get.dart';
import 'package:library_app/core/utils/size_extension.dart';

class BottomNav extends StatelessWidget {
  BottomNav();

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(BottomNavController());
    return Obx(
      () => BottomNavigationBar(
        showSelectedLabels: false,
        showUnselectedLabels: false,
        backgroundColor: AppColor.primary,
        currentIndex: controller.pages.value,
        iconSize: 70.sp,
        onTap: controller.changePage,

        items: [
          BottomNavigationBarItem(
            activeIcon: Icon(Icons.home, color: AppColor.secondary),
            icon: Icon(Icons.home_outlined, color: AppColor.secondary),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            activeIcon: Icon(Icons.library_books, color: AppColor.secondary),
            icon: Icon(Icons.library_books_outlined, color: AppColor.secondary),
            label: 'Books',
          ),
          BottomNavigationBarItem(
            activeIcon: Icon(Icons.person, color: AppColor.secondary),
            icon: Icon(Icons.person_outline, color: AppColor.secondary),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
