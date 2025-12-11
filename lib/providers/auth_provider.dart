import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shop_mate/models/user.dart';
import 'package:shop_mate/utils/dummy_data.dart';

class AuthProvider extends ChangeNotifier {
  User? _user;
  bool _isLoading = false;
  String? _error;

  User? get user => _user;
  User? get currentUser => _user;
  bool get isLoading => _isLoading;
  String? get error => _error;
  bool get isAuthenticated => _user != null;

  Future<bool> login(String email, String password) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    // Simulate API call
    await Future.delayed(const Duration(seconds: 2));

    // Simple validation (in real app, this would be API call)
    if (email == 'user@example.com' && password == 'password123') {
      _user = DummyData.currentUser;
      _isLoading = false;
      notifyListeners();
      saveToPrefs();
      return true;
    } else {
      _error = 'Invalid email or password';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<bool> register(String name, String email, String password) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    // Simulate API call
    await Future.delayed(const Duration(seconds: 2));

    // Simple validation
    if (email.isNotEmpty && password.length >= 6) {
      _user = User(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        name: name,
        email: email,
        createdAt: DateTime.now(),
        isVerified: false,
      );
      _isLoading = false;
      notifyListeners();
      saveToPrefs();
      return true;
    } else {
      _error = 'Registration failed. Please check your input.';
      _isLoading = false;
      notifyListeners();
      saveToPrefs();
      return false;
    }
  }

  Future<void> logout() async {
    _isLoading = true;
    notifyListeners();

    // Simulate API call
    await Future.delayed(const Duration(seconds: 1));

    _user = null;
    _isLoading = false;
    notifyListeners();
    saveToPrefs();
  }

  Future<bool> forgotPassword(String email) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    // Simulate API call
    await Future.delayed(const Duration(seconds: 2));

    _isLoading = false;
    notifyListeners();
    saveToPrefs();

    // Always return true for demo (in real app, would send email)
    return true;
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }

  Future<void> updateProfile(
      {String? name, String? phone, String? address}) async {
    if (_user != null) {
      _user = _user!.copyWith(
        name: name,
        phone: phone,
        address: address,
      );
      notifyListeners();
      saveToPrefs();
    }
  }

  // Persistence
  Future<void> saveToPrefs() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      if (_user == null) {
        await prefs.remove('user');
        return;
      }
      final map = {
        'id': _user!.id,
        'name': _user!.name,
        'email': _user!.email,
        'phone': _user!.phone,
        'avatar': _user!.avatar,
        'address': _user!.address,
        'createdAt': _user!.createdAt.toIso8601String(),
        'isVerified': _user!.isVerified,
      };
      await prefs.setString('user', jsonEncode(map));
    } catch (_) {}
  }

  Future<void> loadFromPrefs() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      if (!prefs.containsKey('user')) return;
      final raw = prefs.getString('user');
      if (raw == null || raw.isEmpty) return;
      final Map<String, dynamic> map = jsonDecode(raw);
      _user = User(
        id: map['id'] as String,
        name: map['name'] as String,
        email: map['email'] as String,
        phone: map['phone'] as String?,
        avatar: map['avatar'] as String?,
        address: map['address'] as String?,
        createdAt: DateTime.parse(map['createdAt'] as String),
        isVerified: map['isVerified'] as bool? ?? false,
      );
      notifyListeners();
    } catch (_) {}
  }
}
