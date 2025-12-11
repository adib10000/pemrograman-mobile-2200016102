import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shop_mate/providers/wishlist_provider.dart';
import 'package:shop_mate/providers/cart_provider.dart';

class WishlistScreen extends StatelessWidget {
  const WishlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final wishlist = Provider.of<WishlistProvider>(context);
    final cart = Provider.of<CartProvider>(context, listen: false);

    return Scaffold(
      appBar: AppBar(title: const Text('Wishlist')),
      body: wishlist.itemCount == 0
          ? const Center(child: Text('Your wishlist is empty'))
          : ListView.builder(
              itemCount: wishlist.wishlistItems.length,
              itemBuilder: (context, index) {
                final product = wishlist.wishlistItems[index];
                return ListTile(
                  leading: product.images.isNotEmpty
                      ? Image.network(product.images.first,
                          width: 56, fit: BoxFit.cover)
                      : const Icon(Icons.image),
                  title: Text(product.name),
                  subtitle:
                      Text('\$${product.discountedPrice.toStringAsFixed(2)}'),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.add_shopping_cart),
                        onPressed: () {
                          cart.addItem(product, 1);
                          ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Added to cart')));
                        },
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete_outline),
                        onPressed: () =>
                            wishlist.removeFromWishlist(product.id),
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }
}
