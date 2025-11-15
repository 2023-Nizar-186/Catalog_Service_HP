// lib/pages/detail_page.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../data/models/product.dart';

class DetailPage extends StatelessWidget {
  const DetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    final arg = Get.arguments;
    final Product? product = arg is Product ? arg : null;

    if (product == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Detail')),
        body: const Center(child: Text('Data produk tidak tersedia')),
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text(product.title)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (product.images.isNotEmpty)
              SizedBox(
                height: 220,
                child: PageView(
                  children: product.images.map((src) {
                    return ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.network(src, fit: BoxFit.cover, width: double.infinity, errorBuilder: (c, e, s) => Container(color: Colors.grey[200], child: const Icon(Icons.broken_image))),
                    );
                  }).toList(),
                ),
              )
            else
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(product.thumbnail, height: 220, width: double.infinity, fit: BoxFit.cover, errorBuilder: (c, e, s) => Container(height:220, color: Colors.grey[200],child: const Icon(Icons.broken_image))),
              ),
            const SizedBox(height: 16),
            Text(product.brand.toUpperCase(), style: Theme.of(context).textTheme.labelLarge),
            const SizedBox(height: 8),
            Text(product.title, style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 8),
            Text('Rp ${product.price}', style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: 12),
            Text(product.description),
            const SizedBox(height: 20),
            Row(
              children: [
                ElevatedButton.icon(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Fitur telepon belum tersedia')));
                  },
                  icon: const Icon(Icons.call),
                  label: const Text('Telepon'),
                ),
                const SizedBox(width: 12),
                OutlinedButton.icon(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Buka di Maps belum tersedia')));
                  },
                  icon: const Icon(Icons.map),
                  label: const Text('Maps'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
