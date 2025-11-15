// lib/app/modules/catalog/controllers/catalog_controller.dart

import 'package:get/get.dart';
import '../../../data/models/product.dart';
import '../../../data/providers/local_data_provider.dart';
import '../../../data/services/api_service.dart';

class CatalogController extends GetxController with StateMixin<List<Product>> {
  final ApiService _apiService = ApiService(); 
  final LocalDataProvider _localProvider = LocalDataProvider();

  @override
  void onInit() {
    super.onInit();
    fetchData(); 
  }

  void fetchData() async {
    final cachedData = _localProvider.getCachedProducts();
    
    if (cachedData.isNotEmpty) {
      change(cachedData, status: RxStatus.success()); // Tampilkan cache
    } else {
      change(null, status: RxStatus.loading()); // Tampilkan loading
    }

    try {
      final apiData = await _apiService.fetchSmartphones(); 
      await _localProvider.cacheProducts(apiData); // Simpan ke Hive
      
      change(apiData, status: RxStatus.success()); // Update dengan data API
    } catch (e) {
      if (cachedData.isEmpty) {
         change(null, status: RxStatus.error('Gagal memuat data & cache kosong: $e'));
      } else {
          Get.snackbar('Perhatian', 'Gagal update data dari server. Menampilkan data offline.', snackPosition: SnackPosition.BOTTOM);
      }
    }
  }

  Future<void> refreshData() async {
    fetchData(); 
  }
}