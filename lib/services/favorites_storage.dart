import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/meal.dart';

class FavoritesStorage {
  Future<List<Meal>> getFavorites() async {
    final prefs = await SharedPreferences.getInstance();

    final saved = prefs.getStringList('favorites') ?? [];

    return saved.map((item) {
      return Meal.fromJson(jsonDecode(item));
    }).toList();
  }

  Future<bool> isFavorite(String id) async {
    final meals = await getFavorites();

    return meals.any((meal) => meal.id == id);
  }

  Future<bool> toggleFavorite(Meal meal) async {
    final prefs = await SharedPreferences.getInstance();
    final meals = await getFavorites();

    bool exists = meals.any((item) => item.id == meal.id);

    if (exists) {
      meals.removeWhere((item) => item.id == meal.id);
    } else {
      meals.add(meal);
    }

    final saved = meals.map((item) {
      return jsonEncode({
        'idMeal': item.id,
        'strMeal': item.name,
        'strMealThumb': item.image,
      });
    }).toList();

    final success =
        await prefs.setStringList('favorites', saved);

    if (!success) {
      throw Exception('Unable to save favorites');
    }

    return !exists;
  }
}