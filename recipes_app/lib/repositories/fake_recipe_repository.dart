import 'dart:math';

import '../models/recipe.dart';

class FakeRecipeRepository {
  final Random _random = Random();

  Future<List<Recipe>> fetchRecipes() async {
    // spsasum e 3 vayrkyan
    await Future.delayed(const Duration(seconds: 2));

    //  0,1,2 tveric ete talis e 0 klini false
    if (_random.nextInt(3) == 0) {
      throw Exception('Չհաջողվեց բեռնել բաղադրատոմսերը։ Ստուգեք կապը։');
    }

    // het e berum baxadratomsi cucaky
    return mockRecipes;
  }
}
