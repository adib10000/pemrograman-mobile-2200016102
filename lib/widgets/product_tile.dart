import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shop_mate/models/product.dart';
import 'package:shop_mate/providers/cart_provider.dart';
import 'package:shop_mate/providers/wishlist_provider.dart';

class ProductTile extends StatelessWidget {
  final Product product;
  const ProductTile({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context, listen: false);
    final wishlist = Provider.of<WishlistProvider>(context, listen: false);

    return Card(
      clipBehavior: Clip.hardEdge,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AspectRatio(
            aspectRatio: 1.5,
            child: product.images.isNotEmpty
                ? Image.network(
                    product.images.first,
                    fit: BoxFit.cover,
                    errorBuilder: (ctx, e, st) =>
                        const Icon(Icons.image_not_supported),
                  )
                : const Center(child: Icon(Icons.image)),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  product.name,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('\$${product.discountedPrice.toStringAsFixed(2)}'),
                    Wrap(children: [
                      IconButton(
                        icon: Icon(
                          wishlist.isInWishlist(product.id)
                              ? Icons.favorite
                              : Icons.favorite_border,
                          color: wishlist.isInWishlist(product.id)
                              ? Colors.red
                              : null,
                        ),
                        onPressed: () => wishlist.toggleWishlist(product),
                      ),
                      IconButton(
                        icon: const Icon(Icons.add_shopping_cart),
                        onPressed: () => cart.addItem(product, 1),
                      ),
                    ])
                  ],
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}
