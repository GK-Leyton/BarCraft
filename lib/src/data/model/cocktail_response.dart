
class CocktailResponse {
  final String id;
  final String name;
  final String? category;
  final String? alcoholic;
  final String? glass;
  final String? instructions;
  final String? instructionsES;
  final String? thumbnail;
  final List<IngredientMeasure > ingredients;
  bool isFavourite = false;

  CocktailResponse({
    required this.id,
    required this.name,
    this.category,
    this.alcoholic,
    this.glass,
    this.instructions,
    this.instructionsES,
    this.thumbnail,
    required this.ingredients,
    required this.isFavourite
  });

  factory CocktailResponse.fromJson(Map<String , dynamic>  json){
    List<IngredientMeasure> ingredients = [];

    for(int i = 1; i <= 15 ; i++){
      final ingredient = json["strIngredient$i"];
      final measure = json["strMeasure$i"];

      if(ingredient != null && ingredient.toString().trim().isNotEmpty){
        ingredients.add(
          IngredientMeasure(
            ingredient: ingredient, 
            measure: measure)
        );
      }      
    }

    

    return CocktailResponse(
      id: json["idDrink"] as String, 
      name: json["strDrink"] as String, 
      category: json["strCategory"] as String?,
      alcoholic: json["strAlcoholic"] as String?,
      glass: json["strGlass"] as String?,
      instructions: json["strInstructions"] as String?,
      instructionsES: json["strInstructionsES"] as String?,
      thumbnail: json["strDrinkThumb"] as String?,
      ingredients: ingredients,
      isFavourite: false
      );

  }


  Map<String, dynamic> toJson(){
      final Map<String, dynamic> data = {
        "idDrink" : id,
        "strDrink" :name,
        "strCategory" :category,
        "strAlcoholic" :alcoholic,
        "strGlass" :glass,
        "strInstructions" :instructions,
        "strInstructionsES" :instructionsES,
        "strDrinkThumb" :thumbnail,
      };

      for(int i = 0 ; i < ingredients.length ; i++){
        data["strIngredient${i+1}"] = ingredients[i].ingredient;
        data["strMeasure${i+1}"] = ingredients[i].measure;

      }


      return data;
    }

}




class IngredientMeasure {
  final String ingredient;
  final String? measure;

  IngredientMeasure ({
    required this.ingredient,
    required this.measure
  });
}