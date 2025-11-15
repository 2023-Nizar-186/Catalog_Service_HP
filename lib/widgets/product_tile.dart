// lib/widgets/product_tile.dart

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../app/data/models/product.dart';

// --- PERBAIKAN: TAMBAHKAN IMPOR CONTROLLER FAVORIT ---
// Asumsi path controller Anda
import '../app/modules/favorite/controllers/favorite_controller.dart'; 

class ProductTile extends StatefulWidget {
  final Product product;
  const ProductTile({super.key, required this.product});

  @override
  State<ProductTile> createState() => _ProductTileState();
}

class _ProductTileState extends State<ProductTile> {
  // Ambil Controller Favorit di State (seharusnya sudah di-put/lazyPut di main.dart)
  // Get.find() di widget build/initState adalah praktik umum GetX
  late final FavoriteController favController;

  @override
  void initState() {
    super.initState();
    // Inisialisasi controller di initState
    favController = Get.find<FavoriteController>(); 
  }

  bool _pressed = false;

  void _openDetail() async {
    setState(() => _pressed = true);
    await Future.delayed(const Duration(milliseconds: 140));
    Get.toNamed('/detail', arguments: widget.product);
    if (mounted) setState(() => _pressed = false);
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final titleStyle = width >= 600
        ? Theme.of(context).textTheme.titleLarge
        : Theme.of(context).textTheme.titleMedium;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 160),
      curve: Curves.easeOut,
      transform: Matrix4.identity()..scale(_pressed ? 0.985 : 1.0),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(10),
        boxShadow: _pressed
            ? []
            : [
                BoxShadow(
                  color: Colors.black.withOpacity(0.04),
                  blurRadius: 6,
                  offset: const Offset(0, 2),
                )
              ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(10),
          onTap: _openDetail,
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.network(
                    widget.product.thumbnail,
                    width: 84,
                    height: 84,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stack) => Container(
                      width: 84,
                      height: 84,
                      color: Colors.grey[200],
                      child: const Icon(Icons.broken_image),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(widget.product.title, style: titleStyle, maxLines: 2, overflow: TextOverflow.ellipsis),
                      const SizedBox(height: 6),
                      Text(widget.product.brand, style: Theme.of(context).textTheme.bodySmall),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Text('Rp ${widget.product.price}', style: Theme.of(context).textTheme.titleMedium),
                          const Spacer(),
                          
                          // --- PERBAIKAN: TOMBOL FAVORIT REAKTIF ---
                          // 1. Obx: Mendengarkan perubahan di FavoriteController
                          Obx(() => IconButton(
                            icon: Icon(
                              // 2. Cek status favorit melalui Controller
                              favController.isProductFavorite(widget.product.id)
                                ? Icons.favorite // Jika sudah favorit
                                : Icons.favorite_border, // Jika belum
                            ),
                            color: favController.isProductFavorite(widget.product.id) ? Colors.red : Colors.grey,
                            onPressed: () {
                              // 3. Panggil logic toggle saat tombol ditekan
                              favController.toggleFavorite(widget.product);
                            },
                          )),
                          // --- AKHIR TOMBOL FAVORIT ---
                          
                          // const Icon(Icons.chevron_right), // Icon ini dihapus/diganti
                        ],
                      )
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}