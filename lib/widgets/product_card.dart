import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shop_mate/models/product.dart';
import 'package:shop_mate/providers/cart_provider.dart';
import 'package:shop_mate/providers/wishlist_provider.dart';

class ProductCard extends StatelessWidget {
  final Product product;
  final double? width;
  final bool showAddToCart;
  final VoidCallback? onTap;

  const ProductCard({
    super.key,
    required this.product,
    this.width,
    this.showAddToCart = true,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final cartProvider = Provider.of<CartProvider>(context);
    final wishlistProvider = Provider.of<WishlistProvider>(context);

    return InkWell(
      onTap: onTap,
      child: SizedBox(
        width: width,
        child: Card(
          elevation: 6,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          margin: EdgeInsets.zero,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Image area with fixed aspect ratio and robust loading
              ClipRRect(
                borderRadius:
                    const BorderRadius.vertical(top: Radius.circular(14)),
                child: AspectRatio(
                  aspectRatio: 4 / 3,
                  child: Stack(
                    children: [
                      Positioned.fill(
                        child: Image.network(
                          product.images.isNotEmpty ? product.images[0] : '',
                          fit: BoxFit.cover,
                          loadingBuilder: (context, child, progress) {
                            if (progress == null) return child;
                            return Container(
                              color: Colors.grey[100],
                              child: const Center(
                                  child: CircularProgressIndicator(
                                      strokeWidth: 2)),
                            );
                          },
                          errorBuilder: (context, error, stackTrace) =>
                              Container(
                            color: Colors.grey[200],
                            child: const Center(
                                child: Icon(Icons.broken_image,
                                    size: 40, color: Colors.grey)),
                          ),
                        ),
                      ),

                      // Discount badge
                      if (product.hasDiscount)
                        Positioned(
                          top: 10,
                          left: 10,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                                color: Colors.red.shade700,
                                borderRadius: BorderRadius.circular(8)),
                            child: Text('${product.discount}% OFF',
                                style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700)),
                          ),
                        ),

                      // Wishlist icon
                      Positioned(
                        top: 10,
                        right: 10,
                        child: GestureDetector(
                          onTap: () => wishlistProvider.toggleWishlist(product),
                          child: Container(
                            decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.95),
                                shape: BoxShape.circle),
                            padding: const EdgeInsets.all(6),
                            child: Icon(
                              wishlistProvider.isInWishlist(product.id)
                                  ? Icons.favorite
                                  : Icons.favorite_border,
                              color: wishlistProvider.isInWishlist(product.id)
                                  ? Colors.red
                                  : Colors.grey[800],
                              size: 20,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Content
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Title
                    Text(
                      product.name,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          height: 1.18),
                    ),
                    const SizedBox(height: 8),

                    // Rating and reviews
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 6, vertical: 4),
                          decoration: BoxDecoration(
                              color: Colors.green.shade700,
                              borderRadius: BorderRadius.circular(6)),
                          child: Row(children: [
                            const Icon(Icons.star,
                                size: 12, color: Colors.white),
                            const SizedBox(width: 4),
                            Text(product.rating.toStringAsFixed(1),
                                style: const TextStyle(
                                    color: Colors.white, fontSize: 12)),
                          ]),
                        ),
                        const SizedBox(width: 8),
                        Text('(${product.reviewCount})',
                            style: const TextStyle(
                                fontSize: 12, color: Colors.grey)),
                      ],
                    ),
                    const SizedBox(height: 10),

                    // Price row
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text('Rp ${product.discountedPrice.toStringAsFixed(0)}',
                            style: const TextStyle(
                                fontSize: 16, fontWeight: FontWeight.bold)),
                        if (product.hasDiscount) ...[
                          const SizedBox(width: 8),
                          Text('Rp ${product.price.toStringAsFixed(0)}',
                              style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey[500],
                                  decoration: TextDecoration.lineThrough)),
                        ]
                      ],
                    ),

                    const SizedBox(height: 12),

                    // Actions row (keeps button compact so it won't force overflow)
                    Row(
                      children: [
                        if (showAddToCart)
                          Expanded(
                            child: SizedBox(
                              height: 36,
                              child: ElevatedButton(
                                onPressed: product.isInStock
                                    ? () {
                                        cartProvider.addItem(product, 1);
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(SnackBar(
                                                content: Text(
                                                    '${product.name} added to cart'),
                                                duration: const Duration(
                                                    seconds: 2)));
                                      }
                                    : null,
                                style: ElevatedButton.styleFrom(
                                    shape: RoundedRectangleBorder(
                                        borderRadius:
                                            BorderRadius.circular(8))),
                                child: Text(product.isInStock
                                    ? 'Add to Cart'
                                    : 'Out of Stock'),
                              ),
                            ),
                          )
                        else
                          const Spacer(),
                        const SizedBox(width: 8),
                        Container(
                          height: 36,
                          width: 36,
                          decoration: BoxDecoration(
                              color: Colors.grey[100],
                              borderRadius: BorderRadius.circular(8)),
                          child: IconButton(
                            padding: EdgeInsets.zero,
                            icon: const Icon(Icons.remove_red_eye, size: 18),
                            onPressed: () => onTap?.call(),
                          ),
                        )
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
