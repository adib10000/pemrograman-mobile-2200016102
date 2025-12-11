import 'package:shop_mate/models/product.dart';

class Order {
  final String id;
  final String userId;
  final List<OrderItem> items;
  final double subtotal;
  final double shippingCost;
  final double discount;
  final double total;
  final String status;
  final String paymentMethod;
  final String shippingAddress;
  final DateTime createdAt;
  final DateTime? deliveredAt;

  Order({
    required this.id,
    required this.userId,
    required this.items,
    required this.subtotal,
    required this.shippingCost,
    required this.discount,
    required this.total,
    required this.status,
    required this.paymentMethod,
    required this.shippingAddress,
    required this.createdAt,
    this.deliveredAt,
  });

  bool get isDelivered {
    return status == 'delivered';
  }

  bool get isProcessing {
    return status == 'processing';
  }

  bool get isCancelled {
    return status == 'cancelled';
  }
}

class OrderItem {
  final Product product;
  final int quantity;
  final double price;

  OrderItem({
    required this.product,
    required this.quantity,
    required this.price,
  });

  double get total {
    return price * quantity;
  }
}