
import 'package:flutter/material.dart';

import '../models/recipe.dart';
import '../repositories/recipe_repository.dart';
import '../repositories/api_recipe_repository.dart';

class RecipeDetailsScreen extends StatefulWidget {
  final int id;

  const RecipeDetailsScreen({
    super.key,
    required this.id,
  });

  @override
  State<RecipeDetailsScreen> createState() =>
      _RecipeDetailsScreenState();
}

class _RecipeDetailsScreenState
    extends State<RecipeDetailsScreen> {
  final RecipeRepository repository = ApiRecipeRepository();

  late Future<Recipe> recipeFuture;

  @override
  void initState() {
    super.initState();

    recipeFuture =
        repository.fetchRecipeById(widget.id);
  }

  void retry() {
    setState(() {
      recipeFuture =
          repository.fetchRecipeById(widget.id);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Recipe Details'),
      ),
      body: FutureBuilder<Recipe>(
        future: recipeFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState ==
              ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (snapshot.hasError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    'Չհաջողվեց բեռնել բաղադրատոմսը',
                  ),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: retry,
                    child: const Text('Կրկին փորձել'),
                  ),
                ],
              ),
            );
          }

          if (!snapshot.hasData) {
            return const Center(
              child: Text('Բաղադրատոմսը չի գտնվել'),
            );
          }

          final Recipe recipe = snapshot.data!;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Image.network(
                    recipe.image,
                    width: double.infinity,
                    height: 250,
                    fit: BoxFit.cover,
                    errorBuilder:
                        (context, error, stackTrace) {
                      return const SizedBox(
                        height: 250,
                        child: Center(
                          child: Icon(
                            Icons.restaurant,
                            size: 70,
                          ),
                        ),
                      );
                    },
                  ),
                ),

                const SizedBox(height: 20),

                Text(
                  recipe.name,
                  style: const TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 12),

                Text(
                  '⭐ ${recipe.rating}',
                  style: const TextStyle(fontSize: 18),
                ),

                Text('Խոհանոց՝ ${recipe.cuisine}'),

                Text(
                  'Պատրաստման ժամանակ՝ '
                  '${recipe.cookTimeMinutes} րոպե',
                ),

                Text(
                  'Դժվարություն՝ ${recipe.difficulty}',
                ),

                const SizedBox(height: 24),

                const Text(
                  'Բաղադրիչներ',
                  style: TextStyle(
                    fontSize: 21,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 8),

                ...recipe.ingredients.map((ingredient) {
                  return ListTile(
                    leading: const Icon(
                      Icons.check_circle,
                      color: Colors.green,
                    ),
                    title: Text(ingredient),
                  );
                }),

                const SizedBox(height: 20),

                const Text(
                  'Պատրաստման քայլեր',
                  style: TextStyle(
                    fontSize: 21,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 8),

                ...recipe.instructions
                    .asMap()
                    .entries
                    .map((entry) {
                  return ListTile(
                    leading: CircleAvatar(
                      child: Text(
                        '${entry.key + 1}',
                      ),
                    ),
                    title: Text(entry.value),
                  );
                }),
              ],
            ),
          );
        },
      ),
    );
  }
}
