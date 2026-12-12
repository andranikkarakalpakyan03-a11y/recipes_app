import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/recipe.dart';
import '../providers/favorites_provider.dart';
import '../repositories/api_recipe_repository.dart';
import '../repositories/recipe_repository.dart';
import '../widgets/error_view.dart';
import '../widgets/recipe_grid.dart';
import 'favorites_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final RecipeRepository repository = ApiRecipeRepository();

  late Future<List<Recipe>> recipesFuture;

  int selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    recipesFuture = repository.fetchRecipes();
  }

  void retry() {
    setState(() {
      recipesFuture = repository.fetchRecipes();
    });
  }

  Future<void> refresh() async {
    final future = repository.fetchRecipes();

    setState(() {
      recipesFuture = future;
    });

    try {
      await future;
    } catch (_) {
      // FutureBuilder-ը ցույց կտա սխալը։
    }
  }

  @override
  Widget build(BuildContext context) {
    final favoriteCount = context.select<FavoritesProvider, int>(
      (provider) => provider.count,
    );

    return Scaffold(
      appBar: AppBar(
        title: Text(
          selectedIndex == 0 ? 'Recipes 🍽️' : 'Favorites ❤️',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: FutureBuilder<List<Recipe>>(
        future: recipesFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return ErrorView(error: snapshot.error!, onRetry: retry);
          }

          final recipes = snapshot.data ?? [];

          if (recipes.isEmpty) {
            return const Center(child: Text('Բաղադրատոմսեր չկան'));
          }

          return IndexedStack(
            index: selectedIndex,
            children: [
              RefreshIndicator(
                onRefresh: refresh,
                child: RecipeGrid(recipes: recipes),
              ),
              FavoritesScreen(recipes: recipes),
            ],
          );
        },
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex,
        onDestinationSelected: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
        destinations: [
          const NavigationDestination(
            icon: Icon(Icons.restaurant_menu),
            selectedIcon: Icon(Icons.restaurant),
            label: 'Բաղադրատոմսեր',
          ),
          NavigationDestination(
            icon: Badge(
              label: Text('$favoriteCount'),
              isLabelVisible: favoriteCount > 0,
              child: const Icon(Icons.favorite_border),
            ),
            selectedIcon: Badge(
              label: Text('$favoriteCount'),
              isLabelVisible: favoriteCount > 0,
              child: const Icon(Icons.favorite),
            ),
            label: 'Սիրելիներ',
          ),
        ],
      ),
    );
  }
}
