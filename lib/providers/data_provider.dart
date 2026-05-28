import 'package:flutter/material.dart';
import 'package:flutter_practice_file/models/ingredient_model.dart';
import '../models/recipe_model.dart';
import '../services/data_service.dart';

// My provider that handles states and data
class DataProvider extends ChangeNotifier {
  final DataService service = DataService(); // Where the data will come from
  List<RecipeModel> _recipes = []; 
  List<IngredientModel> _ingredients = [];
  bool _isLoading = false;

  List<RecipeModel> get recipes => _recipes;
  List<IngredientModel> get ingredients => _ingredients; 
  bool get isLLoading => _isLoading;

  // Fetches the recipes from the service class while also toggling the circular loading screen
  Future<void> fetchRecipes() async { 
    _isLoading = true;
    notifyListeners();

    try {
      _recipes = await service.fetchFromApi(ingredients);
      _isLoading = false;
    } 
    catch(e) {
      _isLoading = false;
    }
    finally {notifyListeners();}
  }
  // Adds the submitted ingredient by the user to the provider's list of ingredients
  void addIngredient(String text) {
    IngredientModel ingredient = IngredientModel(name: text);
    _ingredients.add(ingredient);
    notifyListeners();
  }
  // removes ingredient chosen by the user from the provider's list of ingredients
  void removeIngredient(String name) {
    ingredients.removeWhere((item) => item.name == name);
    notifyListeners();
  }
}

