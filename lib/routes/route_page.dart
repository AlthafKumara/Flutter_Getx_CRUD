import 'package:get/get.dart';
import 'package:library_app/bindings/login_binding.dart';
import 'package:library_app/bindings/register_binding.dart';
import 'package:library_app/pages/login_page.dart';
import 'package:library_app/pages/register_page.dart';
import 'package:library_app/pages/splash_screen.dart';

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
  ];
}
