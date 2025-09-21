import 'package:flutter/material.dart';
import 'package:barcraft/src/utils/api_income_data/api_income_data.dart';
import 'package:barcraft/src/utils/app_colors.dart';
import 'package:barcraft/src/utils/app_measure_by_percentaje.dart';
import 'package:barcraft/src/utils/app_texts.dart';
import 'package:barcraft/src/utils/app_texts_styles.dart';

class HeaderWidget extends StatelessWidget {
  const HeaderWidget({super.key});
  @override
  Widget build(BuildContext context) {
    final AppMeasureByPercentaje medidas = AppMeasureByPercentaje();
    return Container(
      height: medidas.heigthMeasures["10"]!(context),
      width: double.infinity,
      padding: EdgeInsets.only(
        left: medidas.widthMeasures["4"]!(context),
        right: medidas.widthMeasures["4"]!(context),
      ),
      decoration: BoxDecoration(
        color: AppColors().headerBackgroundColor,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(medidas.widthMeasures["5"]!(context)),
          bottomRight: Radius.circular(medidas.widthMeasures["5"]!(context)),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                AppTexts().mainTitle,
                style: AppTextsStyles().mainTitle(context),
              ),
              Padding(
                padding: EdgeInsets.only(
                  left: medidas.widthMeasures["2"]!(context),
                ),
                child: Text(
                  AppTexts().typeSerie,
                  style: AppTextsStyles().subTitle(context),
                ),
              ),
            ],
          ),
          Container(
            width:medidas.widthMeasures["40"]!(context),
            child: Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(
                  medidas.widthMeasures["2"]!(context),
                ),
              ),
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: medidas.widthMeasures["2"]!(context),
                ),
                child: TextField(
                  style: TextStyle(color: Colors.black),
                  decoration: InputDecoration(
                    hintText: "Buscar cocteles...",
                    hintStyle: TextStyle(color: Colors.blueGrey),
                    icon: Icon(Icons.search, color: Colors.amber),                    
                    border: InputBorder.none,
                  ),
                  onChanged: (value) {

                    ApiIncomeData().searchByName(value);
                  },
                ),
              ),
            ),
          ),

          /*Row(
            children: [
              IconButton(
                onPressed: (){}, 
                icon: Icon(Icons.search),
                color: AppColors().icons_title_color,
              ),
              IconButton(
                onPressed: (){},
                icon: Icon(Icons.notifications),
                color: AppColors().icons_title_color,
                )
              Card(
                
              ),
            ],*/
        ],
      ),
    );
  }
}
