import 'package:flutter/material.dart';
import '../models/meal.dart';

class MealCard extends StatelessWidget {
  final Meal meal;
  final VoidCallback onTap;
  final bool isFavorite;

  const MealCard({
    super.key,
    required this.meal,
    required this.onTap,
    this.isFavorite = false,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(8),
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
        trailing: Icon(
          isFavorite
              ? Icons.favorite
              : Icons.arrow_forward_ios,
          color: isFavorite ? Colors.red : Colors.grey,
        ),
        onTap: onTap,
      ),
    );
  }
}