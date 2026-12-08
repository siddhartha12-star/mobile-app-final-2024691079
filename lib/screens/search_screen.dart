import 'package:flutter/material.dart';
import '../models/meal.dart';
import '../services/meal_api.dart';
import 'meal_detail_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final MealApi api = MealApi();
  final TextEditingController controller = TextEditingController();

  List<Meal> meals = [];
  bool isLoading = false;
  bool hasSearched = false;
  String error = '';
  String lastQuery = '';

  Future<void> search() async {
    if (controller.text.trim().isEmpty || isLoading) return;

    lastQuery = controller.text.trim();
    await loadMeals();
  }

  Future<void> loadMeals() async {
    setState(() {
      isLoading = true;
      hasSearched = true;
      error = '';
    });

    try {
      final result = await api.searchMeals(lastQuery);

      if (!mounted) return;

      setState(() {
        meals = result;
        isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        error = 'Unable to search meals';
        isLoading = false;
      });
    }
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: TextField(
            controller: controller,
            onSubmitted: (value) => search(),
            decoration: InputDecoration(
              hintText: 'Enter meal name',
              border: const OutlineInputBorder(),
              suffixIcon: IconButton(
                icon: const Icon(Icons.search),
                onPressed: isLoading ? null : search,
              ),
            ),
          ),
        ),
        Expanded(
          child: buildResults(),
        ),
      ],
    );
  }

  Widget buildResults() {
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
              onPressed: loadMeals,
              child: const Text('Retry'),
            ),
          ],
        ),
      );
    }

    if (!hasSearched) {
      return const Center(
        child: Text('Search for a meal'),
      );
    }

    if (meals.isEmpty) {
      return const Center(
        child: Text('No meals found'),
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
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => MealDetailScreen(
                    mealId: meal.id,
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}