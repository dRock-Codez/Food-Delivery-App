import 'package:flutter/foundation.dart';
import '../models/cart_item.dart';
import '../models/menu_item.dart';

class CartProvider extends ChangeNotifier {
  // Private list of cart items (only this class can modify it)
  final List<CartItem> _items = [];
  
  // Public getter to read cart items (anyone can read, but not modify directly)
  List<CartItem> get items => _items;
  
  // Get total number of items in cart
  int get itemCount {
    int count = 0;
    for (var item in _items) {
      count += item.quantity;
    }
    return count;
  }
  
  // Get total price of all items
  double get totalPrice {
    double total = 0;
    for (var item in _items) {
      total += item.totalPrice;
    }
    return total;
  }
  
  // Add item to cart
  void addItem(MenuItem menuItem) {
    // Check if item already exists in cart
    bool found = false;
    for (var cartItem in _items) {
      if (cartItem.menuItem.id == menuItem.id) {
        // Item exists, just increase quantity
        cartItem.quantity++;
        found = true;
        break;
      }
    }
    
    // If item not found, add new cart item
    if (!found) {
      _items.add(CartItem(menuItem: menuItem));
    }
    
    // Notify all listeners that cart changed
    notifyListeners();
  }
  
  // Remove item from cart
  void removeItem(String menuItemId) {
    _items.removeWhere((item) => item.menuItem.id == menuItemId);
    notifyListeners();
  }
  
  // Increase item quantity
  void increaseQuantity(String menuItemId) {
    for (var item in _items) {
      if (item.menuItem.id == menuItemId) {
        item.quantity++;
        break;
      }
    }
    notifyListeners();
  }
  
  // Decrease item quantity
  void decreaseQuantity(String menuItemId) {
    for (var item in _items) {
      if (item.menuItem.id == menuItemId) {
        if (item.quantity > 1) {
          item.quantity--;
        } else {
          // If quantity becomes 0, remove item
          removeItem(menuItemId);
          return;
        }
        break;
      }
    }
    notifyListeners();
  }
  
  // Clear entire cart
  void clearCart() {
    _items.clear();
    notifyListeners();
  }
}