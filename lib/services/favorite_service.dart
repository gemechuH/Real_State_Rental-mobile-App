import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:havenhome/models/favorite.dart';
import 'package:havenhome/models/property.dart';
import 'package:havenhome/services/property_service.dart';
import 'package:havenhome/services/user_service.dart';

class FavoriteService {
  static const String _favoritesKey = 'favorites';
  static List<Favorite>? _cachedFavorites;

  static Future<List<Favorite>> getAllFavorites() async {
    if (_cachedFavorites != null) return _cachedFavorites!;

    try {
      final prefs = await SharedPreferences.getInstance();
      final favoritesJson = prefs.getString(_favoritesKey);

      if (favoritesJson != null) {
        final List<dynamic> favoritesList = jsonDecode(favoritesJson);
        _cachedFavorites = favoritesList
            .map((json) {
              try {
                return Favorite.fromJson(json);
              } catch (e) {
                print('Error parsing favorite: $e');
                return null;
              }
            })
            .where((favorite) => favorite != null)
            .cast<Favorite>()
            .toList();
        return _cachedFavorites!;
      }
    } catch (e) {
      print('Error loading favorites: $e');
    }

    _cachedFavorites = [];
    return _cachedFavorites!;
  }

  static Future<void> _saveFavorites(List<Favorite> favorites) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final favoritesJson = jsonEncode(favorites.map((f) => f.toJson()).toList());
      await prefs.setString(_favoritesKey, favoritesJson);
      _cachedFavorites = favorites;
    } catch (e) {
      print('Error saving favorites: $e');
      rethrow;
    }
  }

  static Future<List<Favorite>> getUserFavorites(String userId) async {
    final favorites = await getAllFavorites();
    return favorites.where((f) => f.userId == userId).toList();
  }

  static Future<List<Property>> getUserFavoriteProperties() async {
    final user = await UserService.getCurrentUser();
    if (user == null) return [];

    final userFavorites = await getUserFavorites(user.id);
    final properties = <Property>[];

    for (final favorite in userFavorites) {
      final property = await PropertyService.getPropertyById(favorite.propertyId);
      if (property != null) {
        properties.add(property);
      }
    }

    return properties;
  }

  static Future<bool> isFavorite(String propertyId) async {
    final user = await UserService.getCurrentUser();
    if (user == null) return false;

    final favorites = await getUserFavorites(user.id);
    return favorites.any((f) => f.propertyId == propertyId);
  }

  static Future<void> addFavorite(String propertyId) async {
    final user = await UserService.getCurrentUser();
    if (user == null) return;

    final favorites = await getAllFavorites();
    final existingFavorite = favorites.any(
      (f) => f.userId == user.id && f.propertyId == propertyId,
    );

    if (!existingFavorite) {
      final newFavorite = Favorite(
        id: 'favorite_${DateTime.now().millisecondsSinceEpoch}',
        userId: user.id,
        propertyId: propertyId,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );

      favorites.add(newFavorite);
      await _saveFavorites(favorites);
    }
  }

  static Future<void> removeFavorite(String propertyId) async {
    final user = await UserService.getCurrentUser();
    if (user == null) return;

    final favorites = await getAllFavorites();
    favorites.removeWhere(
      (f) => f.userId == user.id && f.propertyId == propertyId,
    );
    await _saveFavorites(favorites);
  }

  static Future<void> toggleFavorite(String propertyId) async {
    final isCurrentlyFavorite = await isFavorite(propertyId);
    if (isCurrentlyFavorite) {
      await removeFavorite(propertyId);
    } else {
      await addFavorite(propertyId);
    }
  }

  static Future<void> clearUserFavorites() async {
    final user = await UserService.getCurrentUser();
    if (user == null) return;

    final favorites = await getAllFavorites();
    favorites.removeWhere((f) => f.userId == user.id);
    await _saveFavorites(favorites);
  }

  static Future<void> clearCache() async {
    _cachedFavorites = null;
  }
}