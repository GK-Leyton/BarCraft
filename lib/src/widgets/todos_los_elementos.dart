import 'package:flutter/material.dart';
import 'package:barcraft/src/data/model/cocktail_response.dart';
import 'package:barcraft/src/utils/api_income_data/api_income_data.dart';
import 'package:barcraft/src/utils/app_colors.dart';
import 'package:barcraft/src/utils/app_measure_by_percentaje.dart';
import 'package:barcraft/src/utils/share_cocktail/shared_cocktail.dart';
import 'package:barcraft/src/utils/util_functions/navigate.dart';
import 'package:barcraft/src/widgets/items/lista_items_todos_los_elementos_widget.dart';


class TodosLosElementos extends StatefulWidget {
  const TodosLosElementos({super.key});

  @override
  State<TodosLosElementos> createState() => _TodosLosElementosState();
}

class _TodosLosElementosState extends State<TodosLosElementos> {
  

  @override
  void initState() {
    super.initState();
    chargeIncomeData();
  }


  @override
  Widget build(BuildContext context) {
    AppMeasureByPercentaje medidas = AppMeasureByPercentaje();

    return Container(
      padding: EdgeInsets.only(
        top: medidas.heigthMeasures["1"]!(context),
        bottom: medidas.heigthMeasures["1"]!(context),
      ),
      margin: EdgeInsets.only(bottom: medidas.heigthMeasures["2"]!(context)),
      decoration: BoxDecoration(
        color: AppColors().secondaryBackground,
        //color: Colors.red,
        borderRadius: BorderRadius.circular(
          medidas.heigthMeasures["2"]!(context),
        ),
      ),
      child: /*ListView.builder(        
        itemCount:  ApiIncomeData().getWorkList().length,
        itemBuilder: (context, index) {
          return Padding(
            padding: EdgeInsetsGeometry.only(
              top: medidas.heigthMeasures["3"]!(context),                            
            ),
            child: ListaItemsTodosLosElementosWidget() ,
            
            );
        }
      ),*/ buildCocktailList(
        context,
      ),
    );
  }

  Widget buildCocktailList(BuildContext context) {
  AppMeasureByPercentaje medidas = AppMeasureByPercentaje();

  
  return ValueListenableBuilder<List<CocktailResponse>>(
    valueListenable: ApiIncomeData.workerList,
    builder: (context, list, _) {
      if (ApiIncomeData.isLoading) {
        return const Center(child: CircularProgressIndicator());
      }

      if (list.isEmpty) {
        return const Center(child: Text("No hay resultados"));
      }

      return RefreshIndicator(
        onRefresh: _safeLoadAllCocktails,
        child: ListView.builder(
          physics: const AlwaysScrollableScrollPhysics(),
          itemCount: list.length, 
          itemBuilder: (context, index) {
            final cocktail = list[index]; 
            return Padding(
              padding: EdgeInsets.only(
                top: medidas.heigthMeasures["3"]!(context),
              ),
              child: ListaItemsTodosLosElementosWidget(
                cocktail: cocktail,
                setFavouriteState: (String id) {                  
                  ApiIncomeData().toogleFavourite(id);
                },
                shareCocktail: shareMyCocktail,
                navigate: navigateFun,
              ),
            );
          },
        ),
      );
    },
  );
}

Future<void> _safeLoadAllCocktails() async {
  if (ApiIncomeData.isLoading) return;

  try {
    ApiIncomeData.isLoading = true;

    // 🔹 Fuerza a traer datos de la API
    await ApiIncomeData().loadAllCocktails();

    // 🔹 Guarda también en el storage
    await ApiIncomeData().saveCocktailsToStorage(ApiIncomeData.workerList.value);

    ApiIncomeData().StateFavouriteStateOnApiCall();
    setState(() {});
    print("✔️ Recargamos desde API y actualizamos storage");
  } finally {
    ApiIncomeData.isLoading = false;
  }
}


  Future<void> chargeIncomeData() async {
    print("iniciando a cargar de chargeIncomeData");
    await ApiIncomeData().loadCocktailsWithCache();    
    await ApiIncomeData().loadFavouriteListFromStorage();    
    ApiIncomeData().StateFavouriteStateOnApiCall();
    setState(() {});
  }

  void chargeFavouritesFromStorage() async {
    await ApiIncomeData().loadFavouriteListFromStorage();
    setState(() {});    
  }




  /*Future<void> shareMyCocktail(CocktailResponse cocktail) async {

  final ingredientes = cocktail.ingredients.map((i) => i.ingredient).join("\n");
    

  final String message = """
Aprendamos a hacer esta bebida!!
  
🍹 *${cocktail.name}* 🍍🥥

✨ Ingredientes:
$ingredientes

📝 Preparación:
${cocktail.instructionsES ?? "pongale fé mijo"}

""";

final String imageUrl = cocktail.thumbnail!;

try{
  final response = await http.get(Uri.parse(imageUrl));

  if(response.statusCode == 200){

    final tempDir = await getTemporaryDirectory();
    final file = File("${tempDir.path}/bebida.jpg");
    await file.writeAsBytes(response.bodyBytes);
    await Share.shareXFiles([XFile(file.path)], text : message);
  }else{
    print("error al descargar la imagen: ${response.statusCode}");
  }
}catch (e) {
  print("Error: $e");
}

}*/



  
}
