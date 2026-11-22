# Auditoria pré-orientador — auditor CLAUDE

- **Auditor:** CLAUDE (o prompt chegou com `<ID>` sem preencher; usei este identificador).
- **Data:** 21/11/2026.
- **Hashes após `git fetch --all`:**
  - `HEAD` = `3f8f95a80acff77df24f6edf83508ff61b5395ba`
  - `origin/main` = `3f8f95a80acff77df24f6edf83508ff61b5395ba` (igual ao `HEAD`)
  - `professor/main` = `0dce37893d166ee845ace967babdf78cf97f97d0` (**diferente**: histórico
    reescrito no PR #5 do repositório oficial, com os mesmos commits recriados com outros hashes;
    `HEAD` não é ancestral de `professor/main`). A árvore `tcc2/overleaf/`, `tcc2/scripts/`,
    `tcc2/evidence/`, `src/`, `scripts/` e `dashboard/` é idêntica nos dois; o oficial não tem
    `tcc2/agent-reports/`, `AGENTS.md`, `.obsidian/` nem `scripts/preparar_repo_professor.sh`.
- **Cópia de trabalho local (não commitada):** move `VERIFICACAO_CITACOES.md` e `grifos.jsonl` de
  `tcc2/overleaf/referencias/` para `tcc2/verificacao-citacoes/` e altera `tcc2/LEIA-ME.md` e
  `tcc2/scripts/grifar_referencias.py`. Auditei o `HEAD`, que é o que o orientador recebe.
- **Veredito:** pronto para enviar ao orientador: **não**. Há 1 bloqueador e 4 achados altos,
  todos corrigíveis com texto, `.bib`, troca de PDFs e um commit; nenhum exige novo experimento.

---

## 2. Checklist do orientador

| Pedido | Status | Evidência |
|---|---|---|
| 1. Pasta de referências com os PDFs de **todos** os citados | **Sim, com ressalvas** | 71 chaves citadas = 71 entradas do `.bib` = 71 PDFs em `tcc2/overleaf/referencias/`, nomes idênticos às chaves (inclusive maiúsculas), nada faltando nem sobrando. Ressalvas: a pasta se chama `referencias`, não `references` como ele pediu; no `HEAD` (e no `professor/main`) ela contém também `VERIFICACAO_CITACOES.md` e `grifos.jsonl` (achado A4); 8 PDFs são de outra versão que a do `.bib` (M6); `BCBCDI2026.pdf` foi gerado pelos autores (A2); `Brock1992`, `Magdon2004` e `Wilder1978` são digitalizados sem texto; `Wooldridge2009` tem só o cap. 1 (item conhecido). Nenhum PDF passa de 50 MB (maior: `SuttonBarto2018.pdf`, 32,8 MB), mas a pasta soma 290 MB. |
| 2. GitHub com o código e os resultados mais recentes | **Parcial** | Todo caminho de código citado no texto existe no `HEAD` e no `professor/main` (conferi ~100 caminhos, incluindo os 19 componentes da Tabela A.2). As séries `daily.csv` das três campanhas, os CSV/JSON de auditoria e a série prospectiva estão versionados em `tcc2/evidence/`, e os dois geradores reproduzem as tabelas e figuras commitadas. Mas os diários de chamadas, votos individuais da v2/v3, decisões e o explorador ficam em `data/replays/` (ignorado pelo `.gitignore:40`), e o texto se apoia neles (A3). O repositório oficial não tem `tcc2/agent-reports/METRICAS_REPLAY.md` nem `BOOTSTRAP_REPLAY.md`, que os geradores gravam e que os comentários `% Fontes` dos capítulos citam (L7). |
| 3. Tudo atualizado no `main` | **Sim, com ressalvas** | `HEAD` = `origin/main`. O `main.pdf` versionado tem texto idêntico ao fonte compilado (4 passagens). Pendências: a mudança local que tira os arquivos de verificação da pasta de referências não foi commitada nem enviada aos dois remotos; o `professor/main` tem hashes diferentes dos do `origin/main`, o que impede citar um commit comum. |

---

## 3. Bloqueadores

**B1. A seleção sistemática do Capítulo 3 foi triada por modelo de linguagem, sem a revisão dos
autores, e o texto não diz isso.** O texto apresenta 217 trabalhos incluídos como resultado de
busca sistemática; o README da própria busca diz que a triagem foi feita pelo Claude Haiku e que
a revisão dos autores está pendente, e o `.tex` carrega `TODO(triagem): revisão dos autores
pendente`. O orientador pediu o GitHub e vai ver esse README. Detalhes no achado B1 abaixo.

---

## 4. Achados

Numeração: B = bloqueador, A = alto, M = médio, L = baixo. Página do `main.pdf` versionado =
página física do PDF; a impressa é a física menos 14.

### B1 — Bloqueador — Triagem por LLM não declarada e não revisada

- **Onde:** `03-relacionados.tex:9` (PDF p. 26, impressa 12); comentários `03-relacionados.tex:7-8`.
- **Fonte confrontada:** `tcc2/evidence/08-busca-sistematica/README.md`, seção "Como a triagem foi
  feita"; `triagem_*.tsv` (contagens conferidas: 160/300/14, 54/26/4, 57/336/36, 20/56/2 — os
  números do texto batem).
- **Evidência:** texto: "No arXiv, 160 dos 474 resultados atenderam aos critérios na triagem por
  título e resumo [...] Ao todo, 217 trabalhos foram incluídos". README: "A triagem por título e
  resumo foi feita em 19/11/2026 com modelos de linguagem (Claude Haiku), em lotes [...] e
  conferida por amostragem. [...] **Pendente:** revisão dos autores, começando pelos itens marcados
  'dúvida'" (52 + 28 casos). Além disso, o README registra que a busca serviu para *validar* a
  string contra trabalhos já citados ("todos os trabalhos [...] já citados no Cap. 3 aparecem"),
  enquanto o texto diz que esses trabalhos "foram identificados por busca sistemática".
- **Por que o orientador apontaria:** uma etapa metodológica feita por modelo, sem revisão humana
  e omitida no texto, é questão de integridade, não de forma; e a ordem real (seleção antes,
  busca depois) contradiz a frase do texto.
- **Correção proposta:** (1) revisar pelo menos os 80 casos "dúvida" e os incluídos discutidos;
  (2) substituir a frase inicial do parágrafo e acrescentar uma frase ao fim dele:
  > "Os trabalhos que tratam de LLMs como agentes de decisão financeira foram delimitados por uma
  > busca sistemática em duas bases, realizada em 19/11/2026, que também serviu para conferir se a
  > seleção já discutida neste capítulo estava contida no conjunto recuperado: [...]. A triagem por
  > título e resumo foi feita com auxílio de um modelo de linguagem, sob critérios fixos registrados
  > no repositório, e os casos marcados como dúvida foram revistos pelos autores."

  Só use a última oração depois de fazer a revisão; se não houver tempo, escreva "e conferida por
  amostragem pelos autores" e mantenha a ressalva. Remova o `TODO(triagem)` quando resolver.

### A1 — Alto — A verificação preliminar de look-ahead não existe na v1

- **Onde:** `04-arquitetura.tex:171` (PDF p. 41, impressa 27); contraste com `apendices.tex:147`
  (PDF p. 96, impressa 82).
- **Fonte confrontada:** `scripts/continuous_replay.py` (v1): não chama `no_network`, nem
  `r.preflight`, nem lança `decision_input_lookahead` (grep vazio; usa só `r.checked_input` em
  `:228` e `:233`). `scripts/continuous_replay_v2.py:1406-1416` e `continuous_replay_v3.py:1742-1752`
  fazem a verificação sob `no_network()`. Na v1 a proteção que existe é por chamada:
  `scripts/multiasset_radar.py:374-396` (`checked_input` exige `session == referência` e última
  barra na referência).
- **Evidência:** texto: "Segundo, antes de qualquer chamada, uma verificação preliminar executada
  sob bloqueio de rede percorre todas as entradas da campanha e interrompe a execução se alguma
  sessão de entrada for igual ou posterior ao dia-alvo." Apêndice: "a verificação preliminar das
  versões v2 e v3".
- **Por que o orientador apontaria:** a v1 é a única versão com decisão inferencial; o corpo do
  texto atribui a ela um controle que o código dela não tem, e o apêndice contradiz o corpo.
- **Correção proposta:** substituir a segunda proteção por:
  > "Segundo, nas versões v2 e v3, antes de qualquer chamada, uma verificação preliminar executada
  > sob bloqueio de rede percorre todas as entradas da campanha e interrompe a execução se alguma
  > sessão de entrada for igual ou posterior ao dia-alvo; na v1, a mesma condição é verificada ativo
  > a ativo imediatamente antes de cada comitê, ao reler a entrada congelada e exigir que sua última
  > barra seja a sessão de referência."

### A2 — Alto — `BCBCDI2026.pdf` é um documento dos autores apresentado como do Banco Central

- **Onde:** `references.bib:679-684`; citações em `05-metodologia.tex:306` (PDF p. 60), 
  `06-resultados.tex:246` e `07-conclusao.tex:55`; bibliografia renderizada na PDF p. 86.
- **Fonte confrontada:** `referencias/BCBCDI2026.pdf` (4 páginas) e `tcc2/scripts/cdi_pdf.py:1-30`.
- **Evidência:** o PDF abre com "Banco Central do Brasil - Sistema Gerenciador de Series Temporais
  (SGS)" e "Fonte: https://api.bcb.gov.br/dados/serie/bcdata.sgs.12/dados", mas foi gerado pelo
  script dos autores (PyMuPDF), que também calcula o acumulado de 8,33%. O `.bib` diz
  "Disponível em: https://www3.bcb.gov.br/sgspub/", que não é o endereço dos dados usados. O valor
  confere (153 taxas, 8,33%), mas o documento não é do BCB.
- **Por que o orientador apontaria:** ele pediu "os PDFs dos artigos citados" e vai abrir este
  como se fosse do BCB; um cabeçalho institucional num documento produzido pelos autores parece
  fabricação, ainda que os números estejam certos.
- **Correção proposta:** (1) no `cdi_pdf.py`, trocar o cabeçalho por "Elaborado pelos autores a
  partir da série 12 do SGS (Banco Central do Brasil)" e regravar o PDF; (2) no `.bib`:
  ```bibtex
  @misc{BCBCDI2026,
    title = {Série 12 do Sistema Gerenciador de Séries Temporais ({CDI}, \% ao dia), 06/04/2026 a 12/11/2026},
    author = {{Banco Central do Brasil}},
    year = {2026},
    howpublished = {Dados obtidos pela API do SGS em \url{https://api.bcb.gov.br/dados/serie/bcdata.sgs.12/dados}. Acesso em: 19 nov. 2026. Acumulado calculado pelos autores},
  }
  ```
  e, de preferência, guardar também o JSON bruto da API (já existe em `tcc2/evidence/09-cdi-periodo/`).

### A3 — Alto — Resultados apoiados em dados que não estão no Git

- **Onde:** `04-arquitetura.tex:211` ("A reprodução dos resultados parte das respostas arquivadas
  no diário", PDF p. 43) e `:215` (pacote selado, explorador); Tabela 6.5 e Figura 6.3
  (`06-resultados.tex:101-175`, PDF p. 70-71), cujas fontes são o documento mestre.
- **Fonte confrontada:** `.gitignore:40` (`data/replays/`), `tcc2/evidence/LEIA-ME.md` (seção "O
  que ficou de fora": `calls.json`, `explorer.json`, `decisions.csv` "Mais de 100 MB por versão,
  fora do Git"); `tcc2/evidence/04-replay-abril-novembro/dados/`: votos individuais só para a v1
  (`auditoria-v1/votos_individuais.csv`); para v2 e v3 há apenas agregados (`vote_splits` em
  `comparacao_v1_v2_v3.json`).
- **Evidência:** placares 5–0/4–1/3–2 da v2 e v3, RSI médio dos sinais, ajustes do compilador e
  pregões `NO_ANALYSIS` não podem ser recalculados a partir do `main` nem do `professor/main`;
  só lidos no documento mestre.
- **Por que o orientador apontaria:** ele pediu o GitHub com "os resultados mais recentes" para
  confrontar; o texto promete reprodutibilidade a partir de diários que ele não tem.
- **Correção proposta:** publicar os pacotes exportados das três campanhas (por exemplo, como
  *release* do GitHub ou depósito no Zenodo, com os SHA-256 que já constam dos manifestos) e
  citar o endereço; se não for possível, acrescentar a `04-arquitetura.tex:215`:
  > "Os diários de chamadas e o explorador ocupam mais de 100 MB por campanha e não estão no
  > repositório; nele ficam as séries diárias, as operações e os agregados de auditoria
  > (\path{tcc2/evidence/04-replay-abril-novembro/}), e os pacotes completos estão disponíveis
  > mediante solicitação, com o \textit{hash} registrado no manifesto de cada campanha."

### A4 — Alto — A pasta de referências entregue contém a verificação por modelos

- **Onde:** `tcc2/overleaf/referencias/VERIFICACAO_CITACOES.md` e `grifos.jsonl` no `HEAD` e no
  `professor/main`.
- **Fonte confrontada:** `git ls-tree HEAD tcc2/overleaf/referencias/` (73 itens: 71 PDFs + esses
  dois); `git status` (o *move* para `tcc2/verificacao-citacoes/` está só em *stage*).
- **Evidência:** o arquivo diz "A busca e o primeiro julgamento foram feitos com modelos de
  linguagem [...] **Revisão dos autores pendente**" e lista "26 sustentam em parte, 1 não
  sustenta". Os PDFs trazem grifos com comentários gerados por esse processo.
  `export_overleaf.py` sem `--sem-referencias` também levaria esses arquivos ao Overleaf.
- **Por que o orientador apontaria:** é o primeiro arquivo de texto que ele abre na pasta que
  pediu, e declara que a conferência das citações não foi revisada pelos autores.
- **Correção proposta:** commitar a mudança local que já está em *stage* (e as alterações de
  `tcc2/LEIA-ME.md` e `grifar_referencias.py`), enviar ao `origin` e ao `professor`; antes disso,
  terminar a revisão dos autores ou retirar do arquivo a frase "Revisão dos autores pendente"
  somente quando ela tiver sido feita.

### M1 — Médio — Quadro 3.1 diz que o StockAgent não explicita custos

- **Onde:** `03-relacionados.tex:87` (Tabela 3.1, PDF p. 33, impressa 19).
- **Fonte confrontada:** `StockAgent2024.pdf`, p. 7.
- **Evidência:** quadro: "---" em "Custos explícitos", e a legenda diz que "---" indica "aspecto não
  identificado no texto consultado". PDF: "Transaction Cost: We set the transaction stamp tax [...]
  transaction fee [...] 0.005 currency units per share, the minimum transaction fee [...] 1 [...]
  maximum [...] 5.95".
- **Por que o orientador apontaria:** é um fato do texto consultado, e o quadro é o lugar onde ele
  vai conferir linha a linha.
- **Correção proposta:** trocar `---` por `Sim (taxa por ação e imposto de selo simulados)`.
  (Conferi também FinAgent, FinCon e TradingAgents: nenhum explicita custo nos experimentos; o
  "---" deles está correto.)

### M2 — Médio — A leitura das curvas contradiz a série da própria figura

- **Onde:** `06-resultados.tex:52` (PDF p. 63, impressa 49).
- **Fonte confrontada:** `figures/replay-series.csv` (colunas `eq_*`).
- **Evidência:** texto: "A v3 separa-se do grupo formado por Buy & Hold, SMA 50/200, Equal Weight
  63d e Mínima Variância 252/63 em meados de junho e permanece acima dele até o fim". Série: a
  Mínima Variância ficou acima da v3 em 12 pregões seguidos, de 09/10 a 27/10 (ex.: 16/10, 107,29
  contra 104,46 mil); a v3 só fica continuamente acima do grupo desde 28/10. Também: "A partir de
  junho, a v1 passa a ocupar a base do gráfico" — em setembro a v2 é a mais baixa em 11 de 21
  pregões e, em outubro, a SMA 50/200 em 15 pregões e a v1 em nenhum. E o texto omite que a v3
  superou a Bollinger 20/2 em 05/10 e 06/10.
- **Por que o orientador apontaria:** basta olhar a Figura 6.1.
- **Correção proposta:**
  > "A partir de junho, a v1 ocupa a base do gráfico até agosto, com o mínimo no vale de 12/08; em
  > setembro e outubro, a v2 e a SMA 50/200 passam a ser as carteiras mais baixas. A v3 separa-se
  > do grupo formado por Buy \& Hold, SMA 50/200, Equal Weight 63d e Mínima Variância 252/63 em
  > junho; no recuo de outubro a Mínima Variância volta a ficar acima dela entre 09/10 e 27/10, e a
  > v3 só se mantém acima de todo o grupo a partir de 28/10. A v3 chega a superar a Bollinger 20/2
  > em 05 e 06/10, mas termina abaixo dela."

  Troque também a auto-referência "(Seção~\ref{sec:res-agregados})" no fim do parágrafo, que
  aponta para a seção em que o parágrafo está, por "(Figura~\ref{fig:replay-drawdown})".

### M3 — Médio — Capítulos 4 e 7 se contradizem sobre os fatores de ajuste

- **Onde:** `04-arquitetura.tex:61` (PDF p. 36) e `:103` (PDF p. 38) contra `07-conclusao.tex:56`
  (PDF p. 83, impressa 69).
- **Fonte confrontada:** `src/agents/features.py` (razões invariantes à escala, `dimensionless_features`).
- **Evidência:** cap. 4: "a Seção 4.4 mostra que isso não altera os sinais entregues aos agentes";
  cap. 7: "a ausência de vazamento para as \textit{features} não foi demonstrada".
- **Por que o orientador apontaria:** a mesma questão recebe respostas opostas.
- **Correção proposta:** no `07-conclusao.tex:56`, trocar a segunda oração por:
  > "os fatores de ajuste por proventos foram adquiridos depois do período; as \textit{features}
  > são invariantes à escala, de modo que ajustes posteriores à sessão de referência não as alteram,
  > mas eventuais revisões retroativas do provedor não foram auditadas."

### M4 — Médio — A tese da diversidade é atribuída à literatura no cap. 3 e ao trabalho no cap. 6

- **Onde:** `03-relacionados.tex:61` (PDF p. 31) e `:102` (PDF p. 34) contra `06-resultados.tex:192`.
- **Fonte confrontada:** `Li2024.pdf` p. 1 ("performance [...] scales with the number of agents
  instantiated"); `Smit2024.pdf` p. 1 (debate não supera de forma confiável; sensível ao nível de
  concordância); `Wang2023.pdf` (diversidade de caminhos amostrados do mesmo modelo).
- **Evidência:** cap. 3: "essa literatura sugere que o benefício da agregação depende da diversidade
  efetiva entre os membros, e não apenas de seu número"; "A literatura sobre deliberação [...]
  indica que o ganho da agregação depende da diversidade efetiva". Cap. 6: "A interpretação de que
  importa a diversidade efetiva entre os membros, e não apenas seu número, é deste trabalho." Li
  (2024) aponta no sentido oposto (escala com o número).
- **Correção proposta:** `03-relacionados.tex:61`: "Para comitês de agentes, esses resultados deixam
  em aberto se o benefício da agregação vem do número de membros \citep{Li2024} ou da diversidade
  entre eles \citep{Liang2024}: quando todos compartilham modelo, instruções e dados, [...]".
  `03-relacionados.tex:102`: "A literatura sobre deliberação, por sua vez, não estabelece quando a
  agregação compensa \citep{Smit2024}."

### M5 — Médio — "Blocos de voto" afirmados como fato depois de declarados não confirmados

- **Onde:** `06-resultados.tex:234` (PDF p. 75-76) e `07-conclusao.tex:36` (PDF p. 81).
- **Fonte confrontada:** o próprio `06-resultados.tex:206`.
- **Evidência:** :206 "interpretação que os dados confirmam quanto à contagem dos placares e ao
  perfil resultante, mas não quanto ao voto de cada cadeira". :234 "lentes duplicadas formaram
  blocos de voto que reproduziram o viés do bloco majoritário". Conclusão: "com lentes duplicadas
  formando blocos de voto".
- **Correção proposta:** em :234, "e, com lentes duplicadas, o perfil de execução permaneceu
  pró-cíclico, padrão compatível com blocos de voto, embora o voto por cadeira não tenha sido
  auditado"; em `07-conclusao.tex:36`, "Na v2, com lentes duplicadas, o perfil de execução
  permaneceu pró-cíclico".

### M6 — Médio — PDFs de outra versão que a citada no `.bib`

- **Onde:** `references.bib` e os PDFs correspondentes.
- **Fonte confrontada:** primeira página de cada PDF.
- **Evidência:**

  | Chave | `.bib` cita | PDF na pasta |
  |---|---|---|
  | `Bailey2017` | J. Comput. Finance 20(4):39–69, 2017 | preprint "February 27, 2015 / Revised version" |
  | `Hansen2005` | JBES 23(4):365–380, 2005 | working paper "April 2005" |
  | `Harris2003` | Oxford UP, 2003 | "March 5, 2002 Draft", 113 p. (livro parcial) |
  | `Theate2021` | Expert Syst. Appl. 173, 2021 | arXiv:2004.06627v3, 2020 |
  | `Sezer2020` | Appl. Soft Comput. 90, 2020 | arXiv:1911.13288v1, "Preprint submitted" |
  | `FinMem2024` | AAAI Symp. Series 3:595–597 (3 p.) | arXiv:2311.13743v2 (22 p.) |
  | `LopezLira2023` | JFE 184, 2026 | arXiv:2304.07619v6 (out. 2025) |
  | `Xing2024` | arXiv 2401.05799 | arXiv v1; a versão publicada existe: ACM TMIS 16(1), art. 5, 2025, DOI 10.1145/3688399 |
  | `Bollinger2001` | 2001 | página de créditos: "Copyright © 2002" |

- **Por que o orientador apontaria:** ele vai comparar `.bib` e PDF; números de página e redação
  podem diferir entre versões.
- **Correção proposta:** baixar pelo Periódicos CAPES as versões publicadas de Bailey, Hansen,
  Théate, Sezer e Harris (o livro), ou ajustar o `.bib` para a versão que está na pasta. Para
  `FinMem2024`, as afirmações do texto vêm do preprint completo: citar o arXiv
  (`eprint = {2311.13743}`). Para `Xing2024`:
  ```bibtex
  @article{Xing2024,
    title = {Designing Heterogeneous {LLM} Agents for Financial Sentiment Analysis},
    author = {Xing, Frank},
    journal = {ACM Transactions on Management Information Systems},
    volume = {16}, number = {1}, pages = {5:1--5:24}, year = {2025},
    doi = {10.1145/3688399}
  }
  ```
  e trocar o PDF. Não encontrei versão publicada de `Glasserman2023` nem confirmei a do
  `StockAgent2024` (o README da busca diz ACM TIST; não achei volume nem DOI).

### M7 — Médio — O otimizador da Mínima Variância foi reparado depois de uma rodada diagnóstica no mesmo período

- **Onde:** `05-metodologia.tex:183` ("sem calibração pelo resultado", PDF p. 52) e `:211`
  (Tabela 5.2, PDF p. 54); `apendices.tex:284` (PDF p. 103).
- **Fonte confrontada:** `tcc2/evidence/04-replay-abril-novembro/relatorios/inventario_replay_continuo_2026-11-13.md:143-160`.
- **Evidência:** "As cinco referências diagnósticas terminaram 153 pregões [...] A coincidência de
  Mínima Variância/Equal não era evidência de uma solução ótima [...] o SLSQP original parou em uma
  iteração nos pesos 0,2 [...] O reparo é somente numérico". O texto explica o reescalonamento,
  mas não que ele foi introduzido após rodar as referências nos 153 pregões.
- **Por que o orientador apontaria:** é uma das cinco referências da família de H2 (v1), alterada
  após observar o período. O reparo é legítimo e torna a referência mais difícil de superar, mas a
  ordem dos fatos precisa estar no texto.
- **Correção proposta:** acrescentar ao fim de `05-metodologia.tex:216`:
  > "A implementação da Mínima Variância foi corrigida antes de qualquer inferência paga, depois de
  > uma execução diagnóstica das referências nos 153 pregões mostrar que o SLSQP parava nos pesos
  > iguais; a correção divide a função-objetivo por um escalar positivo, o que preserva o
  > minimizador, a janela e as restrições, e não altera parâmetros da regra."

### M8 — Médio — Leitura do levantamento de Xia et al. vai além da fonte

- **Onde:** `03-relacionados.tex:33` (PDF p. 28, impressa 14).
- **Fonte confrontada:** `Xia2026.pdf`, p. 5 e Tabela 4 (p. 7).
- **Evidência:** texto: "sistematiza 185 estudos sobre agentes de negociação em circuito fechado
  [...] no grupo de estudos mais antigos, essas proporções ficam entre 5% e 11%". PDF: dos 185, só
  80 são o "primary empirical cohort"; 105 são "background tier". A Tabela 4 compara a coorte
  inicial (busca de 2022-01 a 2026-03, n = 19, com auditoria de extração) com a extensão (n = 61,
  codificação de passagem única), e os autores avisam que as diferenças "combine search composition
  with coding depth" e "should not be interpreted as a controlled comparison".
- **Correção proposta:**
  > "O levantamento de \citet{Xia2026} reúne 185 estudos, dos quais 80 avaliam agentes de
  > negociação em circuito fechado [...]. Entre esses 80, 62,5\% [...]; os próprios autores
  > advertem que as proporções variam entre as coortes da busca, com diferenças que misturam
  > composição e profundidade de codificação."

### M9 — Médio — Duas referências cruzadas apontam para a seção errada

- **Onde:** `06-resultados.tex:250` (PDF p. 77) e `:255` (PDF p. 78).
- **Evidência:** ambas usam `\ref{sec:met-protocolo}` (Seção 5.2, "Do Protocolo Planejado ao
  Replay") para o regime prospectivo, que está em `sec:met-prospectivo` (Seção 5.8).
- **Correção proposta:** trocar as duas por `\ref{sec:met-prospectivo}`.

### M10 — Médio — Argumentos centrais apoiados em preprints de uma semana, de autor único

- **Onde:** `01-introducao.tex:4` (PDF p. 15, abertura do trabalho); `03-relacionados.tex:51` e
  `:102`; `02-fundamentacao.tex:102`; `05-metodologia.tex:298`; `06-resultados.tex:241, 246`;
  `07-conclusao.tex:49, 69`.
- **Fonte confrontada:** `Zhang2026.pdf` (arXiv 13/11/2026, "Independent researcher", 6 p.),
  `Wang2026beta.pdf` (arXiv 14/11/2026) e `Wang2026.pdf` (arXiv 17/11/2026), ambos de autor único.
- **Evidência:** os números citados conferem com os PDFs (51%, mediana de 12 meses, 50 de 51 = 98%,
  9%, cinco artigos; 78% da exposição; 59,2% e 53,3%). O problema é o estatuto: três trabalhos sem
  revisão por pares, divulgados depois das campanhas, sustentam a justificativa da Introdução e o
  sentido do viés de contaminação.
- **Correção proposta:** qualificar na primeira menção, por exemplo em `01-introducao.tex:4`:
  "uma auditoria pré-registrada de 91 artigos, divulgada como preprint em novembro de 2026, [...]";
  e, onde houver, apoiar o mesmo ponto também em fonte revisada (`FINSABER2026`, `Xia2026`,
  `LopezLira2025`).

### L1 — Baixo — Dois detalhes do acompanhamento prospectivo não batem com a série

- **Onde:** `06-resultados.tex:255` e `:257` (PDF p. 78, impressa 64).
- **Fonte confrontada:** `tcc2/evidence/06-operacao-diaria/serie-diaria-20261117/equity_diario.csv`.
- **Evidência:** "Ela esteve à frente do Buy & Hold até 23/10" — em 19/10 estava R$ 46,28 atrás.
  "ampliou a desvantagem nas semanas seguintes, até R$ 6.332,06 em 16/11" — a desvantagem máxima
  foi R$ 7.752,85 em 09/11 e recuou depois. Os demais números conferem (23 pregões, 19 operações
  após a entrada, R$ 99.835,33, R$ 82.391,17, −17,61%, R$ 76.059,11, R$ 2.265,83, 26/10).
- **Correção proposta:** "Ela esteve à frente do Buy \& Hold em quase todos os pregões até 23/10
  (exceto em 19/10), com vantagem máxima de R\$~2.265,83 nessa data, mas caiu mais na queda de
  26/10 [...]; a desvantagem chegou a R\$~7.752,85 em 09/11 e era de R\$~6.332,06 em 16/11."
  Conferir também "adotado a partir de 20/10/2026": o `docs/ROADMAP.md` registra 20/10 como a data
  da decisão e a primeira tentativa automática às 09:00 de 21/10.

### L2 — Baixo — O roteiro de compilação documentado deixa o sumário com páginas erradas

- **Onde:** `tcc2/LEIA-ME.md:17-18`; `tcc2/scripts/export_overleaf.py` (`compilar`);
  `tcc2/scripts/check_build.py`.
- **Evidência:** compilado do `HEAD` numa pasta temporária com `pdflatex, bibtex, pdflatex,
  pdflatex`, o log termina com "Label(s) may have changed. Rerun", e o sumário sai com páginas
  erradas (ex.: 2.3.1 na p. 7 em vez de 8). A 4.ª passagem estabiliza e fica idêntica ao
  `main.pdf` versionado. O `check_build.py` não detecta o aviso.
- **Correção proposta:** acrescentar uma 4.ª passagem no roteiro e em `export_overleaf.py`, e um
  item `"referências instáveis (Rerun)": "Rerun to get cross-references right" in log` no
  `check_build.py`. (O Overleaf recompila até estabilizar; o problema é só local.)

### L3 — Baixo — Defeitos de forma na bibliografia

- **Onde:** `references.bib:679-691`, `:351`, `:99-105`, `:107-113`; bibliografia, PDF p. 86-91.
- **Evidência:** as duas entradas `@misc` saem com o ano duplicado ("Acesso em: 19 nov. 2026,
  2026."); `Xia2026` usa `journal = {arXiv:2605.19337v2}` (as demais usam `arXiv`); Wilder assina
  "J. Welles Wilder, Jr." (falta "Jr."); Bollinger tem © 2002 (ver M6); o *model card* diz que o
  corte é março de 2026, mas que em alguns domínios o conhecimento vai só até janeiro de 2025 — o
  texto (`05-metodologia.tex:102`, `:298`) cita só março.
- **Correção proposta:** retirar "Acesso em [...]" do `howpublished` e usar o campo `note`, ou
  aceitar o ano no fim; `journal = {arXiv}` e `eprint = {2605.19337}` em Xia2026;
  `author = {Wilder, Jr., J. Welles}`; acrescentar a ressalva de janeiro de 2025 numa nota em
  `05-metodologia.tex:102`.

### L4 — Baixo — Duas citações dizem um pouco mais que a fonte

- **Onde:** `02-fundamentacao.tex:16` (Lo2000, PDF p. 19) e `05-metodologia.tex:241` (Magdon2004,
  PDF p. 56); também `02-fundamentacao.tex:126`.
- **Evidência:** Lo et al. concluem que alguns indicadores "provide incremental information and may
  have some practical value"; "o que respalda o uso de estratégias técnicas como \textit{benchmarks}
  quantitativos" é inferência do TCC. Magdon-Ismail et al. (p. 147, lida como imagem) definem o
  *drawdown* máximo como queda absoluta de um processo browniano; o texto cita a obra para "queda
  relativa".
- **Correção proposta:** "[...] e encontram informação incremental em alguns padrões, o que motiva,
  neste trabalho, o uso de regras técnicas como referência"; em `05-metodologia.tex:241`, "Maior
  queda entre um pico e um vale posterior \citep{Magdon2004}, calculada em termos relativos sobre a
  curva de patrimônio [...]".

### L5 — Baixo — Lacunas de citação

Afirmações técnicas sem fonte: MACD (`02-fundamentacao.tex:60-64`, Appel); teste de
interseção–união (`05-metodologia.tex:286`, Berger, 1982); campo PREABE e leiaute do COTAHIST
(`04-arquitetura.tex:165`, documento da B3); JCP líquido de 15% (`04-arquitetura.tex:166`, base
legal); `yfinance` (`04-arquitetura.tex:58`); OpenAlex (`03-relacionados.tex:9`). Acrescentar uma
referência para cada, ou para o leiaute da B3 e o teste de interseção–união, que sustentam regras
do método.

### L6 — Baixo — Consistência e escrita

- Sumário: seções dos cap. 2 e 3 em caixa alta (`\section{HIPÓTESE ...}`) e dos cap. 4 a 7 em caixa
  de título; uniformizar no `.tex`.
- `01-introducao.tex:33`: "H2 pelos contrastes da versão v1 [...]" está sem verbo; usar "H2 é
  operacionalizada pelos contrastes [...]".
- `03-relacionados.tex:21`: "momento, liquidez e volatilidade" — o resto do texto usa
  \textit{momentum}.
- `main.tex:49`: a sigla SQL é declarada e listada, mas nunca aparece no texto (`\glsaddall`).
- Itálico irregular para termos em inglês: "replay" ora em \textit{}, ora não (cap. 4 × cap. 5);
  idem "pipeline", "Buy \& Hold" (`04-arquitetura.tex:182`).
- `04-arquitetura.tex:235` (Tabela 4.2) e Tabela 6.5: "consensos 3--2"; o código
  (`continuous_replay_v3.py:831`, `winner_count == 3`) aplica as travas a qualquer consenso de
  exatamente três votos, inclusive 3–1–1, como diz o Apêndice A.
- `03-relacionados.tex:42`: "até duzentos agentes em um dos cenários" — o PDF lista 200 agentes nos
  três cenários (RQ1 a RQ3); usar "com até duzentos agentes".

### L7 — Baixo — Divergências entre os remotos e o pedido do orientador

- A pasta se chama `referencias`; ele pediu `references`. Responder no e-mail de envio ou renomear
  (o caminho é usado só pelos scripts de `tcc2/scripts/`, não pelo `.tex`).
- `professor/main` não tem `tcc2/agent-reports/`, mas os comentários `% Fontes` de
  `05-metodologia.tex:8`, `06-resultados.tex:4-5` e `07-conclusao.tex:4`, e os docstrings dos
  geradores, citam `METRICAS_REPLAY.md` e `BOOTSTRAP_REPLAY.md`. Trocar a referência para as
  tabelas em `chapters/tabelas/` ou levar os dois relatórios ao repositório oficial.
- `METRICAS_REPLAY.md` (gerado) ainda contém `TODO(redator): incluir Lo (2002) em references.bib`,
  já resolvido.

---

## 5. Cobertura

| Frente | Conferido | Total | Como |
|---|---|---|---|
| A. Ocorrências de citação | 169 | 169 (139 comandos `\cite*`, 71 chaves) | Para cada ocorrência, busquei no texto extraído do PDF (`pdftotext`) o trecho que sustenta a frase e anotei a página; os três digitalizados foram lidos como imagem (Brock p. 1-2; Magdon p. 1; Wilder pp. 1-3 e 64, RSI de 14 dias com suavização de Wilder). Resultado: 151 sustentam; 14 sustentam em parte ou extrapolam (M4, M8, L4, Lo2004 em 01:4, Bailey em 03:17, Xing em 02:146, ProfitMirage em 05:298, Wang2026beta em 02:102 — "avaliações", no plural, para um trabalho —, StockAgent em 03:42); 3 apoiadas em fonte inadequada (BCBCDI2026, A2); 1 classificação errada no quadro (M1); nenhuma "não sustenta". As 21 ocorrências de White2000/Bailey2017 repetem o mesmo princípio (*data snooping*/PBO); conferi o princípio uma vez na fonte e o uso em cada ocorrência. |
| A. Itens "em parte"/"não sustenta" do `VERIFICACAO_CITACOES.md` | 27 | 27 | 16 correções aplicadas conferidas no texto atual; reaparece o item 10 no cap. 3 (M4); itens opcionais (17) e a ressalva do Gemini (jan/2025) seguem abertos (L3). A ressalva do mapa sobre a AUC de 0,52 do Wang (2026) após o corte não foi encontrada no PDF; não a conferi. |
| B. Entradas do `.bib` × PDF | 71 | 71 | Título, autores, ano e veículo na primeira página de cada PDF; volume/páginas quando o PDF os mostra. Metadados na web só para 4 casos (Xing, Glasserman, StockAgent, TradingAgents). **Não** resolvi os DOIs online. |
| C. Afirmações sobre código | ~45 | — | Todos os caminhos citados (~100) existem no `HEAD` e no `professor/main`. Conferidos no código: Sharpe, Sortino, *drawdown*, duração, CAGR (`metrics.py`); Bootstrap A completo (`h2_evaluation.py`: B, semente, PCG64, bloco 10, posto 4751, regra, degenerados); `U95` derivado; comitê (5 analistas, prompt v5, sementes 10001–10005, limiar 0,6, todos os votos); entrada só com *features* (`technical_analyst.py:113-135`, `technical_evidence.py:79`); quantização em 6 casas; 200 sessões; janela de 450 dias; volatilidade de 21 dias; regra dura de 50%; prompt de risco; configuração do modelo (radar e gestor); prompt do gestor; compilador (ordem, regras); planejador; quatro preços; custo 0,03%; JCP 85%; livro (gatilhos, `BEGIN IMMEDIATE`, `synchronous=FULL`, cadeia de *hash*); ciclo diário (09/12/16 h, US$ 4); servidor (`ThreadingMixIn`, Host/Origin, CSRF, 10 arquivos, gzip); publicação (SHA-256 fixo); reservas e tarifas; no máximo 2 tentativas; espera > 30 s; códigos de erro por versão (A1); constantes, prompts e travas da v3; Bollinger com desvio amostral e regra de rompimento; EW/MV 63/252 e SLSQP. **Não** rodei os testes de `tests/` nem conferi o motor `engine.py`, o caminho LangGraph além do grafo e as fases H2. |
| D. Números do resumo, abstract e cap. 1, 5, 6 e 7 | todos | — | Rastreio automático de cada número contra `tcc2/evidence/`, `reports/`, tabelas geradas e relatórios de métricas: todos encontrados, exceto 6 derivados que conferi à mão (11,28; 17,61; 2.265,83; 6.332,06; 30,69 ×2). Conferência de contexto manual de ~70 números (diagnóstico da v1, v2, v3, custos, CDI, prospectivo). Geradores rodados numa *worktree* isolada: asserts passam e as 8 saídas (2 tabelas, 3 figuras, CSV, 2 relatórios) são idênticas às commitadas, a menos de fim de linha. Conclusões sobre H0/H1/H2 conferidas contra a Tabela 6.4 e a regra do protocolo: decorrem dos números. |
| E. Consistência e escrita | parcial | — | 153 pregões, datas, ativos, cesta, modelo, custo, B e versões: consistentes. Conferi as `\ref` que suspeitei (M9) e o sumário; não revisei todas as `\ref` uma a uma, nem o português frase a frase. |
| F. Entrega | completo | — | Compilado em pasta temporária: 104 páginas, `check_build.py` sem falhas, `main.pdf` versionado igual ao fonte (texto idêntico com 4 passagens). `export_overleaf.py --sem-referencias`: 23 arquivos, 0,4 MB, compila e passa no `check_build.py`. Maior PDF 32,8 MB (< 50 MB); pasta com 290 MB. Não testei o upload no Overleaf. |
| Relatórios anteriores | não feito | — | A leitura de `tcc2/agent-reports/REVISAO_GERAL_TEXTO*.md` foi bloqueada pela política de permissões do ambiente nesta sessão; não contornei. |

---

## 6. Itens de relatórios anteriores ainda abertos

Não consultei os relatórios anteriores (`REVISAO_GERAL_TEXTO*.md`): a leitura foi negada pelo
controle de permissões desta sessão. Do `VERIFICACAO_CITACOES.md` (usado só como mapa), seguem
abertos: o item 10 reaparece no cap. 3 (M4); a ressalva sobre o *model card* do Gemini
(janeiro de 2025 em alguns domínios) não está no texto (L3); e o próprio arquivo continua, no
`HEAD`, dentro da pasta de referências (A4).
