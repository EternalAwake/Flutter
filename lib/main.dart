// lib/main.dart
import 'package:flutter/material.dart';
import 'package:desafio1/src/modules/initial/page/initial_page.dart';
import 'package:desafio1/src/modules/home/page/home_page.dart'; // Você precisará criar a home_page.dart
import 'package:desafio1/src/routes/app_routes.dart';
import 'package:desafio1/src/modules/history/page/history_page.dart'; // Importe a nova página

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FastLocation',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      initialRoute: AppRoutes.initial, // Define a tela de abertura como a rota inicial
      routes: {
        AppRoutes.initial: (context) => const InitialPage(),
        AppRoutes.home: (context) => const HomePage(), // Mapeia a rota home
        AppRoutes.searchHistory: (context) => const HistoryPage(), // Mapeie a rota para a página de histórico
        // Mapear outras rotas aqui...
      },
    );
  }
}