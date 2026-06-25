// Tela inicial: boas-vindas, explicação do propósito do app e
// aviso de anonimato (importante para a usuária se sentir segura).

import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'tela_questionario.dart';

class TelaInicial extends StatelessWidget {
  const TelaInicial({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              const SizedBox(height: 24),
              Image.asset(
                'assets/Mock/casadamulhertogurupi.jpeg',
                height: 160,
                fit: BoxFit.contain,
              ),
              const SizedBox(height: 24),
              const Text(
                'Desperte Mulher',
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: AppCores.roxoPrincipal,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Uma ferramenta de apoio para você entender melhor a '
                'situação que está vivendo.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, color: AppCores.textoEscuro),
              ),
              const SizedBox(height: 32),
              _cartaoInformativo(
                icone: Icons.lock_outline,
                titulo: 'Você está em um espaço seguro',
                texto:
                    'Este questionário é totalmente anônimo. Nenhuma '
                    'informação é enviada ou salva neste dispositivo.',
              ),
              const SizedBox(height: 16),
              _cartaoInformativo(
                icone: Icons.checklist_rtl,
                titulo: 'Como funciona',
                texto:
                    'Você vai responder 30 perguntas simples, com Sim ou '
                    'Não. Ao final, mostramos uma avaliação do seu nível '
                    'de risco e orientações de apoio.',
              ),
              const SizedBox(height: 16),
              _cartaoInformativo(
                icone: Icons.favorite_outline,
                titulo: 'Você não está sozinha',
                texto:
                    'Independente do resultado, existem redes de apoio '
                    'prontas para te ajudar.',
              ),
              const SizedBox(height: 36),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const TelaQuestionario(),
                      ),
                    );
                  },
                  child: const Text('Começar avaliação'),
                ),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }

  Widget _cartaoInformativo({
    required IconData icone,
    required String titulo,
    required String texto,
  }) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icone, color: AppCores.roxoPrincipal, size: 28),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    titulo,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: AppCores.textoEscuro,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    texto,
                    style: const TextStyle(color: AppCores.textoEscuro),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
