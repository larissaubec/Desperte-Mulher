// Calculadora de Risco — implementa a metodologia AR Pax descrita no
// artigo "Análise de Risco Pax e as Medidas Protetivas de Urgência"
// (Andrade, Silva e Pona, 2024).
//
// Passo a passo (igual ao artigo):
// 1. Conta quantas respostas "Sim" caem em cada um dos 6 critérios.
// 2. Aplica os pesos de cada critério.
// 3. Soma os critérios de Vulnerabilidade e os de Ameaça separadamente.
// 4. Classifica cada eixo em 5 níveis (Likert).
// 5. Cruza os dois níveis na Matriz de Risco Pax para achar o grau final.

import '../models/pergunta.dart';
import '../models/resultado_risco.dart';

class CalculadoraRisco {
  // Pesos oficiais do artigo (Quadro 4).
  static const double pesoAtratibilidade = 0.33;
  static const double pesoExposicao = 0.50;
  static const double pesoCasuistica = 0.25;
  static const double pesoMotivacao = 1.00;
  static const double pesoHistorico = 0.33;
  static const double pesoTendencia = 0.50;

  // Recebe a lista de perguntas e o mapa de respostas (id da pergunta -> sim/não)
  // e devolve o resultado final já calculado.
  static ResultadoRisco calcular({
    required List<Pergunta> perguntas,
    required Map<int, bool> respostas,
  }) {
    final contagem = _contarRespostasPorCriterio(perguntas, respostas);

    final vulnerabilidade =
        (contagem['atratibilidade']! * pesoAtratibilidade) +
        (contagem['exposicao']! * pesoExposicao) +
        (contagem['casuistica']! * pesoCasuistica);

    final ameaca =
        (contagem['motivacao']! * pesoMotivacao) +
        (contagem['historico']! * pesoHistorico) +
        (contagem['tendencia']! * pesoTendencia);

    final nivelVulnerabilidade = _classificarVulnerabilidade(vulnerabilidade);
    final nivelAmeaca = _classificarAmeaca(ameaca);

    final grauRisco = _matrizDeRisco(nivelVulnerabilidade, nivelAmeaca);

    return ResultadoRisco(
      vulnerabilidade: vulnerabilidade,
      ameaca: ameaca,
      nivelVulnerabilidade: nivelVulnerabilidade,
      nivelAmeaca: nivelAmeaca,
      grauRisco: grauRisco,
      descricaoGrauRisco: _descricaoDoGrau(grauRisco),
      recomendacoes: _recomendacoesDoGrau(grauRisco),
    );
  }

  // Conta quantas perguntas "positivas" (resposta Sim) existem para
  // cada um dos 6 critérios.
  static Map<String, int> _contarRespostasPorCriterio(
    List<Pergunta> perguntas,
    Map<int, bool> respostas,
  ) {
    final contagem = {
      'atratibilidade': 0,
      'exposicao': 0,
      'casuistica': 0,
      'motivacao': 0,
      'historico': 0,
      'tendencia': 0,
    };

    for (final pergunta in perguntas) {
      if (!pergunta.contaParaCalculo) continue;

      final respondeuSim = respostas[pergunta.id] ?? false;
      if (!respondeuSim) continue;

      for (final criterio in pergunta.criterios) {
        contagem[criterio] = (contagem[criterio] ?? 0) + 1;
      }
    }

    return contagem;
  }

  // Quantidade de perguntas deste questionário que pertencem a cada
  // critério (conferido manualmente a partir de perguntas_data.dart).
  // Usado só para calcular o valor MÁXIMO possível de cada eixo, e
  // assim montar as faixas de classificação proporcionalmente.
  static const int qtdAtratibilidade = 6;
  static const int qtdExposicao = 10;
  static const int qtdCasuistica = 10;
  static const int qtdMotivacao = 13;
  static const int qtdHistorico = 14;
  static const int qtdTendencia = 13;

  // Classifica o valor de Vulnerabilidade em 5 níveis, seguindo a mesma
  // proporção do artigo (Quadro 7): 14% / 20% / 25% / 20% / 14%.
  // O valor máximo possível é calculado a partir dos pesos e da
  // quantidade de perguntas de cada critério neste questionário.
  static String _classificarVulnerabilidade(double valor) {
    const maximo =
        (qtdAtratibilidade * pesoAtratibilidade) +
        (qtdExposicao * pesoExposicao) +
        (qtdCasuistica * pesoCasuistica);
    final faixas = _gerarFaixas(maximo);

    if (valor <= faixas[0]) return 'MUITO BAIXA';
    if (valor <= faixas[1]) return 'BAIXA';
    if (valor <= faixas[2]) return 'MÉDIA';
    if (valor <= faixas[3]) return 'ALTA';
    return 'MUITO ALTA';
  }

  // Classifica o valor de Ameaça em 5 níveis, mesma lógica acima.
  static String _classificarAmeaca(double valor) {
    const maximo =
        (qtdMotivacao * pesoMotivacao) +
        (qtdHistorico * pesoHistorico) +
        (qtdTendencia * pesoTendencia);
    final faixas = _gerarFaixas(maximo);

    if (valor <= faixas[0]) return 'INSIGNIFICANTE';
    if (valor <= faixas[1]) return 'PEQUENA';
    if (valor <= faixas[2]) return 'MODERADA';
    if (valor <= faixas[3]) return 'SIGNIFICANTE';
    return 'EXTREMA';
  }

  // Gera os 4 pontos de corte que dividem o intervalo [0, máximo] em
  // 5 faixas proporcionais a 14% / 20% / 25% / 20% / 14%.
  static List<double> _gerarFaixas(double maximo) {
    final corte1 = maximo * 0.14;
    final corte2 = maximo * 0.34; // 14% + 20%
    final corte3 = maximo * 0.59; // + 25%
    final corte4 = maximo * 0.79; // + 20%
    return [corte1, corte2, corte3, corte4];
  }

  // Matriz de Risco Pax (Quadro 8 do artigo): cruza Vulnerabilidade x Ameaça.
  static String _matrizDeRisco(String vulnerabilidade, String ameaca) {
    const matriz = {
      'MUITO BAIXA': {
        'INSIGNIFICANTE': 'MB',
        'PEQUENA': 'MB',
        'MODERADA': 'BA',
        'SIGNIFICANTE': 'AL',
        'EXTREMA': 'AL',
      },
      'BAIXA': {
        'INSIGNIFICANTE': 'MB',
        'PEQUENA': 'BA',
        'MODERADA': 'MO',
        'SIGNIFICANTE': 'AL',
        'EXTREMA': 'AL',
      },
      'MÉDIA': {
        'INSIGNIFICANTE': 'BA',
        'PEQUENA': 'BA',
        'MODERADA': 'MO',
        'SIGNIFICANTE': 'EX',
        'EXTREMA': 'EX',
      },
      'ALTA': {
        'INSIGNIFICANTE': 'BA',
        'PEQUENA': 'MO',
        'MODERADA': 'AL',
        'SIGNIFICANTE': 'EX',
        'EXTREMA': 'EX',
      },
      'MUITO ALTA': {
        'INSIGNIFICANTE': 'MO',
        'PEQUENA': 'MO',
        'MODERADA': 'AL',
        'SIGNIFICANTE': 'EX',
        'EXTREMA': 'EX',
      },
    };

    return matriz[vulnerabilidade]![ameaca]!;
  }

  static String _descricaoDoGrau(String grau) {
    switch (grau) {
      case 'MB':
        return 'Risco extremamente improvável. Mesmo assim, é importante '
            'continuar de olho em qualquer mudança na situação.';
      case 'BA':
        return 'O risco não apresenta uma probabilidade significativa de '
            'se concretizar agora, mas não deve ser ignorado.';
      case 'MO':
        return 'Existe uma capacidade moderada de a ameaça se concretizar. '
            'Pode ser importante buscar medidas preventivas.';
      case 'AL':
        return 'A situação é grave: há uma possibilidade real de a ameaça '
            'se concretizar, com sério comprometimento da sua segurança.';
      case 'EX':
        return 'A situação é extrema: a vulnerabilidade e a ameaça estão '
            'muito altas, com risco de dano grave e irreversível.';
      default:
        return '';
    }
  }

  static List<String> _recomendacoesDoGrau(String grau) {
    switch (grau) {
      case 'MB':
        return [
          'Mantenha contatos de confiança atualizados.',
          'Guarde os números do Disque 180 e da Polícia (190), só por '
              'precaução.',
        ];
      case 'BA':
        return [
          'Converse com pessoas de confiança sobre a situação.',
          'Considere buscar orientação na Delegacia da Mulher mais '
              'próxima, mesmo sem registrar boletim de ocorrência.',
        ];
      case 'MO':
        return [
          'Procure a Delegacia da Mulher ou o Disque 180 para orientação.',
          'Avalie com uma defensoria pública a possibilidade de solicitar '
              'uma medida protetiva de urgência.',
          'Organize um plano de segurança (documentos, dinheiro e itens '
              'essenciais separados, caso precise sair rapidamente).',
        ];
      case 'AL':
        return [
          'Busque uma medida protetiva de urgência o quanto antes.',
          'Procure a Delegacia da Mulher ou o Ministério Público.',
          'Avalie a possibilidade de ficar temporariamente em local seguro, '
              'com pessoas de confiança ou em abrigo.',
          'Leve documentos importantes e o necessário para os filhos, se '
              'possível.',
        ];
      case 'EX':
        return [
          'Procure ajuda imediatamente: ligue 190 (Polícia) em caso de '
              'perigo iminente.',
          'Busque a Delegacia da Mulher para solicitar medida protetiva de '
              'urgência com urgência máxima.',
          'Procure abrigamento temporário seguro o quanto antes.',
          'Não fique sozinha: avise alguém de confiança sobre a situação.',
        ];
      default:
        return [];
    }
  }
}
