// lib/app/modules/favorite/controllers/favorite_controller.dart

import 'package:get/get.dart';
import '../../../data/models/product.dart';
import '../../../data/models/favorite_model.dart';
import '../../../data/providers/local_favorite_provider.dart';

class FavoriteController extends GetxController {
  final LocalFavoriteProvider _provider = LocalFavoriteProvider();
  final RxList<FavoriteModel> favorites = <FavoriteModel>[].obs; 

  @override
  void onInit() {
    loadFavorites(); 
    super.onInit();
  }

  Future<void> loadFavorites() async {
    final list = await _provider.getFavorites();
    favorites.assignAll(list); 
  }

  void toggleFavorite(Product product) async {
    final isFav = isProductFavorite(product.id);
    if (isFav) {
      await _provider.removeFavorite(product.id);
    } else {
      final newFav = FavoriteModel(
        productId: product.id,
        title: product.title,
      );
      await _provider.addFavorite(newFav);
    }
    await loadFavorites(); // Muat ulang state untuk UI
    Get.snackbar('Favorit', isFav ? 'Dihapus dari favorit.' : 'Ditambahkan ke favorit.', snackPosition: SnackPosition.BOTTOM);
  }

  bool isProductFavorite(int productId) {
    return favorites.any((item) => item.productId == productId);
  }
}