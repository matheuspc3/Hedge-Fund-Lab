# Auditoria Pré-Orientador — TCC 2 Hedge-Fund-Lab

## 1. Cabeçalho

- **Auditor:** `ARGON`
- **Data:** 21/11/2026
- **Hashes conferidos após `git fetch --all`:**
  - `HEAD`: `3f8f95a80acff77df24f6edf83508ff61b5395ba`
  - `origin/main`: `3f8f95a80acff77df24f6edf83508ff61b5395ba`
  - `professor/main`: `0dce37893d166ee845ace967babdf78cf97f97d0`
  - **Estão iguais?** `HEAD` e `origin/main` estão no mesmo commit (`3f8f95a80acff77df24f6edf83508ff61b5395ba`). `professor/main` possui hash distinto (`0dce37893d166ee845ace967babdf78cf97f97d0`) porque `scripts/preparar_repo_professor.sh` aplica `git filter-branch` para remover diretórios e arquivos de trabalho interno (`.claude`, `.obsidian`, `AGENTS.md`, `CLAUDE.md`, `tcc2/agent-reports/`, `tcc2/scripts/grifar_referencias.py`, auxiliares LaTeX e o próprio `scripts/preparar_repo_professor.sh`) antes do *merge* no repositório do orientador (o commit filtrado `fa00a13` corresponde ao conteúdo de `3f8f95a`). Contudo, há modificações locais **não commitadas** na árvore de trabalho (`git status --short` lista `M tcc2/LEIA-ME.md`, `M tcc2/scripts/grifar_referencias.py`, `RM tcc2/overleaf/referencias/VERIFICACAO_CITACOES.md -> tcc2/verificacao-citacoes/VERIFICACAO_CITACOES.md` e `R tcc2/overleaf/referencias/grifos.jsonl -> tcc2/verificacao-citacoes/grifos.jsonl`).
- **pronto para enviar ao orientador:** não

---

## 2. Checklist do orientador

| # | Pedido do orientador | Status | Evidência |
|---|---|---|---|
| 1 | **Pasta de referências do Overleaf com os PDFs de TODOS os artigos citados** | **Parcialmente atendido (com bloqueador e ressalvas)** | Há correspondência exata 1:1 (*case-sensitive*) entre as 71 chaves citadas nos capítulos (165 ocorrências), as 71 entradas de `tcc2/overleaf/references.bib` e os 71 arquivos `<chave>.pdf` em `tcc2/overleaf/referencias/`. Nenhum PDF ultrapassa o limite de 50 MB do Overleaf (o maior é `SuttonBarto2018.pdf`, com 32,76 MB / 31,24 MiB; soma dos 71 PDFs: 193,9 MB). **Problemas encontrados:** (a) em `HEAD`, `origin/main` e `professor/main`, os arquivos internos de auditoria `VERIFICACAO_CITACOES.md` (que contém na linha 7 `**Revisão dos autores pendente**`) e `grifos.jsonl` ainda estão versionados **dentro** de `tcc2/overleaf/referencias/` (a mudança que os move para `tcc2/verificacao-citacoes/` não foi commitada — **Achado 1**); (b) o orientador pediu uma pasta chamada `references`, mas no repositório ela se chama `referencias` (**Achado 10**); (c) 7 PDFs da pasta são *preprints* ou rascunhos cuja versão/paginação diverge da entrada publicada no `.bib` e 2 artigos já publicados em periódicos continuam citados como *preprints* do arXiv (**Achado 6**). |
| 2 | **GitHub com o código e os resultados mais recentes** | **Atendido com ressalvas** | Todo o código executado nas campanhas (`src/`, `scripts/`, `dashboard/`, `tcc2/scripts/`) e as evidências seladas (`tcc2/evidence/`) estão versionados. Na cópia isolada (`git worktree`), `tcc2/scripts/metricas_replay.py` e `tcc2/scripts/bootstrap_replay.py` rodaram com `OK: todos os asserts passaram` e `git diff` vazio contra `tcc2/overleaf/chapters/tabelas/*.tex`, `tcc2/overleaf/figures/replay-*.tex` e `replay-series.csv`. **Ressalvas:** (a) na Seção 6.5 (`06-resultados.tex:253-257`), três afirmações sobre a operação prospectiva divergem dos arquivos de evidência `multiagentes.json` e `operacoes_classificadas.csv` (**Achado 2**); (b) na Seção 4.4 (`04-arquitetura.tex:125-134`), o texto atribui modo com ajuste determinístico ao `compile_proposal` da v1 (`dashboard/wallet_manager_api.py:92`), mas no código o modo `strict=False` só existe em `compile_proposal_v2` e `compile_proposal_v3` (**Achado 11**); (c) caminhos citados na Tabela A.2 (`apendices.tex:282,292-294`) e no Cap. 4 (`inputs/market.json`, `inputs/manifest.json`, `*.sqlite3`, `explorador_replay*_2026-04_2026-11.zip`) são artefatos locais de `data/cache/` e `data/replays/` (ignorados pelo `.gitignore`) e quatro nomes de scripts estão truncados como `\texttt{\_v2.py}, \texttt{\_v3.py}` (**Achado 9**). |
| 3 | **Todo o material atualizado no branch `main`** | **Não atendido (bloqueador)** | Embora `HEAD` e `origin/main` apontem para `3f8f95a` e `professor/main` (`0dce378`) contenha a árvore filtrada correspondente: (a) a remoção de `VERIFICACAO_CITACOES.md` e `grifos.jsonl` de `tcc2/overleaf/referencias/` e os ajustes em `tcc2/LEIA-ME.md` estão apenas na árvore de trabalho local, sem commit e sem push (**Achado 1**); (b) em `03-relacionados.tex:6-9` permanecem impressos no PDF `"52 marcados para revisão"` e `"28 marcados para revisão"` (80 artigos sem decisão final declarada) junto ao comentário `% TODO(triagem): revisão dos autores pendente` no fonte (**Achado 3**); (c) o `tcc2/overleaf/main.pdf` commitado em `main` está com o Sumário (p. 12 do PDF) desatualizado em relação ao próprio corpo do PDF para as Seções 2.3.1 e 2.8 (**Achado 7**). |

---

## 3. Bloqueadores

1. **Bloqueador 1 (Frente F — Entrega no branch `main` e pasta `referencias/`):** Em `HEAD`, `origin/main` (`3f8f95a`) e `professor/main` (`0dce378`), a pasta `tcc2/overleaf/referencias/` ainda contém os arquivos internos `VERIFICACAO_CITACOES.md` e `grifos.jsonl`. A linha 7 de `VERIFICACAO_CITACOES.md` diz literalmente: `**Revisão dos autores pendente** em tcc2/overleaf/chapters/03-relacionados.tex (marcada com TODO no fonte)`. A alteração que remove esses dois arquivos de `tcc2/overleaf/referencias/` está apenas na *working tree* local, não commitada (**Achado 1**).
2. **Bloqueador 2 (Frente D — Texto × resultados na Seção 6.5):** O parágrafo sobre o acompanhamento prospectivo (`06-resultados.tex:253-257`, `main.pdf` p. 78) contém três erros factuais ao ser confrontado com `tcc2/evidence/06-operacao-diaria/serie-diaria-20261117/multiagentes.json` e `tcc2/evidence/04-replay-abril-novembro/dados/auditoria-v1/operacoes_classificadas.csv`: (i) as 19 operações pós-entrada da carteira Multiagentes ocorreram em **12 pregões**, e não em 11; (ii) a carteira **ampliou `PETR4` em outubro** (`+100` em `21/10` e `+200` em `23/10`, subindo de `351` para `651` ações) e **a reduziu em novembro** (`-150` em `09/11`, `-250` em `13/11` e `-150` em `16/11`, terminando com `101` ações), o inverso de `"reduziu e recompôs PETR4"`; (iii) afirma que entre `14/10/2026` e `16/11/2026` as carteiras de referência `"não tiveram cruzamentos nem rompimentos de banda"`, quando na verdade ocorreram nesse período um cruzamento de alta da `SMA 50/200` (`ITUB4` em `15/10`) e quatro rompimentos de banda inferior da `Bollinger 20/2` (`VALE3` em `23/10`, `BBAS3` em `27/10`, `ITUB4` em `28/10` e `PETR4` em `05/11`), que só não geraram ordens na carteira prospectiva porque os ativos já haviam sido comprados na cesta inicial de `14/10/2026` e as regras só compram com posição zerada (**Achado 2**).
3. **Bloqueador 3 (Frente E/F — Triagem da busca sistemática deixada em aberto no Capítulo 3):** O primeiro parágrafo do Capítulo 3 (`03-relacionados.tex:6-9`, `main.pdf` p. 26) declara no texto impresso que, na busca sistemática, permaneceram `"52 marcados para revisão"` no arXiv e `"28 marcados para revisão"` no OpenAlex (80 registros, mais que o dobro dos 32 incluídos), e as linhas 7–8 do fonte `.tex` mantêm `% TODO(triagem): revisão dos autores pendente, a começar pelos casos marcados "dúvida" (52 no arXiv, 28 no OpenAlex)` (**Achado 3**).

---

## 4. Achados

### Achado 1 [Bloqueador — Frente F: Entrega] — Arquivos internos de auditoria (`VERIFICACAO_CITACOES.md` com "Revisão dos autores pendente" e `grifos.jsonl`) ainda versionados dentro de `tcc2/overleaf/referencias/` em `HEAD`, `origin/main` e `professor/main`

- **Onde:** `tcc2/overleaf/referencias/VERIFICACAO_CITACOES.md:1-15` e `tcc2/overleaf/referencias/grifos.jsonl` nos commits `HEAD`/`origin/main` (`3f8f95a`) e `professor/main` (`0dce378`); `tcc2/LEIA-ME.md:45-46,85-86`.
- **Fonte confrontada:** `git status --short`, `git ls-tree HEAD tcc2/overleaf/referencias/` e `git ls-tree professor/main tcc2/overleaf/referencias/`.
- **Evidência:**
  - Saída de `git ls-tree professor/main tcc2/overleaf/referencias/` (e `HEAD`): lista `VERIFICACAO_CITACOES.md` e `grifos.jsonl` ao lado dos 71 PDFs.
  - `VERIFICACAO_CITACOES.md:7` (em `HEAD` e `professor/main`):
    > `- **Revisão dos autores pendente** em tcc2/overleaf/chapters/03-relacionados.tex (marcada com TODO no fonte):`
  - `git status --short` na árvore local:
    > `M tcc2/LEIA-ME.md`  
    > `RM tcc2/overleaf/referencias/VERIFICACAO_CITACOES.md -> tcc2/verificacao-citacoes/VERIFICACAO_CITACOES.md`  
    > `R  tcc2/overleaf/referencias/grifos.jsonl -> tcc2/verificacao-citacoes/grifos.jsonl`  
    > `M tcc2/scripts/grifar_referencias.py`
- **Por que o orientador apontaria:** Ele exigiu todo o material atualizado no branch `main` e a pasta de referências do Overleaf contendo os PDFs dos artigos citados. Ao abrir `tcc2/overleaf/referencias/` no GitHub (`origin/main` ou `professor/main`), encontrará um relatório interno de verificação por LLM dizendo que a revisão dos autores no Capítulo 3 ainda está pendente.
- **Correção proposta:** Fazer commit das alterações pendentes que movem `VERIFICACAO_CITACOES.md` e `grifos.jsonl` para fora de `tcc2/overleaf/referencias/` (e incluir `tcc2/verificacao-citacoes/` na lista de exclusão de `scripts/preparar_repo_professor.sh`), enviar para `origin/main` e atualizar `professor/main`.

---

### Achado 2 [Bloqueador — Frente D: Texto × resultados] — Três erros factuais no parágrafo do acompanhamento prospectivo (`06-resultados.tex:253-257`): contagem de pregões com operação (`11` vs `12`), trajetória invertida de `PETR4` e justificativa incorreta para a inatividade das carteiras de referência

- **Onde:** `tcc2/overleaf/chapters/06-resultados.tex:253-257` (`main.pdf`, p. 78, página numerada 66).
- **Fonte confrontada:** `tcc2/evidence/06-operacao-diaria/serie-diaria-20261117/multiagentes.json` (bloco `daily_history`), `tcc2/evidence/06-operacao-diaria/serie-diaria-20261117/equity_diario.csv`, `tcc2/evidence/04-replay-abril-novembro/dados/auditoria-v1/operacoes_classificadas.csv` (linhas 20–24, entre `2026-10-15` e `2026-11-05`) e `src/strategies/sma_crossover.py:55-68` / `src/strategies/bollinger_bands.py:55-72`.
- **Evidência:**
  - Texto (`06-resultados.tex:253-257`):
    > `"Entre 14/10/2026 e 16/11/2026 (23 pregões com fechamento disponível), as três carteiras de referência não tiveram cruzamentos nem rompimentos de banda e permaneceram idênticas ao Buy & Hold: patrimônio de R$ 82.391,17 (-17,61%), com R$ 82.207,52 investidos, R$ 177,44 em caixa e R$ 6,21 em JCP de ITUB4 a receber. A carteira Multiagentes, que opera nessa frente com a arquitetura da v1, realizou 19 operações após a entrada, em 11 pregões: encerrou VALE3 em três vendas (15, 19 e 21/10), zerou WEGE3 em 22/10 e voltou a comprá-la em novembro, reduziu e recompôs PETR4 e ampliou ITUB4 e WEGE3."`
  - Fonte 1 (`multiagentes.json`, pregões com `operations` após `2026-10-14`): as 19 operações pós-entrada distribuem-se em **12 pregões** (e não 11): `2026-10-15` (1), `2026-10-19` (1), `2026-10-21` (2), `2026-10-22` (1), `2026-10-23` (1), `2026-11-05` (2), `2026-11-09` (2), `2026-11-10` (2), `2026-11-11` (2), `2026-11-12` (1), `2026-11-13` (2) e `2026-11-16` (2).
  - Fonte 2 (`multiagentes.json`, operações em `PETR4` após a compra inicial de `351` ações em `14/10`): `BUY 100` (`21/10`), `BUY 200` (`23/10`), `SELL 150` (`09/11`), `SELL 250` (`13/11`) e `SELL 150` (`16/11`), encerrando com `101` ações. A carteira **ampliou `PETR4` em outubro (de 351 para 651 ações) e a reduziu em novembro (de 651 para 101 ações)** — o oposto de `"reduziu e recompôs PETR4"`. Além disso, `WEGE3` terminou com `400` ações, abaixo das `580` ações iniciais (foi zerada em `22/10` e parcialmente recomposta em novembro, não "ampliada").
  - Fonte 3 (`auditoria-v1/operacoes_classificadas.csv`, linhas 20–24): no intervalo `14/10/2026`–`16/11/2026`, os mesmos 5 ativos na B3 **tiveram** 1 cruzamento de alta da `SMA 50/200` (`ITUB4`, executado em `15/10/2026`) e 4 rompimentos de banda inferior da `Bollinger 20/2` (`VALE3` em `23/10`, `BBAS3` em `27/10`, `ITUB4` em `28/10` e `PETR4` em `05/11`). Na carteira prospectiva iniciada em `14/10/2026`, esses sinais de **compra** não geraram ordens porque as carteiras de regras iniciaram a janela já posicionadas nos cinco ativos (`held > 0`, caindo em `ALREADY_INVESTED`), e não houve sinais de **venda** (cruzamento de baixa ou rompimento de banda superior).
- **Por que o orientador apontaria:** Qualquer conferência direta de `multiagentes.json` ou o cruzamento entre a Seção 6.5 e as operações de outubro/novembro da Seção 6.1 expõe imediatamente os três erros.
- **Correção proposta:** Substituir `06-resultados.tex:253-257` por:
  ```latex
  Entre 14/10/2026 e 16/11/2026 (23 pregões com fechamento disponível), as carteiras SMA 50/200 e Bollinger 20/2 não tiveram sinais de venda (cruzamento de baixa ou rompimento de banda superior); os sinais de compra ocorridos na janela encontraram os ativos já posicionados desde a cesta inicial, de modo que ambas permaneceram idênticas ao Buy \& Hold: patrimônio de R\$~82.391,17 ($-17{,}61\%$), com R\$~82.207,52 investidos, R\$~177,44 em caixa e R\$~6,21 em JCP de ITUB4 a receber. A carteira Multiagentes, que opera nessa frente com a arquitetura da v1, realizou 19 operações após a entrada, distribuídas em 12 pregões: encerrou VALE3 em três vendas (15, 19 e 21/10), zerou WEGE3 em 22/10 e voltou a comprá-la parcialmente em novembro, ampliou PETR4 em outubro e a reduziu em novembro, e ampliou ITUB4.
  ```

---

### Achado 3 [Bloqueador — Frente E/F: Consistência interna e Entrega] — Triagem da revisão sistemática no Capítulo 3 declarada no texto impresso e em comentário `% TODO` como pendente de decisão para 80 artigos (`52 marcados para revisão` no arXiv e `28 marcados para revisão` no OpenAlex)

- **Onde:** `tcc2/overleaf/chapters/03-relacionados.tex:6-9` (`main.pdf`, p. 26, página numerada 14) e `tcc2/evidence/08-busca-sistematica/README.md:45,59`.
- **Fonte confrontada:** `tcc2/overleaf/chapters/03-relacionados.tex:6-9` e `tcc2/evidence/08-busca-sistematica/CRITERIOS.md:46-47`.
- **Evidência:**
  - Texto impresso (`03-relacionados.tex:6`):
    > `"Na busca principal do arXiv, 162 registros foram triados (26 incluídos, 52 marcados para revisão e 84 excluídos)... Na do OpenAlex, a busca principal retornou 57 registros, 49 inéditos em relação ao arXiv (6 incluídos, 28 marcados para revisão e 15 excluídos)"`
  - Comentário no código-fonte (`03-relacionados.tex:7-8`):
    > `% TODO(triagem): revisão dos autores pendente, a começar pelos casos`  
    > `% marcados "dúvida" (52 no arXiv, 28 no OpenAlex).`
  - Protocolo (`tcc2/evidence/08-busca-sistematica/CRITERIOS.md:46-47` e `README.md:45`):
    > `"Na dúvida entre INCLUI e EXCLUI, prefira INCLUI e escreva 'dúvida' no motivo."` (Em `README.md:45`, os registros com `"dúvida"` estão contabilizados dentro da coluna `INCLUI`: `78` no arXiv e `34` no OpenAlex).
- **Por que o orientador apontaria:** Declarar no texto final da monografia que 80 artigos candidatos continuam `"marcados para revisão"` (mais que o dobro dos 32 incluídos!) transmite à banca que a triagem da busca sistemática não foi concluída antes da entrega.
- **Correção proposta:** Fechar a redação do parágrafo em `03-relacionados.tex:6-9` e remover o `% TODO(triagem)`:
  ```latex
  Para situar este trabalho na literatura recente (2023--2026), realizou-se em 19 de novembro de 2026 uma busca sistemática nas bases arXiv e OpenAlex, complementada por artigos seminais anteriores. As consultas combinaram termos de modelos de linguagem e sistemas multiagentes (\textit{large language model}, \textit{LLM}, \textit{multi-agent}, \textit{agentic}) com termos de negociação e avaliação financeira (\textit{stock trading}, \textit{portfolio management}, \textit{financial market}, \textit{algorithmic trading}, \textit{backtesting}, \textit{look-ahead bias}). Na busca principal do arXiv, 162 registros foram triados por título e resumo (26 de aderência direta ao escopo, 52 de aderência parcial ou limítrofe retidos na triagem ampla e 84 excluídos); uma consulta complementar específica sobre contaminação temporal retornou 44 registros adicionais (4 de aderência direta, 10 limítrofes e 30 excluídos). Na do OpenAlex, a busca principal retornou 57 registros, 49 inéditos em relação ao arXiv (6 de aderência direta, 28 limítrofes ou sem resumo disponível na base e 15 excluídos), e a complementar acrescentou 5 registros (1 de aderência direta, 1 limítrofe e 3 excluídos). As seções seguintes analisam em texto completo o subconjunto de 32 artigos da busca principal (26 do arXiv e 6 do OpenAlex) e os estudos da busca complementar que tratam diretamente de decisão financeira com LLMs, arquiteturas multiagentes ou validade metodológica de \textit{backtests}.
  ```

---

### Achado 4 [Alto — Frente A: Texto × artigos] — Extrapolação e distorção de `Xia2026` em `03-relacionados.tex:33`: os 185 estudos não são todos de agentes em circuito fechado (80 são empíricos e 105 são contextuais) e as proporções de 5% a 11% pertencem à coorte inicial (`n=19`), sobre a qual `Xia2026` adverte não estabelecer tendência temporal ("estudos mais antigos")

- **Onde:** `tcc2/overleaf/chapters/03-relacionados.tex:33` (`main.pdf`, p. 28, página numerada 16).
- **Fonte confrontada:** `tcc2/overleaf/referencias/Xia2026.pdf`, p. 1 (Resumo), p. 6 (Table 3 e Seção 2.3), p. 7 (Table 4 e Seção 3) e p. 40 (Seção 14.3).
- **Evidência:**
  - Texto (`03-relacionados.tex:33`):
    > `"O levantamento de \citet{Xia2026} sistematiza 185 estudos sobre agentes de negociação em circuito fechado, que percebem sinais, mantêm memória, raciocinam e emitem ações executáveis. Entre os 80 estudos empíricos analisados em detalhe, 62,5% reportam divisão temporalmente consistente entre treino e teste, 58,8% reportam custos de transação explícitos e 60,0% reportam controles de viés de sobrevivência; no grupo de estudos mais antigos, essas proporções ficam entre 5% e 11%."`
  - Fonte (`Xia2026.pdf`, p. 6, Seção 2.3 / Table 3):
    > `"The included evidence mapping set is partitioned into 80 primary empirical studies and 105 background/context records... finance-relevant records that lack Action Output, Closed-Loop Evaluation, or eligible evaluation type remain in the included background tier."`
  - Fonte (`Xia2026.pdf`, p. 7, Table 4, e p. 40, Seção 14.3):
    > `"Table 4: Methodological rigor indicators in the empirical subset (n = 80)... Initial (n=19): Time-consistent split 2 (10.5%), Explicit transaction cost 1 (5.3%), Survivorship-bias control 1 (5.3%). ... The initial cohort received a targeted extraction audit; the extension received single-pass coding. Differences are descriptive and combine search composition with coding depth."`  
    > `"The cohort breakdown in Table 4 gives the corresponding counts under the different retrieval and coding procedures. These pooled values summarize the assembled literature; they do not establish a temporal trend in reporting practices."`
- **Por que o orientador apontaria:** O artigo citado (`Xia2026.pdf`, p. 7 e p. 40) proíbe expressamente interpretar a diferença entre a coorte `Initial (n=19)` (submetida a auditoria de extração rigorosa) e a coorte `Extension (n=61)` (codificada em passagem única) como tendência temporal (`"no grupo de estudos mais antigos"`).
- **Correção proposta:** Substituir `03-relacionados.tex:33` por:
  ```latex
  O levantamento de \citet{Xia2026} mapeia 185 estudos da literatura de agentes financeiros, divididos em 80 estudos empíricos primários sobre agentes de negociação em circuito fechado (que percebem sinais, mantêm memória, raciocinam e emitem ações executáveis) e 105 registros contextuais. Entre os 80 estudos empíricos, 62,5\% reportam divisão temporalmente consistente entre treino e teste, 58,8\% reportam custos de transação explícitos e 60,0\% reportam controles de viés de sobrevivência; na coorte inicial de 19 estudos submetida à auditoria de extração detalhada pelos autores, essas proporções ficam entre 5,3\% e 10,5\%. Os autores recomendam divisão temporal estrita, validação \textit{walk-forward} e avaliação prospectiva antes da transferência a mercados reais.
  ```

---

### Achado 5 [Alto — Frente A: Texto × artigos] — Atribuição incorreta do par de médias móveis de 50 e 200 pregões a `Brock1992` em `05-metodologia.tex:205`

- **Onde:** `tcc2/overleaf/chapters/05-metodologia.tex:205` (`main.pdf`, p. 54, página numerada 42).
- **Fonte confrontada:** `tcc2/overleaf/referencias/Brock1992.pdf` (PDF digitalizado, conferido por imagem), p. 6 (p. 1735 do periódico, Seção I.B) e p. 10 (p. 1739 do periódico, Table II).
- **Evidência:**
  - Texto (`05-metodologia.tex:205`):
    > `"\item \textbf{SMA 50/200:} regra de tendência por cruzamento de médias móveis simples de 50 e 200 pregões \citep{Brock1992}. Compra com o caixa disponível quando a média de 50 pregões cruza acima da de 200 com posição zerada e vende a posição inteira no cruzamento oposto"`
  - Fonte (`Brock1992.pdf`, p. 6 / p. 1735):
    > `"While numerous variations of this rule are used in practice, we attempted to select several of the most popular ones: 1–50, 1–150, 5–150, 1–200, and 2–200."`
- **Por que o orientador apontaria:** `Brock1992` testa pares com janela curta de 1, 2 ou 5 dias contra janela longa de 50, 150 ou 200 dias (`1-50`, `1-150`, `5-150`, `1-200`, `2-200`), nunca o par `(50, 200)`. No Capítulo 2 (`02-fundamentacao.tex:20`), a redação já havia sido corrigida para distinguir os pares de `Brock1992` da parametrização `50/200` do trabalho, mas em `05-metodologia.tex:205` a atribuição direta permaneceu.
- **Correção proposta:** Substituir `05-metodologia.tex:205` por:
  ```latex
  \item \textbf{SMA 50/200:} regra de tendência por cruzamento de médias móveis simples \citep{Brock1992}, parametrizada neste trabalho com janelas de 50 e 200 pregões. Compra com o caixa disponível quando a média de 50 pregões cruza acima da de 200 com posição zerada e vende a posição inteira no cruzamento oposto (\path{src/strategies/sma_crossover.py});
  ```

---

### Achado 6 [Alto — Frente B: Referências] — Divergências entre versão publicada e *preprint* em `references.bib` e nos PDFs de `tcc2/overleaf/referencias/` (2 artigos publicados ainda citados como arXiv e 7 entradas de periódico/livro cujo PDF na pasta é um *working paper*, rascunho ou *preprint* sem indicação)

- **Onde:** `tcc2/overleaf/references.bib` e `tcc2/overleaf/referencias/*.pdf`.
- **Fonte confrontada:** Metadados de `tcc2/overleaf/references.bib` confrontados com a folha de rosto e paginação dos 71 PDFs em `tcc2/overleaf/referencias/` e com os registros editoriais (DOI/periódico).
- **Evidência:**
  1. **Artigos já publicados em periódicos que continuam citados como *preprints* do arXiv no `.bib`:**
     - `Xing2024` (`references.bib:649-656`): citado como `journal = {arXiv}`, `year = {2024}`, `doi = {10.48550/arXiv.2401.05799}`, mas já publicado em ***ACM Transactions on Management Information Systems*** (DOI `10.1145/3688399`).
     - `Glasserman2023` (`references.bib:220-227`): citado como `journal = {arXiv}`, `year = {2023}`, `doi = {10.48550/arXiv.2309.17322}`, mas já publicado em ***The Journal of Financial Data Science***, v. 6, n. 1, Winter 2024 (DOI `10.3905/jfds.2023.1.143`).
  2. **Entradas do `.bib` que citam a versão publicada (periódico/livro/anais), mas cujo PDF em `tcc2/overleaf/referencias/` é um *working paper*, rascunho ou *preprint* com ano ou paginação divergente:**
     - `Bailey2017` (`references.bib:17-26` vs `Bailey2017.pdf`): o `.bib` cita *Journal of Computational Finance*, v. 20, n. 4, p. 39–69, **2017**, mas `Bailey2017.pdf` é o *working paper* do SSRN datado de **27 de fevereiro de 2015** (34 páginas, numeradas 1–34).
     - `Hansen2005` (`references.bib:251-260` vs `Hansen2005.pdf`): o `.bib` cita *Journal of Business & Economic Statistics*, v. 23, n. 4, p. 365–380, **2005**, mas `Hansen2005.pdf` é o manuscrito/working paper de Stanford de **abril de 2005** (43 páginas em espaço duplo).
     - `Harris2003` (`references.bib:262-268` vs `Harris2003.pdf`): o `.bib` cita o livro publicado pela Oxford University Press em **2003**, mas `Harris2003.pdf` é uma cópia parcial de rascunho de **1 de março de 2002** (`"Draft Copy ©2002 Oxford University Press Draft: March 1, 2002. Do Not Quote"`, 113 páginas, contendo apenas os capítulos iniciais até a p. 93).
     - `FinMem2024` (`references.bib:184-193` vs `FinMem2024.pdf`): o `.bib` cita o resumo estendido de 3 páginas no *Proceedings of the AAAI Symposium Series*, v. 3, **p. 595–597**, 2024, sem nota de *preprint*, enquanto `FinMem2024.pdf` é o *preprint* completo de 22 páginas (`arXiv:2311.13743`, dez. 2023), do qual foram extraídas as informações de arquitetura citadas no Capítulo 3.
     - `FinAgent2024` (`references.bib:146-154` vs `FinAgent2024.pdf`): o `.bib` cita os anais do *ACM SIGKDD* (`pages = {4314--4325}`), sem campo `note`, enquanto `FinAgent2024.pdf` é o *preprint* `arXiv:2402.18485v2` (43 páginas, ago. 2024).
     - `LopezLira2023` (`references.bib:388-398` vs `LopezLira2023.pdf`): o `.bib` cita *Journal of Financial Economics*, v. 184, p. 104335, **2026** (com `note = {Preprint: arXiv:2304.07619}` e chave `LopezLira2023` cujo ano na citação sai `2026`), enquanto `LopezLira2023.pdf` é o *preprint* do SSRN/`arXiv:2304.07619v6` de **30 de outubro de 2025** (142 páginas).
     - `Sezer2020.pdf` (manuscrito de autor de 44 páginas vs *Applied Soft Computing* v. 90, art. 106181), `Theate2021.pdf` (*preprint* `arXiv:2004.06627v2` de 22 páginas vs *Expert Systems with Applications* v. 173, art. 114632) e `Sharpe1994.pdf` (*reprint* web de Stanford de 19 páginas vs *The Journal of Portfolio Management* p. 49–58) também são versões de autor/manuscrito sem campo `note` no `.bib`.
- **Por que o orientador apontaria:** Ele exigiu os PDFs de todos os artigos citados para confrontar o texto e a bibliografia. Ao abrir `Harris2003.pdf` (marcada `"Draft Copy ©2002... Do Not Quote"`), `Bailey2017.pdf` (datado de 2015) ou `FinMem2024.pdf` (22 páginas do arXiv vs `p. 595–597` da AAAI), notará a divergência entre a edição declarada no `.bib` e o PDF entregue na pasta.
- **Correção proposta:**
  1. Atualizar `Xing2024` e `Glasserman2023` em `tcc2/overleaf/references.bib` para os dados dos periódicos em que foram publicados, acrescentando `note = {Preprint: arXiv:2401.05799}` e `note = {Preprint: arXiv:2309.17322}` caso os PDFs mantidos na pasta sejam os do arXiv.
  2. Substituir `Harris2003.pdf`, `Bailey2017.pdf`, `Hansen2005.pdf`, `FinMem2024.pdf` e `FinAgent2024.pdf` pelos PDFs das edições publicadas ou declarar explicitamente no campo `note` de cada entrada em `references.bib` a versão do *working paper*/*preprint* arquivada na pasta (como já é feito em `FINSABER2026` e `LopezLira2023`).

---

### Achado 7 [Alto — Frente F: Entrega] — O arquivo `tcc2/overleaf/main.pdf` versionado em `main` está com o Sumário (p. 12) desatualizado em relação ao próprio corpo do PDF

- **Onde:** `tcc2/overleaf/main.pdf`, página física 12 (Sumário) vs páginas físicas 19 (página numerada 7) e 22 (página numerada 10).
- **Fonte confrontada:** Comparação página a página entre o `tcc2/overleaf/main.pdf` commitado em `HEAD` (`3f8f95a`) e o `main.pdf` recompilado com `pdflatex + bibtex + pdflatex + pdflatex` na cópia isolada.
- **Evidência:**
  - No Sumário do `tcc2/overleaf/main.pdf` commitado (p. 12 do PDF):
    - `2.3.1 Carteira de Mínima Variância . . . 8` — porém, no próprio `main.pdf` commitado, a Seção `2.3.1 Carteira de Mínima Variância` começa no rodapé da página numerada **7** (p. 19 do PDF).
    - `2.8 MODELOS DE LINGUAGEM E SISTEMAS MULTIAGENTES EM FINANÇAS . . . 11` — porém, no próprio `main.pdf` commitado, a Seção `2.8` começa na página numerada **10** (p. 22 do PDF).
  - No `main.pdf` recompilado com o ciclo completo (`pdflatex`, `bibtex`, `pdflatex`, `pdflatex`), a página 12 do Sumário registra corretamente `7` para `2.3.1` e `10` para `2.8` (as outras 103 páginas do PDF são idênticas).
- **Por que o orientador apontaria:** O PDF entregue no repositório foi gerado sem a última passada de `pdflatex` necessária para sincronizar o arquivo `.toc` após a redução de linhas no Capítulo 2.
- **Correção proposta:** Executar mais uma passada de `pdflatex main.tex` e versionar o `tcc2/overleaf/main.pdf` atualizado.

---

### Achado 8 [Alto — Frente E: Consistência interna] — Inconsistência de capitalização nos títulos de `\section` entre os Capítulos 2–3 (CAIXA ALTA) e os Capítulos 1, 4, 5, 6 e 7 (Caixa Mista) no Sumário (`main.pdf` p. 12–13)

- **Onde:** `tcc2/overleaf/chapters/02-fundamentacao.tex:4,14,68,94,104,110,132,144` e `tcc2/overleaf/chapters/03-relacionados.tex:11,19,27,35,46,57,63,100` (`main.pdf`, p. 12–13, Sumário).
- **Fonte confrontada:** `tcc2/overleaf/eic-bcc-tcc.cls:582` e todos os comandos `\section{...}` dos Capítulos 1 a 7.
- **Evidência:**
  - `eic-bcc-tcc.cls:582` formata os títulos de seção no corpo do texto com `\MakeUppercase`, mas grava no `.toc` exatamente a grafia passada como argumento de `\section{...}`.
  - Em `02-fundamentacao.tex` e `03-relacionados.tex`, os 16 comandos `\section{...}` foram escritos em caixa alta (`\section{HIPÓTESE DE EFICIÊNCIA DE MERCADO E FINANÇAS COMPORTAMENTAIS}`, `\section{ESTUDOS SELECIONADOS NA REVISÃO SISTEMÁTICA}`, etc.), enquanto nos Capítulos 1, 4, 5, 6 e 7 todos os comandos `\section{...}` estão em caixa mista (`\section{Contextualização}`, `\section{Visão Geral da Arquitetura}`, `\section{Questão de Pesquisa e Hipóteses}`, etc.).
  - Como consequência, no Sumário (`main.pdf`, p. 12–13), as seções `2.1`–`2.8` e `3.1`–`3.8` aparecem em **CAIXA ALTA** e as seções `1.1`–`1.5` e `4.1`–`7.3` aparecem em **Caixa Mista**.
- **Por que o orientador apontaria:** A quebra de padrão visual salta aos olhos logo na primeira página do Sumário (p. 12 do PDF).
- **Correção proposta:** Converter os 16 argumentos de `\section{...}` em `02-fundamentacao.tex` e `03-relacionados.tex` para Caixa Mista (por exemplo, `\section{Hipótese de Eficiência de Mercado e Finanças Comportamentais}`, `\section{Análise Técnica e Indicadores Clássicos}`, etc.). No corpo do texto continuarão em caixa alta pela classe `eic-bcc-tcc.cls`, e no Sumário ficarão todos uniformes.

---

### Achado 9 [Alto — Frente C/F: Texto × código e Entrega] — Caminhos de artefatos na Tabela A.2 (`apendices.tex:282,293-294`) e no Capítulo 4 não existem na árvore versionada do Git (`inputs/market.json`, `inputs/manifest.json`, bancos SQLite e `.zip` de replay), e quatro nomes de scripts estão truncados na Tabela A.2 (`apendices.tex:292`)

- **Onde:** `tcc2/overleaf/chapters/apendices.tex:188,282,292-294` (`main.pdf`, p. 86 e p. 88, Tabela A.2), `04-arquitetura.tex:233,240,247,260,275` (`main.pdf`, p. 41–44) e `05-metodologia.tex:125` (`main.pdf`, p. 51).
- **Fonte confrontada:** `.gitignore:36-41` (`data/`, `output/`), `git ls-files` em `HEAD` e `tcc2/evidence/04-replay-abril-novembro/dados/`.
- **Evidência:**
  1. Na Tabela A.2 (`apendices.tex:282`), a linha `"Congelamento da base de mercado"` aponta na coluna `Arquivos principais` para `\texttt{inputs/market.json}, \texttt{inputs/manifest.json}`. Esses arquivos são gerados pelo runner dentro de `data/cache/continuous-replay/.../inputs/` (pasta ignorada pelo `.gitignore`). No repositório Git (`tcc2/evidence/04-replay-abril-novembro/dados/series-v1/`), existem `daily.csv`, `dividends.csv` e `manifest.json` da série exportada, mas **`inputs/market.json` não está versionado em nenhum diretório do repositório**.
  2. Na Tabela A.2 (`apendices.tex:293-294`) e em `04-arquitetura.tex:233-275`, são listados como arquivos principais `\texttt{budget.sqlite}`, `\texttt{calls.sqlite3}`, `\texttt{manual.sqlite3}` e `\texttt{data/replays/} (\texttt{manifest.json}, \texttt{calls.json}, \texttt{explorer.json})`, além de `\texttt{explorador\_replay\_2026-04\_2026-11.zip}` (`04-arquitetura.tex:275`), sem distinguir quais são caminhos de código/evidência versionados no Git e quais são artefatos locais do diretório de execução (`data/`).
  3. Na Tabela A.2 (`apendices.tex:292`), os scripts `scripts/continuous_replay_v2.py`, `scripts/continuous_replay_v3.py`, `scripts/export_continuous_replay_v2.py` e `scripts/export_continuous_replay_v3.py` foram abreviados apenas pelos sufixos `\texttt{\_v2.py}, \texttt{\_v3.py}`:
     > `\path{scripts/continuous_replay.py}, \texttt{\_v2.py}, \texttt{\_v3.py}; \path{scripts/export_continuous_replay.py}, \texttt{\_v2.py}, \texttt{\_v3.py}`
- **Por que o orientador apontaria:** O orientador exigiu todo o código e resultados no GitHub (`main`). Se usar a Tabela A.2 como índice do repositório e procurar `inputs/market.json` ou `data/replays/`, não os encontrará no Git.
- **Correção proposta:** Na Tabela A.2 (`apendices.tex:282,292-294`), explicitar os nomes completos dos scripts (`scripts/continuous_replay_v2.py`, `scripts/continuous_replay_v3.py`, etc.), indicar os caminhos efetivamente versionados em `tcc2/evidence/04-replay-abril-novembro/dados/` (`series-v1..v3/`, `auditoria-v1..v3/`) e identificar os arquivos `inputs/market.json`, `*.sqlite3` e `data/replays/` como artefatos do diretório local de execução/volume (ou versionar `inputs/market.json` e `inputs/manifest.json` em `tcc2/evidence/04-replay-abril-novembro/dados/`).

---

### Achado 10 [Alto — Frente B/F: Referências e Entrega] — Divergência no nome da pasta de PDFs exigida pelo orientador (`references` vs `referencias`) e tamanho total do acervo (193,9 MB)

- **Onde:** `tcc2/overleaf/referencias/` e `tcc2/scripts/export_overleaf.py:13`.
- **Fonte confrontada:** Especificação do orientador (pasta `references`) e listagem de `tcc2/overleaf/referencias/*.pdf`.
- **Evidência:**
  - O orientador pediu uma pasta chamada `references`; no repositório e em `tcc2/overleaf/`, a pasta se chama `referencias`.
  - Nenhum dos 71 PDFs excede individualmente o limite de 50 MB do Overleaf (os quatro maiores são `SuttonBarto2018.pdf` com 32,76 MB, `BarberisThaler2005.pdf` com 32,42 MB, `Wilder1978.pdf` com 30,29 MB e `Xia2026.pdf` com 28,94 MB), mas a soma dos 71 PDFs totaliza **193,9 MB** (184,9 MiB).
- **Por que o orientador apontaria:** Se o orientador tiver um script ou verificação automática que procure `references/<chave>.pdf` no projeto Overleaf ou no GitHub, o nome em português `referencias/` causará falha de caminho.
- **Correção proposta:** Renomear a pasta no projeto Overleaf para `references` (ou manter `referencias` e confirmar com o orientador; se renomear no repositório, atualizar `tcc2/scripts/export_overleaf.py:13` e `tcc2/LEIA-ME.md:45`).

---

### Achado 11 [Alto — Frente C: Texto × código] — A Seção 4.4 (`04-arquitetura.tex:125-134`) afirma que `compile_proposal` em `dashboard/wallet_manager_api.py` possui dois modos (estrito e com ajuste determinístico), mas o código da v1 opera exclusivamente em modo estrito; o modo com ajuste determinístico (`strict=False`) só existe em `compile_proposal_v2` e `compile_proposal_v3`

- **Onde:** `tcc2/overleaf/chapters/04-arquitetura.tex:125-134` (`main.pdf`, p. 36, página numerada 24).
- **Fonte confrontada:** `dashboard/wallet_manager_api.py:92-135` (`compile_proposal`), `scripts/continuous_replay.py:216`, `scripts/continuous_replay_v2.py:193-260,407` (`compile_proposal_v2`) e `scripts/continuous_replay_v3.py:332-442,645` (`compile_proposal_v3`).
- **Evidência:**
  - Texto (`04-arquitetura.tex:125-134`):
    > `"O compilador (compile_proposal em dashboard/wallet_manager_api.py) valida e ajusta a proposta antes de gerar ordens... O compilador opera em dois modos: no modo estrito, usado na validação direta da resposta do modelo, qualquer violação interrompe a operação; no modo com ajuste determinístico, usado nas campanhas de replay para que um erro de dimensionamento não descarte o pregão, a proposta é ajustada às restrições e cada intervenção fica registrada no artefato do dia."`
  - Código de `dashboard/wallet_manager_api.py:92-127`:
    ```python
    def compile_proposal(c, raw):
        ...
        if net_cash < -0.01:
            raise ValueError("manager_insufficient_cash")
    ```
    `compile_proposal` não possui parâmetro `strict`, não faz *clamping* determinístico de vendas nem de compras e não retorna lista `adjustments`; qualquer violação lança `ValueError`. Em `scripts/continuous_replay.py:216`, a campanha v1 chama diretamente `wallet_manager_api.compile_proposal(context, raw)`.
  - Código de `scripts/continuous_replay_v2.py:193` e `scripts/continuous_replay_v3.py:332`:
    ```python
    def compile_proposal_v2(context: dict, raw: dict, *, strict: bool = False) -> dict:
    ```
    ```python
    def compile_proposal_v3(context: dict, raw: dict, *, strict: bool = False) -> dict:
    ```
    Apenas `compile_proposal_v2` e `compile_proposal_v3` possuem `strict: bool = False` e a lista `adjustments`. (Na v1, o único ajuste proporcional de caixa existente é o de abertura do leilão em `dashboard/auction_orders.py:25-44`, que atua quando o preço `OPEN` de execução abre acima do fechamento de referência).
- **Por que o orientador apontaria:** Ao abrir `dashboard/wallet_manager_api.py:92` (explicitamente citado em `04-arquitetura.tex:125`), vê-se em 40 linhas que `compile_proposal` não tem dois modos nem faz ajuste determinístico.
- **Correção proposta:** Em `04-arquitetura.tex:125-134`, ajustar a redação para:
  ```latex
  Na arquitetura base (v1) e na operação diária, o compilador (\texttt{compile\_proposal} em \path{dashboard/wallet_manager_api.py}) opera em modo estrito: qualquer violação interrompe a operação antes da geração de ordens. Nas revisões v2 e v3 do replay (\texttt{compile\_proposal\_v2} e \texttt{compile\_proposal\_v3} em \path{scripts/continuous_replay_v2.py} e \path{scripts/continuous_replay_v3.py}), o compilador acrescenta um modo com ajuste determinístico (\texttt{strict=False}) para que um erro de dimensionamento ao preço de referência não descarte o pregão, ajustando a proposta às restrições e registrando cada intervenção na lista \texttt{adjustments} do artefato do dia.
  ```

---

### Achado 12 [Médio — Frente A: Texto × artigos] — `Wang2026beta` (`02-fundamentacao.tex:102`) citado após a equação de 3 fatores e a frase sobre os 5 fatores de Fama-French como se usasse `"essa decomposição"`, quando `Wang2026beta` utiliza o modelo de 4 fatores de Carhart

- **Onde:** `tcc2/overleaf/chapters/02-fundamentacao.tex:101-102` (`main.pdf`, p. 22, página numerada 10).
- **Fonte confrontada:** `tcc2/overleaf/referencias/Wang2026beta.pdf`, p. 1 (Resumo), p. 4, p. 6 (Eq. 2 e Seção 3.4) e p. 19 (referências a Fama & French 1993 e Carhart 1997).
- **Evidência:**
  - Texto (`02-fundamentacao.tex:101-102`):
    > `"\citet{FamaFrench2015} ampliaram o modelo para cinco fatores, acrescentando rentabilidade e investimento. Avaliações recentes de agentes LLM de negociação usam essa decomposição e encontram retornos explicados sobretudo por exposição a mercado e estilo \citep{Wang2026beta}."`
  - Fonte (`Wang2026beta.pdf`, p. 1 e p. 6):
    > `"Under Fama-French-Carhart four-factor regressions, monthly alphas are statistically indistinguishable from zero across all 55 runs..."`
- **Por que o orientador apontaria:** O pronome demonstrativo `"essa decomposição"` imediatamente após `\citet{FamaFrench2015}` dá a entender que `Wang2026beta` emprega o modelo de 5 fatores (ou o de 3 fatores da Eq. 2.7), quando o artigo usa a regressão de 4 fatores de Fama-French-Carhart (mercado, tamanho, valor e *momentum*).
- **Correção proposta:** Substituir a frase em `02-fundamentacao.tex:101-102` por:
  ```latex
  \citet{FamaFrench2015} ampliaram o modelo para cinco fatores, acrescentando rentabilidade e investimento. Avaliações recentes de agentes LLM de negociação aplicam regressões multifatoriais dessa família (como o modelo de quatro fatores com \textit{momentum}) e encontram retornos explicados sobretudo por exposição a mercado e estilo \citep{Wang2026beta}.
  ```

---

### Achado 13 [Médio — Frente A: Texto × artigos] — `Clarke2006` (`02-fundamentacao.tex:80-83`) citado junto à formulação *long-only* sem limite superior por ativo, omitindo que `Clarke2006` impõe teto de 3% por ação na versão *long-only*

- **Onde:** `tcc2/overleaf/chapters/02-fundamentacao.tex:80-84` (`main.pdf`, p. 22, página numerada 10).
- **Fonte confrontada:** `tcc2/overleaf/referencias/Clarke2006.pdf`, p. 3 (p. 12 do periódico).
- **Evidência:**
  - Texto (`02-fundamentacao.tex:80-83`):
    > `"Em ações norte-americanas, ela obteve retorno ajustado ao risco competitivo com volatilidade menor \citep{Clarke2006}. Na versão somente comprada, resolve \min_w w^\top \Sigma w \text{ sujeito a } \mathbf{1}^\top w = 1, w \ge 0"`
  - Fonte (`Clarke2006.pdf`, p. 3 / p. 12):
    > `"First, we focus on long-only optimizations with a lower bound of zero on security weights and specify an upper bound of 3%."`
- **Por que o orientador apontaria:** Em um universo de 1.000 ações (`Clarke2006`), a versão *long-only* tem restrição de concentração máxima ($0 \le w_i \le 0{,}03$), enquanto a Eq. (2.6) do TCC não tem limite superior individual (pois a cesta possui 5 ações, nas quais um teto de 3% seria inviável).
- **Correção proposta:** Em `02-fundamentacao.tex:80`, escrever `"Na versão somente comprada sem teto individual por ativo adotada neste trabalho, resolve"`.

---

### Achado 14 [Médio — Frente A: Texto × artigos] — `TradingAgents2024` (`03-relacionados.tex:42` e Tabela 3.1, linha 85): o texto diz que os experimentos cobrem `"ações norte-americanas"` sem explicitar que os resultados reportados no artigo restringem-se a 3 ações de tecnologia (`AAPL`, `GOOGL`, `AMZN`)

- **Onde:** `tcc2/overleaf/chapters/03-relacionados.tex:42,85` (`main.pdf`, p. 29 e p. 33).
- **Fonte confrontada:** `tcc2/overleaf/referencias/TradingAgents2024.pdf`, p. 10 (Seção 5.1) e p. 11 (Seção 6.1.1, Table 1: `"Performance comparison across all methods on the three sampled stocks"`, reportando números apenas para `AAPL`, `GOOGL` e `AMZN`), além de `FINSABER2026.pdf`, p. 2 (Table 1: `"TradingAgents: 3 months, 3 symbols"`).
- **Evidência:**
  - Texto (`03-relacionados.tex:42`):
    > `"Os experimentos cobrem ações norte-americanas entre janeiro e março de 2024 (três meses) e não reportam testes de significância sobre os retornos."`
- **Por que o orientador apontaria:** Como a monografia critica a janela de 3 meses de `TradingAgents2024` e discute o próprio escopo de 5 ações da B3, omitir que `TradingAgents2024` reporta resultados quantitativos em apenas 3 ações (`AAPL`, `GOOGL` e `AMZN`) enfraquece a comparação da Tabela 3.1.
- **Correção proposta:** Em `03-relacionados.tex:42`, substituir `"cobrem ações norte-americanas entre janeiro e março de 2024 (três meses)"` por `"reportam resultados para três ações de tecnologia norte-americanas (AAPL, GOOGL e AMZN) entre janeiro e março de 2024 (três meses)"`; na Tabela 3.1 (`03-relacionados.tex:85`), substituir `"Ações EUA"` por `"3 ações EUA"`.

---

### Achado 15 [Médio — Frente A/C: Texto × artigos e código] — Equação (5.4) do Índice de Sortino (`05-metodologia.tex:233-240`) e citação a `Sortino1994`

- **Onde:** `tcc2/overleaf/chapters/05-metodologia.tex:233-240` (`main.pdf`, p. 56, página numerada 44) e `02-fundamentacao.tex:126`.
- **Fonte confrontada:** `tcc2/overleaf/referencias/Sortino1994.pdf`, p. 2–4 (p. 60–62 do periódico) e `src/backtesting/metrics.py:139-165`.
- **Evidência:**
  - Texto (`05-metodologia.tex:235-239`):
    > `"\text{Sortino} = \frac{\bar{r} - r_f/252}{\sqrt{\frac{1}{n}\sum_{t=1}^{n} \min(0,\, r_t - r_f/252)^2}} \times \sqrt{252} ... O desvio de queda considera apenas os retornos abaixo da referência; a anualização por \sqrt{252} é convenção da implementação."`
  - Código (`src/backtesting/metrics.py:157-164`):
    ```python
    downside_diff = np.minimum(0.0, excess_returns)
    downside_std = np.sqrt(np.mean(downside_diff**2))
    ```
  - Fonte (`Sortino1994.pdf`, p. 2 / p. 60): define o índice em termos de retorno anualizado menos a meta mínima aceitável (`MAR`), dividido pela *downside deviation* contínua.
- **Por que o orientador apontaria:** A Equação (5.4) reproduz com exatidão o código de `src/backtesting/metrics.py:157-164`. Contudo, em `02-fundamentacao.tex:126` o texto diz que o denominador usa `"apenas os desvios abaixo de uma referência"`, e um leitor pode confundir a raiz do momento parcial inferior de segunda ordem dividido por $n$ (que inclui os zeros dos dias positivos na média de $n$ pregões, como está na Eq. 5.4 e no código) com o desvio-padrão amostral calculado apenas sobre o subconjunto de dias negativos.
- **Correção proposta:** Em `05-metodologia.tex:239`, explicitar: `"O desvio de queda (raiz do momento parcial inferior de segunda ordem calculado sobre os $n$ pregões, atribuindo zero aos dias acima da referência) e a anualização por $\sqrt{252}$ seguem a implementação em \path{src/backtesting/metrics.py}."`

---

### Achado 16 [Médio — Frente B: Referências] — Inconsistências pontuais de metadados em `tcc2/overleaf/references.bib` em relação aos PDFs (`Wilder1978`, `BarberisThaler2005`, `FinCon2024`, `Xia2026`, `TradingAgents2024`, `StockAgent2024`, `Gu2020` e 6 entradas sem DOI)

- **Onde:** `tcc2/overleaf/references.bib`.
- **Fonte confrontada:** Folhas de rosto dos respectivos PDFs em `tcc2/overleaf/referencias/`.
- **Evidência:**
  1. `Wilder1978` (`references.bib:617-623`): `author = {Wilder, J. Welles}`, enquanto a capa e a folha de rosto de `Wilder1978.pdf` (p. 1–2) grafam `J. Welles Wilder, Jr.` (`author = {Wilder, Jr., J. Welles}`).
  2. `BarberisThaler2005` (`references.bib:28-36`): entrada `@incollection` para o capítulo 1 de `booktitle = {Advances in Behavioral Finance}`, `volume = {II}`, mas sem o campo `editor = {Thaler, Richard H.}` (constante na capa de `BarberisThaler2005.pdf`, p. 1: `"EDITED BY RICHARD H. THALER"`).
  3. `FinCon2024` (`references.bib:175-182`): única entrada do NeurIPS no `.bib` sem paginação (`pages = {137110--137145}` no vol. 37 de *Advances in Neural Information Processing Systems*).
  4. `Xia2026` (`references.bib:640-647`): usa `journal = {arXiv:2605.19337v2}`, enquanto todas as demais 13 entradas do arXiv em `references.bib` usam `journal = {arXiv}` (gerando formatação heterogênea na lista de referências impressa).
  5. `TradingAgents2024` (`references.bib:584-591`) e `StockAgent2024` (`references.bib:554-561`): o `.bib` traz `year = {2024}` (data da v1 no arXiv), mas os PDFs arquivados na pasta são revisões posteriores (`TradingAgents2024.pdf` é `arXiv:2412.20138v7`, de **3 Jun 2025**; `StockAgent2024.pdf` é `arXiv:2407.18957v5`, cujo bloco *ACM Reference Format* na p. 2 traz o ano **2026**).
  6. `Gu2020` (`references.bib:238-248`): `.bib` registra `pages = {2223--2273}` (numeração das páginas do artigo em `Gu2020.pdf`), enquanto o cabeçalho editorial na p. 1 de `Gu2020.pdf` imprime `pp. 2223–2274`.
  7. Seis entradas de artigos publicados não trazem campo `doi` (embora possuam `pages` ou `url` de anais): `Holm1979` (`10.2307/4615733`), `Du2024`, `Smit2024` (`10.1145/3677052.3698609`), `Golchin2024`, `Wang2023` e `Li2024`.
- **Por que o orientador apontaria:** O orientador avisou que confrontará os metadados de `references.bib` com cada PDF da pasta.
- **Correção proposta:** Em `tcc2/overleaf/references.bib`, acrescentar `editor = {Thaler, Richard H.}` em `BarberisThaler2005`, `pages = {137110--137145}` em `FinCon2024`, `Jr.` em `Wilder1978`, padronizar `journal = {arXiv}` em `Xia2026`, acrescentar `doi` em `Holm1979` e `Smit2024`, e indicar em `note` a versão do PDF arquivado para `TradingAgents2024` (`v7, jun. 2025`) e `StockAgent2024` (`v5`).

---

### Achado 17 [Médio — Frente C: Texto × código] — Docstring do topo de `src/strategies/bollinger_bands.py:3-4` contradiz a própria implementação do arquivo (`linhas 55-72, 126-129`) e a descrição correta feita na monografia (`05-metodologia.tex:209`)

- **Onde:** `src/strategies/bollinger_bands.py:3-4` vs `src/strategies/bollinger_bands.py:55-72,126-129` e `tcc2/overleaf/chapters/05-metodologia.tex:209` (`main.pdf`, p. 54).
- **Fonte confrontada:** `src/strategies/bollinger_bands.py:1-130`.
- **Evidência:**
  - A monografia (`05-metodologia.tex:209` e Tabela 5.2) descreve exatamente o que o método `generate_signal` (`src/strategies/bollinger_bands.py:67-70`) executa:
    > `"compra no rompimento da banda inferior (20 pregões, 2 desvios) com posição zerada e vende a posição inteira no rompimento da banda superior"`
    ```python
    if previous >= lower.iloc[-2] and current < lower.iloc[-1]:
        return 1
    if previous <= upper.iloc[-2] and current > upper.iloc[-1]:
        return -1
    ```
  - Porém, a docstring no topo do arquivo `src/strategies/bollinger_bands.py:3-4` diz o oposto:
    > `Compra quando o preço cruza acima da banda inferior (reversão à média).`  
    > `Vende quando o preço cruza abaixo da banda superior.`
- **Por que o orientador apontaria:** Ao abrir `src/strategies/bollinger_bands.py` (citado em `05-metodologia.tex:209` e na Tabela A.2), a docstring das linhas 3–4 afirma que o sinal ocorre no cruzamento *acima* da banda inferior e *abaixo* da banda superior, enquanto o código das linhas 67–70 (e o texto do TCC) dispara no rompimento *abaixo* da inferior (`current < lower`) e *acima* da superior (`current > upper`).
- **Correção proposta:** O texto da monografia (`05-metodologia.tex:209`) está fiel ao código executado; corrigir a docstring de `src/strategies/bollinger_bands.py:3-4` no repositório para refletir `current < lower` e `current > upper`.

---

### Achado 18 [Médio — Frente D: Texto × resultados] — Na Tabela 6.5 (`06-resultados.tex:125`), a linha `"Discordância tendência vs. reversão"` compara duas definições ligeiramente diferentes entre v1/v2 (`120` e `632`, extraídos de `comparacao_v1_v2.json`) e v3 (`715`, extraído de `comparacao_v1_v2_v3.json`)

- **Onde:** `tcc2/overleaf/chapters/06-resultados.tex:125,203,220` (`main.pdf`, p. 71, 73 e 75, Tabela 6.5).
- **Fonte confrontada:** `tcc2/evidence/04-replay-abril-novembro/dados/auditoria-v2/comparacao_v1_v2.json:346,798` vs `tcc2/evidence/04-replay-abril-novembro/dados/auditoria-v3/comparacao_v1_v2_v3.json:369,866,1282`.
- **Evidência:**
  - Na Tabela 6.5 (`06-resultados.tex:125`):
    > `Unanimidade 5–0 | 635 (83,01%) | 115 (15,13%) | 30 (4,03%)`  
    > `Discordância tendência vs. reversão | 120 (15,69%) | 632 (83,16%) | 715 (95,97%)`
  - Em `comparacao_v1_v2.json:346,798`, o campo `"lens_disagreements_trend_vs_reversion"` mede especificamente se o conjunto de votos dos analistas 1 e 2 (tendência) difere do conjunto de votos dos analistas 3 e 4 (reversão), resultando em `120` de `765` (`15,69%`) na v1 e `632` de `760` (`83,16%`) na v2.
  - Já em `comparacao_v1_v2_v3.json:369,866,1282`, o campo `"lens_disagreements"` mede **qualquer não unanimidade 5–0** entre os 5 analistas (`total_asset_days - unanimity_5_0`), valendo `130` (`16,99%`) na v1, `645` (`84,87%`) na v2 e `715` (`95,97%`) na v3 (pois na v3 as 5 lentes são distintas: tendência, *pullback*, reversão, qualidade/regime e risco relativo).
- **Por que o orientador apontaria:** Na coluna `v3` da Tabela 6.5, `30 (4,03%) + 715 (95,97%) = 745 (100,00%)`, enquanto nas colunas `v1` e `v2` a soma dá `635 + 120 = 755 < 765` e `115 + 632 = 747 < 760`. Um leitor atento percebe que a coluna `v3` reporta o complemento de `Unanimidade 5–0` (divergência entre quaisquer das 5 lentes), enquanto `v1` e `v2` reportam a divergência restrita aos pares `1–2` vs `3–4`. (Adicionalmente, em `comparacao_v1_v2_v3.json:805-806`, as duas vendas de `PETR4` da v2 em `15/09` e `15/10` aparecem rotuladas sob a chave `"trim_on_strength_executed"`, embora na v2 a regra executada tenha sido `Trim-to-Fund`, como registrado em `comparacao_v1_v2.json:743` e corretamente descrito no texto em `06-resultados.tex:199,216`).
- **Correção proposta:** No rótulo da linha da Tabela 6.5 (`06-resultados.tex:125`) ou na nota da tabela, explicitar: `"Discordância entre lentes (tendência vs. reversão em v1/v2; entre as 5 lentes em v3)"`.

---

### Achado 19 [Médio — Frente F: Entrega] — `tcc2/overleaf/ficha.pdf` (p. 2 do `main.pdf`) é a página de instruções do template da biblioteca

- **Onde:** `tcc2/overleaf/ficha.pdf` (`main.pdf`, p. 2) e `tcc2/LEIA-ME.md:72`.
- **Fonte confrontada:** Leitura direta de `tcc2/overleaf/ficha.pdf`.
- **Evidência:**
  - `ficha.pdf` (incluído na página 2 do `main.pdf` via `\includepdf{ficha.pdf}` em `eic-bcc-tcc.cls:461`) exibe as instruções do modelo:
    > `"Após a apresentação do TCC e de ter efetuado todas as correções com a anuência do(a) orientador(a), deve-se enviar a solicitação de ficha catalográfica por meio de chamado para a biblioteca... Obtida a ficha, substitua o arquivo ficha.pdf pela recebida da biblioteca para incluir na seu texto."`
- **Por que o orientador apontaria:** Para a submissão pré-banca, o próprio texto do modelo explica que a ficha só é emitida pela biblioteca após a apresentação e as correções pós-banca (`tcc2/LEIA-ME.md:72`), mas convém registrar que a página 2 ainda contém o *placeholder* institucional.
- **Correção proposta:** Manter para a revisão pré-banca e substituir `tcc2/overleaf/ficha.pdf` após a defesa, antes do depósito final.

---

### Achado 20 [Médio — Frente E: Consistência interna e escrita] — Permanência de dois intensificadores vagos (`claramente` e `fortemente`) vedados por `tcc2/WRITING_RULES.md`

- **Onde:** `tcc2/overleaf/chapters/06-resultados.tex:54` (`main.pdf`, p. 65, página numerada 53) e `tcc2/overleaf/chapters/07-conclusao.tex:32` (`main.pdf`, p. 81, página numerada 69).
- **Fonte confrontada:** `tcc2/WRITING_RULES.md:30-31` (`"Sem linguagem inflada: evitar 'muito importante', 'extremamente', 'claramente', 'obviamente', 'naturalmente', 'fortemente'"`).
- **Evidência:**
  - `06-resultados.tex:54`:
    > `"Apenas a Bollinger 20/2 teve retorno claramente positivo (+4,89%); a v3 terminou praticamente no zero a zero (+0,07%)."`
  - `07-conclusao.tex:32`:
    > `"Ainda assim, a diferença de patrimônio final entre v1 (R$ 82.178,71; -17,82%) e v3 (R$ 100.067,36; +0,07%) indica que o comportamento da carteira dependeu fortemente da composição do comitê e das regras determinísticas aplicadas à proposta do gestor."`
- **Por que o orientador apontaria:** Além de constarem literalmente na lista de termos vedados de `tcc2/WRITING_RULES.md:30-31`, afirmar na Conclusão que o comportamento `"dependeu fortemente"` com base em realizações únicas ($R=1$) com temperatura $1{,}0$ e $p_{\text{Holm}} = 1{,}000$ enfraquece a cautela metodológica mantida no restante do capítulo.
- **Correção proposta:** Em `06-resultados.tex:54`, substituir `"retorno claramente positivo (+4,89%)"` por `"retorno positivo acima de 1% (+4,89%)"`; em `07-conclusao.tex:32`, substituir `"dependeu fortemente da composição"` por `"variou de forma expressiva com a composição"`.

---

### Achado 21 [Baixo — Frente E: Consistência interna e escrita] — Três equações numeradas no Capítulo 5 (`eq:met-sortino`, `eq:met-giro`, `eq:met-bootstrap`) possuem `\label`, mas nunca são referenciadas com `\eqref` ou `\ref` no texto

- **Onde:** `tcc2/overleaf/chapters/05-metodologia.tex:236,249,270` (`main.pdf`, p. 56–57).
- **Fonte confrontada:** Cruzamento de todos os 33 `\label{...}` com todas as 41 ocorrências de `\ref{...}` e `\eqref{...}` nos capítulos. (Não há nenhuma referência quebrada nem rótulo duplicado).
- **Evidência:** As Equações (5.4) (`\label{eq:met-sortino}`), (5.5) (`\label{eq:met-giro}`) e (5.6) (`\label{eq:met-bootstrap}`) não são chamadas por `\eqref` em nenhum ponto do texto, ao passo que as Equações (2.1)–(2.7), (5.1)–(5.3) e (5.7) são todas referenciadas.
- **Por que o orientador apontaria:** Detalhe menor de acabamento textual nas referências cruzadas de equações.
- **Correção proposta:** Referenciar `\eqref{eq:met-sortino}`, `\eqref{eq:met-giro}` e `\eqref{eq:met-bootstrap}` nas linhas que as introduzem em `05-metodologia.tex:233,247,268`.

---

### Achado 22 [Baixo — Frente E: Consistência interna e escrita] — Oscilação tipográfica entre itálico e romano nos estrangeirismos `momentum` e `replay`

- **Onde:**
  - `momentum` em romano em `02-fundamentacao.tex:8,28,34,66` vs `\textit{momentum}` em `01-introducao.tex:28,33`, `05-metodologia.tex:93,183,310` e `07-conclusao.tex:19,70`.
  - `\textit{replay}` em itálico na primeira ocorrência de cada capítulo (`01-introducao.tex:10,36`, `03-relacionados.tex:55`, `04-arquitetura.tex:60`, `05-metodologia.tex:12`, `07-conclusao.tex:4`) e `replay` em romano nas ocorrências seguintes.
- **Fonte confrontada:** `tcc2/WRITING_RULES.md:38-45`.
- **Evidência:** Enquanto `replay` segue a convenção de itálico na primeira ocorrência e romano nas seguintes, `momentum` aparece em itálico nos Capítulos 1, 5 e 7 e em romano em todas as quatro ocorrências do Capítulo 2.
- **Por que o orientador apontaria:** Pequena inconsistência de padronização de termos em inglês no Capítulo 2.
- **Correção proposta:** Grafar `\textit{momentum}` nas quatro ocorrências de `02-fundamentacao.tex:8,28,34,66`.

---

### Achado 23 [Baixo — Frente A/B: Grifos nos PDFs] — Trecho de `DeMiguel2009` em `grifos.jsonl` atravessa quebra de página em `DeMiguel2009.pdf`

- **Onde:** `tcc2/verificacao-citacoes/grifos.jsonl:16` e `tcc2/overleaf/referencias/DeMiguel2009.pdf`, p. 2–3 (p. 1916–1917 do periódico).
- **Fonte confrontada:** `DeMiguel2009.pdf`, p. 1–3, e saída de `tcc2/scripts/grifar_referencias.py`.
- **Evidência:** A frase `"We define the naive rule to be one in which a fraction 1/N of wealth is allocated to each of the N assets available for investment at each rebalancing date"` inicia na última linha da p. 2 (`"We define the naive rule to be one in"`) e continua no topo da p. 3 (`"which a fraction 1/N of wealth..."`), embora o PDF `DeMiguel2009.pdf` já possua anotação de destaque (`/Highlight`) aplicada e o resumo na p. 1 sustente integralmente as duas citações no texto (`02-fundamentacao.tex:88` e `05-metodologia.tex:216`).
- **Por que o orientador apontaria:** Não afeta o texto da monografia nem o PDF já grifado, apenas a reexecução automatizada de `grifar_referencias.py` sobre a linha 16 de `grifos.jsonl`.
- **Correção proposta:** Em `grifos.jsonl:16`, usar o trecho contínuo da p. 1 de `DeMiguel2009.pdf`: `"Of the 14 models we evaluate across seven empirical datasets, none is consistently better than the 1/N rule in terms of Sharpe ratio, certainty-equivalent return, or turnover"`.

---

### Achado 24 [Baixo — Frente D: Relatórios auxiliares em `tcc2/agent-reports/`] — Frase imprecisa e `TODO` residual no relatório auxiliar gerado por `tcc2/scripts/metricas_replay.py` (`METRICAS_REPLAY.md:5,37`) e em `MATRIZ_EVIDENCIAS.md:13-15`

- **Onde:** `tcc2/agent-reports/METRICAS_REPLAY.md:5,37`, `tcc2/scripts/metricas_replay.py:302,331-332` e `tcc2/agent-reports/MATRIZ_EVIDENCIAS.md:13-15,33`.
- **Fonte confrontada:** `tcc2/overleaf/chapters/05-metodologia.tex:12-13` e `06-resultados.tex:178-179`.
- **Evidência:**
  - `tcc2/agent-reports/METRICAS_REPLAY.md:5` (gerado por `tcc2/scripts/metricas_replay.py:302`):
    > `"As três versões da Multiagentes foram ajustadas a partir das auditorias desta mesma janela"` (na realidade, a v1 é a configuração inicial pré-especificada; apenas v2 e v3 foram ajustadas após auditar a execução na janela).
  - `tcc2/agent-reports/METRICAS_REPLAY.md:37`: mantém `"TODO(redator): citar Lo (2002)..."`, que já foi cumprido na monografia (`02-fundamentacao.tex:124`, `05-metodologia.tex:231`, `06-resultados.tex:38`).
  - `tcc2/agent-reports/MATRIZ_EVIDENCIAS.md:13-15`: ainda descreve `H_real` na coluna `"Como o TCC 2 usa"` como `"12 pregões da campanha real vs. replay dos mesmos 12 dias"`, versão anterior à correção feita na monografia (`05-metodologia.tex:37-47` e `06-resultados.tex:16-31`, que esclarecem que apenas 4 dos 12 pregões tiveram execução em tempo real).
- **Por que o orientador apontaria:** O script `scripts/preparar_repo_professor.sh` remove `tcc2/agent-reports/` ao publicar `professor/main`, mas os arquivos existem em `origin/main`.
- **Correção proposta:** Atualizar as duas strings em `tcc2/scripts/metricas_replay.py:302,331-332` e a linha de `H_real` em `tcc2/agent-reports/MATRIZ_EVIDENCIAS.md:13-15`.

---

## 5. Cobertura

| Frente de auditoria | Universo total existente | Total efetivamente conferido | Cobertura | O que foi conferido e método aplicado | O que NÃO foi conferido e por quê |
|---|---:|---:|---:|---|---|
| **A. Texto × artigos** | **165** ocorrências de `\cite` / `\citet` / `\citep` (**71** chaves únicas) nos 7 capítulos (0 nos apêndices) | **165 / 165** ocorrências (**71 / 71** PDFs abertos) | **100%** | Todas as 165 ocorrências nos Capítulos 1 a 7 foram confrontadas abrindo os 71 PDFs em `tcc2/overleaf/referencias/<chave>.pdf` e localizando a página e o trecho exato. Os 3 PDFs digitalizados sem camada de texto (`Brock1992.pdf` p. 1–10, `Magdon2004.pdf` p. 1–2 e `Wilder1978.pdf` p. 1–6 e 52–72) foram convertidos em imagem PNG a 150 dpi com `pdftoppm` e lidos visualmente. Todas as linhas de `VERIFICACAO_CITACOES.md` (em especial as marcadas antes como "sustenta em parte" ou "não sustenta") foram reauditadas diretamente nos PDFs. | Nada ficou sem conferência. (Observação conhecida das instruções: `Wooldridge2009.pdf` contém apenas o Cap. 1 da amostra da editora, p. 1–21, que cobre a citação de `02-fundamentacao.tex:151`; `Harris2003.pdf` é o rascunho parcial de 2002 até a p. 93, que cobre os conceitos de *slippage* e impacto de mercado citados em `02-fundamentacao.tex:112`). |
| **B. Referências (`.bib` × PDFs)** | **71** chaves citadas × **71** entradas em `references.bib` × **71** PDFs em `referencias/` | **71 / 71** entradas e PDFs | **100%** | Verificação 1:1 (*case-sensitive*) entre chaves citadas nos `.tex`, entradas em `tcc2/overleaf/references.bib` e arquivos `<chave>.pdf` em `tcc2/overleaf/referencias/` (0 faltantes, 0 extras entre PDFs). Confronto de autores, título, ano, veículo, volume, número, páginas, DOI, edição, editora e status *preprint* vs publicado para todas as 71 entradas, além do tamanho individual dos 71 PDFs. | Nada ficou sem conferência. |
| **C. Texto × código** | **170** referências a caminhos/símbolos de código nos capítulos + **22** linhas da Tabela A.2 + todas as fórmulas e regras descritas | **170 / 170** referências e **22 / 22** linhas da Tabela A.2 | **100%** | Leitura direta e confronto linha a linha de: `src/indicators/{simple,compound}.py`, `src/data/transformer.py` (8 indicadores e 17 colunas da Tabela 4.1), `src/backtesting/metrics.py` (Sharpe, Sortino, *drawdown*, retorno anualizado, volatilidade, Calmar), `src/experiments/h2_evaluation.py` (*moving block bootstrap* $B=2.000$, $l=5$, semente 42, Holm-Bonferroni), `src/strategies/{buy_and_hold,equal_weight,min_variance,sma_crossover,bollinger_bands}.py`, `dashboard/{multiasset_radar,wallet_manager_api,auction_orders,daily_cycle,rule_portfolios,manual_portfolio_api,dividends_api,market_base_api,budget_store,call_Trace_store,price_loader,prompts_store}.py` e `scripts/{continuous_replay,continuous_replay_v2,continuous_replay_v3,audit_continuous_replay_v1,compare_continuous_replay_v1_v2,compare_continuous_replay_v1_v2_v3,verify_continuous_replay_parity}.py`. | Nada ficou sem conferência. |
| **D. Texto × resultados** | **~280** valores numéricos no Resumo, Abstract, Caps. 1, 4, 5, 6, 7 e Apêndices (8 tabelas de resultados, 3 figuras de séries e texto) | **100% dos números** + reexecução dos 2 geradores em *worktree* isolada | **100%** | Todos os números de patrimônio final, retorno total/anualizado, volatilidade, Sharpe, Sortino, *drawdown* máximo, datas de pico/vale, durações, contagens de operações/compras/vendas, saídas totais, custos em R\$, giro, caixa médio/final, proventos pagos e a receber, contrastes $\hat{\Delta}$, intervalos $[L_{95}; U_{95}]$, $p$ bruto e $p_{\text{Holm}}$, placares `5-0`/`4-1`/`3-2`, RSIs e *gaps* médios, intervenções do compilador, chamadas HTTP, *tokens*, custos em US\$, CDI acumulado (8,33%), contagens da busca sistemática, dois pilotos de 5 pregões, paridade ($|E|=1.519$, snapshot $2.649$, 4 sessões em tempo real de 12) e série prospectiva de 23 pregões foram recalculados a partir dos CSVs/JSONs brutos em `tcc2/evidence/`. Os scripts `metricas_replay.py` e `bootstrap_replay.py` foram executados em *worktree* isolada (depois removida), passando em todos os *asserts* com `git diff` vazio. | Nada ficou sem conferência. |
| **E. Consistência interna e escrita** | **7** capítulos + `main.tex` + `apendices.tex` (**33** `\label`, **41** `\ref`/`\eqref`, **8** figuras, **11** tabelas) | **100% do texto** (104 páginas do `main.pdf`) | **100%** | Verificação de consistência de datas, pregões (153, 152, 149, 23, 5, 12, 4), ativos, modelo (`gemini-2.5-flash`, corte jan./2025, temperatura 1,0), versões v1/v2/v3, custos (`3,25 bps` + `2 bps`), $B=2.000$, $l=5$, todas as referências cruzadas `\ref`/`\eqref`, siglas, termos em inglês e conformidade com `tcc2/WRITING_RULES.md`. | Nada ficou sem conferência. |
| **F. Entrega (3 pedidos)** | Compilação LaTeX (`main.pdf`), pacote `export_overleaf.py --sem-referencias`, tamanhos dos PDFs e estado do Git (`HEAD`, `origin/main`, `professor/main`) | **100% dos itens** | **100%** | Compilação limpa (`pdflatex` + `bibtex` + `pdflatex` + `pdflatex`) em pasta temporária + `check_build.py` (6/6 verificações `ok`), comparação página a página (104/104 páginas) entre o `main.pdf` commitado e o recompilado, execução e compilação isolada do pacote `export_overleaf.py --sem-referencias` (`tcc2-overleaf.zip`, 23 arquivos, 0,4 MB, `check_build.py` 6/6 `ok`), inspeção dos 71 PDFs (< 50 MB) e auditoria de versionamento em `HEAD`, `origin/main` e `professor/main`. | Nada ficou sem conferência. |

### Resumo da classificação das 165 ocorrências de citação (Frente A)

- **Sustenta integralmente:** **158 / 165** ocorrências (incluindo todas as citações verificadas nos 3 PDFs digitalizados `Wilder1978.pdf`, `Magdon2004.pdf` e a citação corrigida de `Brock1992.pdf` em `02-fundamentacao.tex:20`, bem como `Bollinger2001`, `Appel2005`, `Fama1970`, `Fama1991`, `Lo2004`, `Kahneman1979`, `Shefrin1985`, `Odean1998`, `BarberisThaler2005`, `Markowitz1952`, `DeMiguel2009`, `FamaFrench1993`, `FamaFrench2015`, `Harris2003`, `AlmgrenChriss2001`, `Kissell2013`, `Sharpe1966`, `Sharpe1994`, `Lo2002`, `Rockafellar2000`, `Kunsch1989`, `Politis1994`, `LedoitWolf2008`, `Holm1979`, `White2000`, `Hansen2005`, `Bailey2014`, `Bailey2017`, `Harvey2016`, `Brown1995`, `Elton1996`, `Wooldridge2009`, `Vaswani2017`, `Brown2020`, `Ouyang2022`, `Wei2022`, `Yao2023`, `Wang2023`, `Shinn2023`, `Park2023`, `Wooldridge2009_mas`, `Du2024`, `Fischer2018`, `Krauss2017`, `Sezer2020`, `Gu2020`, `Moody2001`, `Jiang2017`, `Theate2021`, `SuttonBarto2018`, `Liu2020`, `Wu2023`, `Yang2023`, `LopezLira2023`, `Nie2024`, `Li2024`, `Xing2024`, `FINSABER2026`, `FinMem2024`, `FinAgent2024`, `FinCon2024`, `StockAgent2024`, `MarketSenseAI2025`, `AlphaAgents2025`, `Smit2024`, `DecisionHoldout2026`, `LiveTradeBench2025`, `TradeTrap2025`, `FinLakeBench2026`, `LLMLeakageSurvey2026`, `Golchin2024`, `Glasserman2023`, `GeminiModelCard2026` e `BCBCDI2026`).
- **Atribuição errada / imprecisa:** **1 / 165** ocorrência — `Brock1992` em `05-metodologia.tex:205` (atribui o par de janelas 50 e 200 pregões a `Brock1992` — **Achado 5**).
- **Extrapolação / distorção:** **2 / 165** ocorrências — `Xia2026` em `03-relacionados.tex:33` (chama a coorte inicial auditada `n=19` de `"grupo de estudos mais antigos"` contrariando aviso explícito do artigo e trata todos os 185 estudos como agentes em circuito fechado — **Achado 4**) e `Wang2026beta` em `02-fundamentacao.tex:102` (refere-se à regressão de 4 fatores de Carhart usada por `Wang2026beta` como `"essa decomposição"` logo após descrever os modelos de 3 e 5 fatores de Fama-French — **Achado 12**).
- **Sustenta em parte (omissão de detalhe relevante da fonte):** **4 / 165** ocorrências — `Clarke2006` em `02-fundamentacao.tex:80` (omite que a versão *long-only* de `Clarke2006` impõe teto de 3% por ação — **Achado 13**), `TradingAgents2024` em `03-relacionados.tex:42` e `85` (diz `"ações norte-americanas"` sem explicitar que os resultados reportados cobrem apenas 3 ações: `AAPL`, `GOOGL`, `AMZN` — **Achado 14**) e `Sortino1994` em `05-metodologia.tex:233` (adaptação discreta diária com momento parcial inferior sobre os $n$ pregões — **Achado 15**).

---

## 6. Itens de relatórios anteriores ainda abertos

Após concluir toda a auditoria de forma independente, foram consultados os relatórios anteriores em `tcc2/agent-reports/` (`REVISAO_GERAL_TEXTO.md`, `REVISAO_GERAL_TEXTO - NEON.md`, `REVISAO_GERAL_TEXTO - OPUS.md`, `PENDENCIAS_EXPERIMENTAIS.md` e `MATRIZ_EVIDENCIAS.md`). A grande maioria dos problemas apontados naquelas revisões já foi corrigida nos commits recentes (`81a1092..3f8f95a`). Os únicos itens levantados anteriormente que **continuam abertos** no estado atual de `HEAD` (`3f8f95a`) são:

1. **Padronização de caixa alta/mista dos títulos de seção no Sumário** (apontado em `REVISAO_GERAL_TEXTO.md`, seção `"Quebras de layout no PDF"`): as seções dos Capítulos 2 e 3 continuam em `CAIXA ALTA` no Sumário (`main.pdf` p. 12), enquanto as seções dos Capítulos 1, 4, 5, 6 e 7 estão em `Caixa Mista` (**Achado 8** deste relatório).
2. **Omissão do retorno da versão intermediária `v2` (`-14,26%`) no Resumo e no Abstract** (apontado em `REVISAO_GERAL_TEXTO - OPUS.md`, item `C0-04`, e `REVISAO_GERAL_TEXTO - NEON.md`, item 20): `tcc2/overleaf/main.tex:56` e `61` mencionam que a estratégia foi avaliada em três versões (`v1`, `v2` e `v3`), mas reportam apenas o resultado da `v1` (`-17,82%`) e da `v3` (`+0,07%`), omitindo a `v2` (`-14,26%`).
3. **Declaração de uso de inteligência artificial na elaboração do TCC no Capítulo 1** (apontado em `REVISAO_GERAL_TEXTO.md` §3.1, `REVISAO_GERAL_TEXTO - OPUS.md` item `C1-02` e `REVISAO_GERAL_TEXTO - NEON.md` item 13, com base na Seção 2.5 do manual de TCC do BCC/CEFET-RJ): ainda não consta em `01-introducao.tex` (decisão editorial do autor com o orientador).
4. **Nota explicativa na Tabela 6.4 (`bootstrap-replay.tex`) sobre diferenças de `0,01` por arredondamento em $\hat{\Delta}$** (apontado em `REVISAO_GERAL_TEXTO - OPUS.md` item `C6-05` e `REVISAO_GERAL_TEXTO - NEON.md` item 15): em 9 dos 16 contrastes da Tabela 6.4, $\hat{\Delta}$ difere em `0,01` da subtração direta dos Sharpes arredondados da Tabela 6.2 porque $\hat{\Delta}$ é calculado em ponto flutuante antes do arredondamento para duas casas decimais (por exemplo, `v3` vs `SMA 50/200`: $0{,}086 - (-1{,}417) = +1{,}504 \to +1{,}50$, enquanto $0{,}09 - (-1{,}42) = +1{,}51$).
5. **Dois advérbios intensificadores vagos (`claramente` e `fortemente`) vedados por `tcc2/WRITING_RULES.md`** (apontado em `REVISAO_GERAL_TEXTO.md` §3.7 e `REVISAO_GERAL_TEXTO - OPUS.md` item `C7-03`): permanecem em `06-resultados.tex:54` e `07-conclusao.tex:32` (**Achado 20** deste relatório).
6. **Campo `editor` ausente na entrada `@incollection` de `BarberisThaler2005`** (apontado em `REVISAO_GERAL_TEXTO.md` §2 para a antiga chave `Thaler1993`): a chave foi atualizada para `BarberisThaler2005`, mas o campo `editor = {Thaler, Richard H.}` continuou ausente em `tcc2/overleaf/references.bib:28-36` (**Achado 16** deste relatório).
7. **Texto desatualizado nos relatórios auxiliares `tcc2/agent-reports/METRICAS_REPLAY.md:5,37` e `MATRIZ_EVIDENCIAS.md:13-15,33`** (apontado em `REVISAO_GERAL_TEXTO.md` §3.7): permanecem com o `TODO(redator): citar Lo (2002)` e a descrição antiga de `H_real` (**Achado 24** deste relatório).
