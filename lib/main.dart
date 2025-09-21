
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:barcraft/src/pages/home_page.dart';

void main() {

  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.amber, // o un color fijo
      statusBarIconBrightness: Brightness.light, // íconos claros
      statusBarBrightness: Brightness.dark, // para iOS
    ),
  );  

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {

  
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    
    return MaterialApp(
      debugShowCheckedModeBanner: false,      
      title: "One Piece Characters",
      home: HomePage()
    );
  }
}