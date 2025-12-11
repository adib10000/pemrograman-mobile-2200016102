class Product {
  final String id;
  final String name;
  final String description;
  final double price;
  final double originalPrice;
  final double discount;
  final List<String> images;
  final String category;
  final double rating;
  final int reviewCount;
  final int stock;
  final bool isBestSeller;
  final List<String> colors;
  final List<String> sizes;
  final DateTime createdAt;

  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.originalPrice,
    required this.discount,
    required this.images,
    required this.category,
    required this.rating,
    required this.reviewCount,
    required this.stock,
    required this.isBestSeller,
    required this.colors,
    required this.sizes,
    required this.createdAt,
  });

  double get discountedPrice {
    return price * (1 - discount / 100);
  }

  bool get hasDiscount {
    return discount > 0;
  }

  bool get isInStock {
    return stock > 0;
  }

  Product copyWith({
    String? id,
    String? name,
    String? description,
    double? price,
    double? originalPrice,
    double? discount,
    List<String>? images,
    String? category,
    double? rating,
    int? reviewCount,
    int? stock,
    bool? isBestSeller,
    List<String>? colors,
    List<String>? sizes,
    DateTime? createdAt,
  }) {
    return Product(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      price: price ?? this.price,
      originalPrice: originalPrice ?? this.originalPrice,
      discount: discount ?? this.discount,
      images: images ?? this.images,
      category: category ?? this.category,
      rating: rating ?? this.rating,
      reviewCount: reviewCount ?? this.reviewCount,
      stock: stock ?? this.stock,
      isBestSeller: isBestSeller ?? this.isBestSeller,
      colors: colors ?? this.colors,
      sizes: sizes ?? this.sizes,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}