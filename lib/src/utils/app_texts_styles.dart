import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:barcraft/src/utils/app_colors.dart';
import 'package:barcraft/src/utils/app_measure_by_percentaje.dart';

class AppTextsStyles {

  final AppMeasureByPercentaje medidas = AppMeasureByPercentaje();

  TextStyle mainTitle (BuildContext context){
    return TextStyle(    
    fontSize: medidas.heigthMeasures["4"]!(context), 
    color: AppColors().icons_title_color,
    fontWeight: FontWeight.bold,
    height: 1.0
    );
  } 

    TextStyle subTitle (BuildContext context){
    return TextStyle(
    fontSize: medidas.heigthMeasures["2"]!(context) , 
    color: AppColors().icons_title_color,
    fontWeight: FontWeight.w400,
    height: 1.0    
    );

    }

    TextStyle itemTitle (BuildContext context){
    return TextStyle(
    fontSize: medidas.generiMeasure.personalized_heigth(context, 0.028) , 
    color: AppColors().icons_title_color,
    fontWeight: FontWeight.bold,
    height: 1.0    
    );
    }

    TextStyle itemSubtitle (BuildContext context){
    return TextStyle(
    fontSize: medidas.generiMeasure.personalized_heigth(context, 0.024) , 
    color: AppColors().icons_title_color,
    fontWeight: FontWeight.w500,
    height: 1.0    
    );
    }

    TextStyle itemText (BuildContext context){
    return TextStyle(
    fontSize: medidas.generiMeasure.personalized_heigth(context, 0.022) , 
    color: AppColors().item_text,
    fontWeight: FontWeight.w300,
    height: 1.0    
    );
    }

    TextStyle detailMainText (BuildContext context){
    return TextStyle(
    fontSize: medidas.generiMeasure.personalized_heigth(context, 0.026) , 
    color: AppColors().detailBackGroudcolor,    
    fontWeight: FontWeight.bold,
    height: 1.0    
    );
    }

    TextStyle detailText (BuildContext context){
    return TextStyle(
    fontSize: medidas.generiMeasure.personalized_heigth(context, 0.020) , 
    color: AppColors().detailBackGroudcolor,
    fontWeight: FontWeight.w400,
    height: 1.0    
    );
    }

    static final AppTextsStyles _appTextsStyles = AppTextsStyles.constructorInterno();

    AppTextsStyles.constructorInterno();

    factory AppTextsStyles(){
      return _appTextsStyles;
    }
}