import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shop_mate/providers/cart_provider.dart';

class CheckoutScreen extends StatelessWidget {
  const CheckoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Checkout')),
      body: cart.itemCount == 0
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.shopping_cart_outlined,
                      size: 72, color: Colors.grey[400]),
                  const SizedBox(height: 12),
                  const Text('Your cart is empty',
                      style: TextStyle(fontSize: 18)),
                  const SizedBox(height: 12),
                  ElevatedButton(
                      onPressed: () => Navigator.pushNamed(context, '/catalog'),
                      child: const Text('Browse Products'))
                ],
              ),
            )
          : Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Delivery Address',
                      style:
                          TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                  const SizedBox(height: 8),
                  Card(
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                    child: ListTile(
                      title: const Text('John Doe'),
                      subtitle: const Text('123 Example St, City, Country'),
                      trailing: TextButton(
                          onPressed: () {}, child: const Text('Change')),
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text('Payment Method',
                      style:
                          TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                  const SizedBox(height: 8),
                  Card(
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                    child: Column(
                      children: [
                        RadioListTile<String>(
                            value: 'card',
                            groupValue: 'card',
                            onChanged: (_) {},
                            title: const Text('Credit / Debit Card')),
                        RadioListTile<String>(
                            value: 'cod',
                            groupValue: 'card',
                            onChanged: (_) {},
                            title: const Text('Cash on Delivery')),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text('Order Summary',
                      style:
                          TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                  const SizedBox(height: 8),
                  Expanded(
                    child: ListView.builder(
                      itemCount: cart.cartItems.length,
                      itemBuilder: (context, index) {
                        final item = cart.cartItems[index];
                        return ListTile(
                          leading: item.product.images.isNotEmpty
                              ? Image.network(item.product.images.first,
                                  width: 56, fit: BoxFit.cover)
                              : const Icon(Icons.image),
                          title: Text(item.product.name),
                          subtitle: Text(
                              '${item.quantity} x Rp ${item.product.discountedPrice.toStringAsFixed(0)}'),
                          trailing:
                              Text('Rp ${item.totalPrice.toStringAsFixed(0)}'),
                        );
                      },
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Total: Rp ${cart.totalPrice.toStringAsFixed(0)}',
                            style: const TextStyle(
                                fontSize: 18, fontWeight: FontWeight.bold)),
                        ElevatedButton(
                          onPressed: () {
                            // For demo, clear cart and show success
                            cart.clearCart();
                            ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                    content: Text('Order placed (demo)')));
                            Navigator.pop(context);
                          },
                          child: const Text('Place Order'),
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),
    );
  }
}
