import 'package:flutter/material.dart';
import '../data/sample_data.dart';
import '../widgets/restaurant_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // This variable tracks which bottom nav item is selected
  int _selectedIndex = 0;

  // This function runs when user taps a bottom nav item
  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // AppBar is the top bar
      appBar: AppBar(
        title: const Text('Food Delivery'),
        actions: [
          // Shopping cart icon in top right
          IconButton(
            icon: const Icon(Icons.shopping_cart),
            onPressed: () {
              // TODO: Navigate to cart
            },
          ),
        ],
      ),
      
      // Body is the main content area
      body: _getSelectedScreen(),
      
      // Bottom navigation bar
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.orange,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            label: 'Search',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.receipt),
            label: 'Orders',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }

  // This function returns different screens based on selected tab
  Widget _getSelectedScreen() {
    switch (_selectedIndex) {
      case 0:
        return _buildHomeTab();
      case 1:
        return _buildSearchTab();
      case 2:
        return _buildOrdersTab();
      case 3:
        return _buildProfileTab();
      default:
        return _buildHomeTab();
    }
  }

  // Home tab content
  Widget _buildHomeTab() {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: sampleRestaurants.length,
      itemBuilder: (context, index) {
        final restaurant = sampleRestaurants[index];
        return Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: RestaurantCard(
            restaurant: restaurant,
            onTap: () {
              // TODO: Navigate to restaurant details screen
            },
          ),
        );
      },
    );
  }

  // Search tab content
  Widget _buildSearchTab() {
    return const Center(
      child: Text(
        'Search Screen',
        style: TextStyle(fontSize: 18),
      ),
    );
  }

  // Orders tab content
  Widget _buildOrdersTab() {
    return const Center(
      child: Text(
        'Orders Screen',
        style: TextStyle(fontSize: 18),
      ),
    );
  }

  // Profile tab content
  Widget _buildProfileTab() {
    return const Center(
      child: Text(
        'Profile Screen',
        style: TextStyle(fontSize: 18),
      ),
    );
  }
}