import 'package:flutter/foundation.dart';
import '../models/cart_item.dart';
import '../models/menu_item.dart';
import '../models/order.dart';

class CartProvider extends ChangeNotifier {
  final List<CartItem> _items = [];
  final List<Order> _orders = [];
  String? _promoCode;
  double _discount = 0.0;
  
  List<CartItem> get items => _items;
  
  int get itemCount {
    int count = 0;
    for (var item in _items) {
      count += item.quantity;
    }
    return count;
  }
  
  double get totalPrice {
    double total = 0;
    for (var item in _items) {
      total += item.totalPrice;
    }
    return total - _discount;
  }

  String? get promoCode => _promoCode;
  double get discount => _discount;
  
  double get subtotal {
    double total = 0;
    for (var item in _items) {
      total += item.totalPrice;
    }
    return total;
  }
  
  bool applyPromoCode(String code) {
    // Simple promo codes
    if (code.toUpperCase() == 'SAVE10') {
      _discount = subtotal * 0.10; // 10% off
      _promoCode = code;
      notifyListeners();
      return true;
    } else if (code.toUpperCase() == 'SAVE20') {
      _discount = subtotal * 0.20; // 20% off
      _promoCode = code;
      notifyListeners();
      return true;
    } else if (code.toUpperCase() == 'FREE5') {
      _discount = 5.0; // $5 off
      _promoCode = code;
      notifyListeners();
      return true;
    }
    return false; // Invalid code
  }
  
  void removePromoCode() {
    _promoCode = null;
    _discount = 0;
    notifyListeners();
  }

  
  void addItem(MenuItem menuItem) {
    print('addItem called for: ${menuItem.name}'); // DEBUG
    
    bool found = false;
    for (var cartItem in _items) {
      if (cartItem.menuItem.id == menuItem.id) {
        cartItem.quantity++;
        found = true;
        print('Item already in cart, increased quantity to ${cartItem.quantity}'); // DEBUG
        break;
      }
    }
    
    if (!found) {
      _items.add(CartItem(menuItem: menuItem));
      print('New item added to cart'); // DEBUG
    }
    
    print('Total items in cart: ${_items.length}'); // DEBUG
    print('Total item count: $itemCount'); // DEBUG
    
    notifyListeners();
    print('notifyListeners called'); // DEBUG
  }
  
  void removeItem(String menuItemId) {
    _items.removeWhere((item) => item.menuItem.id == menuItemId);
    notifyListeners();
  }
  
  void increaseQuantity(String menuItemId) {
    for (var item in _items) {
      if (item.menuItem.id == menuItemId) {
        item.quantity++;
        break;
      }
    }
    notifyListeners();
  }
  
  void decreaseQuantity(String menuItemId) {
    for (var item in _items) {
      if (item.menuItem.id == menuItemId) {
        if (item.quantity > 1) {
          item.quantity--;
        } else {
          removeItem(menuItemId);
          return;
        }
        break;
      }
    }
    notifyListeners();
  }
  
  void clearCart() {
    _items.clear();
    notifyListeners();
  }


  List <Order> get orders => _orders;

  void placeOrder() {
    if (_items.isEmpty) return;
    
    final order = Order(
      id: DateTime.now().toString(),
      items: List.from(_items),
      totalPrice: totalPrice, // Uses discounted price
      dateTime: DateTime.now(),
    );
    
    _orders.insert(0, order);
    _items.clear();
    _promoCode = null;  // NEW: Reset promo
    _discount = 0;      // NEW: Reset discount
    notifyListeners();
  }
}