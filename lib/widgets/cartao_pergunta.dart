// Cartão que exibe uma pergunta do questionário com os botões
// "Sim" e "Não" para a usuária responder.

import 'package:flutter/material.dart';
import '../models/pergunta.dart';
import '../theme/app_theme.dart';

class CartaoPergunta extends StatelessWidget {
  final Pergunta pergunta;
  final void Function(bool resposta) aoResponder;

  const CartaoPergunta({
    super.key,
    required this.pergunta,
    required this.aoResponder,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            // Etiqueta da categoria, para a usuária entender o contexto.
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 6,
              ),
              decoration: BoxDecoration(
                color: AppCores.rosaClaro,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                pergunta.categoria,
                style: const TextStyle(
                  color: AppCores.roxoPrincipal,
                  fontWeight: FontWeight.w600,
                  fontSize: 12,
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              pergunta.texto,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w500,
                color: AppCores.textoEscuro,
              ),
            ),
            const SizedBox(height: 28),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => aoResponder(false),
                    child: const Text('Não'),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => aoResponder(true),
                    child: const Text('Sim'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
