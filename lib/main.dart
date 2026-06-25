// Ponto de entrada do app "Desperte Mulher".

import 'package:flutter/material.dart';
import 'screens/tela_inicial.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const DesperteMulherApp());
}

class DesperteMulherApp extends StatelessWidget {
  const DesperteMulherApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Desperte Mulher',
      debugShowCheckedModeBanner: false,
      theme: AppTema.tema,
      home: const TelaInicial(),
    );
  }
}
