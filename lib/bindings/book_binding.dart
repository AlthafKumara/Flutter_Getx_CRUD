import 'package:get/get.dart';
import 'package:library_app/controllers/book_controller.dart';
import 'package:library_app/controllers/home/home_controller.dart';

class BookBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(BookController());
  }
}
