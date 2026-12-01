class Recipe {
  final String id;
  final String name;
  final String cuisine;
  final int cookTimeMinutes;
  final String difficulty;
  final double rating;

  Recipe({
    required this.id,
    required this.name,
    required this.cuisine,
    required this.cookTimeMinutes,
    required this.difficulty,
    required this.rating,
  });
}

// 6 baxadratoms kexc cucakum
final List<Recipe> mockRecipes = [
  Recipe(
    id: '1',
    name: 'Խորոված',
    cuisine: 'Հայկական',
    cookTimeMinutes: 45,
    difficulty: 'Medium',
    rating: 4.9,
  ),
  Recipe(
    id: '2',
    name: 'Պիցցա Մարգարիտա',
    cuisine: 'Իտալական',
    cookTimeMinutes: 25,
    difficulty: 'Easy',
    rating: 4.7,
  ),
  Recipe(
    id: '3',
    name: 'Տոլմա խաղողի թփով',
    cuisine: 'Հայկական',
    cookTimeMinutes: 60,
    difficulty: 'Medium',
    rating: 4.8,
  ),
  Recipe(
    id: '4',
    name: 'Կեսար աղցան',
    cuisine: 'Ամերիկյան',
    cookTimeMinutes: 15,
    difficulty: 'Easy',
    rating: 4.5,
  ),
  Recipe(
    id: '5',
    name: 'Սպագետտի Կարբոնարա',
    cuisine: 'Իտալական',
    cookTimeMinutes: 20,
    difficulty: 'Easy',
    rating: 4.6,
  ),
  Recipe(
    id: '6',
    name: 'Բորշ',
    cuisine: 'Ուկրաինական',
    cookTimeMinutes: 50,
    difficulty: 'Medium',
    rating: 4.7,
  ),
];
