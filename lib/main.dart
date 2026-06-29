import 'package:flutter/material.dart';
import 'package:nubank_clone_app/pages/secundaria.dart';
import 'package:nubank_clone_app/pages/myHomePage.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/primaria',
      routes: {
        '/primaria': (context) => const MyHomePage(),
        '/secundaria': (context) => const Secundaria(),
      },
    );
  }
}