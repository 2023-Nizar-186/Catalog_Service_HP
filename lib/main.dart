import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'app/pages/home_page.dart';
import 'app/pages/catalog_page.dart';
import 'app/pages/detail_page.dart';

void main() {
  runApp(const CatalogApp());
}

class CatalogApp extends StatelessWidget {
  const CatalogApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Catalog Service Center',
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      themeMode: ThemeMode.system,
      initialRoute: '/',
      getPages: [
        GetPage(name: '/', page: () => const HomePage()),
        GetPage(name: '/catalog', page: () => const CatalogPage()),
        GetPage(name: '/detail', page: () => const DetailPage()),
      ],
    );
  }
}
