import 'package:flutter/material.dart';
import 'views/home_view.dart'; // <--- Importa a nova HomeView

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Viralatinhas App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.orange,
        scaffoldBackgroundColor: Colors.white,
      ),
      home: const HomeView(), // <--- Troca para carregar a HomeView primeiro!
    );
  }
}