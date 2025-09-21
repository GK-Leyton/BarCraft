import 'package:flutter/material.dart';

class AppMeasureByPercentaje  {


  GeneriMeasure generiMeasure = GeneriMeasure();
  Map <String , double Function(BuildContext context)> heigthMeasures= {};
  Map <String , double Function(BuildContext context) > widthMeasures= {};

  static final AppMeasureByPercentaje _measure = AppMeasureByPercentaje.constructorInterno();

  AppMeasureByPercentaje.constructorInterno(){
    for(int i = 0 ; i <= 100 ; i++){
      heigthMeasures["$i"] = (context ){ return generiMeasure.personalized_heigth(context, i/100);};
      widthMeasures["$i"] = (context ){ return generiMeasure.personalized_width(context, i/100);};
    }
  }

  factory AppMeasureByPercentaje(){
    return _measure;
  }


}

class GeneriMeasure{



  double personalized_width (BuildContext context , double value){
    if (value > 1) return MediaQuery.of(context).size.width;
    if (value < 0) return 0;
    return MediaQuery.of(context).size.width * value;     
  }

  double personalized_heigth (BuildContext context , double value){
     if (value > 1) return MediaQuery.of(context).size.height;
    if (value < 0) return 0;
    return MediaQuery.of(context).size.height * value; 
    
  }
}