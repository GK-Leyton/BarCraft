import 'package:flutter/material.dart';

class AppColors {

  final Color mainBackground = const Color.fromARGB(255, 16, 16, 16);
  final Color icons_title_color = Colors.white;
  final Color item_text = Colors.white70;
  final Color headerBackgroundColor = const Color.fromARGB(255, 41, 40, 39);
  final Color dividerColor = const Color.fromARGB(255, 62, 62, 6);
  final Color secondaryBackground = const Color.fromARGB(100, 43, 43, 43);
  final Color boxShadowColor = Colors.amberAccent;
  final Color favouriteItem = Colors.red;
  final Color detailBackGroudcolor = Colors.black;


  static final AppColors _appColors = AppColors.constructorInterno();

  AppColors.constructorInterno();

  factory AppColors(){
    return _appColors;
  }

}