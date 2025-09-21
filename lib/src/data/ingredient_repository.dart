
import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:barcraft/src/data/cocktail_repository.dart';
import 'package:barcraft/src/data/model/ingredient_response.dart';

class IngredientRepository {

  Future<IngredientResponse?> fetchIngredientByName(String name) async {

    final response = await http.get(
      Uri.parse("${CocktailRepository.baseUrl}/search.php?i=$name")
    );


    if(response.statusCode == 200){
      final decodedJson = jsonDecode(response.body) as Map<String , dynamic>;

      if(decodedJson["ingredients"] != null){
        final ingredientList = decodedJson["ingrediens"] as List<dynamic>;
        
        return IngredientResponse.fromJson(ingredientList.first);
      }else {
        return null;
      }

    }else{
      throw Exception("Error al obtener el ingrediente ${response.statusCode}");
    }

  }
  

}

void main() async {
  // Necesitas marcar main como async
  IngredientRepository repo = IngredientRepository();

  try {
    IngredientResponse? res = await repo.fetchIngredientByName("Vodka");

    if (res != null) {
      print("Nombre: ${res.name}");
      print("Descripción: ${res.description}");
      print("Tipo: ${res.type}");
      print("Alcohol: ${res.alcohol}");
    } else {
      print("No se encontró el ingrediente.");
    }
  } catch (e) {
    print("Error: $e");
  }
}