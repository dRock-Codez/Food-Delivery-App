import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/cart_provider.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Cart'),
      ),
      body: Consumer<CartProvider>(
        builder: (context, cart, child) {
          if (cart.items.isEmpty) {
            return const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.shopping_cart_outlined, size: 100, color: Colors.grey),
                  SizedBox(height: 16),
                  Text('Your cart is empty', style: TextStyle(fontSize: 18, color: Colors.grey)),
                ],
              ),
            );
          }

          return Column(
            children: [
              Expanded(
                child: ListView.builder(
                  itemCount: cart.items.length,
                  itemBuilder: (context, index) {
                    final cartItem = cart.items[index];
                    final item = cartItem.menuItem;
                    
                    return Card(
                      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Row(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: Image.network(item.imageUrl, width: 60, height: 60, fit: BoxFit.cover),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(item.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                                  Text('\$${item.price.toStringAsFixed(2)}', style: const TextStyle(color: Colors.grey)),
                                ],
                              ),
                            ),
                            Row(
  children: [
    IconButton(
      icon: const Icon(Icons.remove_circle_outline),
      onPressed: () async {
        await cart.decreaseQuantity(item.id);
      },
    ),
    Text('${cartItem.quantity}', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
    IconButton(
      icon: const Icon(Icons.add_circle_outline),
      onPressed: () async {
        await cart.increaseQuantity(item.id);
      },
    ),
  ],
),
                            Text('\$${cartItem.totalPrice.toStringAsFixed(2)}', style: const TextStyle(fontWeight: FontWeight.bold)),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  boxShadow: [BoxShadow(color: Colors.grey.shade300, blurRadius: 10)],
                ),
                child: Column(
                  children: [
                    // Promo code section
Padding(
  padding: const EdgeInsets.only(bottom: 16),
  child: Consumer<CartProvider>(
    builder: (context, cart, child) {
      if (cart.promoCode != null) {
        // Show applied promo
        return Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.green.shade50,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Colors.green),
          ),
          child: Row(
            children: [
              const Icon(Icons.check_circle, color: Colors.green),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Promo "${cart.promoCode}" applied!',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
              TextButton(
                onPressed: () => cart.removePromoCode(),
                child: const Text('Remove'),
              ),
            ],
          ),
        );
      }
      
      // Show promo input
      return Row(
        children: [
          Expanded(
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Promo code',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              ),
              textCapitalization: TextCapitalization.characters,
              onSubmitted: (code) {
                if (cart.applyPromoCode(code)) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Promo code applied!')),
                  );
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Invalid promo code'),
                      backgroundColor: Colors.red,
                    ),
                  );
                }
              },
            ),
          ),
        ],
      );
    },
  ),
),

// Subtotal (if promo applied)
if (cart.discount > 0) ...[
  Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      const Text('Subtotal:', style: TextStyle(fontSize: 16)),
      Text('\$${cart.subtotal.toStringAsFixed(2)}', style: const TextStyle(fontSize: 16)),
    ],
  ),
  const SizedBox(height: 8),
  Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      const Text('Discount:', style: TextStyle(fontSize: 16, color: Colors.green)),
      Text('-\$${cart.discount.toStringAsFixed(2)}', style: const TextStyle(fontSize: 16, color: Colors.green)),
    ],
  ),
  const SizedBox(height: 8),
],

// Total row
Row(
  mainAxisAlignment: MainAxisAlignment.spaceBetween,
  children: [
    const Text('Total:', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
    Text(
      '\$${cart.totalPrice.toStringAsFixed(2)}',
      style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.orange),
    ),
  ],
),
                    // Row(
                    //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    //   children: [
                    //     const Text('Total:', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                    //     Text('\$${cart.totalPrice.toStringAsFixed(2)}', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.orange)),
                    //   ],
                    // ),
                    const SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        onPressed: () {
  showDialog(
    context: context,
    builder: (context) => AlertDialog(
      title: const Text('Order Placed!'),
      content: Text(
        'Total: \$${cart.totalPrice.toStringAsFixed(2)}\n\nYour order will arrive in 30 minutes.',
      ),
      actions: [
        TextButton(
          onPressed: () {
            cart.placeOrder();
            Navigator.pop(context); // Close dialog
            Navigator.pop(context); // Close cart screen
          },
          child: const Text('OK'),
        ),
      ],
    ),
  );
},
                        style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
                        child: const Text('Checkout', style: TextStyle(fontSize: 18)),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}