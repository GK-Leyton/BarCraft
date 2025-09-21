
class IngredientResponse {

  final String name;
  final String description;
  final String type;
  final String? alcohol;

  IngredientResponse({
    required this.description,
    required this.name,
    required this.type,
    this.alcohol
  });


  factory IngredientResponse.fromJson(Map<String , dynamic> json){

    return IngredientResponse(
      name: json["strIngredient"] as String,
      description: json["strDescription"] as String,
      type: json["strType"] as String,
      alcohol: json["strAlcohol"] as String?
    );
  }

}