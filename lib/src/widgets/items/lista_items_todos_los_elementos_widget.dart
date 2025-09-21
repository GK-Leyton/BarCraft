import 'package:flutter/material.dart';
import 'package:barcraft/src/data/model/cocktail_response.dart';
import 'package:barcraft/src/utils/app_colors.dart';
import 'package:barcraft/src/utils/app_measure_by_percentaje.dart';
import 'package:barcraft/src/utils/app_texts_styles.dart';
import 'package:barcraft/src/utils/util_functions/dominantColor.dart';

class ListaItemsTodosLosElementosWidget extends StatelessWidget {
  
    
  final CocktailResponse cocktail; 
  final Function setFavouriteState;
  final Future<void> Function(CocktailResponse) shareCocktail;
  final Function navigate;
  
  const ListaItemsTodosLosElementosWidget({
    super.key , required this.cocktail , required this.setFavouriteState , required this.shareCocktail , required this.navigate});

  @override
  Widget build(BuildContext context) {
    AppMeasureByPercentaje medidas = AppMeasureByPercentaje();
    return GestureDetector(
      onTap: () async {
        var color = await getDominantColor(NetworkImage(cocktail.thumbnail!));        

        navigate(context , cocktail , color);
      },
      child: Container(
        margin: EdgeInsets.only(
          left: medidas.widthMeasures["1"]!(context),
          right: medidas.widthMeasures["1"]!(context),        
        ),
        decoration: BoxDecoration(        
          borderRadius: BorderRadius.circular(          
            medidas.heigthMeasures["2"]!(context),                     
          ),
          color: AppColors().secondaryBackground
        ),
        child: Row( 
          mainAxisAlignment: MainAxisAlignment.spaceBetween,     
          children: [
            Container(
              margin: EdgeInsets.only(              
                top: medidas.widthMeasures["1"]!(context),
              ),
              width: medidas.widthMeasures["63"]!(context),
              //color: AppColors().listItemColor,
              child: Padding(
                padding: EdgeInsets.all(
                  medidas.widthMeasures["1"]!(context)
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        boxShadow: [
                          BoxShadow(
                            blurRadius: 2,
                            color:  Colors.white,
                            offset: Offset(-1, -2)
                          )
                        ],
                        borderRadius: BorderRadiusGeometry.only(
                          topRight: Radius.circular(medidas.heigthMeasures["2"]!(context)),
                          topLeft: Radius.circular(medidas.heigthMeasures["2"]!(context)),
                          bottomLeft: Radius.circular(medidas.heigthMeasures["2"]!(context)),
              )
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadiusGeometry.only(
                          topRight: Radius.circular(medidas.heigthMeasures["2"]!(context)),
                          topLeft: Radius.circular(medidas.heigthMeasures["2"]!(context)),
                          bottomLeft: Radius.circular(medidas.heigthMeasures["2"]!(context)),
                        ),
                        child: Image.network(
                          cocktail.thumbnail!,
                          height: medidas.heigthMeasures["14"]!(context),
                          width: medidas.heigthMeasures["14"]!(context),
                          fit: BoxFit.cover,
                          ),
                      ),
                    ),
                    SizedBox(
                      width: medidas.widthMeasures["28"]!(context),
                      height: medidas.heigthMeasures["7"]!(context),
                      child: SingleChildScrollView(
                        //physics: const NeverScrollableScrollPhysics(),
                        child: Text(
                          cocktail.name , 
                          style: AppTextsStyles().itemText(context).copyWith(
                            fontStyle: FontStyle.italic,
                            fontWeight: FontWeight.w600
                          ),
                          
                          ),
                      ),
                    ),
                    
                  ],
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.only(
                  right: medidas.widthMeasures["5"]!(context)
                ),
              child: Row(
                children: [
                  IconButton(
                    onPressed: (){
                      shareCocktail(cocktail);
                    }, 
                    icon: Icon(
                      Icons.share,
                      color: Colors.white,
                      )
                    ),
                  IconButton(
                    onPressed: (){
                      setFavouriteState(cocktail.id);
                    }, 
                    icon: Icon(
                    (cocktail.isFavourite) ? Icons.favorite : Icons.favorite_border,
                    color: (cocktail.isFavourite) ? AppColors().favouriteItem : null
                    )
                    )
                ],
              ),
            )
          ],
          
        ),
      ),
    );
  }
}