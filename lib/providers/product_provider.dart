import 'package:flutter/material.dart';
import 'package:shop_mate/models/product.dart';
import 'package:shop_mate/utils/dummy_data.dart';

class ProductProvider extends ChangeNotifier {
  List<Product> _products = [];
  List<Product> _filteredProducts = [];
  String _searchQuery = '';
  String _selectedCategory = '';
  String _sortBy = 'newest'; // newest, price_low, price_high, rating
  double _minPrice = 0;
  double _maxPrice = 999999;
  double _minRating = 0;
  
  List<Product> get products => _filteredProducts;
  List<Product> get allProducts => _products;
  String get searchQuery => _searchQuery;
  String get selectedCategory => _selectedCategory;
  String get sortBy => _sortBy;
  
  ProductProvider() {
    _products = DummyData.products;
    _filteredProducts = List.from(_products);
  }
  
  void loadProducts() {
    _products = DummyData.products;
    _applyFilters();
    notifyListeners();
  }
  
  void searchProducts(String query) {
    _searchQuery = query.toLowerCase();
    _applyFilters();
    notifyListeners();
  }
  
  void filterByCategory(String category) {
    _selectedCategory = category;
    _applyFilters();
    notifyListeners();
  }
  
  void filterByPriceRange(double minPrice, double maxPrice) {
    _minPrice = minPrice;
    _maxPrice = maxPrice;
    _applyFilters();
    notifyListeners();
  }
  
  void filterByRating(double minRating) {
    _minRating = minRating;
    _applyFilters();
    notifyListeners();
  }
  
  void sortProducts(String sortType) {
    _sortBy = sortType;
    _applySorting();
    notifyListeners();
  }
  
  void clearFilters() {
    _searchQuery = '';
    _selectedCategory = '';
    _minPrice = 0;
    _maxPrice = 999999;
    _minRating = 0;
    _sortBy = 'newest';
    _applyFilters();
    notifyListeners();
  }
  
  void _applyFilters() {
    _filteredProducts = _products.where((product) {
      bool matchesSearch = _searchQuery.isEmpty || 
          product.name.toLowerCase().contains(_searchQuery) ||
          product.description.toLowerCase().contains(_searchQuery);
      
      bool matchesCategory = _selectedCategory.isEmpty || 
          product.category == _selectedCategory;
      
      bool matchesPrice = product.discountedPrice >= _minPrice && 
          product.discountedPrice <= _maxPrice;
      
      bool matchesRating = product.rating >= _minRating;
      
      return matchesSearch && matchesCategory && matchesPrice && matchesRating;
    }).toList();
    
    _applySorting();
  }
  
  void _applySorting() {
    switch (_sortBy) {
      case 'price_low':
        _filteredProducts.sort((a, b) => a.discountedPrice.compareTo(b.discountedPrice));
        break;
      case 'price_high':
        _filteredProducts.sort((a, b) => b.discountedPrice.compareTo(a.discountedPrice));
        break;
      case 'rating':
        _filteredProducts.sort((a, b) => b.rating.compareTo(a.rating));
        break;
      case 'newest':
      default:
        _filteredProducts.sort((a, b) => b.createdAt.compareTo(a.createdAt));
        break;
    }
  }
  
  Product? getProductById(String id) {
    try {
      return _products.firstWhere((product) => product.id == id);
    } catch (e) {
      return null;
    }
  }
  
  List<Product> getProductsByCategory(String category) {
    return _products.where((product) => product.category == category).toList();
  }
  
  List<Product> getBestSellers() {
    return _products.where((product) => product.isBestSeller).toList();
  }
  
  List<Product> getRecommendedProducts() {
    return _products.where((product) => product.rating >= 4.0).take(10).toList();
  }
  
  List<Product> getNewArrivals() {
    final now = DateTime.now();
    final sevenDaysAgo = now.subtract(const Duration(days: 7));
    return _products.where((product) => product.createdAt.isAfter(sevenDaysAgo)).toList();
  }
}