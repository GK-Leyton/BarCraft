import 'package:flutter/material.dart';
import 'package:barcraft/src/utils/app_measure_by_percentaje.dart';
import 'package:barcraft/src/widgets/header_widget.dart';
import 'package:barcraft/src/widgets/todos_los_elementos.dart';
import 'package:barcraft/src/widgets/favoritos.dart';
import '../utils/app_colors.dart';
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  String serchQuery = "";

  void updateSearch(String query){
    setState(() {
      serchQuery = query;
    });
  }

  @override
  Widget build(BuildContext context) {    
    AppMeasureByPercentaje medidas = AppMeasureByPercentaje();
    return SafeArea(
      child: Scaffold(      
        backgroundColor: AppColors().mainBackground,
        body: Column(          
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            HeaderWidget(),
            bloqueGenericoParaListViews(context, FavoritosWidget(), medidas.heigthMeasures["25"]!(context) , null),            
            DividerGenerico(context),
            bloqueGenericoParaListViews(context, TodosLosElementos(), medidas.heigthMeasures["55"]!(context) , null)
          ],
        ),
      ),
    );
  }

  Widget bloqueGenericoParaListViews(BuildContext context , Widget elemento , proportionalHeigth , Color? col){
    AppMeasureByPercentaje medidas = AppMeasureByPercentaje();
    return Container(
              color: col,
              height: proportionalHeigth,
              child: Padding(
                padding: EdgeInsets.only(
                left: medidas.widthMeasures["3"]!(context),
                right: medidas.widthMeasures["3"]!(context),
              ),              
                child: elemento,
              ),
            );
  }

  Widget DividerGenerico (BuildContext context){
    AppMeasureByPercentaje medidas = AppMeasureByPercentaje();
    return Padding(
              padding: EdgeInsetsGeometry.only(
                left: medidas.widthMeasures["3"]!(context),
                right: medidas.widthMeasures["3"]!(context),                
              ),
              child: 
              Divider(
                thickness: 0.5,
                color: AppColors().dividerColor,
              )
            );
  }


}