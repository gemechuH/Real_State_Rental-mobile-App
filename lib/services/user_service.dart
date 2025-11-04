import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:havenhome/models/user.dart';

class UserService {
  static const String _currentUserKey = 'current_user';

  static User? _currentUser;

  static Future<void> _initializeSampleUser() async {
    final sampleUser = User(
      id: 'user_1',
      name: 'John Doe',
      email: 'john.doe@email.com',
      phone: '+1 (555) 123-4567',
      profileImage: null,
      preferences: ['Modern', 'Downtown', 'Parking'],
      budgetMin: 1000,
      budgetMax: 3000,
      createdAt: DateTime.now().subtract(const Duration(days: 30)),
      updatedAt: DateTime.now(),
    );
    await saveUser(sampleUser);
  }

  static Future<User?> getCurrentUser() async {
    if (_currentUser != null) return _currentUser;
    
    try {
      final prefs = await SharedPreferences.getInstance();
      final userJson = prefs.getString(_currentUserKey);
      
      if (userJson != null) {
        _currentUser = User.fromJson(jsonDecode(userJson));
        return _currentUser;
      }
    } catch (e) {
      print('Error loading current user: $e');
    }
    
    await _initializeSampleUser();
    return _currentUser;
  }

  static Future<void> saveUser(User user) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_currentUserKey, jsonEncode(user.toJson()));
      _currentUser = user;
    } catch (e) {
      print('Error saving user: $e');
      rethrow;
    }
  }

  static Future<void> updateUser(User user) async {
    final updatedUser = user.copyWith(updatedAt: DateTime.now());
    await saveUser(updatedUser);
  }

  static Future<void> updateBudget(double minBudget, double maxBudget) async {
    final user = await getCurrentUser();
    if (user != null) {
      final updatedUser = user.copyWith(
        budgetMin: minBudget,
        budgetMax: maxBudget,
        updatedAt: DateTime.now(),
      );
      await saveUser(updatedUser);
    }
  }

  static Future<void> updatePreferences(List<String> preferences) async {
    final user = await getCurrentUser();
    if (user != null) {
      final updatedUser = user.copyWith(
        preferences: preferences,
        updatedAt: DateTime.now(),
      );
      await saveUser(updatedUser);
    }
  }

  static Future<void> clearUser() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_currentUserKey);
      _currentUser = null;
    } catch (e) {
      print('Error clearing user: $e');
      rethrow;
    }
  }
}