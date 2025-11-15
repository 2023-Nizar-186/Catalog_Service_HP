// lib/services/api_service.dart
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/product.dart';

class ApiService {
  static const String _base = 'https://dummyjson.com';

  static Future<List<Product>> fetchSmartphones() async {
    final uri = Uri.parse('$_base/products/category/smartphones');
    final resp = await http.get(uri);

    if (resp.statusCode == 200) {
      final Map<String, dynamic> jsonBody = json.decode(resp.body);
      final List<dynamic> productsJson = jsonBody['products'] ?? [];
      return productsJson
          .map((p) => Product.fromJson(p as Map<String, dynamic>))
          .toList();
    } else {
      throw Exception('Failed to load products: ${resp.statusCode}');
    }
  }
}
