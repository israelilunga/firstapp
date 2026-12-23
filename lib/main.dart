import 'package:flutter/material.dart';

import 'views/saisie_view.dart';

void main() => runApp(const ImcApp());

class ImcApp extends StatelessWidget {
  const ImcApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calcul IMC',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: const Color(0xFF00695C)),
      home: const SaisieView(),
    );
  }
}