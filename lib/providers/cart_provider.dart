import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shop_mate/models/cart_item.dart';
import 'package:shop_mate/models/product.dart';
import 'package:shop_mate/providers/product_provider.dart';

class CartProvider extends ChangeNotifier {
  final List<CartItem> _cartItems = [];

  List<CartItem> get cartItems => _cartItems;

  int get itemCount => _cartItems.length;

  double get totalPrice {
    return _cartItems.fold(0.0, (sum, item) => sum + item.totalPrice);
  }

  void addItem(Product product, int quantity, {String? color, String? size}) {
    final existingIndex = _cartItems.indexWhere((item) =>
        item.product.id == product.id &&
        item.selectedColor == color &&
        item.selectedSize == size);

    if (existingIndex >= 0) {
      _cartItems[existingIndex].quantity += quantity;
    } else {
      _cartItems.add(CartItem(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        product: product,
        quantity: quantity,
        selectedColor: color,
        selectedSize: size,
      ));
    }

    notifyListeners();
    saveToPrefs();
  }

  void removeItem(String cartItemId) {
    _cartItems.removeWhere((item) => item.id == cartItemId);
    notifyListeners();
    saveToPrefs();
  }

  void updateQuantity(String cartItemId, int newQuantity) {
    if (newQuantity <= 0) {
      removeItem(cartItemId);
      return;
    }

    final index = _cartItems.indexWhere((item) => item.id == cartItemId);
    if (index >= 0) {
      _cartItems[index].quantity = newQuantity;
      notifyListeners();
      saveToPrefs();
    }
  }

  void clearCart() {
    _cartItems.clear();
    notifyListeners();
    saveToPrefs();
  }

  bool isInCart(String productId) {
    return _cartItems.any((item) => item.product.id == productId);
  }

  int getItemQuantity(String productId) {
    final item = _cartItems.firstWhere(
      (item) => item.product.id == productId,
      orElse: () => CartItem(
          id: '',
          product: Product(
            id: '',
            name: '',
            description: '',
            price: 0,
            originalPrice: 0,
            discount: 0,
            images: [],
            category: '',
            rating: 0,
            reviewCount: 0,
            stock: 0,
            isBestSeller: false,
            colors: [],
            sizes: [],
            createdAt: DateTime.now(),
          ),
          quantity: 0),
    );
    return item.quantity;
  }

  // Persistence
  Future<void> saveToPrefs() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final data = _cartItems
          .map((item) => {
                'id': item.id,
                'productId': item.product.id,
                'quantity': item.quantity,
                'selectedColor': item.selectedColor,
                'selectedSize': item.selectedSize,
              })
          .toList();
      await prefs.setString('cart_items', jsonEncode(data));
    } catch (_) {}
  }

  Future<void> loadFromPrefs(ProductProvider productProvider) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      if (!prefs.containsKey('cart_items')) return;
      final raw = prefs.getString('cart_items');
      if (raw == null || raw.isEmpty) return;
      final List<dynamic> data = jsonDecode(raw);
      _cartItems.clear();
      for (final entry in data) {
        final productId = entry['productId'] as String?;
        final product = productId == null
            ? null
            : productProvider.getProductById(productId);
        if (product == null) continue; // skip missing products
        _cartItems.add(CartItem(
          id: entry['id'] as String? ??
              DateTime.now().millisecondsSinceEpoch.toString(),
          product: product,
          quantity: (entry['quantity'] as int?) ?? 1,
          selectedColor: entry['selectedColor'] as String?,
          selectedSize: entry['selectedSize'] as String?,
        ));
      }
      notifyListeners();
    } catch (_) {}
  }
}
