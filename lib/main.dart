import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shop_mate/providers/auth_provider.dart';
import 'package:shop_mate/providers/cart_provider.dart';
import 'package:shop_mate/providers/order_provider.dart';
import 'package:shop_mate/providers/product_provider.dart';
import 'package:shop_mate/providers/wishlist_provider.dart';
import 'package:shop_mate/screens/auth/login_screen.dart';
import 'package:shop_mate/screens/home/home_screen.dart';
import 'package:shop_mate/screens/onboarding/onboarding_screen.dart';
import 'package:shop_mate/screens/splash/splash_screen.dart';
import 'package:shop_mate/screens/catalog/catalog_screen.dart'
    as catalog_screen;
import 'package:shop_mate/screens/cart/cart_screen.dart' as cart_screen;
import 'package:shop_mate/screens/wishlist/wishlist_screen.dart'
    as wishlist_screen;
import 'package:shop_mate/screens/profile/profile_screen.dart'
    as profile_screen;
import 'package:shop_mate/screens/checkout/checkout_screen.dart'
    as checkout_screen;
import 'package:shop_mate/screens/settings/settings_screen.dart'
    as settings_screen;
import 'package:shop_mate/utils/theme.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => ProductProvider()),
        ChangeNotifierProvider(create: (_) => CartProvider()),
        ChangeNotifierProvider(create: (_) => WishlistProvider()),
        ChangeNotifierProvider(create: (_) => OrderProvider()),
      ],
      child: Consumer<AuthProvider>(
        builder: (context, authProvider, child) {
          return MaterialApp(
            title: 'ShopMate',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: ThemeMode.light, // You can add theme switching later
            home: const SplashScreen(),
            routes: {
              '/splash': (context) => const SplashScreen(),
              '/onboarding': (context) => const OnboardingScreen(),
              '/login': (context) => const LoginScreen(),
              '/register': (context) =>
                  const LoginScreen(), // Will create register screen
              '/home': (context) => const HomeScreen(),
              '/catalog': (context) => const catalog_screen.CatalogScreen(),
              '/cart': (context) => const cart_screen.CartScreen(),
              '/wishlist': (context) => const wishlist_screen.WishlistScreen(),
              '/profile': (context) => const profile_screen.ProfileScreen(),
              '/checkout': (context) => const checkout_screen.CheckoutScreen(),
              '/settings': (context) => const settings_screen.SettingsScreen(),
            },
          );
        },
      ),
    );
  }
}
