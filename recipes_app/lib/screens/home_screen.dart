
import 'package:flutter/material.dart';

import '../models/recipe.dart';
import '../repositories/recipe_repository.dart';
import '../repositories/api_recipe_repository.dart';
// import '../repositories/fake_recipe_repository.dart';

import 'recipe_details_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // API-ից Fake անցնելու համար փոխիր միայն այս տողը։
  final RecipeRepository repository = ApiRecipeRepository();

  late Future<List<Recipe>> recipesFuture;

  final TextEditingController searchController =
      TextEditingController();

  String selectedDifficulty = 'Բոլորը';
  String currentQuery = '';

  @override
  void initState() {
    super.initState();
    recipesFuture = repository.fetchRecipes();
  }

  Future<void> searchRecipes(String query) async {
    currentQuery = query.trim();

    setState(() {
      recipesFuture = currentQuery.isEmpty
          ? repository.fetchRecipes()
          : repository.searchRecipes(currentQuery);
    });
  }

  void retry() {
    setState(() {
      recipesFuture = currentQuery.isEmpty
          ? repository.fetchRecipes()
          : repository.searchRecipes(currentQuery);
    });
  }

  Future<void> refreshRecipes() async {
    final Future<List<Recipe>> newFuture =
        currentQuery.isEmpty
            ? repository.fetchRecipes()
            : repository.searchRecipes(currentQuery);

    setState(() {
      recipesFuture = newFuture;
    });

    try {
      await newFuture;
    } catch (_) {
      // Սխալը ցուցադրում է FutureBuilder-ը։
    }
  }

  List<Recipe> filterRecipes(List<Recipe> recipes) {
    if (selectedDifficulty == 'Բոլորը') {
      return recipes;
    }

    return recipes.where((recipe) {
      return recipe.difficulty.toLowerCase() ==
          selectedDifficulty.toLowerCase();
    }).toList();
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Recipes App',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              controller: searchController,
              onSubmitted: searchRecipes,
              decoration: InputDecoration(
                hintText: 'Որոնել բաղադրատոմս...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: IconButton(
                  onPressed: () {
                    searchController.clear();
                    searchRecipes('');
                  },
                  icon: const Icon(Icons.clear),
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Wrap(
              spacing: 8,
              children: [
                'Բոլորը',
                'Easy',
                'Medium',
              ].map((difficulty) {
                return ChoiceChip(
                  label: Text(difficulty),
                  selected:
                      selectedDifficulty == difficulty,
                  onSelected: (selected) {
                    setState(() {
                      selectedDifficulty = difficulty;
                    });
                  },
                );
              }).toList(),
            ),
          ),

          const SizedBox(height: 10),

          Expanded(
            child: FutureBuilder<List<Recipe>>(
              future: recipesFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState ==
                    ConnectionState.waiting) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                }

                if (snapshot.hasError) {
                  return Center(
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        mainAxisAlignment:
                            MainAxisAlignment.center,
                        children: [
                          const Icon(
                            Icons.error_outline,
                            size: 60,
                            color: Colors.red,
                          ),
                          const SizedBox(height: 12),
                          const Text(
                            'Սխալ տվյալներ ստանալու ժամանակ',
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 16),
                          ElevatedButton.icon(
                            onPressed: retry,
                            icon: const Icon(Icons.refresh),
                            label: const Text('Կրկին փորձել'),
                          ),
                        ],
                      ),
                    ),
                  );
                }

                final recipes = snapshot.data ?? [];

                final filteredRecipes =
                    filterRecipes(recipes);

                if (filteredRecipes.isEmpty) {
                  return Center(
                    child: Text(
                      currentQuery.isNotEmpty
                          ? 'Ոչինչ չի գտնվել'
                          : 'Բաղադրատոմսեր չկան',
                      style: const TextStyle(fontSize: 18),
                    ),
                  );
                }

                return RefreshIndicator(
                  onRefresh: refreshRecipes,
                  child: ListView.builder(
                    physics:
                        const AlwaysScrollableScrollPhysics(),
                    padding: const EdgeInsets.all(12),
                    itemCount: filteredRecipes.length,
                    itemBuilder: (context, index) {
                      final recipe =
                          filteredRecipes[index];

                      return Card(
                        elevation: 3,
                        margin: const EdgeInsets.only(
                          bottom: 12,
                        ),
                        child: ListTile(
                          contentPadding:
                              const EdgeInsets.all(10),
                          leading: ClipRRect(
                            borderRadius:
                                BorderRadius.circular(8),
                            child: Image.network(
                              recipe.image,
                              width: 75,
                              height: 75,
                              fit: BoxFit.cover,
                              errorBuilder:
                                  (context, error, stackTrace) {
                                return const SizedBox(
                                  width: 75,
                                  height: 75,
                                  child: Icon(
                                    Icons.restaurant,
                                    size: 35,
                                  ),
                                );
                              },
                            ),
                          ),
                          title: Text(
                            recipe.name,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          subtitle: Padding(
                            padding:
                                const EdgeInsets.only(top: 6),
                            child: Text(
                              '${recipe.cuisine}\n'
                              '${recipe.cookTimeMinutes} րոպե • '
                              '${recipe.difficulty}',
                            ),
                          ),
                          trailing: Text(
                            '⭐ ${recipe.rating}',
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) {
                                  return RecipeDetailsScreen(
                                    id: recipe.id,
                                  );
                                },
                              ),
                            );
                          },
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
