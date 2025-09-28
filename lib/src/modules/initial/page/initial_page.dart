import 'dart:async';
import 'package:flutter/material.dart';
import 'package:desafio1/src/routes/app_routes.dart';

class InitialPage extends StatefulWidget {
  const InitialPage({super.key});

  @override
  State<InitialPage> createState() => _InitialPageState();
}

class _InitialPageState extends State<InitialPage> {
  @override
  void initState() {
    super.initState();
    // Inicia um timer para redirecionar após 3 segundos
    Timer(const Duration(seconds: 3), () {
      // Navega para a home (usando o nome da rota constante) e remove todas as rotas anteriores
      Navigator.of(context).pushReplacementNamed(AppRoutes.home);
    });
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Colors.white, // Cor de fundo da tela de splash
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Você pode adicionar um logo ou uma animação aqui
            FlutterLogo(size: 100),
            SizedBox(height: 20),
            Text(
              'FastLocation',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}