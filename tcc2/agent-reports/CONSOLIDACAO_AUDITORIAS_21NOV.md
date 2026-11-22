# Consolidação das 4 auditorias pré-orientador (21/11/2026)

Fontes: `AUDITORIA_PRE_ORIENTADOR - ARGON.md`, `- CLAUDE.md`, `- CODEX-21NOV.md`, `- GEMINI.md`.
Cada ponto foi reconferido no `HEAD` (`3f8f95a`) contra o `.tex`, os PDFs de `overleaf/referencias/`,
o código, `tcc2/evidence/` e, quando os agregados não bastavam, os `explorer.json` locais de
`data/replays/` (fora do Git). Nada foi alterado na monografia.

Legenda de autoria: **Cl** = CLAUDE, **Cx** = CODEX, **Ge** = GEMINI, **Ar** = ARGON.
Veredito: **Confirmado**, **Parcial** (procede, com ressalva), **Falso**, **Não conferido**.

## Confiabilidade dos auditores

- **CLAUDE, CODEX e GEMINI** citam o texto atual corretamente; os achados deles se sustentaram, com
  uma exceção de direção (M5 do CLAUDE, item 17).
- **ARGON não é confiável.** Vários trechos que ele cita não existem no texto atual ("52 marcados
  para revisão", Brock em `05:205`, "dois modos" do compilador, linha "Discordância tendência vs.
  reversão" na Tabela 6.5, "11 pregões"/"reduziu e recompôs PETR4"). Ele também diz que o modelo é
  `gemini-2.5-flash` (o texto usa `gemini-3.8-flash`), e a lista de citações que declarou
  "sustentadas" tem cerca de 30 chaves que não existem no `.bib` (Appel2005, Kahneman1979,
  Vaswani2017, AlphaAgents2025, TradeTrap2025…). Por isso, um achado que só o ARGON levantou só
  entrou aqui depois de reconferido.
- Só o CODEX pegou os dois problemas mais graves de interpretação (itens 4 e 5).

## A. Antes de enviar (entrega e integridade)

| # | Ponto | Quem | Veredito | Evidência conferida | O que fazer |
|---|---|---|---|---|---|
| 1 | `VERIFICACAO_CITACOES.md` ("Revisão dos autores pendente") e `grifos.jsonl` dentro de `overleaf/referencias/` | Cl Cx Ge Ar | Confirmado | `git ls-tree` de `HEAD` e de `professor/main`: 71 PDFs + esses 2 arquivos. A mudança que os tira de lá está só em *stage* | Commitar a mudança local e enviar ao `origin` e ao `professor` |
| 2 | Triagem da busca sistemática feita por LLM (Claude Haiku), sem revisão dos autores, e o texto não diz isso | Cl Ge (Ar com citação inexistente) | Confirmado | `03:7-8` tem `TODO(triagem)`; o `README.md` da busca (que está no `professor/main`) diz "**Pendente:** revisão dos autores" (52+28 dúvidas; 74 do OpenAlex decididos só pelo título). O texto diz que os trabalhos "foram identificados por busca sistemática", mas o README mostra que a busca *validou* uma seleção já feita | Revisar pelo menos as 80 dúvidas **ou** declarar no texto a triagem assistida por modelo e conferida por amostragem; corrigir a ordem (busca como validação). Tirar o TODO |
| 3 | StockAgent contado duas vezes nos 217 incluídos | Cx | Confirmado | `triagem_principal.tsv`: `2407.18957v5` INCLUI; `triagem_principal_openalex.tsv`: `W7205709869` (ACM TIST, DOI 10.1145/3844605) INCLUI. O README admite que a deduplicação por título falha nesse caso | Dizer "217 registros" ou reconciliar as versões e dar o total de obras distintas |
| 4 | A "semente" 10001–10005 nunca chegou ao Gemini; o texto atribui a falta de diversidade à "variação da semente" | Cx | Confirmado | `src/agents/llm_client.py:105` (`METADATA_ONLY_OPTIONS = {"analyst_id", "seed"}`) e `:624` (o `seed` fica fora de `TRANSMITTED_OPTION_KEYS` de propósito). Frases afetadas: `04:105`, `06:189`, `06:234`, `07:34` | Reescrever: cinco chamadas independentes ao mesmo modelo, *prompt* e dados, com temperatura 1,0; os identificadores 10001–10005 são metadados locais, não enviados ao provedor |
| 5 | Os "placares 3–2" incluem consensos 3–1–1 | Cx (Cl L6 na trava) | Confirmado | `scripts/audit_replay_v3_comparison.py:319` soma `top_votes == 3` em `"3-2"`. Recontagem nos `explorer.json` (todos os dias): v3 tem 186 de 3–2–0 e 157 de 3–1–1; v2 tem 499 e 2; v1 tem 60 e 0 (o CODEX, só com dias completos, chegou a 183/153 na v3). Aparece em `06:115,149,177,217` e em `04:235` | Trocar por "consenso mínimo (três votos no sinal vencedor)" ou separar 3–2–0 de 3–1–1 na Tabela 6.5 e na Figura 6.4 |

## B. Erros factuais que o orientador confere em minutos

| # | Ponto | Quem | Veredito | Evidência conferida | O que fazer |
|---|---|---|---|---|---|
| 6 | Tabela 3.1: "---" em custos do StockAgent | Cl Cx Ge | Confirmado | `StockAgent2024.pdf` p. 7: "Transaction Cost… 0.005 currency units per share", mínimo de 1 e máximo de 5,95 | Preencher a célula com "Sim (taxa por ação e imposto de selo simulados)" |
| 7 | A verificação preliminar de *look-ahead* sob `no_network` não existe na v1 | Cl | Confirmado | `continuous_replay.py` não tem `preflight` nem `no_network`, só `checked_input` (`:228,233`); a v2 tem os dois (`:1404-1416`). `04:171` atribui a verificação a todas as versões e contradiz `apendices:147` | Restringir a frase a "nas versões v2 e v3" e dizer como a v1 verifica (por ativo, via `checked_input`) |
| 8 | As referências da v2 e v3 "sob bloqueio de rede" | Ge | Confirmado | No código, `references()` só roda sob `no_network()` com `--offline` ou `--references-only` (`v2:1630-1633`); numa execução `--live`, não. Não achei registro de que o passo `--references-only` tenha sido usado | Reescrever `04:179` (o próprio `apendices:284` já menciona o `--references-only`) |
| 9 | Seção 6.5 (acompanhamento prospectivo) | Cl Ge Cx (Ar com citações antigas) | Confirmado | `equity_diario.csv`: em 19/10 a Multiagentes estava R\$ 46,28 **atrás** do B&H; a desvantagem máxima foi de R\$ 7.752,85 em **09/11** e depois recuou para R\$ 6.332,06 em 16/11 (o texto diz que "ampliou… até 16/11"); o patrimônio do B&H inclui R\$ 6,21 de JCP a receber ("apenas a variação de preços"). "Nenhuma das duas regras emitiu sinal": no replay houve, nessa janela, cruzamento da SMA em ITUB4 (15/10) e 4 rompimentos da Bollinger. Na prospectiva eles não viram ordem porque as carteiras já estavam posicionadas (o JSON prospectivo não registra sinais, então essa parte é inferência) | Trocar por "esteve à frente na maior parte dos pregões até 23/10 (exceto 19/10)…", "desvantagem máxima de R\$ 7.752,85 em 09/11, R\$ 6.332,06 em 16/11", "nenhuma das duas regras gerou operação", e mencionar o JCP a receber |
| 10 | Leitura das curvas (`06:52`) | Cl Cx | Confirmado | `replay-series.csv`: a v3 fica abaixo da Mín. Variância de 09/10 a 27/10 e abaixo de B&H e EW de 21 a 23/10. Em setembro, a mais baixa é a v2 (11 pregões); em outubro, a SMA (15) e a v2 (6), não a v1. O `\ref{sec:res-agregados}` aponta para a própria seção | Usar a redação do M2 do CLAUDE e trocar a autorreferência pela Figura `fig:replay-drawdown` |
| 11 | Cap. 4 diz que o ajuste por proventos "não altera os sinais"; Cap. 7 diz que a ausência de vazamento "não foi demonstrada" | Cl Ge | Confirmado | `04:61,103` × `07:56` | Harmonizar: invariância à escala protege contra fator uniforme; revisões retroativas do provedor não foram auditadas |
| 12 | "27 recomendações **consecutivas** de COMPRA" em ITUB4 | Ge | Confirmado | `sinais_e_decisoes.csv`: 30 pregões entre 03/09 e 16/10, 27 de COMPRA e MANTER em 28/09, 29/09 e 06/10; a maior sequência é de 16 | "27 recomendações de COMPRA em 30 pregões" |
| 13 | Xia2026: "185 estudos sobre agentes em circuito fechado"; "estudos mais antigos: 5% a 11%" | Cl Ar Cx | Confirmado | PDF: 80 estudos empíricos primários + 105 de contexto; a Tabela 4 compara a coorte inicial (n=19, com auditoria de extração) com a extensão (n=61), e os autores avisam que isso "should not be interpreted as a controlled comparison" | Usar a redação do M8 do CLAUDE |
| 14 | Votos por cadeira da v2/v3 e diários fora do Git | Cl Cx Ar | Confirmado | Só `auditoria-v1/votos_individuais.csv` está versionado; `data/replays/` fica fora do Git. O texto (`04:211,215`) promete reprodução a partir dos diários | Exportar `votos_individuais.csv` da v2 e da v3 a partir dos `explorer.json` (são pequenos) e/ou dizer no texto o que está no repositório e o que não está |
| 15 | `BCBCDI2026.pdf` gerado pelos autores com cabeçalho do Banco Central | Cl | Confirmado | `tcc2/scripts/cdi_pdf.py:25` escreve "Banco Central do Brasil - Sistema Gerenciador…"; o `.bib` aponta para `www3.bcb.gov.br/sgspub/`, mas os dados vieram da API `api.bcb.gov.br/…sgs.12` | Cabeçalho "Elaborado pelos autores a partir da série 12 do SGS"; no `.bib`, a URL da API e a nota de que o acumulado foi calculado pelos autores |
| 16 | O PDF arquivado é de outra versão que a citada no `.bib` | Cl Cx Ge Ar | Confirmado | Conferido na primeira página de cada PDF: Harris2003 (rascunho de 2002, 113 p.), FinMem2024 (arXiv, 22 p., contra 3 p. nos anais da AAAI), Bailey2017 (fev./2015), Hansen2005 (WP abr./2005), Theate2021, Sezer2020, LopezLira2023, FinAgent2024 e FINSABER2026 (todos arXiv). Xing2024, Glasserman2023, FinCoT2025 e StockAgent2024 são citados como arXiv, mas já foram publicados (o DOI do StockAgent, 10.1145/3844605, aparece no próprio OpenAlex da busca) | Prioridade: Harris e FinMem (as divergências mais visíveis). Nos demais, trocar o PDF pela versão publicada (CAPES) ou declarar no `note` a versão consultada |

## C. Médios (interpretação, consistência e citação)

| # | Ponto | Quem | Veredito | Observação |
|---|---|---|---|---|
| 17 | "Blocos de voto" afirmados em `06:234` e `07:36`, mas `06:206` diz que o voto por cadeira não foi conferido | Cl | Parcial (a correção proposta vai na direção errada) | A inconsistência existe, mas os dados confirmam a tese: na v2, em **484 dos 499** placares 3–2–0, as lentes duplicadas votaram em bloco (1=2 e 3=4), segundo o `explorer.json`. Melhor corrigir o `06:206` para registrar a conferência (e versionar o extrato, item 14) do que enfraquecer o `06:234` |
| 18 | Otimizador da Mín. Variância corrigido depois de uma rodada diagnóstica nos mesmos 153 pregões | Cl | Confirmado | `inventario_replay_continuo_2026-11-13.md:145-160`. O texto (`05:211`, `apendices:284`) explica o reescalonamento, mas não diz quando ele foi feito |
| 19 | Cap. 3 atribui à literatura a tese "diversidade, não número"; Li2024 diz o contrário | Cl | Confirmado | `Li2024.pdf`: "scales with the number of agents". Ver `03:61,102` × `06:192` |
| 20 | `\ref{sec:met-protocolo}` onde deveria ser `sec:met-prospectivo` | Cl Ge Cx | Confirmado | `06:250` e `06:255` |
| 21 | "Diferença de dois pontos de Sharpe **e de R\$ 22.708,34**… não distinguível de ruído" | Cx | Confirmado | O *bootstrap* testa o Sharpe; não há teste sobre o patrimônio (`06:82`) |
| 22 | "Contrastes pré-especificados" (`05:335`) × "mapeamento definido na redação, depois do replay" (`07:20`) | Cx | Confirmado | Pré-especificada é a configuração da v1, não a família de contrastes. Ajustar `05:335` |
| 23 | "Primeiro pregão de abril" | Cx | Confirmado | Houve pregões em 01 e 02/04 (03/04 foi Sexta-feira Santa); o replay começa em 06/04, com o fechamento de 02/04 como âncora (`05:102`) |
| 24 | Ressalva do *model card* (conhecimento limitado a jan./2025 em alguns domínios) omitida | Cl Ge | Confirmado | `GeminiModelCard2026.pdf` p. 3. Ver `05:102,298` |
| 25 | Magdon2004 define *drawdown* absoluto; o texto usa o relativo | Cl Ge Cx | Confirmado | Basta declarar a normalização como convenção do laboratório (`05:241`) |
| 26 | Wang2026beta usa regressão de **quatro** fatores, e o texto diz "essa decomposição" logo depois dos cinco fatores | Ar Ge | Confirmado | `02:102` |
| 27 | Preprints de uma semana e de autor único sustentam a abertura | Cl | Confirmado | Zhang2026 (13/11, pesquisador independente), Wang2026beta (14/11), Wang2026 (17/11). Qualificar na primeira menção (`01:4`) |
| 28 | "Fecha o canal de memorização" / "não explica o desempenho inferior da v1" | Cx | Parcial | É interpretação mais forte que o controle feito; suavizar (`04:105`, `05:298`, `06:241`) |
| 29 | "Ao menos 40% do capital fica estruturalmente parado" | Cx | Confirmado | Em 31/08 a v2 tinha só duas posições e 37,89% em caixa (`06:208`) |
| 30 | Definição do *Trim-to-Fund* incompleta no Cap. 4; a venda de 15/10 não financiou compra | Ge | Confirmado | Faltam o piso de 15% e a cláusula de peso > 30% (`04:249`). A reauditoria da v3 classificou as duas vendas como *trim-on-strength* (`comparacao_v1_v2_v3.json:806`) |
| 31 | Caminhos absolutos `C:/Users/LUCAS/…` e `.codex/worktrees/b507` nos scripts do replay | Ge | Confirmado | `continuous_replay.py:22`, `_data.py:12`, `_v2.py:26`, `_v3.py:27`. Código fora de `tcc2/`, então a troca precisa da autorização de vocês (WRITING_RULES) |
| 32 | Resumo e *Abstract* omitem a v2 (−14,26%) | Ar Ge | Confirmado | `main.tex:90,95` |
| 33 | Falta declarar o uso de IA; 33 códigos `DP-xx` no texto corrido | Ge | Confirmado (decisão editorial) | Também aparece nas revisões anteriores. Junto com o item 2, é o que mais expõe o trabalho na banca |
| 34 | MACD sem fonte; teste de interseção–união sem Berger (1982) | Cl Ge | Confirmado | `02:61-64`, `05:286` |

## D. Baixos (acabamento)

| # | Ponto | Quem | Veredito |
|---|---|---|---|
| 35 | O roteiro `pdflatex/bibtex/pdflatex/pdflatex` deixa o sumário defasado, e o `check_build.py` não acusa o "Rerun". **O `main.pdf` versionado está correto** (2.3.1 na p. 8 e 2.8 na p. 11, no sumário e no corpo) | Cl Cx (Ar dizia o contrário) | Confirmado |
| 36 | Ano duplicado: "Acesso em: 19 nov. 2026, 2026." (BCBCDI2026, GeminiModelCard2026) | Cl Ge | Confirmado |
| 37 | `Xia2026` com `journal = {arXiv:2605.19337v2}`; Wilder sem "Jr." | Cl Ge Ar Cx | Confirmado |
| 38 | FinCon2024 sem páginas | Ar Ge Cx | Confirmado que faltam. Os auditores divergem na faixa (Ar: 137110–137145; Ge/Cx: 137010–137045). Copiar do BibTeX da [página oficial](https://proceedings.neurips.cc/paper/2024/hash/f7ae4fe91d96f50abc2211f09b6a7e49-Abstract-Conference.html) |
| 39 | Seções dos caps. 2–3 em caixa alta no sumário; nos caps. 4–7, em caixa de título | Cl Ar | Confirmado |
| 40 | Sigla SQL declarada e não usada (`\glsaddall`); EMA, GPT, KDJ e HTML usadas sem constar na lista; macros `\warn`, `\verify` e `\remarks` sem uso | Cl Ge | Confirmado |
| 41 | `eq:met-sortino`, `eq:met-giro` e `eq:met-bootstrap` sem `\eqref` | Ar Ge | Confirmado |
| 42 | "H2 pelos contrastes…" sem verbo (`01:33`); "claramente" (`06:54`) e "fortemente" (`07:32`) | Cl Ar | Confirmado. A regra do WRITING_RULES que o ARGON cita **não existe** no arquivo |
| 43 | `METRICAS_REPLAY.md` com `TODO(redator)` residual; os comentários `% Fontes` citam `agent-reports/`, que não vai ao `professor/main` | Cl Ar | Confirmado |
| 44 | Docstring de `src/strategies/bollinger_bands.py` diz o oposto do código | Ar | Confirmado (código fora de `tcc2/`) |
| 45 | Tabela A.2 abrevia scripts como `\_v2.py`; `inputs/market.json` não está versionado | Ar | Confirmado |
| 46 | "Quantidades arredondadas a centavos" (`apendices:139`); "reordenação interrompe o cálculo" (`05:262`), quando os scripts ordenam antes | Cx | Confirmado |
| 47 | TradingAgents reporta resultados só em 3 ações (AAPL, GOOGL, AMZN) | Ar | Confirmado (refinamento opcional em `03:42,85`) |
| 48 | Roteiro do Cap. 4 na Introdução cita o motor de *backtesting* e a persistência, que foram para os apêndices | Ge | Parcial |
| 49 | Pasta `referencias` × `references` pedida | todos | Fato. Perguntar ao orientador ou renomear junto com `export_overleaf.py` e `grifar_referencias.py` |
| 50 | `ficha.pdf` ainda é o modelo | Ar | Esperado até a biblioteca emitir a definitiva |

Não conferidos (baixo impacto): páginas de Gu2020 (2273 × 2274), subtítulo de PoterbaSummers1988,
prenomes no Sortino1994, DOIs de Holm1979 e Smit2024, grifo do DeMiguel atravessando a página,
itálico de *momentum* caso a caso, Lo2000 e Xing2024 sob "memória" (leituras de grau, não erros).

## E. Descartados (falsos ou já resolvidos)

- **Ar, Achado 5** (Brock1992 como fonte da SMA 50/200 em `05:205`): esse trecho não existe; Brock é citado em `02:16,20` e `05:310` de forma correta.
- **Ar, Achado 7** (`main.pdf` versionado com o sumário errado): é o contrário, ver item 35.
- **Ar, Achado 11** (o texto atribui "dois modos" ao compilador da v1): o texto diz que "na versão original qualquer violação interrompe a compilação" (`04:117`) e põe o modo não estrito na v2 (`04:249`), o que bate com o código.
- **Ar, Achados 16.2 e 6.6** (falta o `editor` em BarberisThaler2005): o campo existe (`references.bib:57`).
- **Ar, Achado 18** (linha "Discordância tendência vs. reversão" na Tabela 6.5): essa linha não existe.
- **Ar, Bloqueador 3** como redigido ("52 marcados para revisão" impresso no PDF): o texto não diz isso. O problema real está no item 2.
- **Ar, Achados 13 e 15** (Clarke com teto de 3%; equação do Sortino): o texto não afirma o contrário. São ajustes opcionais.

## Ordem sugerida

1. Itens 4 e 5 (semente e 3–1–1): mudam a narrativa do comitê no Cap. 6 e na Conclusão.
2. Itens 2, 3 e 33 (busca sistemática e declaração de IA): decisão de vocês sobre revisar as dúvidas ou declarar.
3. Itens 6 a 13 e 17 a 30: correções de texto, todas com a fonte já identificada.
4. Itens 14 a 16: exportar os votos da v2/v3, refazer o PDF do CDI e trocar ou anotar as versões dos PDFs.
5. Itens 35 a 48 (acabamento). Por último, o item 1: commitar e enviar aos dois remotos, recompilar com uma passagem extra e conferir o sumário.
