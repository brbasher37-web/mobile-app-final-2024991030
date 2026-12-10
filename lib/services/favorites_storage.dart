import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/meal.dart';

// Saves favorite meals on the device so they stay after the app is closed
class FavoritesStorage {
  static const String _key = 'favorite_meals';

  Future<List<Meal>> getFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> saved = prefs.getStringList(_key) ?? [];
    return saved.map((text) => Meal.fromJson(jsonDecode(text))).toList();
  }

  Future<bool> isFavorite(String id) async {
    final favorites = await getFavorites();
    return favorites.any((meal) => meal.id == id);
  }

  Future<void> addFavorite(Meal meal) async {
    if (await isFavorite(meal.id)) return; // already saved
    final prefs = await SharedPreferences.getInstance();
    final List<String> saved = prefs.getStringList(_key) ?? [];
    saved.add(jsonEncode(meal.toJson()));
    await prefs.setStringList(_key, saved);
  }

  Future<void> removeFavorite(String id) async {
    final favorites = await getFavorites();
    favorites.removeWhere((meal) => meal.id == id);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(
      _key,
      favorites.map((meal) => jsonEncode(meal.toJson())).toList(),
    );
  }
}
