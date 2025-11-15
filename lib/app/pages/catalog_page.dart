// lib/pages/catalog_page.dart
import 'package:flutter/material.dart';
import '../data/models/product.dart';
import '../data/services/api_service.dart';
import '../../widgets/product_tile.dart';

class CatalogPage extends StatefulWidget {
  const CatalogPage({super.key});

  @override
  State<CatalogPage> createState() => _CatalogPageState();
}

class _CatalogPageState extends State<CatalogPage> {
  late Future<List<Product>> _futureProducts;

  @override
  void initState() {
    super.initState();
    _futureProducts = ApiService.fetchSmartphones();
  }

  Future<void> _refresh() async {
    setState(() {
      _futureProducts = ApiService.fetchSmartphones();
    });
    await _futureProducts;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Katalog — Smartphones')),
      body: FutureBuilder<List<Product>>(
        future: _futureProducts,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text('Error: ${snapshot.error}', textAlign: TextAlign.center),
                    const SizedBox(height: 12),
                    ElevatedButton(
                      onPressed: _refresh,
                      child: const Text('Muat ulang'),
                    )
                  ],
                ),
              ),
            );
          } else {
            final products = snapshot.data ?? [];
            return RefreshIndicator(
              onRefresh: _refresh,
              child: LayoutBuilder(builder: (context, constraints) {
                final width = constraints.maxWidth;
                final bool isTablet = width >= 600;
                final horizontalPadding = isTablet ? 24.0 : 8.0;
                return ListView.separated(
                  padding: EdgeInsets.symmetric(vertical: 8, horizontal: horizontalPadding),
                  itemCount: products.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 8),
                  itemBuilder: (context, index) {
                    final p = products[index];
                    return ProductTile(product: p);
                  },
                );
              }),
            );
          }
        },
      ),
    );
  }
}
