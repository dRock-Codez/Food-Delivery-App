import 'package:flutter/material.dart';
import '../models/restaurant.dart';
import '../models/menu_item.dart';
import '../data/menu_data.dart';

class RestaurantDetailsScreen extends StatefulWidget {
  final Restaurant restaurant;
  
  const RestaurantDetailsScreen({
    Key? key,
    required this.restaurant,
  }) : super(key: key);

  @override
  State<RestaurantDetailsScreen> createState() => _RestaurantDetailsScreenState();
}

class _RestaurantDetailsScreenState extends State<RestaurantDetailsScreen> {
  // Access the restaurant passed to the widget
  // widget.restaurant gives us the restaurant from the parent widget
  
  @override
  Widget build(BuildContext context) {
    // Get menu items for THIS restaurant
    List<MenuItem> menuItems = restaurantMenus[widget.restaurant.id] ?? [];
    
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // We'll build this step by step
        ],
      ),
    );
  }
}