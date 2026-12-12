import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/recipe.dart';
import '../providers/favorites_provider.dart';
import '../widgets/recipe_card.dart';

class FavoritesScreen extends StatelessWidget {
  final List<Recipe> recipes;

  const FavoritesScreen({super.key, required this.recipes});

  @override
  Widget build(BuildContext context) {
    final favoriteIds = context.select<FavoritesProvider, Set<int>>(
      (provider) => provider.ids,
    );

    final favoriteRecipes = recipes.where((recipe) {
      return favoriteIds.contains(recipe.id);
    }).toList();

    if (favoriteRecipes.isEmpty) {
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.favorite_border, size: 90, color: Colors.grey),
            SizedBox(height: 16),
            Text(
              'Դեռ սիրելի չկա',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      );
    }

    return GridView.builder(
      padding: const EdgeInsets.all(12),
      physics: const AlwaysScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.72,
      ),
      itemCount: favoriteRecipes.length,
      itemBuilder: (context, index) {
        final recipe = favoriteRecipes[index];

        return RecipeCard(
          key: ValueKey(recipe.id),
          recipe: recipe,
          onRemove: () {
            ScaffoldMessenger.of(context).clearSnackBars();

            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: const Text('Հանվեց սիրելիներից'),
                action: SnackBarAction(
                  label: 'Չեղարկել',
                  onPressed: () {
                    context.read<FavoritesProvider>().toggle(recipe.id);
                  },
                ),
              ),
            );
          },
        );
      },
    );
  }
}
