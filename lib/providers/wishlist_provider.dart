import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shop_mate/models/product.dart';
import 'package:shop_mate/providers/product_provider.dart';

class WishlistProvider extends ChangeNotifier {
  final List<Product> _wishlistItems = [];

  List<Product> get wishlistItems => _wishlistItems;

  int get itemCount => _wishlistItems.length;

  void addToWishlist(Product product) {
    if (!_wishlistItems.any((item) => item.id == product.id)) {
      _wishlistItems.add(product);
      notifyListeners();
      saveToPrefs();
    }
  }

  void removeFromWishlist(String productId) {
    _wishlistItems.removeWhere((item) => item.id == productId);
    notifyListeners();
    saveToPrefs();
  }

  void toggleWishlist(Product product) {
    if (isInWishlist(product.id)) {
      removeFromWishlist(product.id);
    } else {
      addToWishlist(product);
    }
  }

  bool isInWishlist(String productId) {
    return _wishlistItems.any((item) => item.id == productId);
  }

  void clearWishlist() {
    _wishlistItems.clear();
    notifyListeners();
    saveToPrefs();
  }

  // Persistence
  Future<void> saveToPrefs() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final ids = _wishlistItems.map((p) => p.id).toList();
      await prefs.setString('wishlist_items', jsonEncode(ids));
    } catch (_) {}
  }

  Future<void> loadFromPrefs(ProductProvider productProvider) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      if (!prefs.containsKey('wishlist_items')) return;
      final raw = prefs.getString('wishlist_items');
      if (raw == null || raw.isEmpty) return;
      final List<dynamic> ids = jsonDecode(raw);
      _wishlistItems.clear();
      for (final id in ids) {
        final prod = productProvider.getProductById(id as String);
        if (prod != null) _wishlistItems.add(prod);
      }
      notifyListeners();
    } catch (_) {}
  }
}
