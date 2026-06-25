// Representa o resultado final da Análise de Risco Pax,
// depois que a usuária respondeu todas as perguntas.

class ResultadoRisco {
  final double vulnerabilidade; // valor numérico já com pesos aplicados
  final double ameaca; // valor numérico já com pesos aplicados

  final String nivelVulnerabilidade; // ex: "ALTA"
  final String nivelAmeaca; // ex: "SIGNIFICANTE"

  final String grauRisco; // MB, BA, MO, AL ou EX
  final String descricaoGrauRisco;
  final List<String> recomendacoes;

  const ResultadoRisco({
    required this.vulnerabilidade,
    required this.ameaca,
    required this.nivelVulnerabilidade,
    required this.nivelAmeaca,
    required this.grauRisco,
    required this.descricaoGrauRisco,
    required this.recomendacoes,
  });
}
