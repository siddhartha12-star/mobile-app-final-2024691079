import 'package:flutter/material.dart';
import '../models/meal.dart';
import '../services/favorites_storage.dart';
import 'meal_detail_screen.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() =>
      _FavoritesScreenState();
}

class _FavoritesScreenState
    extends State<FavoritesScreen> {
  final FavoritesStorage storage = FavoritesStorage();

  List<Meal> meals = [];
  bool isLoading = true;
  String error = '';

  @override
  void initState() {
    super.initState();
    loadFavorites();
  }

  Future<void> loadFavorites() async {
    setState(() {
      isLoading = true;
      error = '';
    });

    try {
      final result = await storage.getFavorites();

      if (!mounted) return;

      setState(() {
        meals = result;
        isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        error = 'Unable to load favorites';
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    if (error.isNotEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(error),
            ElevatedButton(
              onPressed: loadFavorites,
              child: const Text('Retry'),
            ),
          ],
        ),
      );
    }

    if (meals.isEmpty) {
      return const Center(
        child: Text('No favorite meals yet'),
      );
    }

    return ListView.builder(
      itemCount: meals.length,
      itemBuilder: (context, index) {
        final meal = meals[index];

        return Card(
          child: ListTile(
            leading: Image.network(
              meal.image,
              width: 70,
              height: 70,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return const Icon(Icons.restaurant);
              },
            ),
            title: Text(meal.name),
            trailing: const Icon(
              Icons.favorite,
              color: Colors.red,
            ),
            onTap: () async {
              await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => MealDetailScreen(
                    mealId: meal.id,
                  ),
                ),
              );

              if (!mounted) return;

              loadFavorites();
            },
          ),
        );
      },
    );
  }
}