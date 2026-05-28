import 'package:flutter/material.dart';
import 'recipe_details_screen.dart';
import '../providers/data_provider.dart';
import 'package:provider/provider.dart';
import '../models/recipe_model.dart';

// Where the results are presented
class ResultsScreen extends StatelessWidget {
  const ResultsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final recipeProvider = context.watch<DataProvider>();
    final recipeList = recipeProvider.recipes;

    return Scaffold(
      backgroundColor: Colors.grey[50],

      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        automaticallyImplyLeading: false, // hides the default back button
        title: const Text(
          "Matching Recipes",
          style: TextStyle(
            color: Colors.black87,
            fontWeight: FontWeight.bold,
            fontSize: 22,
          ),
        ),
        centerTitle: true,
      ),
      
   
      body: recipeProvider.isLLoading
        ? const Center(child: CircularProgressIndicator())
        : ListView.builder(
        padding: const EdgeInsets.only(top: 8.0, left: 16.0, right: 16.0, bottom: 80.0), // Extra bottom padding so items don't hide behind the bar
        itemCount: context.read<DataProvider>().recipes.length,
        itemBuilder: (context, index) {
          final recipe = recipeList[index];

          return RecipeMagazineCard(recipe: recipe);
        },
      ),

      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pop(context);
        },
        backgroundColor: Colors.deepOrange,
        elevation: 2.0,
        shape: const CircleBorder(), 
        child: const Icon(Icons.edit, color: Colors.white), 
      ),


      bottomNavigationBar: BottomAppBar(
        color: Colors.amber[200],
        shape: const CircularNotchedRectangle(),
        notchMargin: 8.0,
        elevation: 10,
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

// Customized Widget that allow images to take up 70% of space per recipe card
class RecipeMagazineCard extends StatelessWidget {
  final RecipeModel recipe;
  const RecipeMagazineCard({super.key, required this.recipe});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () { Navigator.push(
        context, MaterialPageRoute(
          builder: (context) => RecipeDetailsScreen(recipe: recipe)));},
      child: Container(
        margin: const EdgeInsets.only(bottom: 20.0),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16.0),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 12,
              offset: const Offset(0, 4), 
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(16.0),
                topRight: Radius.circular(16.0),
              ),
              child: AspectRatio(
                aspectRatio: 16 / 10, 
                child: Image.network(
                  recipe.imageUrl,
                  fit: BoxFit.cover,
                ),
              ),
            ),

            // Below the image are the recipe Title, cooking time & missed ingredient count
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Recipe Title
                  Text(
                    recipe.title,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis, // Clean cuts long titles with ...
                  ),
                  const SizedBox(height: 8),

                  Row(
                    children: [
                      // Cooking Time
                      Icon(Icons.access_time, size: 16, color: Colors.grey[600]),
                      const SizedBox(width: 4),
                      Text(
                        "${recipe.readyInMinutes}",
                        style: TextStyle(color: Colors.grey[600], fontSize: 14),
                      ),
                      const SizedBox(width: 16),

                      // missed ingredient count
                      Icon(Icons.restaurant, size: 16, color: Colors.deepOrange[400]),
                      const SizedBox(width: 4),
                      Text(
                        "${recipe.missedIngredientsCount}",
                        style: TextStyle(
                          color: Colors.deepOrange[400], 
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      )
    );
  }
}