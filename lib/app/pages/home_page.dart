import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Catalog Service Center')),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isWide = constraints.maxWidth >= 600;
          return Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Kategori', style: Theme.of(context).textTheme.headlineSmall),
                const SizedBox(height: 12),
                Card(
                  child: ListTile(
                    leading: const Icon(Icons.smartphone),
                    title: const Text('Smartphones'),
                    subtitle: const Text('Katalog hp bekas(DummyJSON)'),
                    trailing: ElevatedButton(
                      onPressed: () => Get.toNamed('/catalog'),
                      child: const Text('Lihat'),
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                Text('Aplikasi ini diikembangkan oleh', style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 8),
                Text(
                  isWide
                      ? 'Kelompok 10'
                      : 'Afllah Abdi Pratomo (202310370311198)\n'
                        'Revaldo Ramadana (202310370311202)\n'
                        'Wirsan Wijoyo (202310370311193)\n'
                        'Ahmad Nizar Rusdiawan (202310370311186)',
                  textAlign: TextAlign.left,
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
