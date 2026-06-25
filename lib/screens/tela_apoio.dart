// Tela de rede de apoio: mostra contatos de ajuda. Esta tela é
// puramente informativa — não coleta, salva ou envia nenhum dado.

import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class TelaApoio extends StatelessWidget {
  const TelaApoio({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Rede de apoio')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const Text(
              'Você não precisa enfrentar isso sozinha. Estes canais '
              'estão disponíveis para te ouvir e orientar:',
              style: TextStyle(fontSize: 16, color: AppCores.textoEscuro),
            ),
            const SizedBox(height: 20),
            _cartaoContato(
              icone: Icons.phone_in_talk,
              titulo: 'Disque 180',
              descricao:
                  'Central de Atendimento à Mulher. Funciona 24h, em todo '
                  'o Brasil, e orienta sobre violência doméstica.',
            ),
            _cartaoContato(
              icone: Icons.local_police_outlined,
              titulo: '190 — Polícia Militar',
              descricao: 'Use em caso de perigo imediato.',
            ),
            _cartaoContato(
              icone: Icons.family_restroom,
              titulo: 'Disque 100',
              descricao:
                  'Direitos Humanos — também atende casos envolvendo '
                  'crianças e adolescentes em situação de risco.',
            ),
            _cartaoContato(
              icone: Icons.home_outlined,
              titulo: 'Casa da Mulher Tocantinense de Gurupi',
              descricao:
                  'Acolhe, protege e transforma vidas. Procure a unidade '
                  'mais próxima de você para atendimento presencial.',
            ),
            _cartaoContato(
              icone: Icons.balance_outlined,
              titulo: 'Defensoria Pública',
              descricao:
                  'Pode te orientar gratuitamente sobre medidas '
                  'protetivas de urgência.',
            ),
            const SizedBox(height: 12),
            Card(
              color: AppCores.rosaClaro,
              child: const Padding(
                padding: EdgeInsets.all(16),
                child: Row(
                  children: [
                    Icon(Icons.info_outline, color: AppCores.roxoPrincipal),
                    SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'Este app não envia nenhuma informação sua. Para '
                        'pedir ajuda, entre em contato diretamente pelos '
                        'canais acima.',
                        style: TextStyle(color: AppCores.textoEscuro),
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

  Widget _cartaoContato({
    required IconData icone,
    required String titulo,
    required String descricao,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: AppCores.rosaClaro,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icone, color: AppCores.roxoPrincipal),
            ),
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
                    descricao,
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
