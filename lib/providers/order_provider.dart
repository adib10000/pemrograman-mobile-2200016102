import 'package:flutter/material.dart';
import 'package:shop_mate/models/order.dart';
import 'package:shop_mate/models/cart_item.dart';
import 'package:shop_mate/utils/dummy_data.dart';

class OrderProvider extends ChangeNotifier {
  final List<Order> _orders = [];
  bool _isLoading = false;
  
  List<Order> get orders => _orders;
  bool get isLoading => _isLoading;
  
  OrderProvider() {
    _orders.addAll(DummyData.orders);
  }
  
  Future<void> createOrder({
    required String userId,
    required List<CartItem> cartItems,
    required double subtotal,
    required double shippingCost,
    required double discount,
    required String paymentMethod,
    required String shippingAddress,
  }) async {
    _isLoading = true;
    notifyListeners();
    
    // Simulate API call
    await Future.delayed(const Duration(seconds: 2));
    
    final orderItems = cartItems.map((cartItem) => OrderItem(
      product: cartItem.product,
      quantity: cartItem.quantity,
      price: cartItem.product.discountedPrice,
    )).toList();
    
    final total = subtotal + shippingCost - discount;
    
    final newOrder = Order(
      id: 'ORD-${DateTime.now().millisecondsSinceEpoch}',
      userId: userId,
      items: orderItems,
      subtotal: subtotal,
      shippingCost: shippingCost,
      discount: discount,
      total: total,
      status: 'processing',
      paymentMethod: paymentMethod,
      shippingAddress: shippingAddress,
      createdAt: DateTime.now(),
    );
    
    _orders.insert(0, newOrder);
    _isLoading = false;
    notifyListeners();
  }
  
  Order? getOrderById(String orderId) {
    try {
      return _orders.firstWhere((order) => order.id == orderId);
    } catch (e) {
      return null;
    }
  }
  
  List<Order> getOrdersByUserId(String userId) {
    return _orders.where((order) => order.userId == userId).toList();
  }
  
  Future<void> updateOrderStatus(String orderId, String newStatus) async {
    final index = _orders.indexWhere((order) => order.id == orderId);
    if (index >= 0) {
      _isLoading = true;
      notifyListeners();
      
      // Simulate API call
      await Future.delayed(const Duration(seconds: 1));
      
      // Create new order with updated status
      final oldOrder = _orders[index];
      _orders[index] = Order(
        id: oldOrder.id,
        userId: oldOrder.userId,
        items: oldOrder.items,
        subtotal: oldOrder.subtotal,
        shippingCost: oldOrder.shippingCost,
        discount: oldOrder.discount,
        total: oldOrder.total,
        status: newStatus,
        paymentMethod: oldOrder.paymentMethod,
        shippingAddress: oldOrder.shippingAddress,
        createdAt: oldOrder.createdAt,
        deliveredAt: newStatus == 'delivered' ? DateTime.now() : oldOrder.deliveredAt,
      );
      
      _isLoading = false;
      notifyListeners();
    }
  }
  
  void addOrder(Order order) {
    _orders.insert(0, order);
    notifyListeners();
  }
}