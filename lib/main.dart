import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:get/get.dart';
import 'package:library_app/bindings/splash_binding.dart';
import 'package:library_app/models/user_model.dart';
import 'package:library_app/routes/route_name.dart';
import 'package:library_app/routes/route_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // INTEGRASI HIVE
  await Hive.initFlutter();
  Hive.registerAdapter(UserModelAdapter());
  await Hive.openBox<UserModel>("user");

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: RouteName.splashScreen,
      initialBinding: SplashBinding(),
      getPages: RoutePage.pages,
    );
  }
}
