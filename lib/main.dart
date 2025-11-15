import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:path_provider/path_provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

// Import Pages
import 'package:catalog_service_hp/app/pages/home_page.dart';
import 'package:catalog_service_hp/app/pages/catalog_page.dart';
import 'package:catalog_service_hp/app/pages/detail_page.dart';

// Import Model (untuk Hive Adapter)
import 'package:catalog_service_hp/app/data/models/product.dart'; 

// Import Controller dan Provider
import 'package:catalog_service_hp/app/data/providers/local_theme_provider.dart'; 
import 'package:catalog_service_hp/app/modules/settings/controllers/theme_controller.dart'; 
import 'package:catalog_service_hp/app/modules/auth/controllers/auth_controller.dart'; 
// Import Binding Baru
import 'package:catalog_service_hp/app/modules/catalog/bindings/catalog_binding.dart'; 

void main() async { 
  WidgetsFlutterBinding.ensureInitialized();
  
  // ===============================================
  // 1. INISIALISASI PROVIDER (WAJIB AWAIT)
  // ===============================================
  await Supabase.initialize(
    url: 'YOUR_SUPABASE_URL', 
    anonKey: 'YOUR_SUPABASE_ANON_KEY', 
  );
  await LocalThemeProvider.init(); 
  
  // INISIALISASI HIVE
  final appDocumentDir = await getApplicationDocumentsDirectory();
  await Hive.initFlutter(appDocumentDir.path);
  // Daftarkan semua Hive Adapters
  Hive.registerAdapter(ProductAdapter()); 
  // Pastikan Anda juga punya FavoriteModelAdapter terdaftar di sini jika ada

  // ===============================================
  // 2. DAFTARKAN CONTROLLER GLOBAL (HANYA YANG BENAR-BENAR GLOBAL)
  // CatalogController dihapus dari sini dan dipindahkan ke Binding
  // ===============================================
  Get.put(ThemeController()); 
  Get.put(AuthController());

  runApp(const CatalogApp());
}

class CatalogApp extends StatelessWidget {
  const CatalogApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeController = Get.find<ThemeController>();
    
    return Obx(() => GetMaterialApp(
      title: 'Catalog Service Center',
      theme: ThemeData.light(useMaterial3: true),
      darkTheme: ThemeData.dark(useMaterial3: true),
      themeMode: themeController.isDarkMode.value ? ThemeMode.dark : ThemeMode.light, 
      initialRoute: '/',
      getPages: [
        // Rute utama tidak memuat Controller berat
        GetPage(name: '/', page: () => const HomePage()),
        
        // Rute Katalog menggunakan Binding untuk memuat Controller
        GetPage(
          name: '/catalog', 
          page: () => const CatalogPage(),
          binding: CatalogBinding(), // <<< INI SOLUSI ERROR NOT FOUND
        ),
        GetPage(name: '/detail', page: () => const DetailPage()),
        // Tambahkan rute login jika diperlukan
        // GetPage(name: '/login', page: () => const LoginPage()), 
      ],
    ));
  }
}