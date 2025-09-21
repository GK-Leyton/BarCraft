import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:barcraft/src/data/model/cocktail_response.dart';
import 'package:barcraft/src/data/cocktail_repository.dart';

class ApiIncomeData {
  static final List<CocktailResponse> _mainList = [];
  static ValueNotifier<List<CocktailResponse>> workerList = ValueNotifier([]);
  static final CocktailRepository _repository = CocktailRepository();
  static bool isLoading = true;
  final storage = FlutterSecureStorage();
  List<String> favouritesIds = [];  
  static ValueNotifier<List<CocktailResponse>> allFavourites = ValueNotifier([]);



  static final ApiIncomeData incomeData = ApiIncomeData.constructorInterno();

  ApiIncomeData.constructorInterno();

  factory ApiIncomeData() {
    return incomeData;
  }

  void buildAllFavouritesList() {
    allFavourites.value = _mainList
      .where((item) => favouritesIds.contains(item.id))
      .toList();
    print("tenemos ${allFavourites.value.length} favoritos");
    
  }

  void addFavourite(String id) {
    if (!favouritesIds.contains(id)) {
      favouritesIds.add(id);
      savefavouriteListToStorage();
      print("acabamos de agregar a favoritos el elemento con id $id");
    }
  }

  void deleteFavourite(String id) {
    if (favouritesIds.contains(id)) {
      favouritesIds.removeWhere((item) => item == id);
      savefavouriteListToStorage();
      print("acabamos de eliminar de favoritos al elemento con id $id");
    }
  }

  Future<void> savefavouriteListToStorage() async {
    print("iniciando a guardar los favoritos en local storage");
    final jsonString = jsonEncode(favouritesIds);
    await storage.write(key: "favourites", value: jsonString);
  }

  Future<void> loadFavouriteListFromStorage() async {
    print("iniciando a recuperar los favoritos desde local storage");
    final jsonString = await storage.read(key: "favourites");
    if (jsonString != null){
      favouritesIds = List<String>.from(jsonDecode(jsonString));
      print("favoritos recuperados $favouritesIds");
    }
  }

  void StateFavouriteStateOnApiCall() {
    for (var item in workerList.value) {
      item.isFavourite = favouritesIds.contains(item.id);
    }
    for (var item in workerList.value) {
      item.isFavourite = favouritesIds.contains(item.id);
    }
  }

  Future<void> saveCocktailsToStorage(List<CocktailResponse> cocktails) async {
    print("iniciando a guardar los datos en local storage");
    final jsonString = jsonEncode(
      cocktails.map((item) => item.toJson()).toList(),
    );
    await storage.write(key: "cocktails", value: jsonString);
  }

  Future<List<CocktailResponse>> loadCocktailsFromStorage() async {
    print("iniciando a recuperar los datos en local storage");
    final jsonString = await storage.read(key: "cocktails");
    if (jsonString != null) {
      final List<dynamic> jsonList = jsonDecode(jsonString);
      return jsonList.map((item) => CocktailResponse.fromJson(item)).toList();
    } else {
      return [];
    }
  }

  Future<void> loadCocktailsWithCache() async {
  isLoading = true;

  await loadFavouriteListFromStorage();

  final cachedData = await loadCocktailsFromStorage();

  if (cachedData.isNotEmpty) {
    _mainList.addAll(
      cachedData.where(
        (item) => !_mainList.any((existing) => existing.id == item.id),
      ),
    );
  } else {
    await loadAllCocktails();
  }

  chargeWorkList();
  StateFavouriteStateOnApiCall();
  buildAllFavouritesList();

  isLoading = false;
}


  List<CocktailResponse> getWorkList() => workerList.value;

  Future<void> loadAllCocktails() async {
    try {
      print("estamos iniciando a cargar los cocteles");
      final futures = <Future<List<CocktailResponse>>>[];
      for (int code = "a".codeUnitAt(0); code <= "z".codeUnitAt(0); code++) {
        try {
          futures.add(
            _repository.fetchCocktailsByFirstLetter(String.fromCharCode(code)),
          );
        
        } catch (e) {
          print("Error obtenido en la letra ${String.fromCharCode(code)} : $e");
        }
      }
      final results = await Future.wait(futures, eagerError: true);      
      _mainList.clear();
      for (var cocktails in results) {    
                  
        _mainList.addAll(cocktails);
      }

      chargeWorkList();
      StateFavouriteStateOnApiCall();

      isLoading = false;
    } catch (e) {
      print("Error: $e");
    }
  }

  void clearData() {
    _mainList.clear();
    workerList.value.clear();
  }

  void chargeWorkList() async {
    workerList.value = List.from(_mainList);
    workerList.value = List.from(workerList.value);
    await saveCocktailsToStorage(_mainList);
  }

  void chargeAlcoholFilterData(bool alcohol) {
    workerList.value = _mainList
        .where(
          (item) => (alcohol)
              ? item.alcoholic == "Alcoholic"
              : item.alcoholic == "Non alcoholic",
        )
        .toList();
    
  }

void searchByName(String name) {
  final filtered = _mainList
      .where((item) => item.name.toLowerCase().contains(name.toLowerCase()))
      .toList();

  // Separar favoritos
  final favourites = filtered.where((item) => favouritesIds.contains(item.id)).toList();
  final nonFavourites = filtered.where((item) => !favouritesIds.contains(item.id)).toList();

  workerList.value = [...favourites, ...nonFavourites];

  // Sincronizar isFavourite
  StateFavouriteStateOnApiCall();

  workerList.value = List.from(workerList.value); // forzar notificación
}


  void toogleFavourite(String id){
    print("acabamos de cambiar el color");                
    final index = ApiIncomeData.workerList.value.indexWhere((item)=> item.id == id);

    if(index == -1) return;

    final cocktail = ApiIncomeData.workerList.value[index];
    cocktail.isFavourite = !cocktail.isFavourite;
    
    if(cocktail.isFavourite){
      ApiIncomeData().addFavourite(cocktail.id);
    }else{
      ApiIncomeData().deleteFavourite(cocktail.id);
    }
    buildAllFavouritesList();
     ApiIncomeData.workerList.value = List.from(ApiIncomeData.workerList.value);



  }
}
