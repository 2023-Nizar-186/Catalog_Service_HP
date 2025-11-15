// lib/main.dart

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:path_provider/path_provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

// Import Pages (Pastikan path ke pages Anda benar)
import 'package:catalog_service_hp/app/pages/home_page.dart';
import 'package:catalog_service_hp/app/pages/catalog_page.dart';
import 'package:catalog_service_hp/app/pages/detail_page.dart';

// Import Model (WAJIB agar ProductAdapter dapat ditemukan)
import 'package:catalog_service_hp/app/data/models/product.dart'; // <<< FIX KRITIS

// Import Controller dan Provider (Tambahan untuk tugas Anda)
import 'package:catalog_service_hp/app/data/providers/local_theme_provider.dart'; 
import 'package:catalog_service_hp/app/modules/settings/controllers/theme_controller.dart'; 
import 'package:catalog_service_hp/app/modules/auth/controllers/auth_controller.dart'; 
import 'package:catalog_service_hp/app/modules/catalog/controllers/catalog_controller.dart'; 


void main() async { 
  // Pastikan binding siap sebelum memanggil async init
  WidgetsFlutterBinding.ensureInitialized();
  
  // ===============================================
  // 1. INISIALISASI STORAGE/PROVIDER (WAJIB AWAIT)
  // ===============================================
  
  // A. SUPABASE (Cloud)
  await Supabase.initialize(
    url: 'YOUR_SUPABASE_URL', 
    anonKey: 'YOUR_SUPABASE_ANON_KEY', 
  );

  // B. SHARED_PREFERENCES
  await LocalThemeProvider.init(); 
  
  // C. HIVE (Lokal Terstruktur)
  final appDocumentDir = await getApplicationDocumentsDirectory();
  await Hive.initFlutter(appDocumentDir.path);
  
  // Daftarkan Hive Adapter (Membutuhkan ProductAdapter yang digenerate)
  // Karena ProductAdapter adalah bagian dari Product, mengimpor Product sudah cukup.
  Hive.registerAdapter(ProductAdapter()); 
  
  // ===============================================
  // 2. DAFTARKAN CONTROLLER GLOBAL (GET.PUT/LAZYPUT)
  // ===============================================
  
  // Controller di-put secara global agar bisa diakses di mana saja
  Get.put(ThemeController()); 
  Get.put(AuthController());
  // CatalogController menggunakan lazyPut karena ia melakukan fetch data berat
  Get.lazyPut(() => CatalogController()); 
  
  runApp(const CatalogApp());
}

class CatalogApp extends StatelessWidget {
  const CatalogApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Ambil ThemeController untuk tema reaktif
    final themeController = Get.find<ThemeController>();
    
    // Gunakan Obx untuk mendengarkan perubahan state tema
    return Obx(() => GetMaterialApp(
      title: 'Catalog Service Center',
      theme: ThemeData.light(useMaterial3: true),
      darkTheme: ThemeData.dark(useMaterial3: true),
      // Tema akan diperbarui secara reaktif
      themeMode: themeController.isDarkMode.value ? ThemeMode.dark : ThemeMode.light, 
      initialRoute: '/',
      getPages: [
        GetPage(name: '/', page: () => const HomePage()),
        GetPage(name: '/catalog', page: () => const CatalogPage()),
        GetPage(name: '/detail', page: () => const DetailPage()),
      ],
    ));
  }
}