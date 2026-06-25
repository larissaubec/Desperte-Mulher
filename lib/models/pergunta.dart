// Representa uma pergunta do questionário de risco.
//
// Cada pergunta pertence a uma categoria (visível para a usuária) e
// "conta ponto" para um ou mais critérios da metodologia AR Pax
// (isso fica escondido da usuária, é só para o cálculo).

class Pergunta {
  final int id;
  final String categoria;
  final String texto;

  // Critérios que esta pergunta afeta quando a resposta for "Sim".
  // Os nomes seguem o artigo: atratibilidade, exposicao, casuistica
  // (vulnerabilidade) e motivacao, historico, tendencia (ameaça).
  final List<String> criterios;

  // Algumas perguntas (como a 30) são só informativas e não entram
  // no cálculo de risco.
  final bool contaParaCalculo;

  const Pergunta({
    required this.id,
    required this.categoria,
    required this.texto,
    required this.criterios,
    this.contaParaCalculo = true,
  });
}
