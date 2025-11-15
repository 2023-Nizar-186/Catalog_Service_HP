// lib/app/data/providers/local_data_provider.dart (Hive)

import 'package:hive_flutter/hive_flutter.dart';
import '../models/product.dart';

class LocalDataProvider {
  static const String _productBoxName = 'productBox';

  Future<Box<Product>> _openProductBox() async {
    return await Hive.openBox<Product>(_productBoxName);
  }

  Future<void> cacheProducts(List<Product> products) async {
    final box = await _openProductBox();
    await box.clear(); 
    for (var p in products) {
      await box.put(p.id, p); 
    }
  }
  List<Product> getCachedProducts() => Hive.box<Product>(_productBoxName).values.toList();
}