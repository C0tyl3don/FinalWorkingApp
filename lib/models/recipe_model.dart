// A data model for recipes
class RecipeModel {
  final String title;
  final int id;
  final String imageUrl;
  final List<String> ingredients;
  final List<String> instruction;
  final int missedIngredientsCount;
  final int readyInMinutes;
  final int servings;
  final String errorMsg;

  RecipeModel({
      required this.title,
      required this.id,
      required this.imageUrl,
      required this.ingredients,
      required this.instruction,
      required this.missedIngredientsCount,
      required this.readyInMinutes,
      required this.servings,
      required this.errorMsg
  });

  factory RecipeModel.fromJson(Map<String, dynamic> json) {
      // for extracting the list of maps na value pair ni analyzedInstruction
      // each map is an instruction per component of the dish. Dipping sauce and french fries for example
      final List<dynamic> analyzed = json['analyzedInstructions'] ?? [];
      List<String> parsedSteps = [];

      // For extracting the steps of the instruction then adding them to the list
      if (analyzed.isNotEmpty && analyzed[0] != null && analyzed[0]['steps'] != null) { // checks if the analyzedInstruction key has value and the steps themselves are there. fix this condition
        final List<dynamic> stepList = analyzed[0]['steps']; // fix this, what if there are two sub instructions? like french fries and dipping sauce?
        parsedSteps = stepList.map((s) => s['step'].toString()).toList(); // maps each step to string then store them in the list
      } else {parsedSteps = ['No specific instructions provided by this recipe'];}

      // Spoonacular Api gives two list of ingredients, Missed Ingredients (kung ano yung wala) and used Ingredients (kung ano yung meron)
      List<String> parsedIngredients = []; // Both will be added inside this List

  
      if (json['missedIngredients'] != null) {
        final List<dynamic> missed = json['missedIngredients'];
        parsedIngredients.addAll(missed.map((i) => i['original'].toString()));
      }
      if (json['usedIngredients'] != null) {
        final List<dynamic> used = json['usedIngredients'];
        parsedIngredients.addAll(used.map((i) => i['original'].toString()));
      }

      return RecipeModel(
          title: json['title'] ?? 'Unkonwn Recipe',
          id: json['id'] ?? 0,
          imageUrl: json['image'] ?? '',
          ingredients: parsedIngredients,
          instruction: parsedSteps,
          missedIngredientsCount: json['missedIngredientCount'] ?? 0,
          readyInMinutes: json['readyInMinutes'] ?? 0,
          servings: json['servings'] ?? 0,
          errorMsg: json['Error Message'] ?? 'No error found'
      );
  }
}