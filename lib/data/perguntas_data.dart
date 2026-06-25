// Lista com as 30 perguntas do questionário "Desperte Mulher".
//
// Baseadas no Formulário Nacional de Avaliação de Risco (FONAR/FRIDA)
// e adaptadas/expandidas para cobrir 5 categorias temáticas, seguindo
// a metodologia de Análise de Risco Pax (AR Pax).
//
// Critérios possíveis: 'atratibilidade', 'exposicao', 'casuistica'
// (vulnerabilidade) e 'motivacao', 'historico', 'tendencia' (ameaça).

import '../models/pergunta.dart';

const String catFinanceiro = 'Controle financeiro';
const String catIsolamento = 'Isolamento social e monitoramento';
const String catArmas = 'Acesso a armas e escalada';
const String catCriancas = 'Crianças e dependentes';
const String catRedeApoio = 'Rede de apoio e moradia';

final List<Pergunta> listaPerguntas = [
  // ---------- Categoria 1: Controle financeiro ----------
  const Pergunta(
    id: 1,
    categoria: catFinanceiro,
    texto: 'Você se considera dependente financeiramente do(a) agressor(a)?',
    criterios: ['exposicao'],
  ),
  const Pergunta(
    id: 2,
    categoria: catFinanceiro,
    texto:
        'O(a) agressor(a) controla ou limita o acesso ao seu próprio dinheiro ou cartões?',
    criterios: ['exposicao', 'motivacao'],
  ),
  const Pergunta(
    id: 3,
    categoria: catFinanceiro,
    texto:
        'O(a) agressor(a) já impediu ou dificultou você de trabalhar ou estudar?',
    criterios: ['exposicao', 'motivacao'],
  ),
  const Pergunta(
    id: 4,
    categoria: catFinanceiro,
    texto:
        'O(a) agressor(a) está com dificuldades financeiras, desempregado(a) ou tem dificuldade de se manter no emprego?',
    criterios: ['motivacao'],
  ),
  const Pergunta(
    id: 5,
    categoria: catFinanceiro,
    texto:
        'Existe algum conflito quanto à guarda dos filhos, visitas ou pagamento de pensão alimentícia?',
    criterios: ['exposicao', 'motivacao'],
  ),

  // ---------- Categoria 2: Isolamento social e monitoramento ----------
  const Pergunta(
    id: 6,
    categoria: catIsolamento,
    texto:
        'O(a) agressor(a) persegue você, demonstra ciúme excessivo ou tenta controlar sua vida (aonde vai, com quem fala, o que veste)?',
    criterios: ['motivacao', 'historico', 'tendencia'],
  ),
  const Pergunta(
    id: 7,
    categoria: catIsolamento,
    texto:
        'O(a) agressor(a) monitora suas redes sociais, mensagens ou ligações?',
    criterios: ['motivacao', 'historico', 'tendencia'],
  ),
  const Pergunta(
    id: 8,
    categoria: catIsolamento,
    texto: 'O(a) agressor(a) já te impediu de ver familiares ou amigos?',
    criterios: ['atratibilidade', 'motivacao', 'historico'],
  ),
  const Pergunta(
    id: 9,
    categoria: catIsolamento,
    texto:
        'Você sente que está cada vez mais isolada do seu círculo de apoio por causa do(a) agressor(a)?',
    criterios: ['atratibilidade', 'historico'],
  ),
  const Pergunta(
    id: 10,
    categoria: catIsolamento,
    texto:
        'As ameaças ou agressões se tornaram mais frequentes ou mais graves nos últimos meses?',
    criterios: ['casuistica', 'historico', 'tendencia'],
  ),
  const Pergunta(
    id: 11,
    categoria: catIsolamento,
    texto:
        'O(a) agressor(a) faz uso abusivo de álcool, drogas ou medicamentos?',
    criterios: ['motivacao', 'tendencia'],
  ),
  const Pergunta(
    id: 12,
    categoria: catIsolamento,
    texto:
        'O(a) agressor(a) tem algum transtorno ou doença mental comprovada por avaliação médica?',
    criterios: ['motivacao'],
  ),

  // ---------- Categoria 3: Acesso a armas e escalada ----------
  const Pergunta(
    id: 13,
    categoria: catArmas,
    texto:
        'O(a) agressor(a) já ameaçou você ou algum familiar com a finalidade de te atingir?',
    criterios: ['casuistica', 'historico', 'tendencia'],
  ),
  const Pergunta(
    id: 14,
    categoria: catArmas,
    texto: 'O(a) agressor(a) já praticou agressões físicas contra você?',
    criterios: ['casuistica', 'historico', 'tendencia'],
  ),
  const Pergunta(
    id: 15,
    categoria: catArmas,
    texto:
        'Você já precisou de atendimento médico e/ou internação após alguma agressão?',
    criterios: ['casuistica', 'historico', 'tendencia'],
  ),
  const Pergunta(
    id: 16,
    categoria: catArmas,
    texto:
        'O(a) agressor(a) já usou ou ameaçou usar arma (de fogo ou branca) contra você, ou tem fácil acesso a uma arma?',
    criterios: ['casuistica', 'motivacao', 'historico', 'tendencia'],
  ),
  const Pergunta(
    id: 17,
    categoria: catArmas,
    texto:
        'O(a) agressor(a) já obrigou você a praticar atos sexuais contra a sua vontade?',
    criterios: ['casuistica', 'historico', 'tendencia'],
  ),
  const Pergunta(
    id: 18,
    categoria: catArmas,
    texto: 'O(a) agressor(a) já tentou suicídio ou falou em se suicidar?',
    criterios: ['motivacao'],
  ),
  const Pergunta(
    id: 19,
    categoria: catArmas,
    texto:
        'O(a) agressor(a) já descumpriu alguma medida protetiva aplicada anteriormente?',
    criterios: ['exposicao', 'casuistica', 'historico', 'tendencia'],
  ),

  // ---------- Categoria 4: Crianças e dependentes ----------
  const Pergunta(
    id: 20,
    categoria: catCriancas,
    texto: 'Você tem filhos(as) menores de 18 anos?',
    criterios: ['atratibilidade'],
  ),
  const Pergunta(
    id: 21,
    categoria: catCriancas,
    texto: 'Algum dos seus filhos(as) é pessoa com deficiência?',
    criterios: ['atratibilidade'],
  ),
  const Pergunta(
    id: 22,
    categoria: catCriancas,
    texto:
        'Seus filhos(as) já presenciaram atos de violência do(a) agressor(a) contra você?',
    criterios: ['casuistica', 'historico'],
  ),
  const Pergunta(
    id: 23,
    categoria: catCriancas,
    texto:
        'O(a) agressor(a) já ameaçou ou agrediu seus filhos(as), outros familiares ou animais de estimação?',
    criterios: ['casuistica', 'historico', 'tendencia'],
  ),
  const Pergunta(
    id: 24,
    categoria: catCriancas,
    texto: 'Você está grávida ou teve bebê nos últimos 18 meses?',
    criterios: ['atratibilidade'],
  ),

  // ---------- Categoria 5: Rede de apoio e moradia ----------
  const Pergunta(
    id: 25,
    categoria: catRedeApoio,
    texto:
        'Você considera que mora em local de risco de violência (bairro, comunidade, área rural isolada)?',
    criterios: ['exposicao'],
  ),
  const Pergunta(
    id: 26,
    categoria: catRedeApoio,
    texto: 'O(a) agressor(a) mora na mesma residência que você?',
    criterios: ['exposicao', 'tendencia'],
  ),
  const Pergunta(
    id: 27,
    categoria: catRedeApoio,
    texto:
        'Você se separou recentemente do(a) agressor(a), tentou ou manifestou intenção de se separar?',
    criterios: ['exposicao', 'motivacao'],
  ),
  const Pergunta(
    id: 28,
    categoria: catRedeApoio,
    texto:
        'Se você está em um novo relacionamento, as ameaças ou agressões aumentaram por causa disso?',
    criterios: [
      'exposicao',
      'casuistica',
      'motivacao',
      'historico',
      'tendencia',
    ],
  ),
  const Pergunta(
    id: 29,
    categoria: catRedeApoio,
    texto:
        'Você sente que tem pouca ou nenhuma rede de apoio (família, amigos, vizinhos) para pedir ajuda?',
    criterios: ['atratibilidade', 'exposicao'],
  ),
  const Pergunta(
    id: 30,
    categoria: catRedeApoio,
    texto:
        'Você gostaria de receber informações sobre abrigamento temporário ou apoio psicológico?',
    criterios: [],
    contaParaCalculo: false,
  ),
];
