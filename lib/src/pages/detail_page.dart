import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:barcraft/src/data/model/cocktail_response.dart';
import 'package:barcraft/src/utils/app_colors.dart';
import 'package:barcraft/src/utils/app_measure_by_percentaje.dart';
import 'package:barcraft/src/utils/app_texts_styles.dart';
import 'package:barcraft/src/utils/share_cocktail/shared_cocktail.dart';
import 'package:barcraft/src/widgets/blur_container.dart';
import 'package:barcraft/src/widgets/scrollable_page_view.dart';

class DetailPage extends StatelessWidget {
  final CocktailResponse cocktail;
  final Color color;

  const DetailPage({super.key, required this.cocktail, required this.color});

  @override
  Widget build(BuildContext context) {
    print("color : $color");
    AppMeasureByPercentaje medidas = AppMeasureByPercentaje();
    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColors().detailBackGroudcolor,
        body: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [color, Color(0xFFDEE4E7)],
              stops: [0.0, 0.8],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                children: [
                  Container(
                    //color: Colors.red,
                    width: double.infinity,
                    padding: EdgeInsets.all(
                      medidas.heigthMeasures["2"]!(context),
                    ),
                    child: Align(
                      alignment: Alignment.center, // o center, como quieras
                      child: SizedBox(
                        height: medidas.heigthMeasures["45"]!(context),
                        //width: medidas.widthMeasures["40"]!(context),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(
                            medidas.heigthMeasures["2"]!(context),
                          ),
                          child: Image.network(
                            cocktail.thumbnail!,
                            fit: BoxFit.fill,
                          ),
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: medidas.heigthMeasures["3"]!(context),
                    left: medidas.widthMeasures["8"]!(context),
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: medidas.heigthMeasures["1"]!(context),
                        vertical: medidas.widthMeasures["2"]!(context),
                      ),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: AppColors().item_text.withOpacity(0.1),
                      ),
                      child: Text(
                        cocktail.name,
                        style: AppTextsStyles().itemTitle(context),
                      ),
                    ),
                  ),
                  positionedItem(
                    IconButton(
                      onPressed: () {
                        shareMyCocktail(cocktail);
                      },
                      icon: Icon(
                        Icons.share_outlined,
                        color: AppColors().icons_title_color,
                      ),
                    ),
                    context,
                    true,
                    false,
                  ),
                  positionedItem(
                    IconButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      icon: Icon(
                        Icons.arrow_back,
                        color: AppColors().icons_title_color,
                      ),
                    ),
                    context,
                    true,
                    true,
                  ),
                ],
              ),

              Container(
                decoration: BoxDecoration(
                  //color: const Color(0x80DEE4E7),
                  borderRadius: BorderRadius.circular(10),
                ),
                margin: EdgeInsets.symmetric(
                  horizontal: medidas.widthMeasures["2"]!(context),
                ),
                height: medidas.heigthMeasures["11"]!(context),

                child: ScrollablePageView(
                  height: medidas.heigthMeasures["11"]!(context),
                  children: [
                    informacionCard(
                      "${cocktail.name} #${cocktail.category}",
                      "Cocteles",
                      context,
                    ),
                    informacionCard(
                      "¿Es una bebida alcohólica?",
                      (cocktail.alcoholic == "Alcoholic") ? "Sí" : "No",
                      context,
                    ),
                    informacionCard(
                      "Envasado en",
                      (cocktail.glass != null)
                          ? cocktail.glass!
                          : "Cualquier envase",
                      context,
                    ),
                  ],
                ),
              ),

              Container(
                decoration: BoxDecoration(
                  //color: const Color(0x80DEE4E7),
                  borderRadius: BorderRadius.circular(10),
                ),
                margin: EdgeInsets.symmetric(
                  vertical: medidas.heigthMeasures["1"]!(context),
                  horizontal: medidas.widthMeasures["2"]!(context),
                ),
                height: medidas.heigthMeasures["7"]!(context),

                child: ScrollablePageView(
                  height: medidas.heigthMeasures["7"]!(context),
                  children: [
                    ...cocktail.ingredients.map((item) {
                      return ingredientCard(
                        item.ingredient,
                        item.measure ?? "al gusto",
                        context,
                      );
                    }),
                  ],
                ),
              ),

              Expanded(
                child: Container(
                  width: double.infinity,
                  margin: EdgeInsets.symmetric(
                    horizontal: medidas.widthMeasures["1"]!(context),
                  ),
                  child: Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    color: Color.alphaBlend(
                      Colors.white.withOpacity(0.3),
                      color.withOpacity(0.5),
                    ),
                    elevation: 8,

                    child: Container(
                      padding: EdgeInsets.all(
                        medidas.widthMeasures["4"]!(context),
                      ),

                      child: Align(
                        alignment: Alignment.topCenter,
                        child: ListView(
                          children: [
                            Text(
                              "Instrucciones",
                              style: AppTextsStyles()
                                  .detailMainText(context)
                                  .copyWith(
                                    fontSize: medidas.generiMeasure
                                        .personalized_heigth(context, 0.030),
                                  ),
                            ),
                            Text(
                              "\nES \n${cocktail.instructionsES}",
                              style: AppTextsStyles()
                                  .detailText(context)
                                  .copyWith(fontWeight: FontWeight.w500),
                            ),
                            Text(
                              "\nEN \n${cocktail.instructions}",
                              style: AppTextsStyles()
                                  .detailText(context)
                                  .copyWith(fontWeight: FontWeight.w500),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  List<Widget> informacionGenericPadding(
    String title,
    String subtitle,
    BuildContext context,
  ) {
    AppMeasureByPercentaje medidas = AppMeasureByPercentaje();
    return [
      Padding(
        padding: EdgeInsetsGeometry.symmetric(
          horizontal: medidas.widthMeasures["8"]!(context),
        ),

        child: Text(
          title,
          style: AppTextsStyles()
              .detailMainText(context)
              .copyWith(fontStyle: FontStyle.italic, color: color),
        ),
      ),
      Padding(
        padding: EdgeInsetsGeometry.only(
          left: medidas.widthMeasures["8"]!(context),
          right: medidas.widthMeasures["8"]!(context),
          bottom: medidas.heigthMeasures["2"]!(context),
        ),
        child: Text(
          subtitle,
          style: AppTextsStyles()
              .detailText(context)
              .copyWith(fontFamily: "Times New Roman"),
        ),
      ),
    ];
  }

  Widget informacionCard(String title, String subtitle, BuildContext context) {
    AppMeasureByPercentaje medidas = AppMeasureByPercentaje();
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      color: Colors.white.withOpacity(0.9),
      elevation: 4,
      margin: EdgeInsets.symmetric(
        //vertical: medidas.heigthMeasures["1"]!(context),
        vertical: medidas.generiMeasure.personalized_heigth(context, 0.008),
        horizontal: medidas.widthMeasures["2"]!(context),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Text(
                title,
                style: AppTextsStyles()
                    .detailMainText(context)
                    .copyWith(
                      fontStyle: FontStyle.italic,
                      color: Colors.black87,
                      fontSize: medidas.generiMeasure.personalized_heigth(
                        context,
                        0.024,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                maxLines: 1,
              ),
            ),
            SizedBox(height: medidas.heigthMeasures["1"]!(context)),
            Text(
              subtitle,
              style: AppTextsStyles()
                  .detailText(context)
                  .copyWith(fontFamily: "Times New Roman"),
            ),
          ],
        ),
      ),
    );
  }

  Widget ingredientCard(
    String ingredientName,
    String measure,
    BuildContext context,
  ) {
    AppMeasureByPercentaje medidas = AppMeasureByPercentaje();
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      color: Colors.white70.withOpacity(0.9),
      elevation: 4,
      margin: EdgeInsets.symmetric(
        vertical: medidas.heigthMeasures["1"]!(context),
        horizontal: medidas.widthMeasures["2"]!(context),
      ),
      child: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Align(
          alignment: Alignment.center,
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Text(
              "$ingredientName : $measure",
              style: AppTextsStyles()
                  .detailMainText(context)
                  .copyWith(
                    fontStyle: FontStyle.italic,
                    color: Colors.black87,
                    fontSize: medidas.generiMeasure.personalized_heigth(
                      context,
                      0.020,
                    ),
                  ),
            ),
          ),
        ),
      ),
    );
  }

  Widget positionedItem(
    Widget child,
    BuildContext context,
    bool top,
    bool left,
  ) {
    AppMeasureByPercentaje medidas = AppMeasureByPercentaje();
    return Positioned(
      top: (top) ? medidas.heigthMeasures["3"]!(context) : null,
      bottom: (!top) ? medidas.heigthMeasures["3"]!(context) : null,
      right: (!left) ? medidas.widthMeasures["8"]!(context) : null,
      left: (left) ? medidas.widthMeasures["8"]!(context) : null,

      child: BlurContainer(
        child: Container(
          padding: EdgeInsets.symmetric(
            horizontal: medidas.heigthMeasures["1"]!(context),
            vertical: medidas.widthMeasures["2"]!(context),
          ),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: AppColors().item_text.withOpacity(0.1),
          ),
          child: child,
        ),
      ),
    );
  }
}
