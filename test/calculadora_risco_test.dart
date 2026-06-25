// Teste simples para garantir que a calculadora de risco funciona
// corretamente em dois cenários extremos: nenhuma resposta de risco
// e todas as respostas indicando risco.

import 'package:flutter_test/flutter_test.dart';
import 'package:desperte_mulher/data/calculadora_risco.dart';
import 'package:desperte_mulher/data/perguntas_data.dart';

void main() {
  test('Quando todas as respostas são "Não", o risco deve ser Muito Baixo', () {
    final respostas = <int, bool>{};
    for (final pergunta in listaPerguntas) {
      respostas[pergunta.id] = false;
    }

    final resultado = CalculadoraRisco.calcular(
      perguntas: listaPerguntas,
      respostas: respostas,
    );

    expect(resultado.grauRisco, 'MB');
  });

  test('Quando todas as respostas são "Sim", o risco deve ser Extremo', () {
    final respostas = <int, bool>{};
    for (final pergunta in listaPerguntas) {
      respostas[pergunta.id] = true;
    }

    final resultado = CalculadoraRisco.calcular(
      perguntas: listaPerguntas,
      respostas: respostas,
    );

    expect(resultado.grauRisco, 'EX');
  });
}
