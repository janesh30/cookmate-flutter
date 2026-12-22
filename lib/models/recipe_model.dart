class RecipeModel {
  final String id;
  final String title;
  final String category;
  final int prepTime; // in minutes
  final int servings;
  final List<String> ingredients;
  final List<String> steps;
  final bool isFavourite;

  RecipeModel({
    required this.id,
    required this.title,
    required this.category,
    required this.prepTime,
    required this.servings,
    required this.ingredients,
    required this.steps,
    this.isFavourite = false,
  });

  // Converts this Recipe into a Map so Backend can save it to Firestore
  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'category': category,
      'prepTime': prepTime,
      'servings': servings,
      'ingredients': ingredients,
      'steps': steps,
      'isFavourite': isFavourite,
    };
  }

  // Converts Firestore data back into a Recipe so Frontend can display it
  factory RecipeModel.fromMap(String id, Map<String, dynamic> map) {
    return RecipeModel(
      id: id,
      title: map['title'] ?? '',
      category: map['category'] ?? 'General',
      prepTime: (map['prepTime'] ?? 0) as int,
      servings: (map['servings'] ?? 1) as int,
      ingredients: List<String>.from(map['ingredients'] ?? []),
      steps: List<String>.from(map['steps'] ?? []),
      isFavourite: map['isFavourite'] ?? false,
    );
  }
}