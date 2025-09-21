import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:barcraft/src/utils/api_income_data/api_income_data.dart';
import 'package:barcraft/src/utils/app_colors.dart';
import 'package:barcraft/src/utils/app_measure_by_percentaje.dart';
import 'package:barcraft/src/utils/app_texts.dart';
import 'package:barcraft/src/utils/app_texts_styles.dart';
import 'package:barcraft/src/utils/util_functions/navigate.dart';
import 'package:barcraft/src/widgets/items/lista_items_favoritos_widget.dart';
import 'package:barcraft/src/widgets/items/way_line.dart';

class FavoritosWidget extends StatefulWidget {
  const FavoritosWidget({super.key});

  @override
  State<FavoritosWidget> createState() => _FavoritosWidgetState();
}

class _FavoritosWidgetState extends State<FavoritosWidget> {
  @override
  Widget build(BuildContext context) {
    final medidas = AppMeasureByPercentaje();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.only(left: medidas.widthMeasures["2"]!(context)),
          child: Text(
            AppTexts().portadas_title,
            style: AppTextsStyles().itemTitle(context),
          ),
        ),
        Container(
          padding: EdgeInsets.symmetric(
            horizontal: medidas.widthMeasures["1"]!(context),
            vertical: medidas.heigthMeasures["0"]!(context),
          ),
          height: medidas.heigthMeasures["20"]!(context),
          width: double.infinity,
          child: ValueListenableBuilder(
            valueListenable: ApiIncomeData.allFavourites,
            builder: (context, workList, _) {
              if (ApiIncomeData.isLoading) {
                return const Center(child: CircularProgressIndicator());
              }

              

              return AnimatedSwitcher(
                duration: const Duration(milliseconds: 400),
                switchInCurve: Curves.easeInOut,
                switchOutCurve: Curves.easeInOut,
                child: ApiIncomeData.allFavourites.value.isEmpty
                    ? Column(
                        key: const ValueKey("empty"),
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          WavyLine(
                            color: AppColors().boxShadowColor,
                            height: medidas.heigthMeasures["8"]!(context),
                            width: medidas.widthMeasures["80"]!(context),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            "En este lugar podrás ver tus favoritos",
                            style: AppTextsStyles()
                                .itemTitle(context)
                                .copyWith(
                                  fontSize: medidas.generiMeasure
                                      .personalized_heigth(context, 0.022),
                                  fontStyle: FontStyle.italic,
                                ),
                          ),
                        ],
                      )
                    :
                      // Reemplaza tu ListView.builder dentro del AnimatedSwitcher por esto
                      ScrollConfiguration(
                        behavior: const ScrollBehavior().copyWith(
                          dragDevices: {
                            PointerDeviceKind.touch, // táctil
                            PointerDeviceKind.mouse, // mouse
                          },
                        ),
                        child: ListView.builder(
                          key: const ValueKey(
                            "list",
                          ), // mantiene el estado de scroll
                          scrollDirection: Axis.horizontal,
                          itemCount: ApiIncomeData.allFavourites.value.length,
                          itemBuilder: (context, index) {
                            final fav = ApiIncomeData.allFavourites.value[index];
                            return Padding(
                              padding: EdgeInsets.only(
                                right: medidas.widthMeasures["2"]!(context),
                              ),
                              child: TweenAnimationBuilder<double>(
                                tween: Tween<double>(begin: 0, end: 1),
                                duration: Duration(
                                  milliseconds: 100 + index * 100,
                                ),
                                curve: Curves.easeInOut,
                                builder: (context, value, child) {
                                  return Opacity(
                                    opacity: value,
                                    child: Transform.translate(
                                      offset: Offset(0, 50 * (1 - value)),
                                      child: child,
                                    ),
                                  );
                                },
                                child: ListaItemsFavoritosWidget(
                                  cocktail: fav,
                                  navigate: navigateFun,
                                  
                                  ),
                              ),
                            );
                          },
                        ),
                      ),
              );
            },
          ),
        ),
      ],
    );
  }
}
