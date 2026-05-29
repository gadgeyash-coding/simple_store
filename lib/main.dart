import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:firebase_core/firebase_core.dart';
import 'app/bindings/app_binding.dart';
import 'app/theme/app_theme.dart';
import 'core/constants/app_strings.dart';
import 'presentation/pages/login_page.dart';
import 'presentation/pages/home_page.dart';
import 'presentation/pages/product_details_page.dart';
import 'presentation/pages/cart_page.dart';
import 'presentation/pages/splash_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  try {
    await Firebase.initializeApp(
      options: const FirebaseOptions(
        apiKey: 'AIzaSyC_HiQ3tIfuEjQJntYQYJk73UWPwUaBsWo',
        appId: '1:117580043000:android:5cc6758903ddb3ecb0210d',
        messagingSenderId: '117580043000',
        projectId: 'simple-e-commerce-store-4fe3c',
        storageBucket: 'simple-e-commerce-store-4fe3c.firebasestorage.app',
      ),
    );
  } catch (e) {
    debugPrint('Firebase manual initialization failed: $e');
  }
  
  runApp(const EcommerceApp());
}

class EcommerceApp extends StatelessWidget {
  const EcommerceApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: AppStrings.appName,
      debugShowCheckedModeBanner: false,
      initialBinding: AppBinding(),
      theme: AppTheme.light,
      initialRoute: '/',
      getPages: [
        GetPage(name: '/', page: () => const SplashPage()),
        GetPage(name: '/login', page: () => const LoginPage()),
        GetPage(name: '/home', page: () => const HomePage()),
        GetPage(name: '/product-details', page: () => const ProductDetailsPage()),
        GetPage(name: '/cart', page: () => const CartPage()),
      ],
    );
  }
}
