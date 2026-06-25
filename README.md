# Desperte Mulher

Aplicativo Flutter desenvolvido como trabalho da disciplina de
Dispositivos Móveis (5º período de TI).

## Sobre o projeto

O **Desperte Mulher** é uma calculadora de risco para mulheres em
situação de violência doméstica. A ferramenta apresenta um
questionário de 30 perguntas (Sim/Não), organizado em 5 categorias:

1. Controle financeiro
2. Isolamento social e monitoramento
3. Acesso a armas e escalada de comportamento
4. Situação de vulnerabilidade de crianças e dependentes
5. Rede de apoio, moradia e renda

Ao final, o app calcula o grau de risco (Muito Baixo, Baixo,
Moderado, Alto ou Extremo) e apresenta orientações de apoio.

## Base teórica

O cálculo segue a metodologia **Análise de Risco Pax (AR Pax)**,
descrita no artigo:

> ANDRADE, F. S.; SILVA, P. A. M.; PONA, F. B. **Análise de risco PAX
> e as medidas protetivas de urgência: a conformação do formulário
> nacional de avaliação de risco para o qualificado assessoramento ao
> processo decisório.** Revista Brasileira de Ciências Policiais,
> Brasília, v. 15, n. 1, p. 17-51, jan.-abr. 2024.

As perguntas foram adaptadas a partir do **Formulário Nacional de
Avaliação de Risco (FONAR/FRIDA)**, instituído pela Resolução
Conjunta nº 5/2020 do CNJ e CNMP.

## Como o cálculo funciona (resumo)

1. Cada pergunta respondida "Sim" soma ponto em um ou mais dos 6
   critérios da AR Pax: Atratibilidade, Exposição, Casuística
   (compõem a Vulnerabilidade) e Motivação, Histórico, Tendência
   (compõem a Ameaça).
2. Aplicam-se os pesos do artigo a cada critério.
3. Os totais de Vulnerabilidade e Ameaça são classificados em 5
   níveis cada.
4. Os dois níveis são cruzados na Matriz de Risco Pax, resultando no
   grau final de risco.

Veja `MAPEAMENTO_PERGUNTAS.md` para a tabela completa de perguntas e
critérios.

## Estrutura do código

```
lib/
├── main.dart                  # ponto de entrada do app
├── theme/
│   └── app_theme.dart         # cores e estilos visuais
├── models/
│   ├── pergunta.dart           # modelo de uma pergunta
│   └── resultado_risco.dart    # modelo do resultado calculado
├── data/
│   ├── perguntas_data.dart     # lista das 30 perguntas
│   └── calculadora_risco.dart  # lógica de cálculo (AR Pax)
├── widgets/
│   ├── barra_progresso.dart    # barra de progresso do questionário
│   └── cartao_pergunta.dart    # cartão de pergunta com Sim/Não
└── screens/
    ├── tela_inicial.dart       # boas-vindas
    ├── tela_questionario.dart  # fluxo de perguntas
    ├── tela_resultado.dart     # resultado do cálculo
    └── tela_apoio.dart         # contatos de rede de apoio
```

## Privacidade

O app não coleta, salva ou envia nenhuma informação. Todas as
respostas existem apenas na memória durante o uso e são descartadas
ao fechar o aplicativo.

## Como rodar

1. Abra a pasta do projeto no Android Studio.
2. Rode `flutter pub get`.
3. Execute em um emulador ou dispositivo físico.
