// Barra de progresso usada na tela do questionário.
//
// Dá feedback visual imediato de quantas perguntas já foram
// respondidas, para a usuária não se sentir perdida durante o
// preenchimento (pedido importante do projeto: evitar abandono).

import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class BarraProgresso extends StatelessWidget {
  final int atual; // pergunta atual (1-based)
  final int total; // total de perguntas

  const BarraProgresso({super.key, required this.atual, required this.total});

  @override
  Widget build(BuildContext context) {
    final progresso = atual / total;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Pergunta $atual de $total',
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                color: AppCores.roxoPrincipal,
              ),
            ),
            Text(
              '${(progresso * 100).round()}%',
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                color: AppCores.roxoPrincipal,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: LinearProgressIndicator(
            value: progresso,
            minHeight: 12,
            backgroundColor: AppCores.rosaClaro,
            color: AppCores.roxoPrincipal,
          ),
        ),
      ],
    );
  }
}
