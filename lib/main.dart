import 'package:flutter/material.dart';
import 'package:flutter_application_test/screen/item.dart';



void main() {
  runApp(const RMUTRApp());
}

class RMUTRApp extends StatelessWidget {
  const RMUTRApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'RMUTR Activities' ,
      theme: ThemeData(
        scaffoldBackgroundColor: const Color.fromARGB(255, 255, 255, 255), 
        appBarTheme: const AppBarTheme(
          backgroundColor: Color.fromARGB(255, 112, 93, 201), 
          elevation: 0,
          foregroundColor: Colors.white
        ),
      ),
      home: const ItemPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}