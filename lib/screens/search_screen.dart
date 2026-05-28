import 'package:flutter/material.dart';
import 'result_screen.dart';
import 'package:provider/provider.dart';
import '../providers/data_provider.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  // For the textfield where the ingredients are entered 
  final TextEditingController _ingredientController = TextEditingController();

  @override
  void dispose() {
    _ingredientController.dispose();
    super.dispose();
  }
  // Sents the ingredient inputed by the user to the Provider
  void _submitIngredient(String text) {
    final ingredient = _ingredientController.text.trim().toLowerCase();

    if (text.isNotEmpty) {
      context.read<DataProvider>().addIngredient(ingredient);
      _ingredientController.clear();
    }
  }
  @override
  Widget build(BuildContext context) {
    final recipeProvider = context.watch<DataProvider>();
    
    return Scaffold(
      backgroundColor: Colors.grey[50],
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 40),
              // Main Heading & Subtitle
              const Text(
                "What's in your\npantry?",
                style: TextStyle(
                  fontSize: 36,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                  height: 1.2,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                "Enter your ingredients and we'll find the perfect matching recipe.",
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey[600],
                ),
              ),
              const SizedBox(height: 32),

              // Ingredient input bar
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.04),
                      blurRadius: 16,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: TextField(
                  controller: _ingredientController,
                  decoration: InputDecoration(
                    hintText: "Add ingredient (e.g., chicken, tomato)",
                    hintStyle: TextStyle(color: Colors.grey[400]),
                    prefixIcon: Icon(Icons.search, color: Colors.grey[400]),
                    suffixIcon: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: IconButton(
                        icon: const Icon(Icons.add_circle, color: Colors.deepOrange),
                        onPressed: () => _submitIngredient(_ingredientController.text),
                      ),
                    ),
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // Ingredients in a chip
              Expanded(
                child: SingleChildScrollView(
                  child: Wrap(
                    spacing: 10.0,
                    runSpacing: 10.0,
                    children: recipeProvider.ingredients.map((ingredient) { //The screen using the provider's ingredient list
                      return Chip(
                        label: Text(
                          ingredient.name,
                          style: const TextStyle(
                            color: Colors.black87,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        backgroundColor: Colors.white,
                        side: BorderSide(color: Colors.grey[200]!),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                        deleteIcon: const Icon(Icons.close, size: 16, color: Colors.grey),
                        onDeleted: () => recipeProvider.removeIngredient(ingredient.name),
                      );
                    }).toList(),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          context.read<DataProvider>().fetchRecipes();
          Navigator.push(context, MaterialPageRoute(builder: (context) => const ResultsScreen()));  // Action to find recipes
        },
        backgroundColor: Colors.deepOrange,
        elevation: 2.0,
        shape: const CircleBorder(), 
        child: const Icon(Icons.restaurant_menu, color: Colors.white),
      ),


      bottomNavigationBar: BottomAppBar(
        color: Colors.amber[200],
        shape: const CircularNotchedRectangle(), 
        notchMargin: 8.0, 
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
  
            IconButton(
              icon: const Icon(Icons.history, color: Colors.grey),
              onPressed: () {},
            ),
          
            IconButton(
              icon: const Icon(Icons.favorite_border, color: Colors.grey),
              onPressed: () {}, 
            ),
          ],
        ),
      ),
    );
  }
}