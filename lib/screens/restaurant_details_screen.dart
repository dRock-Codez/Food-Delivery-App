import 'package:flutter/material.dart';
import '../models/restaurant.dart';
import '../models/menu_item.dart';
import '../data/menu_data.dart';
import 'package:provider/provider.dart';
import '../providers/cart_provider.dart';

class RestaurantDetailsScreen extends StatefulWidget {
  final Restaurant restaurant;
  
  const RestaurantDetailsScreen({
    super.key,
    required this.restaurant,
  });

  @override
  State<RestaurantDetailsScreen> createState() => _RestaurantDetailsScreenState();
}

class _RestaurantDetailsScreenState extends State<RestaurantDetailsScreen> {
  
  Widget _buildMenuItem(MenuItem item) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            // Menu item image
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.network(
                item.imageUrl,
                width: 70,
                height: 70,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(width: 12),
            
            // Item details
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.name,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    item.description,
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[600],
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '\$${item.price.toStringAsFixed(2)}',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.orange,
                    ),
                  ),
                ],
              ),
            ),
            
            // Add button
            Builder(
              builder: (BuildContext context) {
                return IconButton(
                  icon: const Icon(Icons.add_circle, color: Colors.orange),
                  iconSize: 32,
                  onPressed: () {
                    // Get the cart provider
                    final cart = Provider.of<CartProvider>(context, listen: false);
                    
                    // Add item to cart
                    cart.addItem(item);
                    
                    // Show a snackbar
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('${item.name} added to cart'),
                        duration: const Duration(seconds: 1),
                        behavior: SnackBarBehavior.floating,
                      ),
                    );
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }
  
  @override
  Widget build(BuildContext context) {
    // Get menu items for THIS restaurant
    List<MenuItem> menuItems = restaurantMenus[widget.restaurant.id] ?? [];
    
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // 1. The header with restaurant image
          SliverAppBar(
            expandedHeight: 200,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              background: Image.network(
                widget.restaurant.imageUrl,
                fit: BoxFit.cover,
              ),
            ),
          ),

          // 2. Restaurant info section
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Restaurant name
                  Text(
                    widget.restaurant.name,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  
                  // Categories
                  Text(
                    widget.restaurant.categories.join(' • '),
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey[600],
                    ),
                  ),
                  const SizedBox(height: 12),
                  
                  // Rating, time, fee row
                  // Rating, time, fee row
Wrap(
  spacing: 16,
  runSpacing: 8,
  children: [
    Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Icon(Icons.star, color: Colors.orange, size: 20),
        const SizedBox(width: 4),
        Text(
          widget.restaurant.rating.toString(),
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
      ],
    ),
    
    Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Icon(Icons.access_time, color: Colors.grey, size: 20),
        const SizedBox(width: 4),
        Text('${widget.restaurant.deliveryTime} min'),
      ],
    ),
    
    Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Icon(Icons.delivery_dining, color: Colors.grey, size: 20),
        const SizedBox(width: 4),
        Text('\$${widget.restaurant.deliveryFee.toStringAsFixed(2)}'),
      ],
    ),
  ],
),
                  const Divider(height: 32),
                ],
              ),
            ),
          ),

          // 3. Menu section title
          const SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Text(
                'Menu',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),

          // 4. Menu items list
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                final menuItem = menuItems[index];
                return _buildMenuItem(menuItem);
              },
              childCount: menuItems.length,
            ),
          ),
        ],
      ),
    );
  }
}