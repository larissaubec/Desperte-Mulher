// Tema visual do app "Desperte Mulher".
//
// Paleta inspirada na logo da Casa da Mulher Tocantinense: tons de
// roxo/rosa acolhedores combinados com bege claro, transmitindo
// acolhimento e segurança.

import 'package:flutter/material.dart';

class AppCores {
  static const Color roxoPrincipal = Color(0xFF6B3F69); // roxo da logo
  static const Color rosaPrincipal = Color(0xFFD98CA3); // rosa suave
  static const Color rosaClaro = Color(0xFFF3D9E1); // rosa bem claro
  static const Color begeFundo = Color(0xFFF7F1E8); // fundo bege
  static const Color begeCard = Color(0xFFFFFCF8); // cartões
  static const Color douradoDetalhe = Color(0xFFC9A24B); // detalhes dourados
  static const Color textoEscuro = Color(0xFF3B2C3A);

  // Cores para os graus de risco (mesma lógica do artigo: verde -> vermelho)
  static const Color riscoMuitoBaixo = Color(0xFF7FB37A);
  static const Color riscoBaixo = Color(0xFFC7D77A);
  static const Color riscoModerado = Color(0xFFE8C76B);
  static const Color riscoAlto = Color(0xFFE8895F);
  static const Color riscoExtremo = Color(0xFFD1495B);
}

class AppTema {
  static ThemeData get tema {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: AppCores.begeFundo,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppCores.roxoPrincipal,
        primary: AppCores.roxoPrincipal,
        secondary: AppCores.rosaPrincipal,
        surface: AppCores.begeCard,
      ),
      fontFamily: 'Roboto',
      appBarTheme: const AppBarTheme(
        backgroundColor: AppCores.roxoPrincipal,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppCores.roxoPrincipal,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          textStyle: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppCores.roxoPrincipal,
          side: const BorderSide(color: AppCores.roxoPrincipal, width: 1.5),
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
      ),
      cardTheme: CardThemeData(
        color: AppCores.begeCard,
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
      ),
      textTheme: const TextTheme(
        headlineMedium: TextStyle(
          color: AppCores.textoEscuro,
          fontWeight: FontWeight.bold,
        ),
        bodyLarge: TextStyle(color: AppCores.textoEscuro, height: 1.4),
        bodyMedium: TextStyle(color: AppCores.textoEscuro, height: 1.4),
      ),
    );
  }

  // Devolve a cor correspondente a cada grau de risco (MB, BA, MO, AL, EX).
  static Color corDoRisco(String grau) {
    switch (grau) {
      case 'MB':
        return AppCores.riscoMuitoBaixo;
      case 'BA':
        return AppCores.riscoBaixo;
      case 'MO':
        return AppCores.riscoModerado;
      case 'AL':
        return AppCores.riscoAlto;
      case 'EX':
        return AppCores.riscoExtremo;
      default:
        return AppCores.roxoPrincipal;
    }
  }

  static String nomeDoRisco(String grau) {
    switch (grau) {
      case 'MB':
        return 'Risco Muito Baixo';
      case 'BA':
        return 'Risco Baixo';
      case 'MO':
        return 'Risco Moderado';
      case 'AL':
        return 'Risco Alto';
      case 'EX':
        return 'Risco Extremo';
      default:
        return '';
    }
  }
}
