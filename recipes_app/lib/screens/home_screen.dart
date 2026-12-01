import 'package:flutter/material.dart';

import '../models/recipe.dart';
import '../repositories/fake_recipe_repository.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final FakeRecipeRepository _repository = FakeRecipeRepository();

  // Future y pahum enq popoxakani mej  vorpeszi setState i jamanak chstexcvi
  late Future<List<Recipe>> _recipesFuture;

  // yntrvac filtry skzbum petq e lini (bolory)
  String _selectedDifficulty = 'Բոլորը';
  final List<String> _filters = ['Բոլորը', 'Easy', 'Medium'];

  @override
  void initState() {
    super.initState();
    // Future y stexcum enq miayn initState um
    _recipesFuture = _repository.fetchRecipes();
  }

  //krkin pordzel ev Pull-to-refresh i hamar
  Future<void> _reloadRecipes() async {
    setState(() {
      _recipesFuture = _repository.fetchRecipes();
    });
    //spasum enq vorpeszi RefreshIndicator i pttvox nshany chisht pahin anhetana
    await _recipesFuture;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Բաղադրատոմսեր'), centerTitle: true),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(
              vertical: 8.0,
              horizontal: 16.0,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: _filters.map((filter) {
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 6.0),
                  child: ChoiceChip(
                    label: Text(filter),
                    selected: _selectedDifficulty == filter,
                    onSelected: (bool selected) {
                      if (selected) {
                        // filtry poxelis miayn tarmacnum enq UI y  aranc noric tvyal bernelu
                        setState(() {
                          _selectedDifficulty = filter;
                        });
                      }
                    },
                  ),
                );
              }).toList(),
            ),
          ),

          // glxavor cucak FutureBuilder ov
          Expanded(
            child: FutureBuilder<List<Recipe>>(
              future: _recipesFuture,
              builder: (context, snapshot) {
                // bernum e spinner
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }

                // ete sxal e berum e krkin pordzir kochaky
                if (snapshot.hasError) {
                  return Center(
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(
                            Icons.error_outline,
                            color: Colors.red,
                            size: 48,
                          ),
                          const SizedBox(height: 12),
                          Text(
                            'Սխալ տեղի ունեցավ.\n${snapshot.error}',
                            textAlign: TextAlign.center,
                            style: const TextStyle(fontSize: 16),
                          ),
                          const SizedBox(height: 16),
                          ElevatedButton.icon(
                            onPressed: _reloadRecipes,
                            icon: const Icon(Icons.refresh),
                            label: const Text('Կրկին փորձել'),
                          ),
                        ],
                      ),
                    ),
                  );
                }

                // ete datark e asum e baxadratomser chkan
                final allRecipes = snapshot.data ?? [];
                if (allRecipes.isEmpty) {
                  return const Center(
                    child: Text(
                      'Բաղադրատոմսեր չկան',
                      style: TextStyle(fontSize: 18),
                    ),
                  );
                }

                //filtrum enq arden bernvac cucaky ChoiceChipi
                final filteredRecipes = _selectedDifficulty == 'Բոլորը'
                    ? allRecipes
                    : allRecipes
                          .where(
                            (recipe) =>
                                recipe.difficulty == _selectedDifficulty,
                          )
                          .toList();

                // Pull to refresh + tvyalneri cucak
                return RefreshIndicator(
                  onRefresh: _reloadRecipes,
                  child: filteredRecipes.isEmpty
                      ? ListView(
                          children: const [
                            SizedBox(height: 100),
                            Center(
                              child: Text(
                                'Այս դժվարությամբ բաղադրատոմսեր չկան',
                              ),
                            ),
                          ],
                        )
                      : ListView.builder(
                          itemCount: filteredRecipes.length,
                          itemBuilder: (context, index) {
                            final recipe = filteredRecipes[index];
                            return Card(
                              margin: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 8,
                              ),
                              child: ListTile(
                                title: Text(
                                  recipe.name,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                subtitle: Text(
                                  '${recipe.cuisine} • ${recipe.cookTimeMinutes} րոպե • ${recipe.difficulty}',
                                ),
                                trailing: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    const Icon(
                                      Icons.star,
                                      color: Colors.amber,
                                      size: 20,
                                    ),
                                    const SizedBox(width: 4),
                                    Text(
                                      recipe.rating.toString(),
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 15,
                                      ),
                                    ),
                                  ],
                                ),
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
