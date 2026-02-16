import 'package:flutter/foundation.dart';
import '../models/user.dart';
import '../database/database_helper.dart';

class AuthProvider extends ChangeNotifier {
  User? _currentUser;
  
  User? get currentUser => _currentUser;
  bool get isLoggedIn => _currentUser != null;
  
  // Load user from database
  Future<void> loadUser() async {
    final userData = await DatabaseHelper.instance.getUser();
    if (userData != null) {
      _currentUser = User(
        email: userData['email']!,
        name: userData['name']!,
      );
      notifyListeners();
    }
  }
  
  Future<void> login(String email, String name) async {
    _currentUser = User(email: email, name: name);
    
    // Save to database
    await DatabaseHelper.instance.saveUser(email, name);
    
    notifyListeners();
  }
  
  Future<void> logout() async {
    _currentUser = null;
    
    // Delete from database
    await DatabaseHelper.instance.deleteUser();
    
    notifyListeners();
  }
}