class Category {
  final String id;
  final String name;
  final String icon;
  final String image;
  final int productCount;
  final bool isPopular;

  Category({
    required this.id,
    required this.name,
    required this.icon,
    required this.image,
    required this.productCount,
    required this.isPopular,
  });

  Category copyWith({
    String? id,
    String? name,
    String? icon,
    String? image,
    int? productCount,
    bool? isPopular,
  }) {
    return Category(
      id: id ?? this.id,
      name: name ?? this.name,
      icon: icon ?? this.icon,
      image: image ?? this.image,
      productCount: productCount ?? this.productCount,
      isPopular: isPopular ?? this.isPopular,
    );
  }
}