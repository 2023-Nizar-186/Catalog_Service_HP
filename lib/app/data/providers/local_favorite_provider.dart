// lib/app/data/providers/local_favorite_provider.dart

import 'package:hive_flutter/hive_flutter.dart';
import '../models/favorite_model.dart';
import 'package:collection/collection.dart'; // Untuk firstWhereOrNull

class LocalFavoriteProvider {
  static const String _favoriteBoxName = 'favoriteBox';

  Future<Box<FavoriteModel>> _openBox() async {
    return await Hive.openBox<FavoriteModel>(_favoriteBoxName);
  }

  Future<void> addFavorite(FavoriteModel favorite) async {
    final box = await _openBox();
    await box.add(favorite); 
  }

  Future<void> removeFavorite(int productId) async {
    final box = await _openBox();
    final itemToRemove = box.values.firstWhereOrNull(
      (item) => item.productId == productId,
    );
    if (itemToRemove != null) {
      await itemToRemove.delete(); 
    }
  }

  Future<List<FavoriteModel>> getFavorites() async {
    final box = await _openBox();
    return box.values.toList();
  }
}