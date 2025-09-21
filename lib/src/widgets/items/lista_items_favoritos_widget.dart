import 'package:flutter/material.dart';
import 'package:barcraft/src/data/model/cocktail_response.dart';
import 'package:barcraft/src/utils/app_colors.dart';
import 'package:barcraft/src/utils/app_measure_by_percentaje.dart';
import 'package:barcraft/src/utils/app_texts_styles.dart';
import 'package:barcraft/src/utils/util_functions/dominantColor.dart';

class ListaItemsFavoritosWidget extends StatelessWidget {
  final CocktailResponse cocktail;
  final Function navigate;

  const ListaItemsFavoritosWidget({super.key, required this.cocktail , required this.navigate});

  @override
  Widget build(BuildContext context) {
    final AppMeasureByPercentaje medidas = AppMeasureByPercentaje();
    return GestureDetector(
      onTap: () async {
        var color = await getDominantColor(NetworkImage(cocktail.thumbnail!));        

        navigate(context , cocktail , color);
      },
      child: Container(
        height: medidas.heigthMeasures["25"]!(context),
        width: medidas.widthMeasures["29"]!(context),
        decoration: BoxDecoration(
          //color: AppColors().itemBackground,
          borderRadius: BorderRadius.circular(
            medidas.heigthMeasures["2"]!(context),
          ),
        ),
      
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              decoration: BoxDecoration(
                boxShadow: [
                  BoxShadow(
                    blurRadius: 2,
                    color: AppColors().boxShadowColor,
                    offset: Offset(-1, -2),
                  ),
                ],
                borderRadius: BorderRadiusGeometry.only(
                          topRight: Radius.circular(medidas.heigthMeasures["2"]!(context)),
                          topLeft: Radius.circular(medidas.heigthMeasures["2"]!(context)),
                          bottomLeft: Radius.circular(medidas.heigthMeasures["2"]!(context)),
              )
              ),
              child: ClipRRect(
                borderRadius: BorderRadiusGeometry.only(
                  topRight: Radius.circular(medidas.heigthMeasures["2"]!(context),),
                  topLeft: Radius.circular(medidas.heigthMeasures["2"]!(context)),
                  bottomLeft: Radius.circular(medidas.heigthMeasures["2"]!(context),),
                ),
                child: Image.network(
                  cocktail.thumbnail!,
                  height: medidas.heigthMeasures["15"]!(context),
                  width: medidas.heigthMeasures["15"]!(context),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            Text(cocktail.name, style: AppTextsStyles().itemSubtitle(context)),
            SizedBox(
              width: medidas.widthMeasures["15"]!(context),
              height: medidas.heigthMeasures["2"]!(context),
              child: SingleChildScrollView(
                //physics: const NeverScrollableScrollPhysics(),
                child: Text(
                  cocktail.category!,
                  textAlign: TextAlign.center,
                  style: AppTextsStyles()
                      .itemText(context)
                      .copyWith(
                        fontStyle: FontStyle.italic,
                        fontWeight: FontWeight.w600,
                      ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
