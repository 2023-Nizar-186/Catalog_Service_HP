// lib/app/pages/catalog_page.dart

import 'package:flutter/material.dart';
import 'package:get/get.dart';
// Perbaiki impor Controller yang disarankan (menggunakan path relatif)
import '../modules/catalog/controllers/catalog_controller.dart'; 
import '../data/models/product.dart'; 
// Asumsi ProductTile berada di lib/widgets/product_tile.dart
import '../../widgets/product_tile.dart'; 

class CatalogPage extends StatelessWidget { 
  const CatalogPage({super.key});

  @override
  Widget build(BuildContext context) {
    // 1. Ambil Controller (Controller harus sudah diinisialisasi melalui Get.put atau Binding)
    final controller = Get.find<CatalogController>(); 

    return Scaffold(
      appBar: AppBar(title: const Text('Katalog — Smartphones')),
      
      // 2. Gunakan controller.obx() untuk menampilkan status data
      body: controller.obx(
        // === STATUS SUCCESS ===
        (products) {
          // 'products' adalah List<Product> yang sudah berhasil dimuat
          return RefreshIndicator(
            onRefresh: controller.refreshData, // Memanggil fungsi refresh di Controller
            child: LayoutBuilder(builder: (context, constraints) {
              final width = constraints.maxWidth;
              final bool isTablet = width >= 600;
              final horizontalPadding = isTablet ? 24.0 : 8.0;
              
              return ListView.separated(
                padding: EdgeInsets.symmetric(vertical: 8, horizontal: horizontalPadding),
                itemCount: products!.length,
                separatorBuilder: (_, __) => const SizedBox(height: 8),
                itemBuilder: (context, index) {
                  final p = products[index];
                  return ProductTile(product: p);
                },
              );
            }),
          );
        },
        
        // === STATUS LOADING ===
        onLoading: const Center(child: CircularProgressIndicator()),
        
        // === STATUS ERROR ===
        onError: (error) => Center(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('Error memuat data: $error', textAlign: TextAlign.center),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: controller.fetchData, // Mencoba memuat ulang
                  child: const Text('Muat ulang'),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}