import 'package:flutter/foundation.dart';
import '../models/cart_item.dart';
import '../models/menu_item.dart';
import '../models/order.dart';
import '../database/database_helper.dart';

class CartProvider extends ChangeNotifier {
  final List<CartItem> _items = [];
  final List<Order> _orders = [];
  String? _promoCode;
  double _discount = 0;
  bool _isLoading = false;
  
  // Getters
  List<CartItem> get items => _items;
  List<Order> get orders => _orders;
  String? get promoCode => _promoCode;
  double get discount => _discount;
  bool get isLoading => _isLoading;
  
  int get itemCount {
    int count = 0;
    for (var item in _items) {
      count += item.quantity;
    }
    return count;
  }
  
  double get subtotal {
    double total = 0;
    for (var item in _items) {
      total += item.totalPrice;
    }
    return total;
  }
  
  double get totalPrice => subtotal - _discount;
  
  // Load cart from database
  Future<void> loadCart() async {
    _isLoading = true;
    notifyListeners();
    
    final cartItems = await DatabaseHelper.instance.getCartItems();
    _items.clear();
    _items.addAll(cartItems);
    
    _isLoading = false;
    notifyListeners();
  }
  
  // Add item
  Future<void> addItem(MenuItem menuItem) async {
    bool found = false;
    
    for (var cartItem in _items) {
      if (cartItem.menuItem.id == menuItem.id) {
        cartItem.quantity++;
        found = true;
        
        // Update in database
        await DatabaseHelper.instance.updateCartItemQuantity(
          menuItem.id,
          cartItem.quantity,
        );
        
        break;
      }
    }
    
    if (!found) {
      final newItem = CartItem(menuItem: menuItem);
      _items.add(newItem);
      
      // Insert into database
      await DatabaseHelper.instance.insertCartItem(newItem);
    }
    
    notifyListeners();
  }
  
  // Remove item
  Future<void> removeItem(String menuItemId) async {
    _items.removeWhere((item) => item.menuItem.id == menuItemId);
    
    // Delete from database
    await DatabaseHelper.instance.deleteCartItem(menuItemId);
    
    notifyListeners();
  }
  
  // Increase quantity
  Future<void> increaseQuantity(String menuItemId) async {
    for (var item in _items) {
      if (item.menuItem.id == menuItemId) {
        item.quantity++;
        
        // Update in database
        await DatabaseHelper.instance.updateCartItemQuantity(
          menuItemId,
          item.quantity,
        );
        
        break;
      }
    }
    notifyListeners();
  }
  
  // Decrease quantity
  Future<void> decreaseQuantity(String menuItemId) async {
    for (var item in _items) {
      if (item.menuItem.id == menuItemId) {
        if (item.quantity > 1) {
          item.quantity--;
          
          // Update in database
          await DatabaseHelper.instance.updateCartItemQuantity(
            menuItemId,
            item.quantity,
          );
        } else {
          await removeItem(menuItemId);
          return;
        }
        break;
      }
    }
    notifyListeners();
  }
  
  // Clear cart
  Future<void> clearCart() async {
    _items.clear();
    
    // Clear database
    await DatabaseHelper.instance.clearCart();
    
    notifyListeners();
  }
  
  // Promo code methods (same as before)
  bool applyPromoCode(String code) {
    if (code.toUpperCase() == 'SAVE10') {
      _discount = subtotal * 0.10;
      _promoCode = code;
      notifyListeners();
      return true;
    } else if (code.toUpperCase() == 'SAVE20') {
      _discount = subtotal * 0.20;
      _promoCode = code;
      notifyListeners();
      return true;
    } else if (code.toUpperCase() == 'FREE5') {
      _discount = 5.0;
      _promoCode = code;
      notifyListeners();
      return true;
    }
    return false;
  }
  
  void removePromoCode() {
    _promoCode = null;
    _discount = 0;
    notifyListeners();
  }
  
  // Place order
  Future<void> placeOrder() async {
    if (_items.isEmpty) return;
    
    final order = Order(
      id: DateTime.now().toString(),
      items: List.from(_items),
      totalPrice: totalPrice,
      dateTime: DateTime.now(),
    );
    
    _orders.insert(0, order);
    _items.clear();
    _promoCode = null;
    _discount = 0;
    
    // Clear database cart
    await DatabaseHelper.instance.clearCart();
    
    notifyListeners();
  }
}