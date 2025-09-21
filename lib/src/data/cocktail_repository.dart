
import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:barcraft/src/data/model/cocktail_response.dart';

class CocktailRepository {

  static const String baseUrl = "https://www.thecocktaildb.com/api/json/v1/1";

  /*se define la funcion que va a buscar los cocteles*/

  Future<List<CocktailResponse>> fetchCocktailsByFirstLetter(String letter) async {
    final response = await http.get(
      Uri.parse("$baseUrl/search.php?f=$letter")
    );

    if(response.statusCode == 200){
      final decodedJson = jsonDecode(response.body) as Map<String, dynamic>;

      if(decodedJson["drinks"] != null){
        final drinks = decodedJson["drinks"] as List<dynamic>;
        return drinks.map((drink) =>
          CocktailResponse.fromJson(drink as Map<String , dynamic>)
        ).toList();
      }else{
        return[];
      }
    }else{
        throw Exception("Error al obtener los cocteles : ${response.statusCode}");
      }
  }

}