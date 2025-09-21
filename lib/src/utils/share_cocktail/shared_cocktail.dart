import 'package:barcraft/src/data/model/cocktail_response.dart';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
Future<void> shareMyCocktail(CocktailResponse cocktail) async {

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
}