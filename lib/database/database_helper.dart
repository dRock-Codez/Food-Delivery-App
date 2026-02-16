import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/cart_item.dart';
import '../models/menu_item.dart';
import '../models/order.dart';

class DatabaseHelper {
  // Singleton pattern - only one instance
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;
  
  DatabaseHelper._init();
  
  // Get database (create if doesn't exist)
  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('food_delivery.db');
    return _database!;
  }
  
  // Initialize database
  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);
    
    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }
  
  // Create tables
  Future _createDB(Database db, int version) async {
    // Cart items table
    await db.execute('''
      CREATE TABLE cart_items (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        menu_item_id TEXT NOT NULL,
        menu_item_name TEXT NOT NULL,
        menu_item_description TEXT NOT NULL,
        menu_item_price REAL NOT NULL,
        menu_item_image_url TEXT NOT NULL,
        menu_item_category TEXT NOT NULL,
        quantity INTEGER NOT NULL
      )
    ''');
    
    // Favorites table
    await db.execute('''
      CREATE TABLE favorites (
        restaurant_id TEXT PRIMARY KEY
      )
    ''');
    
    // User table
    await db.execute('''
      CREATE TABLE user (
        id INTEGER PRIMARY KEY,
        email TEXT NOT NULL,
        name TEXT NOT NULL
      )
    ''');
  }
  
  // ===== CART OPERATIONS =====
  
  Future<void> insertCartItem(CartItem item) async {
    final db = await database;
    await db.insert(
      'cart_items',
      {
        'menu_item_id': item.menuItem.id,
        'menu_item_name': item.menuItem.name,
        'menu_item_description': item.menuItem.description,
        'menu_item_price': item.menuItem.price,
        'menu_item_image_url': item.menuItem.imageUrl,
        'menu_item_category': item.menuItem.category,
        'quantity': item.quantity,
      },
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }
  
  Future<List<CartItem>> getCartItems() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query('cart_items');
    
    return List.generate(maps.length, (i) {
      return CartItem(
        menuItem: MenuItem(
          id: maps[i]['menu_item_id'],
          name: maps[i]['menu_item_name'],
          description: maps[i]['menu_item_description'],
          price: maps[i]['menu_item_price'],
          imageUrl: maps[i]['menu_item_image_url'],
          category: maps[i]['menu_item_category'],
        ),
        quantity: maps[i]['quantity'],
      );
    });
  }
  
  Future<void> updateCartItemQuantity(String menuItemId, int quantity) async {
    final db = await database;
    await db.update(
      'cart_items',
      {'quantity': quantity},
      where: 'menu_item_id = ?',
      whereArgs: [menuItemId],
    );
  }
  
  Future<void> deleteCartItem(String menuItemId) async {
    final db = await database;
    await db.delete(
      'cart_items',
      where: 'menu_item_id = ?',
      whereArgs: [menuItemId],
    );
  }
  
  Future<void> clearCart() async {
    final db = await database;
    await db.delete('cart_items');
  }
  
  // ===== FAVORITES OPERATIONS =====
  
  Future<void> insertFavorite(String restaurantId) async {
    final db = await database;
    await db.insert(
      'favorites',
      {'restaurant_id': restaurantId},
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }
  
  Future<void> deleteFavorite(String restaurantId) async {
    final db = await database;
    await db.delete(
      'favorites',
      where: 'restaurant_id = ?',
      whereArgs: [restaurantId],
    );
  }
  
  Future<Set<String>> getFavorites() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query('favorites');
    return Set.from(maps.map((item) => item['restaurant_id']));
  }
  
  // ===== USER OPERATIONS =====
  
  Future<void> saveUser(String email, String name) async {
    final db = await database;
    await db.insert(
      'user',
      {'id': 1, 'email': email, 'name': name},
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }
  
  Future<Map<String, String>?> getUser() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query('user');
    if (maps.isEmpty) return null;
    return {'email': maps[0]['email'], 'name': maps[0]['name']};
  }
  
  Future<void> deleteUser() async {
    final db = await database;
    await db.delete('user');
  }
  
  // Close database
  Future close() async {
    final db = await database;
    db.close();
  }
}