
import 'dart:math';

import '../models/recipe.dart';
import 'recipe_repository.dart';

class FakeRecipeRepository implements RecipeRepository {
  final List<Recipe> recipes = const [
    Recipe(
      id: 1,
      name: 'Italian Pasta',
      cuisine: 'Italian',
      cookTimeMinutes: 25,
      difficulty: 'Easy',
      rating: 4.8,
      image: '',
      ingredients: ['Pasta', 'Tomato', 'Cheese'],
      instructions: [
        'Boil the pasta.',
        'Prepare the tomato sauce.',
        'Mix and serve.',
      ],
    ),
    Recipe(
      id: 2,
      name: 'Chicken Curry',
      cuisine: 'Indian',
      cookTimeMinutes: 40,
      difficulty: 'Medium',
      rating: 4.7,
      image: '',
      ingredients: ['Chicken', 'Curry', 'Rice'],
      instructions: [
        'Prepare the chicken.',
        'Add curry and spices.',
        'Cook and serve.',
      ],
    ),
    Recipe(
      id: 3,
      name: 'Greek Salad',
      cuisine: 'Greek',
      cookTimeMinutes: 15,
      difficulty: 'Easy',
      rating: 4.5,
      image: '',
      ingredients: ['Tomato', 'Cucumber', 'Cheese'],
      instructions: [
        'Cut the vegetables.',
        'Add cheese.',
        'Mix and serve.',
      ],
    ),
    Recipe(
      id: 4,
      name: 'Sushi',
      cuisine: 'Japanese',
      cookTimeMinutes: 50,
      difficulty: 'Medium',
      rating: 4.9,
      image: '',
      ingredients: ['Rice', 'Fish', 'Nori'],
      instructions: [
        'Prepare the rice.',
        'Prepare the fish.',
        'Roll the sushi.',
      ],
    ),
    Recipe(
      id: 5,
      name: 'French Toast',
      cuisine: 'French',
      cookTimeMinutes: 20,
      difficulty: 'Easy',
      rating: 4.6,
      image: '',
      ingredients: ['Bread', 'Egg', 'Milk'],
      instructions: [
        'Mix egg and milk.',
        'Dip the bread.',
        'Fry until golden.',
      ],
    ),
    Recipe(
      id: 6,
      name: 'Beef Steak',
      cuisine: 'American',
      cookTimeMinutes: 35,
      difficulty: 'Medium',
      rating: 4.9,
      image: '',
      ingredients: ['Beef', 'Salt', 'Pepper'],
      instructions: [
        'Season the beef.',
        'Cook the steak.',
        'Serve.',
      ],
    ),
  ];

  @override
  Future<List<Recipe>> fetchRecipes() async {
    await Future.delayed(const Duration(seconds: 2));

    if (Random().nextInt(3) == 0) {
      throw Exception('Fake repository error');
    }

    return recipes;
  }

  @override
  Future<Recipe> fetchRecipeById(int id) async {
    await Future.delayed(const Duration(seconds: 2));

    return recipes.firstWhere(
      (recipe) => recipe.id == id,
    );
  }

  @override
  Future<List<Recipe>> searchRecipes(String query) async {
    await Future.delayed(const Duration(seconds: 2));

    return recipes.where((recipe) {
      return recipe.name.toLowerCase().contains(
            query.toLowerCase(),
          );
    }).toList();
  }
}
