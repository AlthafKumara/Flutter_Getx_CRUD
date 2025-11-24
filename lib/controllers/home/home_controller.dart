import 'package:get/get.dart';

import 'package:hive/hive.dart';
import 'package:library_app/models/user_model.dart';

class HomeController extends GetxController {
  late UserModel currentUser;
  @override
  void onInit() {
    super.onInit();
    final box = Hive.box<UserModel>("user");
    final currentUser = box.get("currentUser");

    if (currentUser != null) {
      this.currentUser = currentUser;
    }
  }
}
