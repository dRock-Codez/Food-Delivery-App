import 'package:flutter/foundation.dart';
import '../database/database_helper.dart';

class FavoritesProvider extends ChangeNotifier {
  Set<String> _favoriteIds = {};
  
  Set<String> get favoriteIds => _favoriteIds;
  
  // Load favorites from database
  Future<void> loadFavorites() async {
    _favoriteIds = await DatabaseHelper.instance.getFavorites();
    notifyListeners();
  }
  
  bool isFavorite(String restaurantId) {
    return _favoriteIds.contains(restaurantId);
  }
  
  Future<void> toggleFavorite(String restaurantId) async {
    if (_favoriteIds.contains(restaurantId)) {
      _favoriteIds.remove(restaurantId);
      await DatabaseHelper.instance.deleteFavorite(restaurantId);
    } else {
      _favoriteIds.add(restaurantId);
      await DatabaseHelper.instance.insertFavorite(restaurantId);
    }
    notifyListeners();
  }
}