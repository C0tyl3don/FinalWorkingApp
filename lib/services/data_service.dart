import 'package:flutter_practice_file/models/ingredient_model.dart';
import "package:http/http.dart" as http;
import 'dart:convert';
import '../models/recipe_model.dart';
import 'package:flutter/services.dart';

class DataService {

  // Method para maghugot ng mga recipes mula sa Spoonacular Api
  Future<List<RecipeModel>> fetchFromApi(List<IngredientModel> ingredientsobj) async { // put ingredient parameter to use this method
    final String _apiKey = '58e0b899f4914ec2b699cb4e7a1d59a9';
    final String baseUrl = 'https://api.spoonacular.com/recipes/complexSearch';
    
    // iterates each ingredient object, tapos inaapend with a ',' sa variable ingredients
    String ingredients = ingredientsobj.map((item) => item.name).join(','); 

    // The endpoint, number = 5 means that only the top 5 matched recipes are sent
    final String url = '$baseUrl?query=$ingredients&instructionsRequired=true&fillIngredients=true&addRecipeInformation=true&sort=min-missing-ingredients&number=5&apiKey=$_apiKey';

    // Debug purposes
    print("Sending request to: $url");

    // wrapped inside the try - catch block just in case may problema sa network
    try {
      
      final response = await http.get(Uri.parse(url));
      
      // checks if the HTTP request is OK
      if (response.statusCode == 200) {
        
        // The body of the request is incased in a map<String, dynamic> format
        final Map<String, dynamic> responseData = jsonDecode(response.body);

        // The list of recipes which is in the form of a list of maps are behind the key pair "results"
        final List<dynamic> results = responseData["results"] ?? [];
        
        // Submits each recipe map to the recipe model factory. kung saan macoconvert ito into a proper recipe model
        // then makes the iterable into a list
        return results.map((recipeJson) => RecipeModel.fromJson(recipeJson)).toList();
      } else {
          print("Server Error: Status Code ${response.statusCode}");
          print("Response Body: ${response.body}");
          return [{"Error Message" : response.body}].map((errorJson) => RecipeModel.fromJson(errorJson)).toList();
      }
    } catch(e) {
        print("Connection Error: $e");
        return [{"Error Message" : e}].map((errorJson) => RecipeModel.fromJson(errorJson)).toList();
    }
  }
  // For debugging purposes. A mockup payload that mimics ang paghugot ng recipes mula sa labas.
  // para hindi maubos ang aking points sa kakarequest mula sa api.
  Future<List<RecipeModel>> fetchFromMock() async {
    final String response = await rootBundle.loadString('assets/mocks/spoonacular_mock.json');

    final Map<String, dynamic> data = json.decode(response);

    final List<dynamic> recipes = data["results"];

    return recipes.map((recipeJson) => RecipeModel.fromJson(recipeJson)).toList();
  }
}