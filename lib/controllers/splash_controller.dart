import 'package:get/get.dart';
import 'package:library_app/routes/route_name.dart';

class SplashController extends GetxController {
  @override
  void onInit() {
    super.onInit();
    Future.delayed(
      const Duration(seconds: 5),
    ).then((value) => Get.offNamed(RouteName.login));
  }
}
