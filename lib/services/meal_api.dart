import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/category.dart';
import '../models/meal.dart';

class MealApi {
  static const String baseUrl =
      'https://www.themealdb.com/api/json/v1/1';

  Future<List<Category>> fetchCategories() async {
    final response = await http.get(
      Uri.parse('$baseUrl/categories.php'),
    );

    if (response.statusCode != 200) {
      throw Exception('Failed to load categories');
    }

    final data = jsonDecode(response.body);
    final List list = data['categories'] ?? [];

    return list.map((json) => Category.fromJson(json)).toList();
  }

  Future<List<Meal>> fetchMeals(String category) async {
    final response = await http.get(
      Uri.parse('$baseUrl/filter.php?c=${Uri.encodeComponent(category)}'),
    );

    if (response.statusCode != 200) {
      throw Exception('Failed to load meals');
    }

    final data = jsonDecode(response.body);
    final List list = data['meals'] ?? [];

    return list.map((json) => Meal.fromJson(json)).toList();
  }

  Future<Meal> fetchMealDetails(String id) async {
    final response = await http.get(
      Uri.parse('$baseUrl/lookup.php?i=${Uri.encodeComponent(id)}'),
    );

    if (response.statusCode != 200) {
      throw Exception('Failed to load meal details');
    }

    final data = jsonDecode(response.body);
    final List list = data['meals'] ?? [];

    if (list.isEmpty) {
      throw Exception('Meal not found');
    }

    return Meal.fromJson(list.first);
  }

  Future<List<Meal>> searchMeals(String name) async {
    final response = await http.get(
      Uri.parse('$baseUrl/search.php?s=${Uri.encodeComponent(name)}'),
    );

    if (response.statusCode != 200) {
      throw Exception('Search failed');
    }

    final data = jsonDecode(response.body);
    final List list = data['meals'] ?? [];

    return list.map((json) => Meal.fromJson(json)).toList();
  }
}