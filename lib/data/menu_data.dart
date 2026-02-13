import '../models/menu_item.dart';

Map<String, List<MenuItem>> restaurantMenus = {
  '1': [ // Pizza Palace menu (restaurant ID '1')
    MenuItem(
      id: 'pizza_1',
      name: 'Margherita Pizza',
      description: 'Fresh tomatoes, mozzarella, basil',
      price: 12.99,
      imageUrl: 'https://images.unsplash.com/photo-1574071318508-1cdbab80d002?w=500',
      category: 'Pizza',
    ),
    MenuItem(
      id: 'pizza_2',
      name: 'Pepperoni Pizza',
      description: 'Pepperoni, mozzarella, tomato sauce',
      price: 14.99,
      imageUrl: 'https://images.unsplash.com/photo-1628840042765-356cda07504e?w=500',
      category: 'Pizza',
    ),
    MenuItem(
      id: 'pasta_1',
      name: 'Garlic Bread',
      description: 'Toasted bread with garlic butter',
      price: 5.99,
      imageUrl: 'https://images.unsplash.com/photo-1534308983496-4fabb1a015ee?q=80&w=1176&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
      category: 'Sides',
    ),
  ],
  
  '2': [ // Burger House menu (restaurant ID '2')
    MenuItem(
      id: 'burger_1',
      name: 'Classic Burger',
      description: 'Beef patty, lettuce, tomato, cheese',
      price: 9.99,
      imageUrl: 'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?w=500',
      category: 'Burgers',
    ),
    MenuItem(
      id: 'burger_2',
      name: 'Bacon Burger',
      description: 'Beef patty, bacon, cheese, BBQ sauce',
      price: 11.99,
      imageUrl: 'https://images.unsplash.com/photo-1553979459-d2229ba7433b?w=500',
      category: 'Burgers',
    ),
    MenuItem(
      id: 'fries_1',
      name: 'French Fries',
      description: 'Crispy golden fries with salt',
      price: 3.99,
      imageUrl: 'https://images.unsplash.com/photo-1573080496219-bb080dd4f877?w=500',
      category: 'Sides',
    ),
  ],
};