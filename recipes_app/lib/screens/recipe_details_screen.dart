import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/recipe.dart';
import '../providers/favorites_provider.dart';
import '../repositories/api_recipe_repository.dart';
import '../repositories/recipe_repository.dart';
import '../widgets/error_view.dart';

class RecipeDetailsScreen extends StatefulWidget {
  final int id;

  const RecipeDetailsScreen({super.key, required this.id});

  @override
  State<RecipeDetailsScreen> createState() => _RecipeDetailsScreenState();
}

class _RecipeDetailsScreenState extends State<RecipeDetailsScreen> {
  final RecipeRepository repository = ApiRecipeRepository();

  late Future<Recipe> recipeFuture;

  @override
  void initState() {
    super.initState();

    recipeFuture = repository.fetchRecipeById(widget.id);
  }

  void retry() {
    setState(() {
      recipeFuture = repository.fetchRecipeById(widget.id);
    });
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Recipe>(
      future: recipeFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        if (snapshot.hasError) {
          return Scaffold(
            appBar: AppBar(),
            body: ErrorView(error: snapshot.error!, onRetry: retry),
          );
        }

        if (!snapshot.hasData) {
          return const Scaffold(
            body: Center(child: Text('Բաղադրատոմսը չի գտնվել')),
          );
        }

        final recipe = snapshot.data!;

        return Scaffold(
          body: CustomScrollView(
            slivers: [
              SliverAppBar(
                expandedHeight: 320,
                pinned: true,
                backgroundColor: Colors.deepOrange,
                foregroundColor: Colors.white,
                flexibleSpace: FlexibleSpaceBar(
                  title: Text(
                    recipe.name,
                    style: const TextStyle(
                      shadows: [Shadow(color: Colors.black, blurRadius: 8)],
                    ),
                  ),
                  background: Hero(
                    tag: 'recipe-${recipe.id}',
                    child: Image.network(
                      recipe.image,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) {
                        return const ColoredBox(
                          color: Colors.orange,
                          child: Icon(Icons.restaurant, size: 70),
                        );
                      },
                    ),
                  ),
                ),
                actions: [
                  Consumer<FavoritesProvider>(
                    builder: (context, provider, child) {
                      final isFavorite = provider.isFavorite(recipe.id);

                      return IconButton(
                        onPressed: () {
                          context.read<FavoritesProvider>().toggle(recipe.id);
                        },
                        icon: Icon(
                          isFavorite ? Icons.favorite : Icons.favorite_border,
                          color: Colors.white,
                        ),
                      );
                    },
                  ),
                ],
              ),

              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        recipe.name,
                        style: const TextStyle(
                          fontSize: 27,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 16),

                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          Chip(
                            avatar: const Icon(Icons.public),
                            label: Text(recipe.cuisine),
                          ),
                          Chip(
                            avatar: const Icon(Icons.star),
                            label: Text('${recipe.rating}'),
                          ),
                          Chip(
                            avatar: const Icon(Icons.timer),
                            label: Text('${recipe.cookTimeMinutes} min'),
                          ),
                          Chip(
                            avatar: const Icon(Icons.speed),
                            label: Text(recipe.difficulty),
                          ),
                        ],
                      ),

                      const SizedBox(height: 24),

                      const Text(
                        'Բաղադրիչներ',
                        style: TextStyle(
                          fontSize: 23,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 12),

                      ...recipe.ingredients.map((ingredient) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 6),
                          child: Row(
                            children: [
                              const Icon(
                                Icons.check_circle,
                                color: Colors.green,
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  ingredient,
                                  style: const TextStyle(fontSize: 16),
                                ),
                              ),
                            ],
                          ),
                        );
                      }),

                      const SizedBox(height: 25),

                      const Text(
                        'Պատրաստման քայլեր',
                        style: TextStyle(
                          fontSize: 23,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 12),

                      ...recipe.instructions.asMap().entries.map((entry) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              CircleAvatar(
                                backgroundColor: Colors.deepOrange,
                                foregroundColor: Colors.white,
                                child: Text('${entry.key + 1}'),
                              ),
                              const SizedBox(width: 14),
                              Expanded(
                                child: Text(
                                  entry.value,
                                  style: const TextStyle(fontSize: 16),
                                ),
                              ),
                            ],
                          ),
                        );
                      }),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
