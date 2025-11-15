// lib/app/data/models/product.dart

import 'package:hive_flutter/hive_flutter.dart';

// JANGAN LUPA menjalankan: flutter packages pub run build_runner build
part 'product.g.dart'; 

@HiveType(typeId: 0) // typeId harus unik
class Product extends HiveObject { // Diubah menjadi extends HiveObject
  @HiveField(0) final int id;
  @HiveField(1) final String title;
  @HiveField(2) final String description;
  @HiveField(3) final num price;
  @HiveField(4) final String brand;
  @HiveField(5) final String thumbnail;
  @HiveField(6) final List<String> images;

  Product({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.brand,
    required this.thumbnail,
    required this.images,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] as int,
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      price: json['price'] ?? 0,
      brand: json['brand'] ?? '',
      thumbnail: json['thumbnail'] ?? '',
      images: (json['images'] as List<dynamic>?)
          ?.map((e) => e.toString())
          .toList() ??
          [],
    );
  }
}