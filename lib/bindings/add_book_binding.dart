import 'package:get/get.dart';
import 'package:library_app/controllers/book_controller.dart';
import 'package:library_app/controllers/home/home_controller.dart';

class AddBookBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(HomeController());
    Get.put(BookController());
  }
}
