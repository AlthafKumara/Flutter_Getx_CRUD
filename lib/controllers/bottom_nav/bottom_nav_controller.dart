import 'package:get/get.dart';
import 'package:library_app/routes/route_name.dart';

class BottomNavController extends GetxController {
  var pages = 0.obs;

  void changePage(int index) {
    pages.value = index;

    switch (index) {
      case 0:
        Get.offAllNamed(RouteName.home);
        break;
      case 1:
        Get.offAllNamed(RouteName.book);
        break;
      case 2:
        Get.offAllNamed(RouteName.profile);
        break;
    }
  }
}
