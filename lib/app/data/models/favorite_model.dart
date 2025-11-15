// lib/app/data/models/favorite_model.dart

import 'package:hive_flutter/hive_flutter.dart';
part 'favorite_model.g.dart'; 

@HiveType(typeId: 1) // TypeId harus unik (misalnya 1)
class FavoriteModel extends HiveObject { 
  @HiveField(0) final int productId; // Kunci relasi ke Product
  @HiveField(1) final String title; 
  
  FavoriteModel({
    required this.productId,
    required this.title,
  });
}
// 🚨 INGAT: Setelah ini, jalankan flutter packages pub run build_runner build