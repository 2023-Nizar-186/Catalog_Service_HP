import 'package:get/get.dart';
import '../controllers/catalog_controller.dart';

class CatalogBinding implements Bindings {
  @override
  void dependencies() {
    // Controller ini akan dibuat HANYA saat /catalog dipanggil
    Get.lazyPut<CatalogController>(() => CatalogController());
  }
}