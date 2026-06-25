// Tela do questionário: mostra uma pergunta por vez, com barra de
// progresso, e ao final navega para a tela de resultado.

import 'package:flutter/material.dart';
import '../data/calculadora_risco.dart';
import '../data/perguntas_data.dart';
import '../theme/app_theme.dart';
import '../widgets/barra_progresso.dart';
import '../widgets/cartao_pergunta.dart';
import 'tela_resultado.dart';

class TelaQuestionario extends StatefulWidget {
  const TelaQuestionario({super.key});

  @override
  State<TelaQuestionario> createState() => _TelaQuestionarioState();
}

class _TelaQuestionarioState extends State<TelaQuestionario> {
  int _indiceAtual = 0;
  final Map<int, bool> _respostas = {};

  void _responder(bool resposta) {
    final perguntaAtual = listaPerguntas[_indiceAtual];
    _respostas[perguntaAtual.id] = resposta;

    if (_indiceAtual < listaPerguntas.length - 1) {
      setState(() => _indiceAtual++);
    } else {
      _finalizarQuestionario();
    }
  }

  void _voltar() {
    if (_indiceAtual > 0) {
      setState(() => _indiceAtual--);
    } else {
      Navigator.pop(context);
    }
  }

  void _finalizarQuestionario() {
    final resultado = CalculadoraRisco.calcular(
      perguntas: listaPerguntas,
      respostas: _respostas,
    );

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => TelaResultado(resultado: resultado),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final perguntaAtual = listaPerguntas[_indiceAtual];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Avaliação de risco'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: _voltar,
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              BarraProgresso(
                atual: _indiceAtual + 1,
                total: listaPerguntas.length,
              ),
              const SizedBox(height: 24),
              Expanded(
                child: Center(
                  child: SingleChildScrollView(
                    child: CartaoPergunta(
                      // A "key" garante que o cartão seja reconstruído ao
                      // trocar de pergunta (efeito visual de transição).
                      key: ValueKey(perguntaAtual.id),
                      pergunta: perguntaAtual,
                      aoResponder: _responder,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Suas respostas são anônimas e não ficam salvas '
                'neste dispositivo.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 12,
                  color: AppCores.textoEscuro.withValues(alpha: 0.6),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
