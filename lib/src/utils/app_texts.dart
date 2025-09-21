class AppTexts {

  String mainTitle = "BarCraft";
  String typeSerie = "bebidas";
  String portadas_title = "Favoritos";

  static final AppTexts _appTexts = AppTexts.constructorInterno();

  AppTexts.constructorInterno();

  factory AppTexts(){
    return _appTexts;
  }

}