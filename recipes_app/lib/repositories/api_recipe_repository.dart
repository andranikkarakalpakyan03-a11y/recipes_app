import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

import '../models/recipe.dart';
import 'recipe_repository.dart';
import 'recipe_exceptions.dart';

class ApiRecipeRepository implements RecipeRepository {
  static const String _baseUrl = 'https://dummyjson.com/recipes';

  Future<http.Response> _get(Uri uri) async {
    print('📡 GET ${uri.path}${uri.hasQuery ? '?${uri.query}' : ''}');

    late http.Response response;

    try {
      response = await http.get(uri).timeout(const Duration(seconds: 10));
    } on TimeoutException {
      throw ServerTimeoutException();
    } on SocketException {
      throw NoInternetException();
    } on http.ClientException {
      throw NoInternetException();
    }

    print('📡 Status: ${response.statusCode}');

    if (response.statusCode == 404) {
      throw RecipeNotFoundException();
    }

    if (response.statusCode != 200) {
      throw ServerException();
    }

    return response;
  }

  List<Recipe> _parseRecipes(http.Response response) {
    final decoded = jsonDecode(response.body) as Map<String, dynamic>;

    final recipesJson = decoded['recipes'] as List<dynamic>;

    final recipes = recipesJson.map((json) {
      return Recipe.fromJson(json as Map<String, dynamic>);
    }).toList();

    print('🍽️ Ստացվեց ${recipes.length} բաղադրատոմս');

    return recipes;
  }

  @override
  Future<List<Recipe>> fetchRecipes() async {
    final response = await _get(Uri.parse(_baseUrl));
    return _parseRecipes(response);
  }

  @override
  Future<Recipe> fetchRecipeById(int id) async {
    final response = await _get(Uri.parse('$_baseUrl/$id'));

    final decoded = jsonDecode(response.body) as Map<String, dynamic>;

    return Recipe.fromJson(decoded);
  }

  @override
  Future<List<Recipe>> searchRecipes(String query) async {
    final uri = Uri.parse('$_baseUrl/search')
        .replace(queryParameters: {'q': query});

    final response = await _get(uri);

    return _parseRecipes(response);
  }
}
