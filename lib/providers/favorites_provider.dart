import 'package:flutter/foundation.dart';

class FavoritesProvider extends ChangeNotifier {
  final Set<String> _favoriteIds = {};
  
  Set<String> get favoriteIds => _favoriteIds;
  
  bool isFavorite(String restaurantId) {
    return _favoriteIds.contains(restaurantId);
  }
  
  void toggleFavorite(String restaurantId) {
    if (_favoriteIds.contains(restaurantId)) {
      _favoriteIds.remove(restaurantId);
    } else {
      _favoriteIds.add(restaurantId);
    }
    notifyListeners();
  }
}