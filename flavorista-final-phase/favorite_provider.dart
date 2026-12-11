import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FavoriteProvider extends ChangeNotifier {
  static const String _favRestaurantsKey = 'flavorista_fav_restaurants';
  static const String _favMenuKey = 'flavorista_fav_menu_items';

  List<String> _favoriteRestaurantIds = [];
  List<String> _favoriteMenuIds = [];

  List<String> get favoriteRestaurantIds => List.unmodifiable(_favoriteRestaurantIds);
  List<String> get favoriteMenuIds => List.unmodifiable(_favoriteMenuIds);

  Future<void> loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    _favoriteRestaurantIds = prefs.getStringList(_favRestaurantsKey) ?? [];
    _favoriteMenuIds = prefs.getStringList(_favMenuKey) ?? [];
    notifyListeners();
  }

  bool isRestaurantFavorite(String id) => _favoriteRestaurantIds.contains(id);
  bool isMenuFavorite(String id) => _favoriteMenuIds.contains(id);

  Future<void> toggleRestaurantFavorite(String id) async {
    if (_favoriteRestaurantIds.contains(id)) {
      _favoriteRestaurantIds.remove(id);
    } else {
      _favoriteRestaurantIds.add(id);
    }
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_favRestaurantsKey, _favoriteRestaurantIds);
    notifyListeners();
  }

  Future<void> toggleMenuFavorite(String id) async {
    if (_favoriteMenuIds.contains(id)) {
      _favoriteMenuIds.remove(id);
    } else {
      _favoriteMenuIds.add(id);
    }
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_favMenuKey, _favoriteMenuIds);
    notifyListeners();
  }
}
