import 'package:shop_mate/models/product.dart';
import 'package:shop_mate/models/category.dart';
import 'package:shop_mate/models/user.dart';
import 'package:shop_mate/models/order.dart';

class DummyData {
  // Dummy User
  static final User currentUser = User(
    id: 'user123',
    name: 'John Doe',
    email: 'user@example.com',
    phone: '+1234567890',
    avatar: 'https://randomuser.me/api/portraits/men/1.jpg',
    address: '123 Main Street, New York, NY 10001',
    createdAt: DateTime.now().subtract(const Duration(days: 365)),
    isVerified: true,
  );

  // Dummy Categories
  static final List<Category> categories = [
    Category(
      id: 'electronics',
      name: 'Elektronik',
      icon: '💻',
      image:
          'https://images.unsplash.com/photo-1498049794561-7780e7231661?w=400',
      productCount: 150,
      isPopular: true,
    ),
    Category(
      id: 'fashion',
      name: 'Fashion',
      icon: '👕',
      image:
          'https://images.unsplash.com/photo-1445205170230-053b83016050?w=400',
      productCount: 320,
      isPopular: true,
    ),
    Category(
      id: 'home',
      name: 'Peralatan Rumah',
      icon: '🏠',
      image: 'https://images.unsplash.com/photo-1556909114-f6e7ad7d3136?w=400',
      productCount: 89,
      isPopular: false,
    ),
    Category(
      id: 'accessories',
      name: 'Aksesoris',
      icon: '⌚',
      image:
          'https://images.unsplash.com/photo-1524805444758-089113d48a6d?w=400',
      productCount: 67,
      isPopular: false,
    ),
    Category(
      id: 'sports',
      name: 'Sports',
      icon: '⚽',
      image:
          'https://images.unsplash.com/photo-1571019613454-1cb2f99b2d8b?w=400',
      productCount: 45,
      isPopular: false,
    ),
    Category(
      id: 'health',
      name: 'Kesehatan',
      icon: '💊',
      image:
          'https://images.unsplash.com/photo-1571019613454-1cb2f99b2d8b?w=400',
      productCount: 78,
      isPopular: true,
    ),
  ];

  // Dummy Products
  static final List<Product> products = [
    // Electronics
    Product(
      id: 'prod1',
      name: 'iPhone 15 Pro Max',
      description:
          'iPhone 15 Pro Max dengan chip A17 Pro, kamera 48MP, dan desain titanium premium.',
      price: 18999000,
      originalPrice: 18999000,
      discount: 0,
      images: [
        'https://images.unsplash.com/photo-1542751371-adc38448a05e?w=800',
        'https://images.unsplash.com/photo-1512496015851-a90fb38ba796?w=800',
      ],
      category: 'electronics',
      rating: 4.8,
      reviewCount: 1250,
      stock: 25,
      isBestSeller: true,
      colors: [
        'Natural Titanium',
        'Blue Titanium',
        'White Titanium',
        'Black Titanium'
      ],
      sizes: ['128GB', '256GB', '512GB', '1TB'],
      createdAt: DateTime.now().subtract(const Duration(days: 30)),
    ),
    Product(
      id: 'prod2',
      name: 'MacBook Air M2',
      description:
          'MacBook Air dengan chip M2, performa luar biasa dalam desain ultra-tipis.',
      price: 15999000,
      originalPrice: 17999000,
      discount: 11,
      images: [
        'https://images.unsplash.com/photo-1517336714731-489689fd1ca8?w=400',
        'https://images.unsplash.com/photo-1541807084-5c52b6b3adef?w=400',
      ],
      category: 'electronics',
      rating: 4.9,
      reviewCount: 890,
      stock: 15,
      isBestSeller: true,
      colors: ['Midnight', 'Starlight', 'Space Gray', 'Silver'],
      sizes: ['256GB', '512GB'],
      createdAt: DateTime.now().subtract(const Duration(days: 45)),
    ),
    Product(
      id: 'prod3',
      name: 'Samsung Galaxy S24 Ultra',
      description:
          'Galaxy S24 Ultra dengan S Pen, kamera 200MP, dan AI features.',
      price: 15999000,
      originalPrice: 15999000,
      discount: 0,
      images: [
        'https://images.unsplash.com/photo-1511707171634-5f897ff02aa9?w=400',
        'https://images.unsplash.com/photo-1565849904461-04a58ad377e0?w=400',
      ],
      category: 'electronics',
      rating: 4.7,
      reviewCount: 756,
      stock: 30,
      isBestSeller: false,
      colors: ['Titanium Gray', 'Titanium Black', 'Titanium Violet'],
      sizes: ['256GB', '512GB'],
      createdAt: DateTime.now().subtract(const Duration(days: 60)),
    ),

    // Fashion
    Product(
      id: 'prod4',
      name: 'Nike Air Max 270',
      description:
          'Sepatu Nike Air Max 270 dengan teknologi Air untuk kenyamanan maksimal.',
      price: 1899000,
      originalPrice: 2299000,
      discount: 17,
      images: [
        'https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=400',
        'https://images.unsplash.com/photo-1608231387042-66d1773070a5?w=400',
      ],
      category: 'fashion',
      rating: 4.6,
      reviewCount: 2340,
      stock: 50,
      isBestSeller: true,
      colors: ['Black/White', 'White/Black', 'Gray/Orange'],
      sizes: ['40', '41', '42', '43', '44'],
      createdAt: DateTime.now().subtract(const Duration(days: 20)),
    ),
    Product(
      id: 'prod5',
      name: 'Adidas Ultraboost 22',
      description:
          'Running shoes dengan teknologi Boost untuk energi yang tak tertandingi.',
      price: 2499000,
      originalPrice: 2499000,
      discount: 0,
      images: [
        'https://images.unsplash.com/photo-1606107557195-0e29a4b5b4aa?w=400',
        'https://images.unsplash.com/photo-1600185365488-3f64ac0b00bf?w=400',
      ],
      category: 'fashion',
      rating: 4.5,
      reviewCount: 1876,
      stock: 35,
      isBestSeller: false,
      colors: ['Cloud White', 'Core Black', 'Solar Red'],
      sizes: ['40', '41', '42', '43', '44'],
      createdAt: DateTime.now().subtract(const Duration(days: 40)),
    ),

    // Home
    Product(
      id: 'prod6',
      name: 'Philips Air Fryer HD9252',
      description:
          'Air fryer dengan teknologi Rapid Air untuk masakan sehat tanpa minyak.',
      price: 1299000,
      originalPrice: 1599000,
      discount: 19,
      images: [
        'https://images.unsplash.com/photo-1556909114-f6e7ad7d3136?w=400',
        'https://images.unsplash.com/photo-1585518419750-32438bc89193?w=400',
      ],
      category: 'home',
      rating: 4.4,
      reviewCount: 567,
      stock: 20,
      isBestSeller: true,
      colors: ['Black', 'White'],
      sizes: ['4.1L'],
      createdAt: DateTime.now().subtract(const Duration(days: 25)),
    ),
    Product(
      id: 'prod7',
      name: 'Dyson V15 Detect',
      description: 'Vacuum cleaner cordless dengan laser detection technology.',
      price: 8999000,
      originalPrice: 8999000,
      discount: 0,
      images: [
        'https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=400',
        'https://images.unsplash.com/photo-1585771724684-38269d6639fd?w=400',
      ],
      category: 'home',
      rating: 4.8,
      reviewCount: 234,
      stock: 12,
      isBestSeller: false,
      colors: ['Purple', 'Yellow', 'Red'],
      sizes: ['Standard'],
      createdAt: DateTime.now().subtract(const Duration(days: 50)),
    ),

    // Accessories
    Product(
      id: 'prod8',
      name: 'Apple Watch Series 9',
      description:
          'Smartwatch dengan S9 chip, always-on display, dan advanced health monitoring.',
      price: 5499000,
      originalPrice: 5499000,
      discount: 0,
      images: [
        'https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=400',
        'https://images.unsplash.com/photo-1508685096489-7aacd43bd3b1?w=400',
      ],
      category: 'accessories',
      rating: 4.7,
      reviewCount: 1123,
      stock: 40,
      isBestSeller: true,
      colors: ['Midnight', 'Starlight', 'Silver', 'PRODUCT(RED)'],
      sizes: ['41mm', '45mm'],
      createdAt: DateTime.now().subtract(const Duration(days: 10)),
    ),
    Product(
      id: 'prod9',
      name: 'Ray-Ban Wayfarer',
      description: 'Kacamata hitam ikonik dengan lensa UV protection.',
      price: 1299000,
      originalPrice: 1599000,
      discount: 19,
      images: [
        'https://images.unsplash.com/photo-1574258495973-f010dfbb5371?w=400',
        'https://images.unsplash.com/photo-1511499767150-a48a237f0083?w=400',
      ],
      category: 'accessories',
      rating: 4.5,
      reviewCount: 789,
      stock: 60,
      isBestSeller: false,
      colors: ['Black', 'Tortoise', 'Blue'],
      sizes: ['One Size'],
      createdAt: DateTime.now().subtract(const Duration(days: 35)),
    ),

    // Sports
    Product(
      id: 'prod10',
      name: 'Wilson Tennis Racket',
      description:
          'Professional tennis racket dengan graphite frame dan power technology.',
      price: 1899000,
      originalPrice: 1899000,
      discount: 0,
      images: [
        'https://images.unsplash.com/photo-1622279457486-28f24525f8a9?w=400',
        'https://images.unsplash.com/photo-1571019613454-1cb2f99b2d8b?w=400',
      ],
      category: 'sports',
      rating: 4.6,
      reviewCount: 345,
      stock: 25,
      isBestSeller: true,
      colors: ['Red', 'Blue', 'Black'],
      sizes: ['Grip 2', 'Grip 3', 'Grip 4'],
      createdAt: DateTime.now().subtract(const Duration(days: 15)),
    ),

    // Health
    Product(
      id: 'prod11',
      name: 'Omron Blood Pressure Monitor',
      description:
          'Digital blood pressure monitor dengan accurate readings dan memory storage.',
      price: 899000,
      originalPrice: 999000,
      discount: 10,
      images: [
        'https://images.unsplash.com/photo-1588774069165-17f9a0d3f3c9?w=800',
        'https://images.unsplash.com/photo-1587502536263-3f6a1c8d9f5e?w=800',
      ],
      category: 'health',
      rating: 4.3,
      reviewCount: 456,
      stock: 30,
      isBestSeller: false,
      colors: ['White'],
      sizes: ['One Size'],
      createdAt: DateTime.now().subtract(const Duration(days: 55)),
    ),
    Product(
      id: 'prod12',
      name: 'Forehead Thermometer',
      description:
          'Infrared thermometer untuk pengukuran suhu cepat dan akurat.',
      price: 399000,
      originalPrice: 499000,
      discount: 20,
      images: [
        'https://images.unsplash.com/photo-1584036561566-baf8f5f1b144?w=400',
        'https://images.unsplash.com/photo-1559757175-0eb30cd8c063?w=400',
      ],
      category: 'health',
      rating: 4.2,
      reviewCount: 678,
      stock: 45,
      isBestSeller: true,
      colors: ['White', 'Blue'],
      sizes: ['One Size'],
      createdAt: DateTime.now().subtract(const Duration(days: 5)),
    ),
  ];

  // Dummy Orders
  static final List<Order> orders = [
    Order(
      id: 'ORD-2024-001',
      userId: 'user123',
      items: [
        OrderItem(
          product: products[0],
          quantity: 1,
          price: products[0].discountedPrice,
        ),
        OrderItem(
          product: products[3],
          quantity: 2,
          price: products[3].discountedPrice,
        ),
      ],
      subtotal: 18999000 + (1899000 * 2),
      shippingCost: 50000,
      discount: 1000000,
      total: 18999000 + (1899000 * 2) + 50000 - 1000000,
      status: 'delivered',
      paymentMethod: 'Credit Card',
      shippingAddress: '123 Main Street, New York, NY 10001',
      createdAt: DateTime.now().subtract(const Duration(days: 10)),
      deliveredAt: DateTime.now().subtract(const Duration(days: 5)),
    ),
    Order(
      id: 'ORD-2024-002',
      userId: 'user123',
      items: [
        OrderItem(
          product: products[1],
          quantity: 1,
          price: products[1].discountedPrice,
        ),
      ],
      subtotal: 15999000,
      shippingCost: 0,
      discount: 0,
      total: 15999000,
      status: 'processing',
      paymentMethod: 'PayPal',
      shippingAddress: '123 Main Street, New York, NY 10001',
      createdAt: DateTime.now().subtract(const Duration(days: 2)),
    ),
  ];
}
