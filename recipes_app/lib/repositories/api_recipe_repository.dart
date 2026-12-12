
import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/recipe.dart';
import 'recipe_repository.dart';

class ApiRecipeRepository implements RecipeRepository {
  static const String _baseUrl =
      'https://dummyjson.com/recipes';

  @override
  Future<List<Recipe>> fetchRecipes() async {
    try {
      final response = await http
          .get(Uri.parse(_baseUrl))
          .timeout(const Duration(seconds: 10));

      if (response.statusCode != 200) {
        throw Exception(
          'Սերվերի սխալ՝ ${response.statusCode}',
        );
      }

      final Map<String, dynamic> decoded =
          jsonDecode(response.body) as Map<String, dynamic>;

      final List<dynamic> recipesJson =
          decoded['recipes'] as List<dynamic>;

      return recipesJson.map((json) {
        return Recipe.fromJson(
          json as Map<String, dynamic>,
        );
      }).toList();
    } on TimeoutException {
      throw Exception(
        'Սերվերը 10 վայրկյանում չպատասխանեց։',
      );
    }
  }

  @override
  Future<Recipe> fetchRecipeById(int id) async {
    try {
      final response = await http
          .get(Uri.parse('$_baseUrl/$id'))
          .timeout(const Duration(seconds: 10));

      if (response.statusCode != 200) {
        throw Exception(
          'Բաղադրատոմսը չի գտնվել։',
        );
      }

      final Map<String, dynamic> decoded =
          jsonDecode(response.body) as Map<String, dynamic>;

      return Recipe.fromJson(decoded);
    } on TimeoutException {
      throw Exception(
        'Սերվերը 10 վայրկյանում չպատասխանեց։',
      );
    }
  }

  @override
  Future<List<Recipe>> searchRecipes(String query) async {
    try {
      final uri = Uri.parse('$_baseUrl/search').replace(
        queryParameters: {'q': query},
      );

      final response = await http
          .get(uri)
          .timeout(const Duration(seconds: 10));

      if (response.statusCode != 200) {
        throw Exception(
          'Որոնման սխալ՝ ${response.statusCode}',
        );
      }

      final Map<String, dynamic> decoded =
          jsonDecode(response.body) as Map<String, dynamic>;

      final List<dynamic> recipesJson =
          decoded['recipes'] as List<dynamic>;

      return recipesJson.map((json) {
        return Recipe.fromJson(
          json as Map<String, dynamic>,
        );
      }).toList();
    } on TimeoutException {
      throw Exception(
        'Որոնման ժամանակը սպառվեց։',
      );
    }
  }
}
