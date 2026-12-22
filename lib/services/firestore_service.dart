import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/recipe_model.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // Points to the currently logged-in user's recipes collection
  CollectionReference> get _recipesRef {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) {
      throw Exception('User must be logged in to access recipes.');
    }
    return _db.collection('users').doc(uid).collection('recipes');
  }

  // READ: Live stream of all recipes for the logged-in user
  Stream<List<RecipeModel>> watchRecipes() {
    return _recipesRef.snapshots().map((snapshot) {
      return snapshot.docs
          .map((doc) => RecipeModel.fromMap(doc.id, doc.data()))
          .toList();
    });
  }

  // CREATE: Add a new recipe
  Future<void> addRecipe(RecipeModel recipe) async {
    await _recipesRef.add(recipe.toMap());
  }

  // UPDATE: Edit an existing recipe
  Future<void> updateRecipe(RecipeModel recipe) async {
    await _recipesRef.doc(recipe.id).update(recipe.toMap());
  }

  // UPDATE: Quick favourite toggle
  Future<void> toggleFavourite(String recipeId, bool isFavourite) async {
    await _recipesRef.doc(recipeId).update({'isFavourite': isFavourite});
  }

  // DELETE: Remove a recipe
  Future<void> deleteRecipe(String recipeId) async {
    await _recipesRef.doc(recipeId).delete();
  }
}