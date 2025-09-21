

import 'package:flutter/material.dart';
import 'package:barcraft/src/data/model/cocktail_response.dart';
import 'package:barcraft/src/pages/detail_page.dart';

void navigateFun(BuildContext context , CocktailResponse cocktail , Color color){

  Navigator.of(context ).push(MaterialPageRoute(builder: ( (context) => new DetailPage(cocktail: cocktail, color: color,))));

}