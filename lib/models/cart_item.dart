import 'menu_item.dart';

class CartItem {
  final MenuItem menuItem;
  int quantity;
  
  CartItem({
    required this.menuItem,
    this.quantity = 1,
  });
  
  // Calculate total price for this cart item
  double get totalPrice => menuItem.price * quantity;
}