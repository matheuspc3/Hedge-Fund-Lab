# Auditoria pré-orientador do Hedge-Fund-Lab

**Auditor CODEX-21NOV · 21/11/2026 · Pronto para enviar ao orientador: não.**

| Revisão depois de `git fetch --all` | Commit |
|---|---|
| HEAD, branch local `main` | `3f8f95a80acff77df24f6edf83508ff61b5395ba` |
| `origin/main`, matheuspc3/Hedge-Fund-Lab | `3f8f95a80acff77df24f6edf83508ff61b5395ba` |
| `professor/main`, cefet-rj-dal-members/tcc-lucas-matheus | `0dce37893d166ee845ace967babdf78cf97f97d0` |

O identificador veio como espaço reservado no pedido. Adotei CODEX-21NOV. Base científica da revisão: DP-37, REPLAY-01–03 e TCC-01–03. As páginas indicadas são **folhas físicas** do PDF, desde a capa. A partir da Introdução, a página impressa é a física menos 14. As referências às páginas das obras também contam da primeira folha do arquivo efetivamente entregue.

## Checklist do orientador

| Pedido | Situação | Evidência |
|---|---|---|
| Pasta `references` com os PDFs das obras citadas | Parcial | 71 chaves distintas, 71 entradas e 71 PDFs homônimos nas duas árvores publicadas, sem sobra, falta ou diferença de caixa. O diretório é `referencias/`. Há manuscritos de anos ou extensões diferentes das publicações que a bibliografia identifica. Maior PDF, Sutton e Barto, 32.758.666 bytes. |
| GitHub com código e resultados recentes | Parcial | `src/`, `dashboard/`, `reports/`, `tcc2/evidence/` e `tcc2/overleaf/` têm árvores idênticas nas duas referências remotas. Entre os scripts da raiz, a diferença é o preparador do repositório do professor. Os agregados versionados permitem reproduzir as seis saídas LaTeX/CSV. Os votos por cadeira da v2/v3 e os diários integrais necessários para fiscalizar a narrativa do comitê estão fora do Git. |
| Todo o material atualizado em `main` | Parcial | As pontas Git diferem. O filtro exclui deliberadamente `tcc2/agent-reports/` do oficial. No início da auditoria havia reorganização local do verificador, dos grifos e do LEIA-ME, ausente das pontas consultadas. O conteúdo científico comum foi comparado por caminho. |

## Bloqueadores

Os dois primeiros achados alteram a resposta à pergunta arquitetural do trabalho. A taxa de unanimidade e os patrimônios são reproduzíveis. A variável experimental denominada “semente” não chegou ao provedor e a figura de diversidade atribui a uma divisão binária votos dados a três sinais diferentes. Ambos podem ser corrigidos com o código e os registros existentes.

## Achados por severidade

### 1. Bloqueador — A conclusão atribui efeito a sementes que o Gemini não recebeu

**Onde.** `04-arquitetura.tex:105,211`, `06-resultados.tex:189,234` e `07-conclusao.tex:34` (PDF 38–39, 43, 72, 75–76 e 81).

**Fonte e evidência.** “a variação da semente […] não produziu diversidade”. Em `src/agents/llm_client.py:105,623–626,683` lê-se `METADATA_ONLY_OPTIONS` e “`seed` não está aqui de propósito”. `scripts/multiasset_radar.py:509` herda o cliente durável, que instancia `GeminiLLMClient` em `src/experiments/h2_evaluation_production.py:310`. `scripts/continuous_replay_v3.py:775–789` associa `10000 + analyst_id` ao voto. O explorador conserva essa etiqueta.

**Implicação.** O desenho não comparou sementes controladas no provedor. Os 130 pareceres não unânimes da v1 também impedem descrever ausência literal de variação.

**Correção.** “Com o mesmo modelo nominal, instruções e dados, as cinco chamadas concordaram em 635 dos 765 pareceres da v1 (83,01%). Os identificadores 10001 a 10005 são metadados locais. O provedor não recebeu sementes distintas.” Preservar a semente PCG64 do bootstrap, que é efetivamente aplicada.

### 2. Bloqueador — O gráfico converte 153 votações ternárias da v3 em placares binários

**Onde.** `06-resultados.tex:115,149,172,177,217` e `04-arquitetura.tex:235` (PDF 44, 70–71 e 74).

**Fonte e evidência.** “45,10% de 3–2”. Em `scripts/audit_replay_v3_comparison.py:314–322`, `top_votes == 3` incrementa `vote_splits["3-2"]`; as opções são COMPRA, VENDA e MANTER. Recontagem de `analyses[day][ticker].consensus.counts` nos dias `COMPLETED`: v3 = 183 de 3–2–0 e 153 de 3–1–1. Na v2, 497 e 2; na v1, 60 e 0. A trava da v3 também testa `winner_count == 3`.

**Implicação.** Na v3, só 24,56% foram literalmente 3–2–0; 20,54% tiveram um voto em cada alternativa minoritária. A decomposição altera a leitura sobre blocos de votação.

**Correção.** Na tabela, na figura e na regra usar “três votos no sinal vencedor (3–2–0 ou 3–1–1)”. Se mantiver o termo placar, separar as duas categorias. Rotular os denominadores como ativo-pregões de dias concluídos (765, 760 e 745). O export guarda ainda quatro comitês completos no dia falho da v2 e vinte nos quatro dias falhos da v3.

### 3. Alto — O quadro comparativo omite custos explicitamente definidos em StockAgent

**Onde.** `03-relacionados.tex:65,87` (PDF 32–33).

**Fonte e evidência.** A célula “Custos explícitos” contém “—”. `StockAgent2024.pdf`, p. 7, registra “0.005 currency units per share”; informa ainda mínimo de 1 e máximo de 5,95 por transação de compra.

**Implicação.** A contabilização dos custos é um dos diferenciais alegados para o laboratório. Aqui a própria fonte consultada preenche a célula.

**Correção.** Substituir por “Sim (compra: 0,005 unidade monetária por ação, mínimo 1 e máximo 5,95 por transação)”. Identificar o cenário de 200 agentes como RQ1 (p. 14).

### 4. Alto — O texto estende ao patrimônio um teste calculado sobre o Sharpe

**Onde.** `06-resultados.tex:56,82,94` (PDF 65–66 e 68–69).

**Fonte e evidência.** “Uma diferença de dois pontos de Sharpe e de R$ 22.708,34 em patrimônio final não é […] distinguível de ruído”. `src/experiments/h2_evaluation.py:149,164–185` e `tcc2/scripts/bootstrap_replay.py:52–66` testam `delta` de Sharpe. O p inverso é 0,0836. `Lo2002.pdf`, p. 3, trata a incerteza de um índice individual.

**Implicação.** O procedimento não gera intervalo nem p-valor para essa diferença em reais. Tampouco o erro-padrão marginal de um Sharpe define o limiar de um contraste pareado.

**Correção.** “A diferença observada de patrimônio foi R$ 22.708,34. Para a diferença de Sharpe, a estimativa foi −2,00 e o intervalo bilateral de 90% foi [−4,47; 0,41]. A hipótese de inferioridade não atingiu 5% no contraste inverso exploratório.”

### 5. Alto — A busca conta duas versões do StockAgent como trabalhos independentes

**Onde.** `03-relacionados.tex:9` (PDF 26).

**Fonte e evidência.** “217 trabalhos foram incluídos”. Em `tcc2/evidence/08-busca-sistematica/triagem_principal.tsv`, `2407.18957v5` está como `INCLUI`. `triagem_principal_openalex.tsv` também inclui `W7205709869`. Os arquivos de resultados identificam o preprint e o artigo ACM com título alterado. O README da busca documenta a falha da deduplicação por título.

**Implicação.** 160 + 57 reproduz o número de registros aceitos. Há no máximo 216 obras distintas mesmo antes de investigar outras duplicações. Os comentários de triagem pendente não aparecem na versão lida pelo orientador.

**Correção.** “Foram incluídos 217 registros após a deduplicação automática. A triagem ainda contém versões distintas da mesma obra, inclusive StockAgent.” Para publicar um total de estudos únicos, reconciliar as versões e fornecer a contagem final. [Registro do autor no arXiv](https://arxiv.org/abs/2407.18957)

### 6. Alto — A v3 voltou a ficar abaixo de referências depois de junho

**Onde.** `06-resultados.tex:52` (PDF 64–65).

**Fonte e evidência.** “permanece acima dele até o fim”. Em `series-v3/daily.csv`, 23/10: v3 R$ 99.394,12, Buy & Hold R$ 101.506,52, Equal Weight R$ 101.362,30 e Mínima Variância R$ 102.536,18. Em 27/10, Mínima Variância ainda estava R$ 340,32 acima da v3.

**Implicação.** O ranking final está correto, mas a interpretação da trajetória contradiz os dados da própria figura.

**Correção.** “A v3 se distancia de parte das referências em junho. Em outubro houve inversões, inclusive em relação ao Buy & Hold, à Equal Weight e à Mínima Variância. A v3 encerrou acima dessas três e da SMA, abaixo da Bollinger.”

### 7. Alto — As referências da bibliografia nem sempre identificam a versão entregue

**Onde.** `references.bib:231,286,340,404,457,478,500,510,560` e citações nos capítulos 1 a 3 (PDF 15, 24, 27–30 e 86–92).

**Fonte e evidência.** `Bailey2017.pdf`, p. 1, “Revised version: February 2015”; `Harris2003.pdf`, p. 1, “March 5, 2002 Draft”; `Hansen2005.pdf`, p. 1, manuscrito Stanford de abril e 43 folhas; `Theate2021.pdf`, p. 1, arXiv v3 de 2020; `Sezer2020.pdf`, p. 1, arXiv v1 de 2019; `LopezLira2023.pdf`, p. 1, arXiv v6 de outubro de 2025, enquanto a entrada é JFE 2026. `FinMem2024.pdf`, p. 1, arXiv v2/2023, tem 22 folhas; a entrada publicada tem três, pp. 595–597. `FinAgent2024` e `FINSABER2026` também trazem versões arXiv, com material adicional à paginação dos anais.

**Implicação.** O professor não encontra uma p. 7 na versão publicada de três páginas. Uma nota genérica sobre a existência de um preprint não identifica a revisão cuja paginação e material suplementar foram usados.

**Correção.** Para cada caso, anexar a versão referenciada e rever as páginas, ou identificar no BibTeX a versão consultada (data, revisão e identificador), distinguindo-a da publicação associada. Começar por FinMem e Harris. [FinMem na AAAI](https://doi.org/10.1609/aaaiss.v3i1.31290)

### 8. Alto — O oficial não permite reproduzir a auditoria por voto a partir de um clone

**Onde.** `04-arquitetura.tex:211,215`, `apendices.tex:288,292,299` (PDF 43, 103–104).

**Fonte e evidência.** “a reprodução dos resultados parte das respostas arquivadas no diário”. `tcc2/evidence/LEIA-ME.md` explicita a exclusão de `calls.json` e `explorer.json`. `git ls-tree -r professor/main` mostra séries, manifestos e agregados. Os `explorer.json` lidos nesta auditoria estão em `data/replays/.../exports/`, fora das duas árvores. O filtro `scripts/preparar_repo_professor.sh:16` também retira os relatórios gerados de métricas e bootstrap. Há votos individuais da v1 em `auditoria-v1/votos_individuais.csv`. Para a v2 e a v3, os extratos versionados não trazem a mesma tabela por cadeira.

**Implicação.** O clone basta para as tabelas de retorno e inferência. Para reproduzir a distribuição real dos votos ou conferir uma resposta individual, o avaliador precisa de outro artefato. O hash do pacote sozinho não dá acesso aos dados.

**Correção.** Disponibilizar ao orientador um pacote identificado por versão e SHA-256, ou um extrato suficiente, com sessão, versão, ativo, cadeira, voto, estado do dia e tratamento de lacunas. Na monografia, indicar o acesso e o que cada artefato permite refazer. Nenhum pacote foi enviado nesta auditoria.

### 9. Médio — O período do replay é descrito como se começasse no primeiro pregão de abril

**Onde.** `05-metodologia.tex:102,105` (PDF 50).

**Fonte e evidência.** “primeiro pregão de abril”; a própria cesta usa o fechamento de 02/04. Em `explorer.json`, `market.BBAS3.rows`, há fechamentos em 01/04 (23,63), 02/04 (23,39) e 06/04 (23,43). A ficha `GeminiModelCard2026.pdf`, p. 3, declara março de 2026 para o corte e não fundamenta o calendário B3.

**Implicação.** Confunde a primeira sessão simulada com a primeira sessão do mês.

**Correção.** “O replay começa em 06/04/2026 e usa o fechamento de 02/04 como referência inicial. A janela é posterior ao mês de corte declarado pelo provedor.”

### 10. Médio — O acompanhamento prospectivo teve uma inversão antes de 23/10 e inclui um recebível

**Onde.** `06-resultados.tex:257` (PDF 78).

**Fonte e evidência.** “esteve à frente […] até 23/10” e “reflete apenas a variação de preços”. `equity_diario.csv`, 19/10: R$ 97.922,99 contra R$ 97.969,27 (−R$ 46,28); 14/10: empate. `buy-and-hold.json`, `valuation` de 16/11: posições R$ 82.207,52 + caixa R$ 177,44 + JCP ITUB4 a receber R$ 6,21 = R$ 82.391,17.

**Implicação.** O saldo final confere, mas a cronologia e a descrição dos componentes são incorretas.

**Correção.** “A Multiagentes começou empatada, ficou R$ 46,28 abaixo em 19/10 e atingiu vantagem máxima de R$ 2.265,83 em 23/10. O saldo final do Buy & Hold inclui R$ 6,21 de JCP a receber.”

### 11. Médio — A validação do replay aceita arquivos de entrada reordenados

**Onde.** `05-metodologia.tex:262` (PDF 57).

**Fonte e evidência.** “reordenação de sessões interrompe o cálculo”. `metricas_replay.py:78–83` ordena por `strategy, session`, e `bootstrap_replay.py:24–29` compara os índices resultantes. `h2_evaluation.py` tem um alinhador para o protocolo original; o adaptador do replay monta o quadro diretamente.

**Implicação.** O texto atribui à entrada bruta uma verificação que só ocorre após ordenação. Isso modifica o contrato de reprodução, sem alterar os números do período.

**Correção.** “Os CSVs são ordenados por estratégia e sessão. As oito séries resultantes devem ter os mesmos 153 índices de retorno antes de montar os contrastes.”

### 12. Médio — Alguns trechos tratam os contrastes pós-replay como pré-especificados

**Onde.** `05-metodologia.tex:178,183,191,326` e último parágrafo do capítulo; `07-conclusao.tex:20` (PDF 52–54, 61 e 80).

**Fonte e evidência.** “contrastes pré-especificados” e linha “H0 | Todas as anteriores”; a conclusão diz que o mapeamento e o ajuste de Holm foram definidos “na redação, depois do replay”. A tabela de ameaças chama H1 de “descritivo”, enquanto a figura de desenho o chama de inferencial. A identidade `classification` em `scripts/continuous_replay.py:114` é `EXPLORATORY_RETROSPECTIVE_NOT_POINT_IN_TIME`.

**Implicação.** Fixar a arquitetura antes da campanha não fixa antecipadamente a família analítica de cinco contrastes. “Não rejeita” nas linhas exploratórias do relatório gerado por `bootstrap_replay.py` também parece decisão de teste.

**Correção.** Usar “regras da v1 fixadas antes da campanha contínua; contrastes do replay definidos na redação, com inferência condicional”. Restringir a decisão de H0 a H1 e à v1, usar “sem decisão” para v2/v3 e aplicar a mesma classificação a H1 nas tabelas.

### 13. Médio — Há versões publicadas de quatro obras apresentadas apenas como preprints

**Onde.** `references.bib:370,381,528,549` (PDF 87, 89 e 91–92).

**Fonte e evidência.** Os campos `journal = {arXiv}` identificam Xing, FinCoT, StockAgent e Glasserman/Lin. O acervo inclui, por exemplo, `FinCoT2025.pdf`, p. 1, “2 Feb 2026” (v5) e `StockAgent2024.pdf`, p. 1, “23 Jun 2026” (v5). Os metadados identificam os artigos da ACM, da ACL e do Journal of Financial Data Science.

**Implicação.** É legítimo usar o manuscrito que dá suporte à frase. Apresentá-lo sem descrever a publicação e sua relação com a versão efetivamente lida dificulta o confronto, sobretudo com título alterado e meses de revisão.

**Correção.** Registrar nos quatro itens a referência publicada e a revisão efetivamente usada. No caso de FinCoT, confirmar se a versão dos anais também contém o resultado 63,2% → 80,5% antes de trocar a fonte. [Xing](https://doi.org/10.1145/3688399) · [FinCoT](https://aclanthology.org/2025.finnlp-2.8/) · [StockAgent](https://doi.org/10.1145/3844605) · [Glasserman e Lin](https://doi.org/10.3905/jfds.2023.1.143)

### 14. Médio — A generalização sobre memorização excede os controles implementados

**Onde.** `04-arquitetura.tex:105`, `05-metodologia.tex:298` e `06-resultados.tex:241` (PDF 38–39, 59 e 76).

**Fonte e evidência.** “fecha […] o canal de memorização” e “ela não explica o desempenho inferior da v1”. `scripts/multiasset_radar.py:592–614` mostra os campos enviados. `LopezLira2025.pdf`, p. 1, descreve reconstrução de identidade/data com pouco contexto; `Glasserman2023.pdf`, pp. 1–3, admite distração. Nenhum deles mede o vazamento ou seu efeito nas carteiras do TCC.

**Implicação.** Omitir identificadores restringe um canal direto. O código não testa reconhecimento indireto por padrões. Admitido um efeito prejudicial, também não há como excluir sua contribuição para a perda da v1.

**Correção.** “Os analistas não recebem identificadores, datas ou cotações explícitas. O gestor os recebe. Não medimos a possibilidade de reconhecimento indireto nem o sinal do efeito de eventual contaminação em qualquer versão.”

### 15. Médio — Magdon-Ismail define uma queda absoluta e o replay calcula uma queda relativa

**Onde.** `05-metodologia.tex:241` (PDF 56); comparar `02-fundamentacao.tex:126` (PDF 23–24).

**Fonte e evidência.** “Maior queda relativa […]” seguida da citação. `Magdon2004.pdf`, p. 1, equação de introdução: máximo de `X(s) − X(t)`. `src/backtesting/metrics.py`, `drawdown_series`, normaliza pelo pico acumulado. Para uma queda de 200 a 150, as medidas valem 50 e 25% respectivamente.

**Implicação.** A fonte sustenta o conceito pico–vale. A normalização precisa ser identificada como convenção do laboratório.

**Correção.** “Magdon-Ismail et al. definem a maior queda entre pico e vale. No replay usamos sua versão relativa, calculada como patrimônio dividido pelo pico acumulado menos um, e reportamos o mínimo da série.”

### 16. Médio — O apêndice dá garantia de hash também para um caminho alternativo que não a implementa

**Onde.** `04-arquitetura.tex:199` e `apendices.tex:282` (PDF 42 e 103).

**Fonte e evidência.** “conferem o hash do bundle de mercado antes do uso”. Em `scripts/continuous_replay_v3.py:1241–1308`, o caminho primário confere `market_sha256`. Na alternativa `explorer_export`, o código lê JSON e atribui `market_sha256: None`. A v2 tem os mesmos dois ramos. Nos dois exploradores executados `campaign.inputs_source = frozen_inputs`.

**Implicação.** A garantia descreve as campanhas observadas, mas não todo modo de operação do executor.

**Correção.** “As campanhas v2 e v3 registraram a origem frozen_inputs, na qual o executor compara o hash do mercado ao manifesto. O caminho alternativo que reconstrói entradas a partir do explorador não faz essa mesma conferência.”

### 17. Médio — A revisão bibliográfica faz afirmações de frequência sem apresentar a contagem

**Onde.** `01-introducao.tex:4`, `03-relacionados.tex:9,17,25,61` (PDF 15, 26–28 e 31–32).

**Fonte e evidência.** “onde a área publica a maior parte”, “maior clareza estatística” e “raramente medem a diversidade”. A triagem registra inclusão e desenho multiagente, mas sua tabela não codifica diversidade e não estima a participação do arXiv em toda a produção. `Bailey2017.pdf`, pp. 4–5, fundamenta sobreajuste sob buscas repetidas. `Lo2004.pdf`, p. 11, fundamenta mudança de regime, não o volume de dados mencionado na mesma oração.

**Implicação.** As fontes citadas sustentam partes específicas das frases. São afirmações empíricas diferentes de avaliações dos autores.

**Correção.** Trocar por “Consultaram-se arXiv e OpenAlex”, “nesses exemplos a previsão é avaliada separadamente da regra de negociação” e “nos exemplos selecionados, especialidades diferentes são definidas a priori”. Aproximar Lo da oração sobre mudanças de regime.

### 18. Médio — O teto de compra não cria um piso permanente de 40% em caixa

**Onde.** `06-resultados.tex:208` (PDF 73).

**Fonte e evidência.** “ao menos 40% do capital fica estruturalmente parado”. No `series-v2/daily.csv`, a Multiagentes tinha somente duas posições em 31/08 e caixa de 37,8943% do PL, além de R$ 856,50 em recebíveis. O compilador limita o peso projetado nas compras e não corrige toda deriva de preço.

**Implicação.** O limite aplicado ao emitir a proposta não é uma identidade do saldo de fechamento. Recebíveis também não são caixa disponível.

**Correção.** “Com apenas dois ativos elegíveis, o limite de 30% nas propostas dificulta reaplicar o caixa. Depois da execução, deriva dos pesos e recebíveis permitem observar percentuais de caixa inferiores a 40%.”

### 19. Baixo — Dois links internos levam ao protocolo antigo em vez do acompanhamento prospectivo

**Onde.** `06-resultados.tex:250,255` (PDF 77–78).

**Fonte e evidência.** “regime descrito na Seção” aponta a `sec:met-protocolo` (5.2); `05-metodologia.tex:291` define `sec:met-prospectivo` (5.8, conferir no sumário). O verificador de referências não distingue destinos semanticamente inadequados.

**Implicação.** O PDF abre uma seção existente mas diferente da prometida.

**Correção.** Substituir as duas ocorrências de `sec:met-protocolo` por `sec:met-prospectivo` nesses parágrafos.

### 20. Baixo — O roteiro de compilação termina uma passagem antes da estabilização do sumário

**Onde.** `main.tex:110–121` (sumário, PDF 12).

**Fonte e evidência.** O ciclo limpo solicitado e `check_build.py` terminaram com êxito; duas entradas do sumário ficaram em 7 e 10, enquanto o documento final mostra 8 e 11. Uma passagem adicional de `pdflatex` eliminou toda diferença de texto e de rasterização nas 104 folhas.

**Implicação.** O PDF versionado corresponde ao fonte estabilizado. O ZIP recompila, mas o verificador de seis condições não detecta referências de página ainda antigas no sumário.

**Correção.** Acrescentar a passagem de estabilização às instruções e ao exportador, ou repetir enquanto mudarem `.toc` e `.aux`, conferindo os códigos de saída dos compiladores.

### 21. Baixo — O diretório não tem o nome solicitado e o material de verificação local diverge do publicado

**Onde.** `main.tex:124–130` (bibliografia, PDF 86–92); `tcc2/LEIA-ME.md`, `tcc2/scripts/export_overleaf.py:21–27`.

**Fonte e evidência.** O nome entregue é `referencias/`; o pedido foi `references/`. No HEAD consultado, o diretório inclui `VERIFICACAO_CITACOES.md` e `grifos.jsonl`; na árvore local há uma mudança em curso para `tcc2/verificacao-citacoes/`. O filtro do ZIP identifica literalmente `referencias`.

**Implicação.** Quem seguir o nome solicitado pode procurar a pasta errada. Renomeá-la isoladamente deixa o exportador e o processo de grifos inconsistentes.

**Correção.** Alinhar o nome com o orientador. Se for requisito literal, renomear coordenadamente o diretório, o filtro, o script de grifos e as instruções, e só então preparar as duas entregas.

### 22. Baixo — Faltam elementos bibliográficos que o exemplar e os registros permitem preencher

**Onde.** `references.bib:99,500,519` (PDF 90–91).

**Fonte e evidência.** `Wilder1978.pdf`, folha de rosto: “J. Welles Wilder, Jr.”; a entrada suprime Jr. A ficha da AAAI para `FinMem2024` identifica vol. 3, nº 1. O registro do DOI de `FinCon2024` dá pp. 137010–137045, omitidas no `.bib`.

**Implicação.** As três obras são identificáveis, mas o orientador pediu metadados completos.

**Correção.** Usar `author = {Wilder, Jr., J. Welles}`, acrescentar `number = {1}` em FinMem se mantida a edição dos anais e `pages = {137010--137045}` em FinCon. [FinMem](https://doi.org/10.1609/aaaiss.v3i1.31290) · [FinCon](https://doi.org/10.52202/079017-4354)

### 23. Baixo — A descrição do livro aplica centavos também às quantidades de ações

**Onde.** `apendices.tex:139` (PDF 96).

**Fonte e evidência.** “valores monetários e quantidades […] arredondados a centavos”. `scripts/multiasset_portfolio.py:49–57,367` separa `money` de `units`; `dashboard/manual_portfolio_api.py:111` valida a quantidade como unidades.

**Implicação.** Esta descrição confunde a unidade negociável de ações com o arredondamento de moeda.

**Correção.** “O livro representa valores por Decimal, arredonda importâncias monetárias a centavos e exige quantidades inteiras nas operações com ações. O custo médio tem precisão própria.”

## Cobertura e reprodução

| Frente | Conferido / universo | Critério e limite |
|---|---:|---|
| A · Uso das fontes | 139/139 comandos, 165/165 ocorrências de chave | Uma citação conjunta vale um comando e tantas ocorrências quantas obras. Capítulos 1 a 7, em comandos/ocorrências: 6/9, 48/54, 53/59, 0/0, 18/23, 9/12 e 5/8. Apêndices e tabelas incluídas: zero. Há 133 que sustentam, 29 que sustentam em parte, uma que não sustenta e duas extrapolações. Nenhuma foi classificada exclusivamente como atribuição errada. |
| A · PDFs | 71/71 | 68 lidos por extração de texto e três por imagem. A imagem da p. 2 de Brock, a definição na p. 1 de Magdon-Ismail e a suavização nas pp. 63–64 de Wilder integram a revisão. |
| A · Ressalvas antigas | 27/27 | 26 parciais e uma sem apoio, reexaminadas abaixo. O mapa antigo tinha outro texto e outro denominador. |
| B · Acervo e bibliografia | 71/71 entradas, 71/71 arquivos | Nome sensível à caixa, identidade da obra e edição/versão confrontadas. 55 entradas fornecem DOI e 16 não fornecem. Detalhes na matriz bibliográfica. |
| C · Mapa de implementação | 17/17 linhas da Tabela A.2 | Os 45 destinos após expandir o curinga e resolver os nomes abreviados existem: 44 arquivos e um diretório. B3Calendar é uma classe. |
| C · Afirmações técnicas | 14/14 grupos inventariados | Da entrada das cotações à exportação, incluindo 8/8 variáveis de entrada, as 10 linhas da tabela de constantes da v3 e os passos da inferência. A unidade é a regra ou família auditável na matriz C. Não há contagem independente de cada oração composta ou frase que repete a mesma regra. A implantação e os serviços externos foram inspecionados no código, sem execução. |
| D · Tabelas de resultados | 263/263 células numéricas ou compostas em cinco tabelas | Mercado 5 × 3, risco 8 × 7, operações 8 × 6, inferência 16 × 6 e evolução 16 × 3. Um intervalo de datas ou total com compras/vendas ocupa uma célula. Rótulos e decisões sim/não não entram na soma. |
| D · Texto e séries | 16/16 grupos inventariados na matriz D, 92/92 observações fechadas na tabela diária prospectiva | Resumo, abstract e capítulos 5–7. Cifras repetidas foram confrontadas com a mesma fonte. O total de todos os literais da prosa, inclusive repetições, não foi contado como número de resultados. Datas de protocolo e parâmetros são identificados à parte dos desfechos. |
| D · Geração isolada | 6/6 saídas científicas e 2/2 relatórios auxiliares | Duas tabelas-fonte LaTeX, três figuras LaTeX e um CSV. Cada arquivo foi comparado diretamente aos bytes do objeto Git em HEAD. |
| E–F · Documento e empacotamento | 104/104 páginas, 76 rótulos, 63 destinos distintos referidos e 32 siglas declaradas | Sem destino indefinido na compilação. Dois destinos definidos conduzem à seção errada. Comparação de todas as páginas renderizadas e do texto extraído após estabilização do sumário. |

### Testes de entrega

1. Usei uma árvore temporária destacada no mesmo HEAD, o Python da `.venv` principal e `PYTHONIOENCODING=utf-8`. Tanto `tcc2/scripts/metricas_replay.py` quanto `tcc2/scripts/bootstrap_replay.py` terminaram com código zero, incluindo suas asserções. Os artefatos coincidiram com os blobs versionados, inclusive `replay-series.csv`, `METRICAS_REPLAY.md` e `BOOTSTRAP_REPLAY.md`.
2. Compilei o fonte limpo e o conteúdo extraído do ZIP de `export_overleaf.py --sem-referencias`. O pacote traz 23 arquivos e permite compilar sem os artigos. A sequência solicitada de pdfLaTeX/BibTeX/pdfLaTeX/pdfLaTeX passa em `check_build.py`, mas ainda deixa dois números de página defasados no sumário. Uma passagem adicional de pdfLaTeX estabilizou o documento. O texto extraído e as 104 páginas renderizadas em cinza a 58 dpi coincidiram com o PDF versionado. Esse critério compara conteúdo, sem exigir igualdade dos metadados binários do PDF.
3. A comparação das árvores das duas remotas está no checklist. Os agregados e as séries necessários para recalcular as tabelas estão publicados. O CSV individual da v1 está versionado em `auditoria-v1/votos_individuais.csv`. A falta dos votos individuais equivalentes das campanhas posteriores no oficial limita a fiscalização da Figura 6.4. Nenhum serviço em produção foi consultado.

### A. Ocorrências no texto atual

O primeiro número identifica o capítulo, o segundo indica a linha em `chapters/0N-*.tex` e o número depois do ponto médio identifica o comando na linha. A página pertence ao PDF `referencias/<chave>.pdf`. A classificação recai sobre o que aquela obra sustenta na frase específica. Em uma síntese com várias obras, uma fonte pode sustentar apenas parte da frase.

| Capítulo:linha · comando | Chave do PDF | Páginas físicas da fonte | Julgamento | Elemento confrontado |
|---|---|---|---|---|
| 01:4 · 1 | `Lo2004` | 1, 11 | sustenta em parte | A não estacionariedade está apoiada. Volume de dados e a afirmação geral sobre alta volatilidade exigem apoio próprio. |
| 01:4 · 2 | `Lo2004` | 1, 11 | sustenta | Hipótese adaptativa, competição e variação das oportunidades entre regimes. |
| 01:4 · 3 | `White2000` | 1 | sustenta | Reutilização da amostra na seleção e Reality Check. |
| 01:4 · 3 | `Bailey2017` | 4, 5, 10 | sustenta | Falsos positivos na busca repetida e PBO da configuração escolhida. |
| 01:4 · 4 | `Zhang2026` | 1 | sustenta | 91 artigos; 75 com teste, metade sem custos e mediana de 12 meses; subgrupo de 51 para o critério de corte. |
| 01:6 · 1 | `TradingAgents2024` | 1, 10, 12 | sustenta | Papéis especializados, debate, cinco ações de tecnologia em jan.–mar./2024 e limitação de custo. |
| 01:6 · 1 | `Xia2026` | 1, 7, 40, 55 | sustenta em parte | Dá o contexto de agentes de negociação. A arquitetura deliberativa específica é melhor exemplificada por TradingAgents. |
| 01:35 · 1 | `White2000` | 1 | sustenta | Reutilização da amostra na seleção e Reality Check. |
| 01:35 · 1 | `Bailey2017` | 4, 5, 10 | sustenta | Falsos positivos na busca repetida e PBO da configuração escolhida. |
| 02:6 · 1 | `Fama1970` | 1 | sustenta | Informação disponível, forma fraca com históricos de preços, formas semiforte e forte. Malkiel aparece como presidente da sessão. |
| 02:6 · 2 | `Fama1970` | 1 | sustenta | Informação disponível, forma fraca com históricos de preços, formas semiforte e forte. Malkiel aparece como presidente da sessão. |
| 02:8 · 1 | `FamaFrench1992` | 1–2 | sustenta em parte | Nesta citação conjunta cabe a esta obra o prêmio de valor; momentum cabe a Jegadeesh e Titman. |
| 02:8 · 1 | `JegadeeshTitman1993` | 1 | sustenta em parte | Sustenta momentum, não o prêmio de valor da mesma enumeração. |
| 02:10 · 1 | `Shiller2000` | 77, 80, 99 | sustenta | Excesso de confiança, comportamento de manada e divergência frente aos dividendos. |
| 02:10 · 2 | `BarberisThaler2005` | 36, 48 | sustenta | Limites à arbitragem e assimetria entre perdas e ganhos. |
| 02:10 · 3 | `Lo2004` | 1, 11 | sustenta | Hipótese adaptativa, competição e variação das oportunidades entre regimes. |
| 02:12 · 1 | `Lo2004` | 1, 11 | sustenta em parte | Regimes variáveis motivam o projeto. A aplicação a sistemas que reinterpretam contexto é proposta do TCC. |
| 02:16 · 1 | `Brock1992` | 2 | sustenta | Dow Jones de 1897 a 1986, médias móveis e quebras de faixa. Fonte digitalizada lida como imagem. |
| 02:16 · 2 | `Lo2000` | 1 | sustenta | Reconhecimento estatístico de padrões gráficos e informação incremental em alguns sinais. |
| 02:20 · 1 | `Brock1992` | 2 | sustenta | Dow Jones de 1897 a 1986, médias móveis e quebras de faixa. Fonte digitalizada lida como imagem. |
| 02:34 · 1 | `JegadeeshTitman1993` | 1 | sustenta | Compra de vencedores e venda de perdedores na seção transversal e reversão posterior parcial. |
| 02:34 · 2 | `Moskowitz2012` | 1–2 | sustenta | Persistência do retorno do próprio instrumento e reversão parcial em horizontes maiores. |
| 02:38 · 1 | `PoterbaSummers1988` | 1 | sustenta | Autocorrelação estimada negativa no longo prazo, sem rejeição convencional do passeio aleatório. |
| 02:46 · 1 | `Wilder1978` | 63–64 | sustenta | Oscilador de força relativa; na folha 64 (impressa 65), razão, inicialização e suavização de 14 dias, lidas como imagem. |
| 02:46 · 2 | `Bollinger2001` | 213, 219 | sustenta | Janela padrão de 20, multiplicador 2 e divisor populacional. |
| 02:58 · 1 | `Bollinger2001` | 213, 219 | sustenta | Janela padrão de 20, multiplicador 2 e divisor populacional. |
| 02:66 · 1 | `JegadeeshTitman1993` | 1 | sustenta | Persistência transversal e dissipação posterior de parte do retorno anormal. |
| 02:66 · 1 | `PoterbaSummers1988` | 1 | sustenta em parte | Resultados de longo horizonte; não estabelece sozinho o limite de um ano. |
| 02:66 · 1 | `Moskowitz2012` | 1–2 | sustenta | Persistência do retorno do próprio instrumento e reversão parcial em horizontes maiores. |
| 02:70 · 1 | `Markowitz1952` | 2, 14 | sustenta | Retorno esperado, variância e covariância na diversificação. |
| 02:80 · 1 | `Clarke2006` | 2–4 | sustenta | Mínima variância somente comprada, limite adicional de 3% e comparação com o mercado americano. |
| 02:88 · 1 | `DeMiguel2009` | 1–2 | sustenta | Regra 1/N e desempenho fora da amostra de 14 modelos em sete conjuntos. |
| 02:92 · 1 | `DeMiguel2009` | 1–2 | sustenta | Regra 1/N e desempenho fora da amostra de 14 modelos em sete conjuntos. |
| 02:96 · 1 | `FamaFrench1993` | 1–3 | sustenta | Fatores de mercado, tamanho e valor para ações e intercepto da regressão. |
| 02:102 · 1 | `FamaFrench2015` | 1–2 | sustenta | Rentabilidade e investimento acrescentados aos três fatores. |
| 02:102 · 2 | `Wang2026beta` | 1 | sustenta | Avaliação por fatores; exposição a mercado e estilo e ausência de alfa significativo naquele benchmark. |
| 02:108 · 1 | `White2000` | 1 | sustenta | Reutilização da amostra na seleção e Reality Check. |
| 02:108 · 2 | `Hansen2005` | 1, 3 | sustenta | Teste de habilidade preditiva superior após comparação de previsões. |
| 02:108 · 3 | `Bailey2017` | 4, 5, 10 | sustenta | Falsos positivos na busca repetida e PBO da configuração escolhida. |
| 02:112 · 1 | `LopezDePrado2018` | 204, 264, 419 | sustenta | Reutilização do teste, medidas de avaliação, custos e Sharpe. |
| 02:116 · 1 | `Sharpe1994` | 3 | sustenta | Média do retorno diferencial dividida por seu desvio histórico. |
| 02:116 · 1 | `Lo2002` | 1–3 | sustenta | Erro de estimação do Sharpe, dependência de magnitude e hipóteses sobre os retornos. |
| 02:126 · 1 | `Sortino1994` | 2, 4–5 | sustenta | Retorno acima do MAR dividido pelo desvio de queda. A anualização usada no TCC é local. |
| 02:126 · 2 | `Magdon2004` | 1 | sustenta | Maior queda entre pico e vale em valor absoluto; fórmula lida como imagem. |
| 02:130 · 1 | `Harris2003` | 83 | sustenta | Custos explícitos e implícitos, inclusive comissões e spread. Manuscrito de 2002. |
| 02:136 · 1 | `Lo2002` | 1–3 | sustenta | Erro de estimação do Sharpe, dependência de magnitude e hipóteses sobre os retornos. |
| 02:138 · 1 | `Politis1994` | 2 | sustenta | Bootstrap estacionário com comprimentos de bloco geométricos. |
| 02:140 · 1 | `White2000` | 1 | sustenta | Reutilização da amostra na seleção e Reality Check. |
| 02:140 · 2 | `Hansen2005` | 1, 3 | sustenta | Teste de habilidade preditiva superior após comparação de previsões. |
| 02:142 · 1 | `Holm1979` | 2, 4 | sustenta | Procedimento sequencial de Bonferroni com controle do erro familiar. |
| 02:146 · 1 | `Xia2026` | 1, 7, 40, 55 | sustenta | 185 estudos incluídos e subconjunto de 80 empíricos. Três taxas agregadas vêm da tabela da p. 7. |
| 02:146 · 2 | `Li2023` | 1–2 | sustenta em parte | Memória e personas. A redação agora diz “propostas”; a fonte não valida comparativamente todos os mecanismos reunidos. |
| 02:146 · 2 | `Xing2024` | 1–2 | sustenta em parte | Especialização por erro e discussão em sentimento financeiro. Memória vem de outra obra do grupo. |
| 02:146 · 2 | `TradingAgents2024` | 1, 10, 12 | sustenta em parte | Papéis e debate; o enunciado é uma síntese de sistemas diferentes. |
| 02:148 · 1 | `Wooldridge2009` | 3 | sustenta | Agentes autônomos que interagem entre si. Capítulo de amostra identificado no pedido. |
| 02:148 · 2 | `TradingAgents2024` | 1, 10, 12 | sustenta | Papéis especializados, debate, cinco ações de tecnologia em jan.–mar./2024 e limitação de custo. |
| 02:148 · 3 | `Li2023` | 1–2 | sustenta | Memória em três camadas, preferências de risco e interação entre agentes. |
| 02:150 · 1 | `Wang2023` | 1–2, 6 | sustenta | Caminhos de raciocínio amostrados e agregados; ganho de 17,9 pontos no GSM8K. |
| 02:150 · 2 | `Du2024` | 1–2 | sustenta | Instâncias propõem, debatem e revisam respostas. Avaliam raciocínio e factualidade. |
| 02:150 · 3 | `Xing2024` | 1–2 | sustenta | Especialistas por erro e agregação de pareceres na análise de sentimento financeiro. |
| 02:152 · 1 | `Wei2022` | 1–2 | sustenta | Passos intermediários em linguagem natural antes da resposta. |
| 02:152 · 2 | `Kojima2022` | 1 | sustenta | Raciocínio zero-shot com instrução para pensar por etapas. |
| 02:152 · 3 | `FinCoT2025` | 1 | sustenta | Roteiros de especialistas; Qwen3-8B-Base passa de 63,2% a 80,5% na versão arquivada. |
| 03:13 · 1 | `SuttonBarto2018` | 69 | sustenta | Processo de decisão de Markov como formalização da decisão sequencial. |
| 03:13 · 2 | `Moody2001` | 1–2 | sustenta | Reforço direto e aplicações em câmbio e carteira de ações/títulos com custos. |
| 03:15 · 1 | `Deng2017` | 1 | sustenta | Representação por rede profunda e decisão por reforço direto. |
| 03:15 · 2 | `Jiang2017` | 1 | sustenta | Política para criptoativos, intervalos de 30 minutos, três testes e comissão de 0,25%. |
| 03:15 · 3 | `Theate2021` | 1 | sustenta | TDQN, trajetórias artificiais e metodologia de avaliação; manuscrito arquivado de 2020. |
| 03:15 · 4 | `FinRL2020` | 1–2 | sustenta | Biblioteca, algoritmos inclusive PPO, custos, liquidez e avaliação. |
| 03:15 · 5 | `Schulman2017` | 1 | sustenta | Definição do algoritmo PPO. |
| 03:17 · 1 | `Bailey2017` | 4, 5, 10 | sustenta em parte | Suporta a busca de configurações na amostra, não as demais alegações sobre instabilidade, dados e interpretabilidade de RL. |
| 03:21 · 1 | `Gu2020` | 1–2 | sustenta | Prêmios de risco, árvores e redes, ganhos contra regressões e interações não lineares. |
| 03:23 · 1 | `Krauss2017` | 1 | sustenta | Árvores, redes e florestas em arbitragem estatística no S&P 500. |
| 03:23 · 2 | `Fischer2018` | 1 | sustenta | Ações do S&P 500, 1992–2015, 0,46% ao dia e Sharpe 5,8 antes dos custos, deterioração desde 2010. |
| 03:23 · 3 | `Nelson2017` | 1, 5 | sustenta | Previsão com LSTM e indicadores; 55,9% é valor máximo entre as médias por ação. |
| 03:23 · 4 | `Sezer2020` | 1 | sustenta | Revisão da previsão de séries financeiras com aprendizado profundo, 2005–2019. |
| 03:25 · 1 | `Fischer2018` | 1 | sustenta | Erosão do resultado após custos no período tardio do estudo. |
| 03:25 · 2 | `White2000` | 1 | sustenta | Reutilização da amostra na seleção e Reality Check. |
| 03:25 · 2 | `Hansen2005` | 1, 3 | sustenta | Teste de habilidade preditiva superior após comparação de previsões. |
| 03:25 · 2 | `LopezDePrado2018` | 204, 264, 419 | sustenta | Reutilização do teste, medidas de avaliação, custos e Sharpe. |
| 03:29 · 1 | `Wu2023` | 1 | sustenta | BloombergGPT: 50 bilhões de parâmetros e corpora de 363 e 345 bilhões de tokens. |
| 03:29 · 2 | `LopezLira2023` | 1 | sustenta | Manchetes pós-corte, reação inicial e deriva posterior. Versão arquivada de outubro de 2025. |
| 03:31 · 1 | `Xing2024` | 1–2 | sustenta | Especialistas por erro e agregação de pareceres na análise de sentimento financeiro. |
| 03:31 · 2 | `FinCoT2025` | 1 | sustenta | Roteiros de especialistas; Qwen3-8B-Base passa de 63,2% a 80,5% na versão arquivada. |
| 03:33 · 1 | `Xia2026` | 1, 7, 40, 55 | sustenta em parte | As taxas e denominadores conferem. A p. 7 atribui diferenças entre coortes também a métodos distintos de recuperação e codificação. |
| 03:38 · 1 | `Li2023` | 1–2 | sustenta | Memória em três camadas, preferências de risco e interação entre agentes. |
| 03:38 · 2 | `FinMem2024` | 1 | sustenta | Perfil, memória em camadas e decisão no preprint de 22 páginas. |
| 03:38 · 3 | `FinAgent2024` | 1, 7 | sustenta | Reflexão em dois níveis, conjuntos de ações e criptoativos e referências técnicas. |
| 03:40 · 1 | `FinCon2024` | 5–7 | sustenta | Sete papéis de analista, gestor, controle de risco e avaliação por mediana de cinco execuções. |
| 03:42 · 1 | `TradingAgents2024` | 1, 10, 12 | sustenta | Papéis especializados, debate, cinco ações de tecnologia em jan.–mar./2024 e limitação de custo. |
| 03:42 · 2 | `StockAgent2024` | 1, 5–7, 14, 21 | sustenta | Perfis, ações A/B, tamanho do cenário e influência do contexto; custos explícitos na p. 7. |
| 03:49 · 1 | `FinBen2024` | 1, 3 | sustenta | 42 conjuntos, 24 tarefas e 21 modelos; desempenho por tipo de tarefa. |
| 03:51 · 1 | `Glasserman2023` | 1–3 | sustenta | Experimento com manchetes anonimizadas distingue antecipação de distração pelo conhecimento da empresa. |
| 03:51 · 2 | `LopezLira2025` | 1 | sustenta | Reconstrução de empresas, datas e valores econômicos mesmo com mascaramento. |
| 03:51 · 3 | `ProfitMirage2025` | 1 | sustenta | Queda dos resultados fora da janela de conhecimento em sistemas estudados. |
| 03:51 · 4 | `Wang2026` | 1–2 | sustenta | Ticker e data no teste de anúncios; 59,2% antes do corte e 53,3% depois. |
| 03:51 · 5 | `LopezLira2023` | 1 | sustenta | Manchetes pós-corte, reação inicial e deriva posterior. Versão arquivada de outubro de 2025. |
| 03:51 · 6 | `Glasserman2023` | 1–3 | sustenta | Experimento com manchetes anonimizadas distingue antecipação de distração pelo conhecimento da empresa. |
| 03:51 · 7 | `StockAgent2024` | 1, 5–7, 14, 21 | sustenta | Perfis, ações A/B, tamanho do cenário e influência do contexto; custos explícitos na p. 7. |
| 03:51 · 8 | `Golchin2024` | 1–2 | sustenta | Sondagem de contaminação pela continuação de instâncias de teste. |
| 03:51 · 9 | `Drinkall2024` | 1–2 | sustenta | Modelos treinados com dados delimitados por data. |
| 03:53 · 1 | `FINSABER2026` | 1, 3–4, 9 | sustenta | Avaliação em horizonte longo com constituintes históricos, comissão por ação e ressalva de possível vazamento. |
| 03:55 · 1 | `White2000` | 1 | sustenta | Reutilização da amostra na seleção e Reality Check. |
| 03:55 · 1 | `Hansen2005` | 1, 3 | sustenta | Teste de habilidade preditiva superior após comparação de previsões. |
| 03:55 · 1 | `Bailey2017` | 4, 5, 10 | sustenta | Falsos positivos na busca repetida e PBO da configuração escolhida. |
| 03:59 · 1 | `Wang2023` | 1–2, 6 | sustenta | Caminhos de raciocínio amostrados e agregados; ganho de 17,9 pontos no GSM8K. |
| 03:59 · 2 | `Li2024` | 1 | sustenta | Amostragem e votação com números crescentes de instâncias. |
| 03:59 · 3 | `Du2024` | 1–2 | sustenta | Instâncias propõem, debatem e revisam respostas. Avaliam raciocínio e factualidade. |
| 03:59 · 4 | `Liang2024` | 1–3 | sustenta | Degeneração da autorreflexão e debate com perspectivas contrapostas. |
| 03:59 · 5 | `Smit2024` | 1, 6 | sustenta | O ganho do debate depende da configuração e não é confiavelmente superior à autoconsistência. |
| 03:61 · 1 | `Li2023` | 1–2 | sustenta em parte | Exemplifica diferenciação de personas. Não fornece frequência de estudos que medem diversidade. |
| 03:61 · 1 | `Xing2024` | 1–2 | sustenta em parte | Exemplifica especialidades, sem sustentar o quantificador “raramente”. |
| 03:61 · 1 | `TradingAgents2024` | 1, 10, 12 | sustenta em parte | Exemplifica papéis, sem estimar a incidência da medição de diversidade. |
| 03:67 · 1 | `FINSABER2026` | 1, 3–4, 9 | sustenta | Avaliação em horizonte longo com constituintes históricos, comissão por ação e ressalva de possível vazamento. |
| 03:79 · 1 | `Jiang2017` | 1 | sustenta | Política para criptoativos, intervalos de 30 minutos, três testes e comissão de 0,25%. |
| 03:81 · 1 | `FinAgent2024` | 1, 7 | sustenta | Reflexão em dois níveis, conjuntos de ações e criptoativos e referências técnicas. |
| 03:83 · 1 | `FinCon2024` | 5–7 | sustenta | Sete papéis de analista, gestor, controle de risco e avaliação por mediana de cinco execuções. |
| 03:85 · 1 | `TradingAgents2024` | 1, 10, 12 | sustenta | Papéis especializados, debate, cinco ações de tecnologia em jan.–mar./2024 e limitação de custo. |
| 03:87 · 1 | `StockAgent2024` | 1, 5–7, 14, 21 | não sustenta | A linha da tabela omite custo explicitamente quantificado na p. 7; mercado simulado e agentes na mesma linha têm apoio. |
| 03:89 · 1 | `FINSABER2026` | 1, 3–4, 9 | sustenta | Avaliação em horizonte longo com constituintes históricos, comissão por ação e ressalva de possível vazamento. |
| 03:102 · 1 | `Zhang2026` | 1 | sustenta | 91 artigos; 75 com teste, metade sem custos e mediana de 12 meses; subgrupo de 51 para o critério de corte. |
| 03:102 · 2 | `FINSABER2026` | 1, 3–4, 9 | sustenta | Avaliação em horizonte longo com constituintes históricos, comissão por ação e ressalva de possível vazamento. |
| 05:102 · 1 | `GeminiModelCard2026` | 3 | sustenta em parte | Dá somente o corte em março. A cláusula “primeiro pregão de abril” contradiz as barras. |
| 05:183 · 1 | `JegadeeshTitman1993` | 1 | sustenta | Compra de vencedores e venda de perdedores na seção transversal e reversão posterior parcial. |
| 05:183 · 1 | `Moskowitz2012` | 1–2 | sustenta | Persistência do retorno do próprio instrumento e reversão parcial em horizontes maiores. |
| 05:216 · 1 | `DeMiguel2009` | 1–2 | sustenta | Regra 1/N e desempenho fora da amostra de 14 modelos em sete conjuntos. |
| 05:239 · 1 | `Sortino1994` | 2, 4–5 | sustenta | Retorno acima do MAR dividido pelo desvio de queda. A anualização usada no TCC é local. |
| 05:241 · 1 | `Magdon2004` | 1 | sustenta em parte | A fórmula da fonte é absoluta. O replay usa patrimônio relativo ao pico. |
| 05:276 · 1 | `Politis1994` | 2 | sustenta | Bootstrap estacionário com comprimentos de bloco geométricos. |
| 05:278 · 1 | `Lo2002` | 1–3 | sustenta | Erro de estimação do Sharpe, dependência de magnitude e hipóteses sobre os retornos. |
| 05:286 · 1 | `Holm1979` | 2, 4 | sustenta | Procedimento sequencial de Bonferroni com controle do erro familiar. |
| 05:287 · 1 | `White2000` | 1 | sustenta em parte | Fundamenta data snooping. A escolha de não tomar decisão sobre v2/v3 pertence aos autores do TCC. |
| 05:287 · 1 | `Bailey2017` | 4, 5, 10 | sustenta em parte | Fundamenta seleção na amostra. Não é a fonte do p-valor nem do estatuto local das versões. |
| 05:298 · 1 | `Glasserman2023` | 1–3 | sustenta | Experimento com manchetes anonimizadas distingue antecipação de distração pelo conhecimento da empresa. |
| 05:298 · 1 | `Golchin2024` | 1–2 | sustenta | Sondagem de contaminação pela continuação de instâncias de teste. |
| 05:298 · 1 | `Drinkall2024` | 1–2 | sustenta | Modelos treinados com dados delimitados por data. |
| 05:298 · 2 | `ProfitMirage2025` | 1 | extrapolação | A maioria dos sistemas avaliados apresenta o efeito. O texto da metodologia generaliza o desaparecimento dos retornos a agentes LLM. |
| 05:298 · 3 | `Wang2026` | 1–2 | sustenta | Acerto direcional na amostra pré-corte do estudo; não mede a contaminação do Hedge-Fund-Lab. |
| 05:298 · 4 | `Glasserman2023` | 1–3 | sustenta | Experimento com manchetes anonimizadas distingue antecipação de distração pelo conhecimento da empresa. |
| 05:300 · 1 | `White2000` | 1 | sustenta | Reutilização da amostra na seleção e Reality Check. |
| 05:300 · 1 | `Bailey2017` | 4, 5, 10 | sustenta | Falsos positivos na busca repetida e PBO da configuração escolhida. |
| 05:306 · 1 | `BCBCDI2026` | 1 | sustenta | 153 taxas diárias. Capitalização do JSON dá 8,32879998%. |
| 05:310 · 1 | `JegadeeshTitman1993` | 1 | sustenta | Compra de vencedores e venda de perdedores na seção transversal e reversão posterior parcial. |
| 05:310 · 2 | `Moskowitz2012` | 1–2 | sustenta | Persistência do retorno do próprio instrumento e reversão parcial em horizontes maiores. |
| 05:310 · 3 | `Brock1992` | 2 | sustenta | Dow Jones de 1897 a 1986, médias móveis e quebras de faixa. Fonte digitalizada lida como imagem. |
| 06:56 · 1 | `Lo2002` | 1–3 | sustenta em parte | Apoio ao erro do índice individual; a conclusão sobre a diferença de dois índices requer inferência pareada. |
| 06:89 · 1 | `White2000` | 1 | sustenta em parte | Sustenta o risco de busca. A comparação com SMA e seu estatuto são locais. |
| 06:89 · 1 | `Bailey2017` | 4, 5, 10 | sustenta em parte | Sustenta o problema de seleção. O p-valor e a regra de leitura são da análise local. |
| 06:192 · 1 | `Wang2023` | 1–2, 6 | sustenta | Caminhos de raciocínio amostrados e agregados; ganho de 17,9 pontos no GSM8K. |
| 06:192 · 2 | `Smit2024` | 1, 6 | sustenta | O ganho do debate depende da configuração e não é confiavelmente superior à autoconsistência. |
| 06:239 · 1 | `White2000` | 1 | sustenta em parte | Reutilizar histórico afeta a interpretação. Não identifica qual mudança produziu o ganho. |
| 06:239 · 1 | `Bailey2017` | 4, 5, 10 | sustenta em parte | Fundamenta o risco, não a atribuição de melhoria a mecanismos do laboratório. |
| 06:241 · 1 | `ProfitMirage2025` | 1 | sustenta em parte | Dá uma direção plausível, não prova seu efeito na v1 nem na v3. |
| 06:241 · 1 | `Wang2026` | 1–2 | sustenta em parte | A situação experimental com anúncios não identifica a direção do viés no replay. |
| 06:241 · 2 | `Glasserman2023` | 1–3 | extrapolação | Distração pode prejudicar. Excluir tal explicação para a v1 não decorre do artigo. |
| 06:246 · 1 | `Wang2026beta` | 1 | sustenta | Avaliação por fatores; exposição a mercado e estilo e ausência de alfa significativo naquele benchmark. |
| 06:246 · 2 | `BCBCDI2026` | 1 | sustenta | 153 taxas diárias. Capitalização do JSON dá 8,32879998%. |
| 07:26 · 1 | `Lo2002` | 1–3 | sustenta | Erro de estimação do Sharpe, dependência de magnitude e hipóteses sobre os retornos. |
| 07:28 · 1 | `White2000` | 1 | sustenta em parte | Fundamento geral da ressalva de seleção; a decisão local pertence ao TCC. |
| 07:28 · 1 | `Bailey2017` | 4, 5, 10 | sustenta em parte | Seleção na amostra, sem evidência externa sobre o p específico. |
| 07:49 · 1 | `ProfitMirage2025` | 1 | sustenta em parte | Apoia o risco de viés no sentido indicado apenas como possibilidade. |
| 07:49 · 1 | `Wang2026` | 1–2 | sustenta em parte | Acerto pré-corte ante anúncios é evidência contextual, não estimativa do viés deste replay. |
| 07:55 · 1 | `BCBCDI2026` | 1 | sustenta | 153 taxas diárias. Capitalização do JSON dá 8,32879998%. |
| 07:69 · 1 | `FamaFrench1993` | 1–3 | sustenta | Fatores de mercado, tamanho e valor para ações e intercepto da regressão. |
| 07:69 · 1 | `Wang2026beta` | 1 | sustenta | Avaliação por fatores; exposição a mercado e estilo e ausência de alfa significativo naquele benchmark. |

### Ressalvas do mapa de citações de 19–20/11

O mapa tem 27 linhas com ressalvas. A tabela agrupa apenas entradas que tiveram a mesma correção. As localizações da segunda coluna são as atuais.

| Entradas antigas | Local atual | Resultado da releitura |
|---|---|---|
| Lo2004 e Xia2026 | 01:4,6 | Ambas continuam parciais. Mudança de regime, volume de dados e desenho específico do laboratório são afirmações distintas. |
| Moskowitz2012; PoterbaSummers1988; Moskowitz2012 | 02:34,38,66 | As três ressalvas antigas foram tratadas. O texto distingue momentum temporal e transversal, explicita a ressalva do passeio aleatório e fala em horizontes. Em 02:66, o limite de um ano depende das outras fontes do grupo. |
| Bailey2017, duas ocorrências | 02:90,108 | Atribuição sobre Buy & Hold removida. Separadas a definição de PBO e a chance de falso positivo. |
| Xia2026 | 02:146 | A formulação atual enumera percepção, contexto, raciocínio e emissão de ações. |
| Xing2024, Li2023 e TradingAgents2024 | 02:146 | A alegação comparativa virou descrição de propostas. Cada artigo continua sustentando uma parte diferente da síntese. |
| Li2023 e Xing2024 | 02:148,150 | Perfis de risco foram distinguidos de papéis funcionais. Discussão heterogênea foi distinguida de debate. |
| SuttonBarto2018 e Bailey2017 | 03:13,17 | Resolvido o escopo do primeiro pelo apoio específico de Moody ao caso financeiro. O segundo continua limitado ao risco de seleção. |
| StockAgent2024, três ocorrências | 03:42,51,87 | Tamanho do cenário delimitado e uso da anonimização em mercado simulado esclarecido. A tabela passou a dizer “até 200”, mas continua indicando ausência de custo explícito onde a fonte define o custo. |
| FinBen2024 e Nelson2017 | 03:49,23 | Números corrigidos para 42/24/21. “Até 55,9%” reproduz o máximo entre médias por ação. |
| Xing2024 | 03:61 | Permanece sem base para afirmar a frequência com que os trabalhos medem a diversidade. |
| Bailey2017, duas ocorrências | 05:287 e 07:28 | O estudo apoia o alerta de seleção. Os valores-p e a decisão de reportá-los descritivamente vêm do protocolo e das séries locais. |
| Lo2002, duas ocorrências | 06:56 e 07:26 | O pressuposto de independência e o caráter aproximado do erro individual estão declarados. A generalização para uma diferença em 06:56 requer a distribuição pareada. |
| Smit2024 e Wang2023 | 06:192 | As atribuições estão separadas. A interpretação sobre a diversidade efetiva é identificada como dos autores. |

### B. Matriz de identidade e edição das obras

Cada linha corresponde à chave homônima do PDF. O título completo e a lista ordenada de autores estão na linha indicada de `references.bib` e nos campos seguintes dessa entrada. Para os 55 DOI fornecidos, o título coincide depois de normalizar caixa, marcação e caracteres TeX. A sequência de sobrenomes também coincide nos 55, com a exceção documental de Fama explicada abaixo. O registro do DOI acompanha a versão que ele identifica. Nos documentos sem DOI declarado, o confronto usou o exemplar, a folha de rosto ou a identificação institucional. Um exemplar pode sustentar uma frase e ainda assim pertencer a uma edição diferente. Não há certificação de campos que faltam simultaneamente no exemplar e no registro.

| Chave · linha no .bib | Identificação bibliográfica apresentada | Ano · volume/número · páginas ou artigo | Registro e exemplar consultado |
|---|---|---|---|
| `Fama1970` · 1 | Efficient Capital Markets: A Review of Theory and Empirical Work — Journal of Finance | 1970 · v. 25(2) · 383–417 | [DOI](https://doi.org/10.1111/j.1540-6261.1970.tb00518.x) · O PDF designa Malkiel presidente da sessão. Fama assina o artigo. O registro eletrônico atribui autoria a ambos. |
| `FamaFrench1992` · 12 | The Cross-Section of Expected Stock Returns — Journal of Finance | 1992 · v. 47(2) · 427–465 | [DOI](https://doi.org/10.1111/j.1540-6261.1992.tb04398.x) |
| `JegadeeshTitman1993` · 23 | Returns to Buying Winners and Selling Losers: Implications for Stock Market Efficiency — Journal of Finance | 1993 · v. 48(1) · 65–91 | [DOI](https://doi.org/10.1111/j.1540-6261.1993.tb04702.x) |
| `Lo2004` · 34 | The Adaptive Markets Hypothesis — Journal of Portfolio Management | 2004 · v. 30(5) · 15–29 | [DOI](https://doi.org/10.3905/jpm.2004.442611) |
| `Shiller2000` · 45 | Irrational Exuberance — Princeton University Press | 2000 | Folha de rosto e identificação editorial do exemplar. |
| `BarberisThaler2005` · 53 | A Survey of Behavioral Finance — Advances in Behavioral Finance | 2005 · v. II · 1–75 | Capítulo de Barberis e Thaler no volume II organizado por Thaler. |
| `Moskowitz2012` · 66 | Time Series Momentum — Journal of Financial Economics | 2012 · v. 104(2) · 228–250 | [DOI](https://doi.org/10.1016/j.jfineco.2011.11.003) |
| `Brock1992` · 77 | Simple Technical Trading Rules and the Stochastic Properties of Stock Returns — Journal of Finance | 1992 · v. 47(5) · 1731–1764 | [DOI](https://doi.org/10.1111/j.1540-6261.1992.tb04681.x) · Fac-símile do artigo da revista. |
| `PoterbaSummers1988` · 88 | Mean Reversion in Stock Prices — Journal of Financial Economics | 1988 · v. 22(1) · 27–59 | [DOI](https://doi.org/10.1016/0304-405x(88)90021-9) |
| `Wilder1978` · 99 | New Concepts in Technical Trading Systems — Trend Research | 1978 | Folha de rosto inclui “Jr.”, ausente no BibTeX. Fac-símile. |
| `Bollinger2001` · 107 | Bollinger on Bollinger Bands — McGraw-Hill | 2001 | Datas de publicação e de copyright são distintas. [Catálogo da McGraw Hill](https://www.mheducation.com/highered/mhp/product/bollinger-bollinger-bands.html). |
| `FamaFrench1993` · 115 | Common Risk Factors in the Returns on Stocks and Bonds — Journal of Financial Economics | 1993 · v. 33(1) · 3–56 | [DOI](https://doi.org/10.1016/0304-405x(93)90023-5) |
| `FamaFrench2015` · 126 | A Five-Factor Asset Pricing Model — Journal of Financial Economics | 2015 · v. 116(1) · 1–22 | [DOI](https://doi.org/10.1016/j.jfineco.2014.10.010) |
| `Gu2020` · 137 | Empirical Asset Pricing via Machine Learning — Review of Financial Studies | 2020 · v. 33(5) · 2223–2273 | [DOI](https://doi.org/10.1093/rfs/hhaa009) |
| `Markowitz1952` · 148 | Portfolio Selection — Journal of Finance | 1952 · v. 7(1) · 77–91 | [DOI](https://doi.org/10.1111/j.1540-6261.1952.tb01525.x) |
| `Clarke2006` · 159 | Minimum-Variance Portfolios in the U.S. Equity Market — Journal of Portfolio Management | 2006 · v. 33(1) · 10–24 | [DOI](https://doi.org/10.3905/jpm.2006.661366) |
| `DeMiguel2009` · 170 | Optimal Versus Naive Diversification: How Inefficient is the 1/N Portfolio Strategy? — Review of Financial Studies | 2009 · v. 22(5) · 1915–1953 | [DOI](https://doi.org/10.1093/rfs/hhm075) · Publicação eletrônica em 2007. O fascículo citado é de 2009. |
| `LopezDePrado2018` · 181 | Advances in Financial Machine Learning — Wiley | 2018 | Folha de rosto e identificação editorial do exemplar. |
| `SuttonBarto2018` · 189 | Reinforcement Learning: An Introduction — MIT Press | 2018 · 2. ed. | Folha de rosto e identificação editorial do exemplar. |
| `Moody2001` · 198 | Learning to Trade via Direct Reinforcement — IEEE Transactions on Neural Networks | 2001 · v. 12(4) · 875–889 | [DOI](https://doi.org/10.1109/72.935097) |
| `Schulman2017` · 209 | Proximal Policy Optimization Algorithms — arXiv | 2017 | [DOI](https://doi.org/10.48550/ARXIV.1707.06347) · arXiv 1707.06347v2 (28 Aug 2017) |
| `Jiang2017` · 220 | A Deep Reinforcement Learning Framework for the Financial Portfolio Management Problem — arXiv | 2017 | [DOI](https://doi.org/10.48550/ARXIV.1706.10059) · arXiv 1706.10059v2 (16 Jul 2017) |
| `Bailey2017` · 231 | The Probability of Backtest Overfitting — Journal of Computational Finance | 2017 · v. 20(4) · 39–69 | [DOI](https://doi.org/10.21314/jcf.2016.322) · Manuscrito revisado em fev./2015. O registro eletrônico tem 2016, e a edição impressa citada, 2017. |
| `Sortino1994` · 242 | Performance Measurement in a Downside Risk Framework — Journal of Investing | 1994 · v. 3(3) · 59–64 | [DOI](https://doi.org/10.3905/joi.3.3.59) |
| `Magdon2004` · 253 | On the Maximum Drawdown of a Brownian Motion — Journal of Applied Probability | 2004 · v. 41(1) · 147–161 | [DOI](https://doi.org/10.1239/jap/1077134674) · Fac-símile do artigo da revista. |
| `Lo2000` · 264 | Foundations of Technical Analysis: Computational Algorithms, Statistical Inference, and Empirical Implementation — Journal of Finance | 2000 · v. 55(4) · 1705–1765 | [DOI](https://doi.org/10.1111/0022-1082.00265) |
| `White2000` · 275 | A Reality Check for Data Snooping — Econometrica | 2000 · v. 68(5) · 1097–1126 | [DOI](https://doi.org/10.1111/1468-0262.00152) |
| `Hansen2005` · 286 | A Test for Superior Predictive Ability — Journal of Business & Economic Statistics | 2005 · v. 23(4) · 365–380 | [DOI](https://doi.org/10.1198/073500105000000063) · Manuscrito de Stanford, abril de 2005, 43 folhas. Separar sua paginação das pp. 365–380 do periódico. |
| `Politis1994` · 297 | The Stationary Bootstrap — Journal of the American Statistical Association | 1994 · v. 89(428) · 1303–1313 | [DOI](https://doi.org/10.1080/01621459.1994.10476870) |
| `Holm1979` · 308 | A Simple Sequentially Rejective Multiple Test Procedure — Scandinavian Journal of Statistics | 1979 · v. 6(2) · 65–70 | Volume 6, número 2, pp. 65–70 no periódico. |
| `Sharpe1994` · 318 | The Sharpe Ratio — Journal of Portfolio Management | 1994 · v. 21(1) · 49–58 | [DOI](https://doi.org/10.3905/jpm.1994.409501) |
| `Lo2002` · 329 | The Statistics of Sharpe Ratios — Financial Analysts Journal | 2002 · v. 58(4) · 36–52 | [DOI](https://doi.org/10.2469/faj.v58.n4.2453) |
| `Harris2003` · 340 | Trading and Exchanges: Market Microstructure for Practitioners — Oxford University Press | 2003 | Rascunho de 05/03/2002. A entrada bibliográfica aponta o livro de 2003. |
| `Xia2026` · 348 | Agentic Trading: When LLM Agents Meet Financial Markets — arXiv:2605.19337v2 | 2026 | [DOI](https://doi.org/10.48550/ARXIV.2605.19337) · arXiv 2605.19337v2 (4 Oct 2026) |
| `Li2023` · 359 | TradingGPT: Multi-Agent System with Layered Memory and Distinct Characters for Enhanced Financial Trading Performance — arXiv | 2023 | [DOI](https://doi.org/10.48550/ARXIV.2309.03736) · arXiv 2309.03736v1 (7 Sep 2023) |
| `Xing2024` · 370 | Designing Heterogeneous LLM Agents for Financial Sentiment Analysis — arXiv | 2024 | [DOI](https://doi.org/10.48550/ARXIV.2401.05799) · arXiv 2401.05799v1 (11 Jan 2024) · Publicação ACM com DOI 10.1145/3688399. |
| `FinCoT2025` · 381 | FinCoT: Grounding Chain-of-Thought in Expert Financial Reasoning — arXiv | 2025 | [DOI](https://doi.org/10.48550/ARXIV.2506.16123) · arXiv 2506.16123v5 (2 Feb 2026) · O registro da ACL e a versão anexada diferem em data. Ver achado 13. |
| `Deng2017` · 393 | Deep Direct Reinforcement Learning for Financial Signal Representation and Trading — IEEE Transactions on Neural Networks and Learning Systems | 2017 · v. 28(3) · 653–664 | [DOI](https://doi.org/10.1109/tnnls.2016.2522401) |
| `Theate2021` · 404 | An Application of Deep Reinforcement Learning to Algorithmic Trading — Expert Systems with Applications | 2021 · v. 173 · 114632 | [DOI](https://doi.org/10.1016/j.eswa.2021.114632) · arXiv 2004.06627v3 (9 Oct 2020) |
| `FinRL2020` · 414 | FinRL: A Deep Reinforcement Learning Library for Automated Stock Trading in Quantitative Finance — arXiv | 2020 | [DOI](https://doi.org/10.48550/ARXIV.2011.09607) · arXiv 2011.09607v2 (2 Mar 2022) |
| `Krauss2017` · 426 | Deep Neural Networks, Gradient-Boosted Trees, Random Forests: Statistical Arbitrage on the S&P 500 — European Journal of Operational Research | 2017 · v. 259(2) · 689–702 | [DOI](https://doi.org/10.1016/j.ejor.2016.10.031) |
| `Fischer2018` · 437 | Deep Learning with Long Short-Term Memory Networks for Financial Market Predictions — European Journal of Operational Research | 2018 · v. 270(2) · 654–669 | [DOI](https://doi.org/10.1016/j.ejor.2017.11.054) |
| `Nelson2017` · 448 | Stock Market's Price Movement Prediction with LSTM Neural Networks — 2017 International Joint Conference on Neural Networks (IJCNN) | 2017 · 1419–1426 | [DOI](https://doi.org/10.1109/ijcnn.2017.7966019) |
| `Sezer2020` · 457 | Financial Time Series Forecasting with Deep Learning: A Systematic Literature Review: 2005--2019 — Applied Soft Computing | 2020 · v. 90 · 106181 | [DOI](https://doi.org/10.1016/j.asoc.2020.106181) · arXiv 1911.13288v1 (29 Nov 2019) |
| `Wu2023` · 467 | BloombergGPT: A Large Language Model for Finance — arXiv | 2023 | [DOI](https://doi.org/10.48550/ARXIV.2303.17564) · arXiv 2303.17564v3 (21 Dec 2023) |
| `LopezLira2023` · 478 | Can ChatGPT Forecast Stock Price Movements? Return Predictability and Large Language Models — Journal of Financial Economics | 2026 · v. 184 · 104335 | [DOI](https://doi.org/10.1016/j.jfineco.2026.104335) · arXiv 2304.07619v6 (28 Oct 2025) |
| `TradingAgents2024` · 489 | TradingAgents: Multi-Agents LLM Financial Trading Framework — arXiv | 2024 | [DOI](https://doi.org/10.48550/ARXIV.2412.20138) · arXiv 2412.20138v7 (3 Jun 2025) |
| `FinMem2024` · 500 | FinMem: A Performance-Enhanced LLM Trading Agent with Layered Memory and Character Design — Proceedings of the AAAI Symposium Series | 2024 · v. 3 · 595–597 | [DOI](https://doi.org/10.1609/aaaiss.v3i1.31290) · arXiv 2311.13743v2 (3 Dec 2023) · Extensão do manuscrito difere dos anais. Completar número 1 se mantida a referência dos anais. |
| `FinAgent2024` · 510 | A Multimodal Foundation Agent for Financial Trading: Tool-Augmented, Diversified, and Generalist — Proceedings of the 30th ACM SIGKDD Conference on Knowledge Discovery and Data Mining | 2024 · 4314–4325 | [DOI](https://doi.org/10.1145/3637528.3671801) · arXiv 2402.18485v3 (28 Jun 2024) |
| `FinCon2024` · 519 | FinCon: A Synthesized LLM Multi-Agent System with Conceptual Verbal Reinforcement for Enhanced Financial Decision Making — Advances in Neural Information Processing Systems | 2024 · v. 37 | [DOI](https://doi.org/10.52202/079017-4354) · O registro do artigo fornece as páginas 137010–137045. |
| `StockAgent2024` · 528 | When AI Meets Finance (StockAgent): Large Language Model-based Stock Trading in Simulated Real-world Environments — arXiv | 2024 | [DOI](https://doi.org/10.48550/ARXIV.2407.18957) · arXiv 2407.18957v5 (23 Jun 2026) · Publicação ACM com DOI 10.1145/3844605. |
| `FinBen2024` · 539 | FinBen: A Holistic Financial Benchmark for Large Language Models — Advances in Neural Information Processing Systems | 2024 · v. 37 · 95716–95743 | [DOI](https://doi.org/10.52202/079017-3033) |
| `Glasserman2023` · 549 | Assessing Look-Ahead Bias in Stock Return Predictions Generated by GPT Sentiment Analysis — arXiv | 2023 | [DOI](https://doi.org/10.48550/ARXIV.2309.17322) · arXiv 2309.17322v1 (29 Sep 2023) · Publicação no Journal of Financial Data Science com DOI 10.3905/jfds.2023.1.143. |
| `FINSABER2026` · 560 | Can LLM-based Financial Investing Strategies Outperform the Market in Long Run? — Proceedings of the 32nd ACM SIGKDD Conference on Knowledge Discovery and Data Mining V.1 | 2026 · 2711–2722 | [DOI](https://doi.org/10.1145/3770854.3785702) · arXiv 2505.07078v6 (26 Jun 2026) |
| `Golchin2024` · 570 | Time Travel in LLMs: Tracing Data Contamination in Large Language Models — International Conference on Learning Representations (ICLR) | 2024 | [Registro](https://arxiv.org/abs/2308.08493) · arXiv 2308.08493v3 (21 Feb 2024) |
| `Drinkall2024` · 579 | Time Machine GPT — Findings of the Association for Computational Linguistics: NAACL 2024 | 2024 · 3281–3292 | [DOI](https://doi.org/10.18653/v1/2024.findings-naacl.208) |
| `Wang2023` · 589 | Self-Consistency Improves Chain of Thought Reasoning in Language Models — International Conference on Learning Representations (ICLR) | 2023 | [Registro](https://arxiv.org/abs/2203.11171) · arXiv 2203.11171v4 (7 Mar 2023) |
| `Li2024` · 598 | More Agents Is All You Need — Transactions on Machine Learning Research | 2024 | [Registro](https://openreview.net/forum?id=bgzUSZ8aeg) · arXiv 2402.05120v2 (11 Oct 2024) |
| `Du2024` · 607 | Improving Factuality and Reasoning in Language Models through Multiagent Debate — Proceedings of the 41st International Conference on Machine Learning | 2024 · v. 235 · 11733–11763 | [Registro](https://proceedings.mlr.press/v235/du24e.html) · Anais ICML/PMLR, volume 235 e pp. 11733–11763. |
| `Liang2024` · 618 | Encouraging Divergent Thinking in Large Language Models through Multi-Agent Debate — Proceedings of the 2024 Conference on Empirical Methods in Natural Language Processing | 2024 · 17889–17904 | [DOI](https://doi.org/10.18653/v1/2024.emnlp-main.992) |
| `Smit2024` · 628 | Should We Be Going MAD? A Look at Multi-Agent Debate Strategies for LLMs — Proceedings of the 41st International Conference on Machine Learning | 2024 · v. 235 · 45883–45905 | [Registro](https://proceedings.mlr.press/v235/smit24a.html) · Anais ICML/PMLR, volume 235 e pp. 45883–45905. |
| `Wang2026beta` · 639 | LLM Trading Agents Earn Beta, Not Alpha: A Look-Ahead-Free Benchmark — arXiv | 2026 | [DOI](https://doi.org/10.48550/ARXIV.2611.19530) · arXiv 2611.19530v1 (14 Nov 2026) |
| `Wei2022` · 650 | Chain-of-Thought Prompting Elicits Reasoning in Large Language Models — Advances in Neural Information Processing Systems | 2022 · v. 35 · 24824–24837 | [DOI](https://doi.org/10.52202/068431-1800) |
| `Kojima2022` · 660 | Large Language Models are Zero-Shot Reasoners — Advances in Neural Information Processing Systems | 2022 · v. 35 · 22199–22213 | [DOI](https://doi.org/10.52202/068431-1613) |
| `Wooldridge2009` · 670 | An Introduction to MultiAgent Systems — John Wiley & Sons | 2009 · 2. ed. | Amostra editorial do capítulo 1. A passagem usada está nela. O restante do volume não integra o acervo. |
| `BCBCDI2026` · 679 | Sistema Gerenciador de Séries Temporais: série 12, taxa de juros CDI — Banco Central do Brasil | 2026 | Extrato de dados da série 12 com intervalo e acesso declarados. O PDF identifica a série, o JSON permite recompor a taxa. |
| `GeminiModelCard2026` · 686 | Gemini 3.8 Flash Model Card — Google DeepMind | 2026 | Documento institucional do modelo, com data e corte declarados. |
| `Zhang2026` · 693 | Short Windows, Unmodelled Costs, Unknown Cutoffs: A Pre-Registered Evidence Audit of 91 LLM Trading Papers — arXiv | 2026 | [DOI](https://doi.org/10.48550/ARXIV.2611.18934) · arXiv 2611.18934v1 (13 Nov 2026) |
| `ProfitMirage2025` · 704 | Profit Mirage: Revisiting Information Leakage in LLM-based Financial Agents — arXiv | 2025 | [DOI](https://doi.org/10.48550/ARXIV.2510.07920) · arXiv 2510.07920v1 (9 Oct 2025) |
| `LopezLira2025` · 715 | The Memorization Problem: Can We Trust LLMs' Economic Forecasts? — arXiv | 2025 | [DOI](https://doi.org/10.48550/ARXIV.2504.14765) · arXiv 2504.14765v2 (15 Dec 2025) |
| `Wang2026` · 726 | The Only Edge Was Memorized in Training: LLM Trading Agents Around Earnings and Bad News — arXiv | 2026 | [DOI](https://doi.org/10.48550/ARXIV.2611.22177) · arXiv 2611.22177v1 (17 Nov 2026) |

### C. Matriz de confronto com a implementação

As linhas com “A” remetem a `chapters/apendices.tex`. Os arquivos indicados foram abertos no repositório. Uma regra aplicada na ingestão, no comitê ou no gestor pode usar entradas diferentes, mesmo que as três apareçam sob o mesmo nome no diagrama.

| Capítulo:linhas | Regra ou família | Arquivos confrontados | Evidência de implementação |
|---|---|---|---|
| 04:58,61; A:81,91–135 | Ingestão, OHLCV bruto, ajuste, esquema e unicidade | `src/pipeline/b3_official.py`, `src/pipeline/transform.py`, `src/db/models.py`, `scripts/continuous_replay_data.py` | B3OfficialAdjustedExtractor, validate_ohlcv, Ativo, CotacaoDiaria, IndicadorTecnico; chaves únicas de ativo e data. |
| 04:67; A:139 | Livro de eventos, transação, idempotência, quantidades e arredondamento | `dashboard/manual_portfolio_api.py`, `scripts/multiasset_portfolio.py` | CREATE TABLE, gatilhos, PRAGMA synchronous, BEGIN IMMEDIATE, replay, append, money e units. |
| 04:9–13; A:225–234,260–264 | Grafo, execução monoativo, indicadores, classes de carteira | `src/agents/graph.py`, `src/indicators/rsi.py`, `src/indicators/macd.py`, `src/backtesting/portfolio.py` | build_graph, aresta condicional após risco, média de Wilder e estado escalar. O replay contínuo usa a cadeia multiativos. |
| 04:79,83–105 | Quórum, votos e oito features | `scripts/multiasset_radar.py`, `src/agents/features.py`, `src/agents/technical_analyst.py` | A razão de preços é calculada em dimensionless_features. Quantização em seis casas. Na sequência plana RSI usa 50 como convenção para 0/0. |
| 04:105,109,113,117 | Dados enviados a cada papel, risco e compilação da proposta | `scripts/multiasset_radar.py`, `dashboard/wallet_manager_api.py`, `src/agents/llm_client.py` | Quórum 0,6; cinco votos; volatilidade anualizada estritamente acima de 0,5 aciona veto. Temperatura e semente têm tratamentos diferentes no transporte. |
| 04:121,164–169,179–187 | Referência, execução, custo da operação e exclusão de proventos do reinvestimento | `dashboard/auction_orders.py`, `scripts/continuous_replay.py`, `dashboard/rule_portfolios.py` | plan; initialize; cash menos dividends_received no capital reinvestível; quantidades inteiras e abertura bruta. |
| 04:171,199,203–211; A:147–150,282–288 | Sessão causal, persistência, modos de entrada e orçamento | `scripts/replay_multiasset.py`, `scripts/continuous_replay.py`, `scripts/continuous_replay_runtime.py`, `scripts/continuous_replay_v2.py`, `scripts/continuous_replay_v3.py` | gate antes do transporte; manifesto da campanha; referências antes da inferência; limite de duas tentativas e reserva por tentativa. |
| 04:215; A:292,296,299 | Exportação, pacote, conferência, publicação e consulta | `scripts/export_continuous_replay.py`, `scripts/publish_replay.py`, `dashboard/server.py` | Leitura de material já gravado, hash de entrada, promoção do pacote e lista de arquivos servidos. Inspeção estática. |
| 04:222–255; A:170–179,193–209 | Limiares e guardas das versões | `scripts/continuous_replay_v2.py`, `scripts/continuous_replay_v3.py` | 10 linhas de constantes. Condições de caixa, recomendação e desconto do Dip-Rebalance; RSI 63, ganho 2% e peso acima de 14% no teste de força; winner_count == 3 nas travas. |
| 04:262–265 | Rotina diária e horários | `dashboard/daily_cycle.py`, `dashboard/auction_orders.py` | SLOTS = 09:00, 12:00, 16:00; CAP_USD = 4; fuso e interrupção após fechamento. O estado contemporâneo do servidor ficou fora da revisão. |
| 05:92–94; A:221,269–273 | Calendário, âncoras e protocolo anterior | `docs/H2_METHODOLOGICAL_FREEZE_V1.md`, `src/experiments/h2_evaluation.py`, `src/experiments/h2_evaluation_production.py` | 1.519 elegíveis, histórico 504, PETR4 e custo histórico próprio. Fase FINAL_TEST no código, sem evidência de execução final. |
| 05:221–252 | Retornos, Sharpe, Sortino, drawdown, giro e número de operações | `src/backtesting/metrics.py`, `tcc2/scripts/metricas_replay.py` | Amostral ddof=1, raiz de 252, rf=MAR=0, drawdown relativo e giro por custo/0,0003 sobre patrimônio médio. |
| 05:262–287 | Alinhamento, bootstrap, quantil e multiplicidade | `src/experiments/h2_evaluation.py`, `tcc2/scripts/bootstrap_replay.py` | PCG64 20261008, 5.000 reamostras, passo circular, probabilidade 0,1, posto 4751, p com correção +1, contraste inverso e Holm ordenado com máximo acumulado. |
| 06:110–128,144–172,185–229 | Produção dos contadores de auditoria e denominadores | `scripts/audit_replay_positions.py`, `scripts/audit_replay_v2_comparison.py`, `scripts/audit_replay_v3_comparison.py` | Preços médios, posição, caixa, ajuste da proposta e contagem por máximo de votos. A paridade nos scripts de comparação usa o estado final; a paridade das séries completas é verificada adicionalmente por metricas_replay.py. |

### D. Rastreio dos números e das hipóteses

As entradas `daily.csv`, os manifestos e os comparativos referem-se às respectivas campanhas sob `tcc2/evidence/`. Quando o agregado versionado não permite reconstituir uma conclusão por voto, a matriz identifica o explorador local usado para a contraprova. As 23 sessões do acompanhamento prospectivo constituem uma série distinta dos 153 retornos do replay.

| Local | Grandeza conferida | Fonte de confronto | Resultado ou ressalva |
|---|---|---|---|
| Resumo e abstract (main:90,95) | Todas as quantidades de carteiras, ativos, pregões, capital, datas, versões e retornos nos dois idiomas | Três daily.csv, manifestos da campanha, série prospectiva e resultado do bootstrap | A data de início e os resultados monetários coincidem nos dois idiomas. Pré-especificação refere-se às regras da v1. |
| 05:23,45–85,92,94 | Janelas, âncoras e parâmetros de H2 monoativo | H2_METHODOLOGICAL_FREEZE_V1.md:139–146,709–714,844–853 e h2_evaluation.py:42–54 | Distinguir a data-limite de marcação da última decisão na abertura seguinte. A janela proposta para o Teste Final não virou campanha. |
| 05:102–112,139,175–191,207–216 | Sessões, ativos, cesta inicial, calendário, regras e periodicidade | explorer.json v1, market e campaign; verificacao.json; continuous_replay.py:114,139–200 | Conferidos 855/461/415/239/397 papéis, R$ 100 mil, 153 retornos e 154 pontos na curva. A abertura do mês tem erro de descrição. |
| 05:221–286 | Parâmetros estatísticos e estimativas ilustrativas | metrics.py e h2_evaluation.py; bootstrap_replay.py; METRICAS_REPLAY.md e BOOTSTRAP_REPLAY.md | B=5000, bloco 10, posto inferior 4751, superior invertido 250, limiar 0,05; √(252/153) = 1,2834. O limite de erro do nocional por arredondamento, 0,005/0,0003, dá R$ 16,67. |
| 05:293–310,325–329 | Regime prospectivo, custo, caixa, CDI e ilustração de H1 | Três manifestos, métricas de caixa e cdi_sgs12_20260406_20261112.json | Produto das 153 taxas: 8,32879998%. (31,39 − 0,70) × 0,0833 ≈ 2,56 p.p. A diferença simples de retornos SMA/EW é 1,00 p.p. |
| 06:18–39 | Cinco preços iniciais, cinco finais e cinco variações | explorer.json v3, market[ticker].rows, fechamentos de 02/04 e 12/11 | 15/15 valores: BBAS3 −33,82%, VALE3 −23,46%, PETR4 −7,17%, ITUB4 −3,74%, WEGE3 +2,66%. Preço bruto sem proventos. |
| 06:44–62 e tabelas 6.2–6.3 | Retorno, risco, datas dos extremos, contagem de operações, caixa e custos de oito carteiras | metricas_replay.py, daily.csv v1–v3, duas tabelas e três figuras regeneradas | 16/16 linhas das duas tabelas reproduzidas. 0/1/4 dias sem análise. A leitura visual “permanece acima” não sobrevive à comparação diária. |
| 06:67–94 e tabela 6.4 | 16 contrastes, 96 células de Δ, limites, p bruto, Holm e p inverso | bootstrap_replay.py; tabela e relatório regenerados; saída de cada contraste | 16/16. H1 −0,712; p+=0,8812. Nenhuma superioridade na v1; cinco p ajustados iguais a 1. V3 versus SMA p+=0,024 arredondado e Holm 0,121, descritivos. Sem regra de decisão sobre R$. |
| 06:110–128,144–177 | 16 indicadores × três versões, seis séries de barras por versão no gráfico de comportamento | comparacao_v1_v2_v3.json, daily.csv, dividends.csv, manifests e votos do explorer | 48/48 células da tabela cotejadas com agregados. A nomenclatura do consenso mínimo contradiz os votos. As médias de RSI de compra/venda são das operações executadas no painel b. |
| 06:182–192 | Episódios, recusas, vetos, caixa, concentração e votação da v1 | verificacao.json; sinais_e_decisoes.csv; precos_medios_compra_venda.csv; evolucao_replay_v1_v2_v3_tcc.md:170–178 | Cadastro do intervalo de 94 pregões em VALE3 e 27 compras consecutivas em ITUB4. 41 vetos, 40 determinísticos; 635/765 unânimes. As 130 divergências impedem uma leitura literal de identidade de todos os votos. |
| 06:197–208 | Efeitos da v2, R7, contribuição de PETR4 e caixa | comparacao_v1_v2.json, atribuicao_v1_vs_v2.csv, r7_veto_sells_v2.csv, daily.csv v2, documento mestre:223–246 | R$ 3.596,27 em PETR4 menos R$ 31,41 no restante = R$ 3.564,86. R7 compara as vendas ao fechamento final, cenário hipotético; duas vendas, 630 ITUB4 e 330 BBAS3. Conferidos os 499 consensos mínimos (482 com ambos os pares de lentes internamente concordantes e o quinto decidindo entre eles). Checagem de caixa identifica exceção ao suposto piso. |
| 06:215–229 | Diferenças de patrimônio, sinais, execução, preços por ativo, proventos e ajustes v3 | comparacao_v1_v2_v3.json, atribuicao_v1_v2_v3.csv, operacoes_v3.csv, dip_rebalance_buys_v3.csv e dividends.csv | 20 pagamentos líquidos, R$ 1.425,30 (v1: 9 e R$ 567,02; v2: 9 e R$ 509,28). Separar pagamentos de direitos ainda a receber no fechamento. 56 + 12 + 9 + 2 + 1 = 80 ajustes. 52 vendas; 27 abaixo de R$ 2 mil, delas 22 abaixo de R$ 500. Diferenças v3−v1 e v3−v2 conferidas, assim como os cinco pares de preços médios. |
| 06:234–247 | Síntese econômica, custos e exposição | comparativo das três campanhas, bootstrap, manifestos e SGS 12 | V1/v2/v3: 4.703/4.702/4.703 chamadas; custos conhecidos US$ 7,44/8,92/8,63. As reservas de incerteza da v1 e v2 não são gastos confirmados. Bollinger tem a maior rentabilidade, inferior ao CDI. |
| 06:255–259 | Série prospectiva e dois saldos intraperíodo | equity_diario.csv e quatro JSONs de 17/11 | 23 sessões fechadas e uma linha PENDING_CLOSE; 19 operações posteriores à entrada. As quatro colunas começam em R$ 99.835,33. Maior vantagem +R$ 2.265,83, déficit final R$ 6.332,06; a liderança não foi contínua. |
| 07:12–28 | Datas, objetivos, resumos de H1 e H2 e faixas dos intervalos | Mesmas tabelas reproduzidas, capítulos 1 e 5 e evidência prospectiva | O objetivo de construir e observar a carteira foi operacionalizado. A pergunta sobre superioridade recebe resposta condicional e negativa. Nenhum teste de igualdade ou de ganho monetário foi realizado. |
| 07:32–58 | Valores por versão, RSI, custos, 80 ajustes, 56 limitações de venda e CDI | Atribuição, consenso, manifestos e séries SGS | Os valores finais, as diferenças absolutas e as taxas de unanimidade se repetem com o mesmo arredondamento. A explicação por sementes e o estatuto dos contrastes requerem as correções indicadas. |

### E. Consistência, escrita e encadeamento

Confrontei a pergunta arquitetural e os seis objetivos de `01-introducao.tex:12–22` com a conclusão e as evidências. Há produto observável para cada objetivo: base histórica de mercado; livro e motor de simulação; sistema monoativo e multiativos; comparação com relógio causal; três campanhas; acompanhamento prospectivo. A pergunta sobre desempenho tem resposta limitada à SMA para H1 e à v1 para H2. A pergunta “quanto […] depende da especialização […] e da governança” excede o que três campanhas com mudanças simultâneas identificam. As séries medem diferenças entre configurações inteiras. A ausência de ablação é reconhecida em `07-conclusao.tex:42` e precisa qualificar também a explicação da diversidade em `07:34`.

Cruzei o resumo e o abstract com as tabelas, e os nomes do modelo, número de ativos, datas das campanhas, custo proporcional e tamanho da reamostragem entre capítulos. As divergências de interpretação aparecem nos achados 1, 2, 4, 6, 9, 10, 12 e 14. O capítulo de resultados descreve campanhas executadas no passado e usa o presente para a leitura das tabelas. Os nomes de métodos, os termos em inglês e as siglas foram inspecionados no contexto. `WRITING_RULES.md` exige voz acadêmica e impessoal, sem prescrever um único tratamento tipográfico para cada termo estrangeiro. Termos em inglês, por exemplo “pipeline” na Introdução, coexistem com termos em itálico. Não atribuí a essa variação a mesma gravidade de um dado falso. As figuras e tabelas numeradas têm chamadas. A verificação mecânica de destinos resolvidos não detecta o erro semântico do achado 19.

As lacunas de fonte mais relevantes estão em `01:4` (volume de dados e volatilidade), `03:17` (limitações de aprendizado por reforço além de seleção na amostra) e `03:61` (frequência de mensuração de diversidade). As passagens precisariam, respectivamente, de uma fonte para a caracterização, de evidência sobre instabilidade/interpretabilidade e de um denominador verificável para o quantificador. O expoente de anualização, a comparação com CDI e a convenção de custo do laboratório têm fontes de cálculo próprias. Citá-los como decisões ou derivações locais mantém identificável quem definiu cada um.

## Itens das revisões anteriores que continuam abertos

Consultei as revisões gerais somente depois do confronto independente com o documento, os PDFs, o código e os resultados. As observações abaixo remetem aos números desta auditoria e não somam novos achados.

- **Sementes e reprodutibilidade.** `REVISAO_GERAL_TEXTO - OPUS.md:1134–1140` levantou a distinção entre reproduzir o diário e repetir a inferência. A explicação sobre o diário foi incluída. Restou uma questão anterior à reprodutibilidade: o transporte não recebe a semente. Ver achados 1 e 8.
- **V1 e estatuto do teste.** `REVISAO_GERAL_TEXTO - NEON.md:288–291` identificou a tensão entre replay retrospectivo e v1 pré-especificada. O texto passou a explicitar a natureza exploratória de v2/v3. A data de definição dos contrastes e a linguagem de decisão ainda variam entre metodologia e conclusão. Ver achado 12.
- **Comitê e sensibilidade de um voto.** `REVISAO_GERAL_TEXTO - NEON.md:557,685` propôs ler todo consenso mínimo como 3–2 e inferir que uma mudança de voto inverteria o consenso. A figura incorporou a categoria binária. Com três sinais possíveis, uma mudança pode apenas desfazer o quórum. Os contadores individuais da v3 demonstram 153 ocorrências de 3–1–1. Ver achado 2.
- **Ficha bibliográfica de anais.** `REVISAO_GERAL_TEXTO.md:851–854` já discutia incompletude dos registros e citava FinCon. Há páginas em Du e Smit no fonte atual. Para FinCon ainda faltam as páginas que constam do registro do artigo. Ver achado 22.

O primeiro passo antes do envio é alinhar a descrição do comitê ao transporte e aos votos ternários, inclusive na conclusão e nas legendas. A revisão dos contrastes, da atribuição bibliográfica e do conteúdo entregue no `main` oficial pode ser feita com os resultados e fontes existentes. Depois dessas correções, recompilar até estabilizar e comparar o PDF que seguirá ao orientador.
