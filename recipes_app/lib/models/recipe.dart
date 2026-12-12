class Recipe {
  final int id;
  final String name;
  final String cuisine;
  final int cookTimeMinutes;
  final String difficulty;
  final double rating;
  final String image;
  final List<String> ingredients;
  final List<String> instructions;

  const Recipe({
    required this.id,
    required this.name,
    required this.cuisine,
    required this.cookTimeMinutes,
    required this.difficulty,
    required this.rating,
    required this.image,
    required this.ingredients,
    required this.instructions,
  });

  factory Recipe.fromJson(Map<String, dynamic> json) {
    return Recipe(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String? ?? '',
      cuisine: json['cuisine'] as String? ?? '',
      cookTimeMinutes: (json['cookTimeMinutes'] as num?)?.toInt() ?? 0,
      difficulty: json['difficulty'] as String? ?? '',
      rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
      image: json['image'] as String? ?? '',
      ingredients: (json['ingredients'] as List? ?? [])
          .map((item) => item.toString())
          .toList(),
      instructions: (json['instructions'] as List? ?? [])
          .map((item) => item.toString())
          .toList(),
    );
  }
}
