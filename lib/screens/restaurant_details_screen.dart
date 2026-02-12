import 'package:flutter/material.dart';
import '../models/restaurant.dart';
import '../models/menu_item.dart';
import '../data/menu_data.dart';
import 'package:provider/provider.dart';
import '../providers/cart_provider.dart';

class RestaurantDetailsScreen extends StatefulWidget {
  final Restaurant restaurant;
  
  const RestaurantDetailsScreen({
    Key? key,
    required this.restaurant,
  }) : super(key: key);

  @override
  State<RestaurantDetailsScreen> createState() => _RestaurantDetailsScreenState();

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
              width: 80,
              height: 80,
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
          IconButton(
  icon: const Icon(Icons.add_circle, color: Colors.orange),
  iconSize: 32,
  onPressed: () {
    // Get the cart provider
    final cart = Provider.of<CartProvider>(context, listen: false);
    
    // Add item to cart
    cart.addItem(item);
    
    // Show a snackbar (popup message at bottom)
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${item.name} added to cart'),
        duration: const Duration(seconds: 1),
        behavior: SnackBarBehavior.floating,
      ),
    );
  },
),
        ],
      ),
    ),
  );
}
}

class _RestaurantDetailsScreenState extends State<RestaurantDetailsScreen> {
  // Access the restaurant passed to the widget
  // widget.restaurant gives us the restaurant from the parent widget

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
              width: 80,
              height: 80,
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
          IconButton(
            icon: const Icon(Icons.add_circle, color: Colors.orange),
            iconSize: 32,
            onPressed: () {
              // TODO: Add to cart
              print('Added ${item.name} to cart');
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
          SliverAppBar(
            expandedHeight: 200,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              background: Image.network( 
                widget.restaurant.imageUrl, 
                fit: BoxFit.cover, // Loading indicator while image loads loadingBuilder: (context, child, loadingProgress) { if (loadingProgress == null) return child; return Container( color: Colors.grey[300], child: const Center( child: CircularProgressIndicator(), ), ); }, // Error widget if image fails to load errorBuilder: (context, error, stackTrace) { return Container( color: Colors.grey[300], child: const Icon(Icons.restaurant, size: 50), ); }, ), title: Text(widget.restaurant.name), ), ), // Menu items list SliverList( delegate: SliverChildBuilderDelegate( (context, index) { MenuItem item = menuItems[index]; return ListTile( leading: Image.network( item.imageUrl, width: 50, height: 50, fit: BoxFit.cover, // Loading indicator while image loads loadingBuilder: (context, child, loadingProgress) { if (loadingProgress == null) return child; return Container( width: 50, height: 50, color: Colors.grey[300], child: const Center( child: CircularProgressIndicator(), ), ); }, // Error widget if image fails to load errorBuilder: (context, error, stackTrace) { return Container( width: 50, height: 50, color: Colors.grey[300], child: const Icon(Icons.fastfood), ); }, ), title: Text(item.name), subtitle: Text('\$${item.price.toStringAsFixed(2)}'), onTap: () { // TODO: Show item details or add to cart }, ); }, childCount: menuItems.length, ), ) ], ), ); } }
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
          Row(
            children: [
              const Icon(Icons.star, color: Colors.orange, size: 20),
              const SizedBox(width: 4),
              Text(
                widget.restaurant.rating.toString(),
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
              const SizedBox(width: 16),
              
              const Icon(Icons.access_time, color: Colors.grey, size: 20),
              const SizedBox(width: 4),
              Text('${widget.restaurant.deliveryTime} min'),
              const SizedBox(width: 16),
              
              const Icon(Icons.delivery_dining, color: Colors.grey, size: 20),
              const SizedBox(width: 4),
              Text('\$${widget.restaurant.deliveryFee.toStringAsFixed(2)}'),
            ],
          ),
          const Divider(height: 32),
        ],
      ),
    ),
  ),

  // 3. Menu section title
  SliverToBoxAdapter(
    child: Padding(
      padding: const EdgeInsets.all(16),
      child: const Text(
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
],  // Close the slivers array
      ),
    );
  }
}