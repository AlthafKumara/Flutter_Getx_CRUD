import 'package:get/get.dart';
import 'package:library_app/bindings/add_book_binding.dart';
import 'package:library_app/bindings/book_binding.dart';
import 'package:library_app/bindings/home_binding.dart';
import 'package:library_app/bindings/login_binding.dart';
import 'package:library_app/bindings/register_binding.dart';
import 'package:library_app/pages/add_form_book.dart';
import 'package:library_app/pages/book_page.dart';
import 'package:library_app/pages/home_page.dart';
import 'package:library_app/pages/login_page.dart';
import 'package:library_app/pages/profile_page.dart';
import 'package:library_app/pages/register_page.dart';
import 'package:library_app/pages/splash_screen.dart';
import 'package:library_app/pages/update_form_book.dart';

import '../routes/route_name.dart';

class RoutePage {
  static final pages = [
    GetPage(name: RouteName.splashScreen, page: () => SplashScreen()),
    GetPage(
      name: RouteName.login,
      page: () => LoginPage(),
      binding: LoginBinding(),
    ),
    GetPage(
      name: RouteName.register,
      page: () => RegisterPage(),
      binding: RegisterBinding(),
    ),
    GetPage(
      name: RouteName.home,
      page: () => HomePage(),
      binding: HomeBinding(),
    ),

    GetPage(
      name: RouteName.book,
      page: () => BookPage(),
      binding: BookBinding(),
    ),
    GetPage(
      name: RouteName.profile,
      page: () => ProfilePage(),
      binding: RegisterBinding(),
    ),

    GetPage(
      name: RouteName.addbook,
      page: () => AddFormBook(),
      binding: AddBookBinding(),
    ),

    GetPage(
      name: RouteName.updatebook,
      page: () => UpdateFormBook(),
      binding: AddBookBinding(),
    ),
  ];
}
