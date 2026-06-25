// Tela de resultado: mostra o grau de risco final, os dois eixos
// (Vulnerabilidade e Ameaça) com barras visuais, e recomendações de
// medidas protetivas adequadas ao grau encontrado.

import 'package:flutter/material.dart';
import '../models/resultado_risco.dart';
import '../theme/app_theme.dart';
import 'tela_apoio.dart';

class TelaResultado extends StatelessWidget {
  final ResultadoRisco resultado;

  const TelaResultado({super.key, required this.resultado});

  @override
  Widget build(BuildContext context) {
    final corRisco = AppTema.corDoRisco(resultado.grauRisco);
    final nomeRisco = AppTema.nomeDoRisco(resultado.grauRisco);

    return Scaffold(
      appBar: AppBar(title: const Text('Seu resultado')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _cartaoGrauRisco(corRisco, nomeRisco),
              const SizedBox(height: 20),
              _cartaoEixo(
                titulo: 'Vulnerabilidade',
                nivel: resultado.nivelVulnerabilidade,
                corBarra: AppCores.rosaPrincipal,
              ),
              const SizedBox(height: 12),
              _cartaoEixo(
                titulo: 'Ameaça',
                nivel: resultado.nivelAmeaca,
                corBarra: AppCores.roxoPrincipal,
              ),
              const SizedBox(height: 24),
              _cartaoRecomendacoes(),
              const SizedBox(height: 28),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const TelaApoio(),
                    ),
                  );
                },
                child: const Text('Ver rede de apoio'),
              ),
              const SizedBox(height: 12),
              OutlinedButton(
                onPressed: () {
                  Navigator.popUntil(context, (route) => route.isFirst);
                },
                child: const Text('Voltar ao início'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _cartaoGrauRisco(Color cor, String nome) {
    return Card(
      color: cor.withValues(alpha: 0.15),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(color: cor, shape: BoxShape.circle),
              child: Center(
                child: Text(
                  resultado.grauRisco,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              nome,
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: cor,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              resultado.descricaoGrauRisco,
              textAlign: TextAlign.center,
              style: const TextStyle(color: AppCores.textoEscuro),
            ),
          ],
        ),
      ),
    );
  }

  Widget _cartaoEixo({
    required String titulo,
    required String nivel,
    required Color corBarra,
  }) {
    // Calcula visualmente a posição da barra com base no nível textual.
    const niveis = [
      'MUITO BAIXA',
      'BAIXA',
      'MÉDIA',
      'ALTA',
      'MUITO ALTA',
      'INSIGNIFICANTE',
      'PEQUENA',
      'MODERADA',
      'SIGNIFICANTE',
      'EXTREMA',
    ];
    // Agrupa os 5 níveis de cada eixo na mesma escala visual de 0 a 1.
    const posicoes = {
      'MUITO BAIXA': 0.1,
      'INSIGNIFICANTE': 0.1,
      'BAIXA': 0.3,
      'PEQUENA': 0.3,
      'MÉDIA': 0.5,
      'MODERADA': 0.5,
      'ALTA': 0.75,
      'SIGNIFICANTE': 0.75,
      'MUITO ALTA': 0.95,
      'EXTREMA': 0.95,
    };

    final posicao = niveis.contains(nivel) ? posicoes[nivel] ?? 0.5 : 0.5;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  titulo,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: AppCores.textoEscuro,
                  ),
                ),
                Text(
                  nivel,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: corBarra,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: LinearProgressIndicator(
                value: posicao,
                minHeight: 14,
                backgroundColor: AppCores.rosaClaro,
                color: corBarra,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _cartaoRecomendacoes() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                Icon(Icons.lightbulb_outline, color: AppCores.roxoPrincipal),
                SizedBox(width: 8),
                Text(
                  'O que você pode fazer',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: AppCores.textoEscuro,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            ...resultado.recomendacoes.map(
              (rec) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('• ', style: TextStyle(fontSize: 16)),
                    Expanded(
                      child: Text(
                        rec,
                        style: const TextStyle(color: AppCores.textoEscuro),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
