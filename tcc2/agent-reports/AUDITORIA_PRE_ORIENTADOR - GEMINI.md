# Auditoria Pré-Orientador — TCC Hedge-Fund-Lab

## 1. Cabeçalho

- **Auditor:** `GEMINI`
- **Data:** `2026-11-21`
- **Hashes conferidos após `git fetch`:**
  - `HEAD`: `3f8f95a80acff77df24f6edf83508ff61b5395ba`
  - `origin/main`: `3f8f95a80acff77df24f6edf83508ff61b5395ba` (**igual a `HEAD`**)
  - `professor/main`: `0dce37893d166ee845ace967babdf78cf97f97d0` (**hash distinto de `HEAD`**, pois `scripts/preparar_repo_professor.sh` reescreve o histórico para remover `.obsidian/`, `AGENTS.md`, `tcc2/agent-reports/` e o próprio script ao publicar em `cefet-rj-dal-members/tcc-lucas-matheus`; a comparação de árvore confirmou conteúdo idêntico a `HEAD` em `src/`, `scripts/`, `dashboard/`, `docs/`, `reports/`, `tcc2/overleaf/`, `tcc2/evidence/` e `tcc2/scripts/`).
  - **Estado da árvore de trabalho local:** há alterações **não commitadas nem enviadas** em `tcc2/LEIA-ME.md`, `tcc2/scripts/grifar_referencias.py` e movimentação de `tcc2/overleaf/referencias/VERIFICACAO_CITACOES.md` e `tcc2/overleaf/referencias/grifos.jsonl` para `tcc2/verificacao-citacoes/`.
- **Veredito:** **Pronto para enviar ao orientador: não.**

---

## 2. Checklist do orientador

| # | Pedido do orientador | Status | Evidência objetiva |
|---|---|---|---|
| 1 | Pasta de referências do Overleaf (`references`) com os PDFs de **todos** os artigos citados | **Não atendido plenamente** | As 71 chaves citadas têm correspondência 1:1 com 71 entradas em `tcc2/overleaf/references.bib` e 71 PDFs na pasta, todos abaixo do limite de 50 MB do Overleaf (maior: `SuttonBarto2018.pdf`, 31,24 MB). Contudo: (a) a pasta chama-se `referencias`, e não `references` (e `tcc2/scripts/export_overleaf.py` mantém `referencias`); (b) em `HEAD`, `origin/main` e `professor/main`, a pasta ainda contém dois artefatos internos de verificação por LLM (`VERIFICACAO_CITACOES.md`, com "Revisão dos autores pendente", e `grifos.jsonl`); (c) `Harris2003.pdf` é um rascunho de 2002 (113 p.) e `FinMem2024.pdf` é um preprint de 22 p. quando o `.bib` cita um resumo AAAI de 3 p., além de outros 7 PDFs de preprint para entradas que citam periódico/anais publicados (achados A-01, A-03 e A-08). |
| 2 | GitHub com o código e os resultados mais recentes | **Atendido com ressalvas** | Todos os caminhos citados na Tabela A.2 e nos capítulos (94 caminhos distintos) e os arquivos de evidência em `tcc2/evidence/` estão versionados em `HEAD`, `origin/main` e `professor/main`. A reexecução de `tcc2/scripts/metricas_replay.py` e `tcc2/scripts/bootstrap_replay.py` em worktree isolado de `HEAD` passou todos os `assert` internos com zero diferença em relação a `chapters/tabelas/*.tex`, `figures/replay-*.tex`, `figures/replay-series.csv`, `METRICAS_REPLAY.md` e `BOOTSTRAP_REPLAY.md`. Ressalvas: há 4 alterações locais fora de `main` e caminhos absolutos pessoais/de agente (`C:/Users/LUCAS/...` e `C:/Users/LUCAS/.codex/worktrees/b507/...`) hardcoded nos scripts do replay e em `manifest.json` (achados A-01 e A-10). |
| 3 | Todo o material atualizado no branch `main` | **Não atendido** | Embora `HEAD == origin/main`, o `main.pdf` versionado reproduza 100% do fonte compilado (104/104 páginas sem diferença textual; `check_build.py` 6/6 aprovado) e `export_overleaf.py --sem-referencias` gere pacote compilável (23 arquivos, 0,4 MB, `check_build.py` aprovado), o branch `main` (e `professor/main`) ainda não recebeu a limpeza local de `tcc2/overleaf/referencias/`, mantém `% TODO(Scopus)` e `% TODO(triagem)` em `03-relacionados.tex:7-8`, mantém revisão humana pendente na busca sistemática e acumula erros factuais no texto frente a PDFs, código e CSVs (achados A-01 a A-10). |

---

## 3. Bloqueadores

Três achados impedem o envio imediato ao orientador por atingirem diretamente a entrega exigida, a integridade metodológica da revisão da literatura e a fidelidade do acervo de PDFs:

1. **A-01 — Artefatos internos de conferência por LLM ainda dentro de `tcc2/overleaf/referencias/` no `HEAD`, `origin/main` e `professor/main`, além do nome da pasta divergente (`referencias` vs. `references`):** o orientador encontrará `VERIFICACAO_CITACOES.md` (declarando revisão dos autores pendente após conferência por LLMs) e `grifos.jsonl` dentro da pasta de referências no branch `main` entregue, porque a movimentação para `tcc2/verificacao-citacoes/` está apenas local, sem commit nem push.
2. **A-02 — Revisão sistemática do Cap. 3 relatada como concluída, mas triada por LLM com revisão humana pendente e contagem imprecisa na string secundária:** o próprio `tcc2/evidence/08-busca-sistematica/README.md` (presente em `professor/main`) registra triagem feita por Claude Haiku, 80 casos marcados `"dúvida"` na busca principal, 74/429 itens do OpenAlex decididos só pelo título e **"Pendente: revisão dos autores"**, além de comentários `% TODO` deixados em `03-relacionados.tex:7-8`. Na string secundária, o texto omite o filtro de fonte revisada e deduplicação, apresentando 74 incluídos diretamente sobre 84 + 295 retornados.
3. **A-03 — PDFs no acervo incompatíveis com a obra citada em `Harris2003` e `FinMem2024`:** `Harris2003.pdf` não é o livro publicado em 2003 (Oxford University Press), mas um rascunho de março de 2002 de 113 páginas; `FinMem2024.pdf` é o preprint `arXiv:2311.13743v2` de 22 páginas (dez. 2023), enquanto `references.bib` cita o resumo de 3 páginas dos *AAAI Symposium Series* (pp. 595–597, 2024).

---

## 4. Achados

### Bloqueadores

#### A-01 — Pasta de referências no `main` contém arquivos internos de verificação por LLM e diverge do nome pedido (`references`)
- **Severidade:** Bloqueador
- **Onde:** `tcc2/overleaf/referencias/` (em `HEAD`, `origin/main` e `professor/main`), `tcc2/scripts/export_overleaf.py:24` (não altera `main.pdf`, afeta o pacote Overleaf e os repositórios Git)
- **Fonte confrontada:** `git ls-tree --name-only HEAD:tcc2/overleaf/referencias`, `git ls-tree --name-only professor/main:tcc2/overleaf/referencias`, `git status --short`, `tcc2/scripts/export_overleaf.py:24`
- **Evidência:**
  - Árvore commitada em `HEAD`, `origin/main` e `professor/main`: `total=73, non_pdf=['VERIFICACAO_CITACOES.md', 'grifos.jsonl']`.
  - Árvore de trabalho local (`git status --short`): `RM tcc2/overleaf/referencias/VERIFICACAO_CITACOES.md -> tcc2/verificacao-citacoes/VERIFICACAO_CITACOES.md` e `R tcc2/overleaf/referencias/grifos.jsonl -> tcc2/verificacao-citacoes/grifos.jsonl` (não commitados).
  - `tcc2/scripts/export_overleaf.py:24`: `if rel.parts[0] == "referencias" and sem_refs:` — o pacote zip gerado sem a flag exporta a pasta como `referencias/`, e não `references/`.
- **Por que o orientador apontaria:** O orientador exigiu explicitamente uma pasta `references` no Overleaf contendo os PDFs de todos os artigos citados e todo o material atualizado no branch `main`. Encontrar um relatório interno de verificação feita por LLMs com pendência de revisão humana dentro da pasta de referências (tanto no GitHub quanto no zip do Overleaf) compromete a credibilidade da entrega, além de descumprir o nome de pasta solicitado.
- **Correção proposta:** (1) Concluir e commitar a retirada de `VERIFICACAO_CITACOES.md` e `grifos.jsonl` de `tcc2/overleaf/referencias/` (ou removê-los também da exportação ao repositório do orientador); (2) renomear `tcc2/overleaf/referencias/` para `tcc2/overleaf/references/` (atualizando `tcc2/scripts/export_overleaf.py`, `tcc2/scripts/grifar_referencias.py` e `tcc2/LEIA-ME.md`) ou exportar a pasta já sob o nome `references/` no pacote do Overleaf; (3) atualizar `origin/main` e republicar `professor/main`.

#### A-02 — Busca sistemática do Cap. 3 relatada como concluída apesar de triagem por LLM com revisão humana pendente, comentários `% TODO` e contagem omitida na string secundária
- **Severidade:** Bloqueador
- **Onde:** `tcc2/overleaf/chapters/03-relacionados.tex:7-9` (`main.pdf`: PDF p. 26 / p. 12)
- **Fonte confrontada:** `tcc2/evidence/08-busca-sistematica/README.md:81-84, 105-112`
- **Evidência:**
  - Texto (`03-relacionados.tex:7-9`):
    > `% TODO(Scopus): opcional; se o acesso CAFe voltar, incluir data e números da Scopus (strings no README).`
    > `% TODO(triagem): revisão dos autores pendente, a começar pelos casos marcados "dúvida" (52 no arXiv, 28 no OpenAlex).`
    > `No arXiv, 160 dos 474 resultados atenderam aos critérios na triagem por título e resumo. [...] Uma segunda string, sobre viés de antecipação e contaminação de LLMs em tarefas financeiras, retornou 84 trabalhos no arXiv e 295 no OpenAlex, dos quais 74 atenderam aos critérios.`
  - Fonte (`tcc2/evidence/08-busca-sistematica/README.md:84, 105-112`):
    > `| Secundária | 295 | 100 | 22 | 78 | 20 | 2 | 56 |`
    > `A triagem por título e resumo foi feita em 19/11/2026 com modelos de linguagem (Claude Haiku), em lotes, seguindo os critérios fixos de CRITERIOS.md, e conferida por amostragem. Na dúvida entre incluir e excluir, a regra foi incluir e marcar "dúvida" no motivo (52 casos na principal do arXiv e 28 na do OpenAlex). No OpenAlex, 74 dos 429 trabalhos triados não têm resumo na base; foram decididos pelo título. **Pendente:** revisão dos autores, começando pelos itens marcados "dúvida" e pelos incluídos que forem discutidos no texto.`
- **Por que o orientador apontaria:** O `README.md` de `08-busca-sistematica/` está versionado no próprio `professor/main`. O orientador verá que os números publicados no Cap. 3 como triagem sistemática foram gerados automaticamente por um LLM sem revisão humana concluída (com 80 casos em dúvida na busca principal, 29 na secundária e 74 itens sem resumo no OpenAlex julgados só pelo título) — fato omitido do texto e confessado apenas em comentário `% TODO`. Além disso, para a string secundária, omitir o filtro de fonte revisada e deduplicação no OpenAlex (295 → 100 revisados → 22 já no arXiv → 78 triados; 54/84 + 20/78 = 74/162 triados) faz o texto sugerir 74 incluídos em 379 trabalhos, distorcendo a taxa de inclusão.
- **Correção proposta:** (1) Concluir a revisão humana pelos autores de todos os itens marcados `"dúvida"` e dos registros sem resumo no OpenAlex antes de entregar a versão final, atualizando as tabelas em `08-busca-sistematica/` e os números do Cap. 3; (2) remover os comentários `% TODO` de `03-relacionados.tex:7-8`; (3) explicitar no texto se houve triagem assistida com revisão humana e corrigir a frase da string secundária:
  ```latex
  Uma segunda string, sobre viés de antecipação e contaminação de LLMs em tarefas financeiras, retornou 84 trabalhos no arXiv (54 incluídos) e 295 no OpenAlex; neste último, 100 tinham fonte principal revisada e, descontados 22 já recuperados no arXiv, 20 dos 78 triados atenderam aos critérios, totalizando 74 trabalhos incluídos.
  ```

#### A-03 — PDFs no acervo incompatíveis com a obra/edição citada no `.bib`: `Harris2003` (rascunho de 2002) e `FinMem2024` (preprint de 22 p. vs. resumo AAAI de 3 p.)
- **Severidade:** Bloqueador
- **Onde:** `tcc2/overleaf/references.bib:340-346` (`main.pdf`: PDF p. 87 / p. 73) e `tcc2/overleaf/references.bib:500-508` (`main.pdf`: PDF p. 91 / p. 77); citações em `02-fundamentacao.tex:130` (PDF p. 24 / p. 10), `03-relacionados.tex:38, 79` (PDF p. 29 / p. 15 e p. 33 / p. 19)
- **Fonte confrontada:** `tcc2/overleaf/referencias/Harris2003.pdf` (p. 1, 113 p. totais) e `tcc2/overleaf/referencias/FinMem2024.pdf` (p. 1, 22 p. totais)
- **Evidência:**
  - `.bib` (`references.bib:340-346`): `@book{Harris2003, title = {Trading and Exchanges: Market Microstructure for Practitioners}, author = {Harris, Larry}, publisher = {Oxford University Press}, address = {New York}, year = {2003}}`.
  - PDF (`Harris2003.pdf`, p. 1): `Professor Larry Harris Trading and Exchanges Draft Copy [...] March 5, 2002 Draft Forthcoming Oxford University Press Fall 2002 ©2002 Oxford University Press Draft: March 1, 2002` (113 páginas — rascunho/sumário parcial, não o livro publicado de 2003).
  - `.bib` (`references.bib:500-508`): `booktitle = {Proceedings of the AAAI Symposium Series}, volume = {3}, pages = {595--597}, year = {2024}, doi = {10.1609/aaaiss.v3i1.31290}`.
  - PDF (`FinMem2024.pdf`, p. 1): `arXiv:2311.13743v2 [q-fin.CP] 3 Dec 2023` (22 páginas — versão estendida, e não o resumo de 3 páginas `pp. 595--597` citado no `.bib`).
- **Por que o orientador apontaria:** O orientador pediu os PDFs de todas as obras citadas justamente para confrontar o texto contra a fonte. Em `Harris2003`, o arquivo entregue é um rascunho preliminar de outro ano com menos de um quinto do livro citado. Em `FinMem2024`, a referência bibliográfica aponta para um *extended abstract* de 3 páginas, mas o PDF na pasta é o preprint de 22 páginas de onde vêm os detalhes arquiteturais descritos no texto.
- **Correção proposta:** Substituir `Harris2003.pdf` pela cópia da edição publicada de 2003 (ou pelo capítulo correspondente da edição publicada, declarando a limitação como no caso de `Wooldridge2009`); para `FinMem2024`, alinhar entrada e PDF — ou obter o PDF publicado da AAAI (`pp. 595--597`) e citar também o preprint se o conteúdo detalhado vier dele, ou citar explicitamente o preprint estendido (`arXiv:2311.13743`) com nota de versão resumida publicada nos *AAAI Symposium Series* (2024).

---

### Altos

#### A-04 — Erro factual na Tabela 3.1: marca ausência de custos explícitos para `StockAgent2024`, mas o artigo define custos de transação na Seção 4.1.2
- **Severidade:** Alto
- **Onde:** `tcc2/overleaf/chapters/03-relacionados.tex:87` (`main.pdf`: PDF p. 33 / p. 19, Tabela 3.1)
- **Fonte confrontada:** `tcc2/overleaf/referencias/StockAgent2024.pdf`, p. 7 (Seção 4.1.2)
- **Evidência:**
  - Texto (`03-relacionados.tex:87`, coluna *Custos explícitos*): `\citet{StockAgent2024} & Mercado simulado, ações anonimizadas & Sim (até 200 agentes) & --- & Parcial (anonimização) & --- & Não (estudo comportamental) \\` (a nota da Tabela 3.1 na linha 70 define `---` como *"não identificado no texto consultado"*).
  - Fonte (`StockAgent2024.pdf`, p. 7, Seção 4.1.2):
    > `• Transaction Cost: We set the transaction stamp tax according to the rules of the American stock market. We put the transaction fee of each Agent in purchasing shares to 0.005 currency units per share, the minimum transaction fee of each transaction is 1 currency unit, and the maximum transaction fee is 5.95 currency units.`
- **Por que o orientador apontaria:** É um erro factual direto verificável em segundos ao buscar `Transaction Cost` no PDF que está na própria pasta de referências; além disso, reforça indevidamente a narrativa de que quase nenhum trabalho concorrente modela custos.
- **Correção proposta:** Alterar a célula de custos em `03-relacionados.tex:87`:
  ```latex
  \citet{StockAgent2024} & Mercado simulado, ações anonimizadas & Sim (até 200 agentes) & Sim (imposto e taxa de 0,005/ação, mín.\ 1 e máx.\ 5,95) & Parcial (anonimização) & --- & Não (estudo comportamental) \\
  ```

#### A-05 — Erro factual sobre o acompanhamento prospectivo: a carteira Multiagentes não ficou à frente do Buy & Hold de forma contínua até 23/10
- **Severidade:** Alto
- **Onde:** `tcc2/overleaf/chapters/06-resultados.tex:257` (`main.pdf`: PDF p. 78 / p. 64)
- **Fonte confrontada:** `tcc2/evidence/06-operacao-diaria/serie-diaria-20261117/equity_diario.csv` (linhas de `2026-10-14` a `2026-10-26`)
- **Evidência:**
  - Texto (`06-resultados.tex:257`):
    > `Ela esteve à frente do Buy \& Hold até 23/10, com vantagem máxima de R\$~2.265,83 nessa data, mas caiu mais na queda de 26/10 (R\$~84.601,02 contra R\$~86.869,15)...`
  - Fonte (`equity_diario.csv`):
    > `2026-10-14`: Buy & Hold `99835.33`, Multiagentes `99835.33` (empate)
    > `2026-10-15`: Buy & Hold `98344.85`, Multiagentes `98354.62` (+9,77)
    > `2026-10-16`: Buy & Hold `98452.86`, Multiagentes `98481.13` (+28,27)
    > `2026-10-19`: Buy & Hold `97969.27`, Multiagentes `97922.99` (**−46,28**, atrás do Buy & Hold)
    > `2026-10-23`: Buy & Hold `95737.19`, Multiagentes `98003.02` (+2.265,83)
- **Por que o orientador apontaria:** O CSV selado está citado explicitamente no mesmo parágrafo (`tcc2/evidence/06-operacao-diaria/serie-diaria-20261117/`). Ao abrir o arquivo de apenas 24 linhas, o orientador verá imediatamente que em 19/10 a carteira Multiagentes estava abaixo do Buy & Hold.
- **Correção proposta:** Substituir o trecho em `06-resultados.tex:257`:
  ```latex
  Ela esteve à frente do Buy \& Hold na maior parte dos pregões até 23/10 (com exceção do empate na entrada em 14/10 e de 19/10, quando ficou R\$~46,28 atrás), atingindo vantagem máxima de R\$~2.265,83 em 23/10, mas caiu mais na queda de 26/10 (R\$~84.601,02 contra R\$~86.869,15)
  ```

#### A-06 — Erro factual na auditoria da v1: as 27 recomendações de COMPRA para ITUB4 entre 03/09 e 16/10 não foram consecutivas
- **Severidade:** Alto
- **Onde:** `tcc2/overleaf/chapters/06-resultados.tex:185` (`main.pdf`: PDF p. 71 / p. 57)
- **Fonte confrontada:** `tcc2/evidence/04-replay-abril-novembro/dados/auditoria-v1/sinais_e_decisoes.csv` (registros de `ITUB4` entre `2026-09-03` e `2026-10-16`)
- **Evidência:**
  - Texto (`06-resultados.tex:185`):
    > `a ITUB4 recebeu 27 recomendações consecutivas de COMPRA (03/09 a 16/10) sem caixa para executá-las.`
  - Fonte (`sinais_e_decisoes.csv`): entre `2026-09-03` e `2026-10-16` houve **30 pregões**, sendo **27** com `recommendation = COMPRA` e **3** com `recommendation = MANTER` (`2026-09-28`, `2026-09-29` e `2026-10-06`). A maior sequência consecutiva de `COMPRA` foi de **16 pregões** (`2026-09-03` a `2026-09-25`).
- **Por que o orientador apontaria:** Uma contagem simples no CSV de auditoria mostra 30 pregões no intervalo com três interrupções de `MANTER`; chamar 27 em 30 de "consecutivas" é erro objetivo de leitura dos dados.
- **Correção proposta:** Substituir o trecho em `06-resultados.tex:185`:
  ```latex
  a ITUB4 recebeu 27 recomendações de COMPRA em 30 pregões (03/09 a 16/10, com 16 consecutivas de 03/09 a 25/09) sem caixa para executá-las.
  ```

#### A-07 — Contradição interna direta entre Cap. 4 e Cap. 7 sobre ausência de vazamento via fatores de ajuste
- **Severidade:** Alto
- **Onde:** `tcc2/overleaf/chapters/04-arquitetura.tex:61, 103` (`main.pdf`: PDF p. 36 / p. 22 e PDF p. 38 / p. 24) vs. `tcc2/overleaf/chapters/07-conclusao.tex:56` (`main.pdf`: PDF p. 83 / p. 69)
- **Fonte confrontada:** Confronto interno entre capítulos e lógica de `src/agents/features.py` / `scripts/continuous_replay_data.py`
- **Evidência:**
  - Cap. 4 (`04-arquitetura.tex:61`):
    > `Os fatores de ajuste foram adquiridos depois do período e, portanto, não constituem uma representação \textit{point-in-time}; a Seção~\ref{sec:arq-multiativos} mostra que isso não altera os sinais entregues aos agentes.`
  - Cap. 4 (`04-arquitetura.tex:103`):
    > `Por isso, um fator de ajuste posterior, que multiplica igualmente toda a janela de cálculo, não altera os sinais; apenas proventos com data-com dentro da janela, já conhecidos em $t-1$, modificam a série.`
  - Cap. 7 (`07-conclusao.tex:56`):
    > `os fatores de ajuste por proventos foram adquiridos depois do período, e a ausência de vazamento para as \textit{features} não foi demonstrada.`
- **Por que o orientador apontaria:** O texto se desmente entre o Capítulo 4 ("mostra que isso não altera os sinais") e o Capítulo 7 ("a ausência de vazamento para as *features* não foi demonstrada"). Tecnicamente, a invariância de escala protege apenas contra um fator multiplicativo uniforme aplicado posteriormente a toda a janela de cálculo — não prova ausência de revisões retroativas do provedor externo (`yfinance`) sobre eventos ocorridos dentro da janela nem substitui uma série *point-in-time* auditada.
- **Correção proposta:** Harmonizar o Cap. 4 com a cautela do Cap. 7 (e do Cap. 5):
  - Em `04-arquitetura.tex:61`:
    ```latex
    Os fatores de ajuste foram adquiridos depois do período e, portanto, não constituem uma representação \textit{point-in-time}; a Seção~\ref{sec:arq-multiativos} explica por que a invariância à escala das \textit{features} mitiga a multiplicação uniforme por fatores posteriores, embora não substitua uma base \textit{point-in-time} nem demonstre formalmente a ausência de revisões retroativas do provedor.
    ```
  - Em `04-arquitetura.tex:103`:
    ```latex
    Por isso, um fator de ajuste posterior que multiplique igualmente toda a janela de cálculo não altera as razões calculadas; sob a hipótese de ausência de revisões retroativas nos fatores internos à janela, apenas proventos com data-com já conhecida em $t-1$ modificam a série. Como os fatores do \texttt{yfinance} foram adquiridos após o período, essa hipótese não foi verificada empiricamente (Capítulo~\ref{cha:conclusao}, limitações).
    ```

#### A-08 — Incompatibilidade sistemática entre versões citadas no `.bib` e PDFs no acervo (7 preprints em vez da versão publicada, 4 artigos já publicados citados como `arXiv` e anos divergentes)
- **Severidade:** Alto
- **Onde:** `tcc2/overleaf/references.bib` (13 entradas listadas abaixo) e `main.pdf` (Referências, PDF pp. 86–92 / pp. 72–78)
- **Fonte confrontada:** PDFs correspondentes em `tcc2/overleaf/referencias/`, `tcc2/evidence/08-busca-sistematica/README.md:78` e metadados oficiais de periódicos/anais (DOI / ACM / ACL / JFDS)
- **Evidência:**
  1. **Sete entradas citam periódico/anais publicados no `.bib`, mas o PDF em `referencias/` é preprint arXiv/SSRN/working paper** (com ano, paginação e/ou layout distintos da entrada):
     - `Bailey2017` (`references.bib:231-240`, *J. Comput. Finance*, v. 20, n. 4, pp. 39–69, 2017) vs. `Bailey2017.pdf` (SSRN working paper, *"February 27, 2015"*, 34 p.).
     - `Hansen2005` (`references.bib:286-295`, *JBES*, v. 23, n. 4, pp. 365–380, 2005) vs. `Hansen2005.pdf` (Stanford Working Paper, *"April 2005"*, 43 p.).
     - `Theate2021` (`references.bib:404-412`, *Expert Systems with Applications*, v. 173, 114632, 2021) vs. `Theate2021.pdf` (`arXiv:2004.06627v3`, *"9 Oct 2020"*, 19 p.).
     - `Sezer2020` (`references.bib:457-465`, *Applied Soft Computing*, v. 90, 106181, 2020) vs. `Sezer2020.pdf` (`arXiv:1911.13288v1`, *"29 Nov 2019"*, 63 p.).
     - `LopezLira2023` (`references.bib:478-487`, *J. Financial Economics*, v. 184, 104335, **2026**) vs. `LopezLira2023.pdf` (`arXiv:2304.07619v6`, *"28 Oct 2025"*, 142 p.; além de a chave manter `2023` enquanto a entrada cita `2026`).
     - `FinAgent2024` (`references.bib:510-517`, *KDD 2024*, pp. 4314–4325, 12 p.) vs. `FinAgent2024.pdf` (`arXiv:2402.18485v3`, *"28 Jun 2024"*, 43 p.).
     - `FINSABER2026` (`references.bib:560-568`, *KDD 2026*, pp. 2711–2722) vs. `FINSABER2026.pdf` (`arXiv:2505.07078v6`, *"26 Jun 2026"*, 15 p.).
  2. **Quatro entradas citadas como `journal = {arXiv}` no `.bib` já possuem publicação revisada por pares** (duas delas com ano do PDF posterior ao ano do `.bib`):
     - `Glasserman2023` (`references.bib:549-558`, `year = {2023}`): publicado em *The Journal of Financial Data Science*, v. 6, n. 1, pp. 25–42 (Winter 2024).
     - `Xing2024` (`references.bib:370-379`, `year = {2024}`): publicado em *ACM Transactions on Management Information Systems (TMIS)*, v. 16, n. 1, Art. 4, pp. 1–24 (2025, DOI `10.1145/3688399`).
     - `FinCoT2025` (`references.bib:381-391`, `year = {2025}`, `note = {Accepted at FinNLP-2025}`): publicado nos anais *Proc. 10th Workshop on FinNLP (EMNLP 2025)*, ACL Anthology (DOI `10.18653/v1/2025.finnlp-2.8`), enquanto o PDF local é `arXiv:2506.16123v5` de **2 Feb 2026**.
     - `StockAgent2024` (`references.bib:528-537`, `year = {2024}`): já publicado na *ACM Transactions on Intelligent Systems and Technology (TIST)* (2026, DOI `10.1145/3844605`) — fato mencionado pelos próprios autores em `tcc2/evidence/08-busca-sistematica/README.md:78` (`ex.: StockAgent na ACM TIST`) — enquanto o PDF local é `arXiv:2407.18957v5` de **23 Jun 2026** em formato de manuscrito ACM.
  3. **Outras duas divergências de ano entre `.bib` e PDF do arXiv:** `FinRL2020` (`references.bib:414-424`, `year = {2020}` vs. PDF `arXiv:2011.09607v2` de *"2 Mar 2022"*) e `TradingAgents2024` (`references.bib:489-498`, `year = {2024}` vs. PDF `arXiv:2412.20138v7` de *"3 Jun 2025"*).
- **Por que o orientador apontaria:** Bancas e orientadores exigem que obras publicadas em periódicos/anais sejam citadas em sua versão revisada por pares, e que o PDF arquivado na pasta de referências corresponda à versão efetivamente consultada e citada (ou declare explicitamente no campo `note` quando o arquivo disponível é o *author's accepted manuscript* / preprint). Manter `StockAgent2024` como `arXiv (2024)` quando o PDF é de junho de 2026 e o próprio `README.md` sabe da publicação na ACM TIST chama atenção imediata.
- **Correção proposta:** (1) Atualizar no `references.bib` as 4 entradas já publicadas (`Glasserman2023`, `Xing2024`, `FinCoT2025`, `StockAgent2024`) para seus veículos revisados por pares (com DOI oficial e, se o PDF mantido for o preprint aberto, incluir `note = {Versão preprint consultada: arXiv:...}`); (2) para os 7 periódicos/anais cujo PDF arquivado é preprint de acesso aberto, substituir pelo PDF da versão publicada via Portal CAPES/CAFe onde disponível ou registrar no `note` a versão preprint consultada; (3) alinhar `year` de `FinRL2020` (v2 de 2022 ou manter 2020 indicando explicitamente o workshop NeurIPS 2020) e `TradingAgents2024` (ou usar `v1` de dez./2024 / atualizar ano para 2025 conforme o PDF `v7`).

#### A-09 — Afirmação inexata sobre o bloqueio de rede (`no_network()`) no cálculo das carteiras de referência nas versões v2 e v3
- **Severidade:** Alto
- **Onde:** `tcc2/overleaf/chapters/04-arquitetura.tex:179` (`main.pdf`: PDF p. 41 / p. 27)
- **Fonte confrontada:** `scripts/continuous_replay_v2.py:1473-1483, 1630-1633` e `scripts/continuous_replay_v3.py:1808-1820, 1977-1980`
- **Evidência:**
  - Texto (`04-arquitetura.tex:179`):
    > `As cinco referências são calculadas integralmente antes do laço de inferência, sem chamadas ao modelo e, nas versões v2 e v3, sob bloqueio de rede:`
  - Código (`scripts/continuous_replay_v2.py:1479, 1630-1633`; estrutura idêntica em `scripts/continuous_replay_v3.py:1814, 1977-1980`):
    ```python
    def _run():
        ...
        references(root, m, assets, days)
        if references_only:
            ...
        for day in days:
            ...
    if offline or references_only:
        with no_network():
            return _run()
    return _run()
    ```
- **Por que o orientador apontaria:** O código não encapsula `references(...)` em `with no_network():` durante uma execução `--live` (quando as referências rodam antes do laço de inferência). O bloqueio de rede só é acionado quando o script é invocado com `--offline` ou `--references-only` (e, separadamente, em `preflight()`). O texto descreve uma garantia arquitetural incondicional que no código depende de o operador ter disparado `--references-only` como etapa separada antes de `--live`.
- **Correção proposta:** Ajustar o trecho em `04-arquitetura.tex:179` (ou encapsular `references(...)` em `with no_network():` no código antes de futuras execuções):
  ```latex
  As cinco referências são calculadas integralmente antes do laço de inferência, sem chamadas ao modelo; nas versões v2 e v3, o executor oferece ainda o modo \texttt{--references-only}, que executa apenas essa etapa sob bloqueio de rede (\texttt{no\_network()}).
  ```

#### A-10 — Caminhos pessoais e de worktree de agente hardcoded nos scripts do replay e nos `manifest.json` versionados
- **Severidade:** Alto
- **Onde:** `tcc2/overleaf/chapters/01-introducao.tex:35` (`main.pdf`: PDF p. 17 / p. 3 — declaração de "laboratório quantitativo reproduzível") e `tcc2/overleaf/chapters/apendices.tex` (Tabela A.2, `main.pdf`: PDF p. 95 / p. 81, citando `scripts/continuous_replay*.py`)
- **Fonte confrontada:** `scripts/continuous_replay.py:22`, `scripts/continuous_replay_data.py:12`, `scripts/continuous_replay_v2.py:26`, `scripts/continuous_replay_v3.py:27`, `tcc2/evidence/04-replay-abril-novembro/dados/series-v2/manifest.json` e `series-v3/manifest.json`
- **Evidência:**
  - `scripts/continuous_replay.py:22` e `scripts/continuous_replay_data.py:12`: `SOURCE = Path("C:/Users/LUCAS/Meu Canto/TCC/Hedge-Fund-Lab")`
  - `scripts/continuous_replay_v2.py:26` e `scripts/continuous_replay_v3.py:27`: `"C:/Users/LUCAS/.codex/worktrees/b507/Hedge-Fund-Lab/data/cache/continuous-replay/april-november-2026-flash"`
- **Por que o orientador apontaria:** O trabalho afirma reprodutibilidade e entrega o repositório GitHub para conferência. Caminhos absolutos de uma pasta local do aluno falham em qualquer outra máquina se usados como padrão; mais delicado ainda, o caminho `C:/Users/LUCAS/.codex/worktrees/b507/...` nos scripts principais do experimento (`v2` e `v3`) expõe explicitamente uma árvore de trabalho de agente codificador no código-fonte entregue sem qualquer menção no texto.
- **Correção proposta:** Substituir `SOURCE` e os defaults de cache nos quatro scripts por caminhos relativos à raiz do repositório (`Path(__file__).resolve().parents[1]`) com sobrescrita opcional por variável de ambiente ou argumento CLI (preservando os `manifest.json` selados sem alterá-los, pois são evidência congelada).

---

### Médios

#### A-11 — Três referências cruzadas incorretas em `06-resultados.tex` (uma autorreferente e duas apontando para a seção errada)
- **Severidade:** Médio
- **Onde:** `tcc2/overleaf/chapters/06-resultados.tex:52` (`main.pdf`: PDF p. 62 / p. 48), `06-resultados.tex:250` (`main.pdf`: PDF p. 77 / p. 63) e `06-resultados.tex:255` (`main.pdf`: PDF p. 78 / p. 64)
- **Fonte confrontada:** Estrutura de rótulos de `tcc2/overleaf/chapters/05-metodologia.tex` e `06-resultados.tex`
- **Evidência:**
  - `06-resultados.tex:52` (dentro da própria `\section{Desempenho Agregado no Replay}\label{sec:res-agregados}`):
    > `o fim do período concentra o maior recuo de Buy \& Hold e Equal Weight 63d (Seção~\ref{sec:res-agregados}).`
  - `06-resultados.tex:250`: `no regime descrito na Seção~\ref{sec:met-protocolo}.` (imprime "Seção 5.1", cujo título é *Do Protocolo Planejado ao Replay*, e não *Acompanhamento Prospectivo*, que é `\label{sec:met-prospectivo}`, Seção 5.7).
  - `06-resultados.tex:255`: `o acompanhamento diário prospectivo da carteira multiativos (Seção~\ref{sec:met-protocolo}) teve início em 14/10/2026`.
- **Por que o orientador apontaria:** Referência circular na mesma seção e dois links errados remetendo o leitor à seção de transição do protocolo em vez da seção dedicada ao acompanhamento prospectivo demonstram falha de revisão final das referências cruzadas.
- **Correção proposta:**
  - `06-resultados.tex:52`: substituir `(Seção~\ref{sec:res-agregados})` por `(Tabela~\ref{tab:replay-risco} e Figura~\ref{fig:replay-drawdown})`.
  - `06-resultados.tex:250` e `06-resultados.tex:255`: substituir `Seção~\ref{sec:met-protocolo}` por `Seção~\ref{sec:met-prospectivo}`.

#### A-12 — Descrição imprecisa das duas reduções de PETR4 na v2 e definição incompleta do *Trim-to-Fund* no Cap. 4
- **Severidade:** Médio
- **Onde:** `tcc2/overleaf/chapters/06-resultados.tex:200` (`main.pdf`: PDF p. 72 / p. 58) e `tcc2/overleaf/chapters/04-arquitetura.tex:249` (`main.pdf`: PDF p. 44 / p. 30)
- **Fonte confrontada:** `tcc2/evidence/04-replay-abril-novembro/dados/auditoria-v2/operacoes_v2.csv`, `tcc2/evidence/04-replay-abril-novembro/dados/auditoria-v3/comparacao_v1_v2_v3.json`, `tcc2/evidence/04-replay-abril-novembro/relatorios/evolucao_replay_v1_v2_v3_tcc.md:223, 228` e `tcc2/overleaf/chapters/apendices.tex:193` (`main.pdf`: PDF p. 98 / p. 84)
- **Evidência:**
  - Texto (`04-arquitetura.tex:249`): `o \textit{Trim-to-Fund}, venda parcial de ativo em MANTER ou COMPRA quando o peso supera 25\% do patrimônio` (omite o piso de 15% após a venda e a condição disjuntiva "compra válida na cesta ou peso acima de 30%", que só aparece no Apêndice A, `apendices.tex:193`).
  - Texto (`06-resultados.tex:200`): `\textbf{Trava de caixa:} duas reduções \textit{Trim-to-Fund} em PETR4 (15/09 e 15/10) e reentrada de VALE3 em 01/09;`.
  - Fonte (`operacoes_v2.csv`): em `2026-09-15` houve venda de 50 PETR4 acompanhada de compras de BBAS3 (100) e ITUB4 (70); em `2026-10-15` houve **apenas** venda de 90 PETR4 (peso de 31,69% para 26,46%), **sem nenhuma compra na cesta**. Na reauditoria (`auditoria-v3/comparacao_v1_v2_v3.json`), ambas as reduções da v2 foram reclassificadas em `trim_on_strength_executed` (`trim_to_fund_executed: []`), fato explicado em `evolucao_replay_v1_v2_v3_tcc.md:228`.
- **Por que o orientador apontaria:** Chamar a venda de 15/10 de *Trim-to-Fund* sob o item "Trava de caixa" sem mencionar que não financiou compra alguma (e foi admitida apenas pela cláusula de peso > 30%, ausente do Cap. 4) gera confusão ao confrontar o texto com `operacoes_v2.csv` e `comparacao_v1_v2_v3.json`.
- **Correção proposta:**
  - Em `04-arquitetura.tex:249`, acrescentar a cláusula completa: `o \textit{Trim-to-Fund}, venda parcial de ativo em MANTER ou COMPRA quando o peso supera 25\% do patrimônio (preservando ao menos 15\%) e há compra válida na cesta ou o peso já excede 30\%`.
  - Em `06-resultados.tex:200`, detalhar: `duas reduções parciais em PETR4 pela regra de \textit{Trim-to-Fund} (em 15/09 financiando compras de BBAS3 e ITUB4, e em 15/10 acionada pela cláusula de peso acima de 30\%, sem compra associada) e reentrada de VALE3 em 01/09;`.

#### A-13 — Defeitos de renderização e metadados incompletos no `references.bib` / `main.bbl`
- **Severidade:** Médio
- **Onde:** `tcc2/overleaf/references.bib:88-105, 242-251, 308-316, 348-357, 519-526, 679-691` (`main.pdf`: PDF pp. 86–92 / pp. 72–78)
- **Fonte confrontada:** `main.bbl` compilado e PDFs `PoterbaSummers1988.pdf` (p. 1), `Wilder1978.pdf` (folha de rosto), `Sortino1994.pdf` (p. 1), `FinCon2024.pdf` / NeurIPS 2024 proceedings, `Holm1979.pdf` (p. 1)
- **Evidência:**
  - `main.bbl:8-13` (`BCBCDI2026`, PDF p. 86 / p. 72) e `main.bbl:105-110` (`GeminiModelCard2026`, PDF p. 87 / p. 73): `Acesso em: 19 nov. 2026, 2026.` — o ano `2026` sai duplicado na bibliografia renderizada porque `howpublished` termina com a data de acesso e `apalike.bst` acrescenta `, <year>.`.
  - `references.bib:351` (`Xia2026`, PDF p. 91 / p. 77): `journal = {arXiv:2605.19337v2}` (enquanto todas as outras entradas de preprint usam `journal = {arXiv}`), duplicando o identificador já exibido no DOI logo em seguida.
  - `references.bib:89` (`PoterbaSummers1988`): `title = {Mean Reversion in Stock Prices}` — omite o subtítulo oficial do PDF p. 1 (`MEAN REVERSION IN STOCK PRICES: Evidence and Implications`).
  - `references.bib:519-526` (`FinCon2024`): omite `pages = {137010--137045}` (NeurIPS 2024, v. 37), diferentemente de `FinBen2024`, `Wei2022` e `Kojima2022`.
  - `references.bib:308-316` (`Holm1979`): omite `doi = {10.2307/4615733}` (disponível no JSTOR).
  - Pequenas omissões de nome em `Wilder1978` (`J. Welles Wilder, Jr.` no PDF vs. `Wilder, J. Welles`) e `Sortino1994` (`Frank A. Sortino` e `Lee N. Price` no PDF vs. `Sortino, Frank` e `Price, Lee`).
- **Por que o orientador apontaria:** O defeito `Acesso em: 19 nov. 2026, 2026.` salta aos olhos na leitura das Referências do PDF, e o conjunto de pequenas inconsistências (título truncado, paginação ausente, `journal` fora do padrão) denota descuido na revisão final do `.bib`.
- **Correção proposta:** Em `BCBCDI2026` e `GeminiModelCard2026`, mover `Acesso em: 19 nov. 2026.` para o campo `note` (que o `apalike.bst` imprime após o ano); alterar `Xia2026` para `journal = {arXiv}`; completar o subtítulo de `PoterbaSummers1988`, `pages = {137010--137045}` em `FinCon2024`, `doi = {10.2307/4615733}` em `Holm1979` e os nomes completos em `Wilder1978` e `Sortino1994`.

#### A-14 — Atribuição imprecisa do modelo de fatores usado em `Wang2026beta`
- **Severidade:** Médio
- **Onde:** `tcc2/overleaf/chapters/02-fundamentacao.tex:102` (`main.pdf`: PDF p. 23 / p. 9)
- **Fonte confrontada:** `tcc2/overleaf/referencias/Wang2026beta.pdf`, pp. 1, 4, 6–8
- **Evidência:**
  - Texto (`02-fundamentacao.tex:102`):
    > `\citet{FamaFrench2015} ampliaram o modelo para cinco fatores, acrescentando rentabilidade e investimento. Avaliações recentes de agentes LLM de negociação usam essa decomposição e encontram retornos explicados sobretudo por exposição a mercado e estilo \citep{Wang2026beta}.`
  - Fonte (`Wang2026beta.pdf`, p. 1 e p. 8):
    > `Not one run had a significant four-factor alpha. In the median run, market and style exposure accounted for 78% of...` (p. 1)
    > `split into the parts that its exposures to the market, growth, size and momentum factors explain and the alpha that remains.` (p. 8)
- **Por que o orientador apontaria:** A frase "usam essa decomposição" imediatamente após citar Fama-French de 3 e 5 fatores induz o leitor a crer que `Wang2026beta` usa o modelo de 5 fatores de Fama-French (2015), quando o artigo emprega uma regressão de **quatro fatores** (mercado, tamanho, crescimento/valor e *momentum*, sem rentabilidade nem investimento).
- **Correção proposta:** Substituir a frase em `02-fundamentacao.tex:102`:
  ```latex
  Avaliações recentes de agentes LLM de negociação aplicam decomposições multifatoriais análogas --- por exemplo, em quatro fatores (mercado, tamanho, crescimento e \textit{momentum}) --- e encontram retornos explicados sobretudo por exposição a mercado e estilo, sem alfa estatisticamente significativo \citep{Wang2026beta}.
  ```

#### A-15 — Citação de `Magdon2004` para *Maximum Drawdown* relativo percentual sem registrar diferença de formulação
- **Severidade:** Médio
- **Onde:** `tcc2/overleaf/chapters/02-fundamentacao.tex:126` (`main.pdf`: PDF p. 24 / p. 10) e `tcc2/overleaf/chapters/05-metodologia.tex:241` (`main.pdf`: PDF p. 56 / p. 42)
- **Fonte confrontada:** `tcc2/overleaf/referencias/Magdon2004.pdf` (inspeção visual das pp. 147–149 do artigo / pp. 1–3 do PDF) e `src/backtesting/metrics.py` (`max_drawdown`)
- **Evidência:**
  - Texto (`05-metodologia.tex:241`):
    > `Maior queda relativa entre um pico e um vale posterior da curva de patrimônio \citep{Magdon2004}, calculada por \texttt{max\_drawdown}...`
  - Fonte (`Magdon2004.pdf`, p. 147 / PDF p. 1 e p. 149 / PDF p. 3): define *maximum drawdown* como $M_T = \sup_{0 \le t \le T} (\sup_{0 \le s \le t} X(s) - X(t))$ sobre um movimento browniano com deriva (queda aditiva, equivalente ao *log-drawdown* quando $X(t) = \log P(t)$), não como a queda relativa percentual $(P_{\text{vale}} - P_{\text{pico}})/P_{\text{pico}}$ implementada em `metrics.py`.
- **Por que o orientador apontaria:** O próprio texto registrou explicitamente a diferença de divisor em `Bollinger2001` (`02-fundamentacao.tex:58`) e de numerador/anualização em `Sortino1994` (`05-metodologia.tex:239`), mas omitiu a distinção análoga ao atribuir o *drawdown* relativo a `Magdon2004`.
- **Correção proposta:** Acrescentar uma ressalva curta em `05-metodologia.tex:241`:
  ```latex
  Maior queda relativa entre um pico e um vale posterior da curva de patrimônio, calculada por \texttt{max\_drawdown} (a análise probabilística de \citet{Magdon2004} formaliza a versão aditiva sobre o log-patrimônio), acompanhada da maior sequência de pregões consecutivos abaixo do pico anterior (\texttt{max\_drawdown\_duration}).
  ```

#### A-16 — Imprecisões pontuais em citações de LLMs (`Xing2024` agrupado sob "memória" e ressalva omitida do *model card* do Gemini)
- **Severidade:** Médio
- **Onde:** `tcc2/overleaf/chapters/02-fundamentacao.tex:146` (`main.pdf`: PDF p. 25 / p. 11) e `tcc2/overleaf/chapters/05-metodologia.tex:102` (`main.pdf`: PDF p. 50 / p. 36)
- **Fonte confrontada:** `tcc2/overleaf/referencias/Xing2024.pdf` (pp. 1–3) e `tcc2/overleaf/referencias/GeminiModelCard2026.pdf` (p. 3)
- **Evidência:**
  - `02-fundamentacao.tex:146`: `Propostas recentes organizam esses sistemas em torno de memória, especialização funcional e mecanismos de verificação, em vez de um LLM isolado \citep{Li2023, Xing2024, TradingAgents2024}.` — porém `Xing2024.pdf` (pp. 1–3) propõe discussão heterogênea *zero-shot* para análise de sentimento financeiro (HAD), sem módulo de memória (quem foca em memória são `Li2023` e `FinMem2024`).
  - `05-metodologia.tex:102`: `posterior ao corte de conhecimento declarado do modelo (março de 2026) \citep{GeminiModelCard2026}` — porém `GeminiModelCard2026.pdf`, p. 3 declara:
    > `The knowledge cutoff date for Gemini 3.8 Flash is March 2026 – users can expect updated information for some domains while in others they may experience the model's knowledge is limited to January 2025 (in line with the Gemini 3 Model Family).`
- **Por que o orientador apontaria:** No primeiro caso, agrupa um artigo sem memória sob um trio que começa por "memória" (quando o leitor checa `Xing2024.pdf`, a palavra nem aparece na arquitetura proposta). No segundo, citar literalmente a ressalva do *model card* (março de 2026 com domínios limitados a janeiro de 2025) torna a verificação documental fiel ao PDF arquivado.
- **Correção proposta:**
  - Em `02-fundamentacao.tex:146`, trocar `em torno de memória, especialização funcional e mecanismos de verificação` por `em torno de memória, especialização funcional ou mecanismos de verificação e discussão \citep{Li2023, FinMem2024, Xing2024, TradingAgents2024}`.
  - Em `05-metodologia.tex:102`, ajustar para: `posterior ao corte de conhecimento declarado do modelo (março de 2026, com ressalva do provedor de que em alguns domínios o conhecimento limita-se a janeiro de 2025) \citep{GeminiModelCard2026}`.

#### A-17 — Lacunas de citação para métodos técnicos e estatísticos centrais (MACD e teste de interseção–união)
- **Severidade:** Médio
- **Onde:** `tcc2/overleaf/chapters/02-fundamentacao.tex:58-64` (`main.pdf`: PDF p. 21 / p. 7), `tcc2/overleaf/chapters/05-metodologia.tex:286` (`main.pdf`: PDF p. 58 / p. 44) e `tcc2/overleaf/chapters/06-resultados.tex:80` (`main.pdf`: PDF p. 68 / p. 54); secundariamente `04-arquitetura.tex:67, 121` (PDF p. 37 / p. 23 e p. 39 / p. 25)
- **Fonte confrontada:** Verificação de ocorrências de `\cite*` em `02-fundamentacao.tex`, `05-metodologia.tex` e `06-resultados.tex`
- **Evidência:**
  - `02-fundamentacao.tex:58-64` apresenta a equação completa e os parâmetros padrão do MACD (12, 26, 9) sem nenhuma referência bibliográfica, embora todos os demais indicadores da mesma subseção (SMA, Momentum, Reversão, RSI e Bollinger) estejam referenciados.
  - `05-metodologia.tex:286` e `06-resultados.tex:80` invocam formalmente o **teste de interseção–união** para fundamentar a dispensa de correção de multiplicidade na decisão conjunta de H2 sobre os cinco contrastes, sem citar a referência estatística clássica (Berger, 1982).
  - Secundariamente, `04-arquitetura.tex:67` (*event sourcing*) e `04-arquitetura.tex:121` (*custo de implementação* / *implementation shortfall*) introduzem termos técnicos consolidados sem citação.
- **Por que o orientador apontaria:** Um argumento metodológico central — dispensar correção de multiplicidade em H2 pelo princípio do teste de interseção–união — precisa de apoio bibliográfico explícito; da mesma forma, deixar o único indicador sem fonte na Seção 2.3 quebra o padrão acadêmico da seção.
- **Correção proposta:** Incluir no `references.bib` (e colocar os respectivos PDFs na pasta de referências) as citações de Berger (1982, *Technometrics*, 24(4):295–300) para o teste de interseção–união e de Appel (2005, *Technical Analysis: Power Tools for Active Investors*, ou Appel, 1979) para o MACD.

#### A-18 — Resumo do Capítulo 4 na Introdução desalinhado com o conteúdo após a transferência de seções para os Apêndices A e B
- **Severidade:** Médio
- **Onde:** `tcc2/overleaf/chapters/01-introducao.tex:39` (`main.pdf`: PDF p. 18 / p. 4)
- **Fonte confrontada:** Estrutura real de `tcc2/overleaf/chapters/04-arquitetura.tex` e `tcc2/overleaf/chapters/apendices.tex`
- **Evidência:**
  - Texto (`01-introducao.tex:39`):
    > `O Capítulo~\ref{cha:arquitetura} descreve a arquitetura e a implementação da solução: o pipeline de dados, a persistência e o livro contábil, o motor de \textit{backtesting}, os dois caminhos multiagentes, o mecanismo do replay, a evolução da arquitetura entre as versões e a operação diária.`
  - Estrutura real: no Cap. 4 constam visão geral, dados, livro de eventos, carteira multiativos, replay, evolução v1–v3 e operação diária; a persistência relacional (`src/db`), o motor de *backtesting* (`src/backtesting`), o caminho multiagente de ativo único (LangGraph) e a camada de experimentos foram movidos para os **Apêndices A e B** (`apendices.tex`), e o parágrafo não menciona os apêndices.
- **Por que o orientador apontaria:** O roteiro de leitura no fim da Introdução promete seções no Capítulo 4 que o leitor não encontrará lá (apenas remissões aos apêndices), indício clássico de texto não atualizado após reestruturação.
- **Correção proposta:** Atualizar a frase em `01-introducao.tex:39`:
  ```latex
  O Capítulo~\ref{cha:arquitetura} descreve a arquitetura da solução adotada no estudo empírico: a aquisição de dados, o livro contábil de eventos, a carteira multiagente multiativos, o mecanismo do \textit{replay}, a evolução entre as versões v1, v2 e v3 e a operação diária; o mapa completo do código, o esquema de persistência e o caminho anterior de ativo único com o motor de \textit{backtesting} clássico constam nos Apêndices~\ref{ap:mapa} e~\ref{ap:ativo-unico}.
  ```

#### A-19 — Códigos internos de gestão (`DP-xx`) sem glossário no texto e ausência da declaração de uso de IA prevista no guia do curso
- **Severidade:** Médio
- **Onde:** 27 ocorrências de `DP-11`, `DP-20`, `DP-27`, `DP-30`, `DP-31`, `DP-33`, `DP-34`, `DP-35`, `DP-36` e `DP-37` em `04-arquitetura.tex` (linhas 61, 166, 179, 195, 265), `05-metodologia.tex` (linhas 18, 80, 105, 108, 127, 294, 299) e `06-resultados.tex` (linhas 255, 257, 259), distribuídas entre PDF pp. 36–78 (pp. 22–64); ausência da declaração de uso de IA em `01-introducao.tex` / `main.tex`
- **Fonte confrontada:** Busca integral nos `.tex` de `tcc2/overleaf/` (`inteligência artificial` aparece apenas na Lista de Acrônimos em `main.tex:38`) e menção ao guia oficial do curso (`Trabalho de Conclusão EIC BCC`, Seção 2.5)
- **Evidência:**
  - `04-arquitetura.tex:61`: `uma base de mercado local dos cinco ativos (\mbox{DP-27})` (primeira ocorrência sem explicar o que é o registro de DPs nem onde consultá-lo).
  - `06-resultados.tex:259`: `compatível com a \mbox{DP-31}` (exige que o leitor abra `docs/DIRECAO_DO_PROJETO.md` no GitHub para saber o conteúdo exato da decisão).
  - Busca por declaração de uso de ferramentas de IA na redação/pesquisa em todo `tcc2/overleaf/`: **0 ocorrências** no corpo do texto.
- **Por que o orientador apontaria:** A monografia deve ser autossuficiente sem exigir leitura paralela de um documento interno do repositório para decifrar rótulos como `DP-31` ou `DP-36`. Quanto ao uso de IA na redação/triagem/código, o guia do BCC/CEFET-RJ prevê transparência explícita — e, dado que o projeto usa LLMs tanto como objeto de estudo quanto no fluxo de trabalho (como visto no `README.md` da busca sistemática e nos `worktrees`), omitir essa declaração abre flanco desnecessário na banca.
- **Correção proposta:** (1) Remover os códigos `DP-xx` do texto corrido (mantendo a descrição substantiva já presente na frase) ou explicá-los na primeira ocorrência com remissão a uma tabela-resumo no Apêndice A; (2) incluir uma subseção ou nota metodológica breve declarando exatamente em quais tarefas ferramentas de IA generativa foram empregadas (e qual verificação humana foi realizada), em conformidade com o guia do curso.

---

### Baixos

#### A-20 — Lista de Acrônimos contém sigla não usada no texto (`SQL`) e omite siglas presentes no corpo
- **Severidade:** Baixo
- **Onde:** `tcc2/overleaf/main.tex:49` (`main.pdf`: PDF p. 11)
- **Fonte confrontada:** Busca de siglas em todos os arquivos `.tex` de `tcc2/overleaf/chapters/`
- **Evidência:**
  - `main.tex:49`: `\newacronym{sql}{SQL}{Structured Query Language}` — `SQL` isolado tem **0 ocorrências** no corpo (ocorrem apenas `SQLite` e `SQLAlchemy`). Por estar ativo `\glsaddall` (`main.tex:53`), a sigla é impressa na lista mesmo sem uso.
  - Em contrapartida, siglas usadas no texto não constam na lista: `EMA` (7×), `GPT` (4×), `HTML` (5×), `CSS` (3×), `JS` (2×), `KDJ` (4×), `SMB` (2×) e `HML` (2×).
- **Por que o orientador apontaria:** Conferência básica de elementos pré-textuais: lista de siglas deve refletir exatamente as siglas efetivamente utilizadas na monografia.
- **Correção proposta:** Remover `\newacronym{sql}{SQL}{...}` de `main.tex:49` e adicionar as siglas usadas no texto (`EMA`, `GPT`, `HTML`, `CSS`, `JS`, `KDJ`, `SMB`, `HML`).

#### A-21 — Uso inconsistente de itálico em estrangeirismos (`replay`, `pipeline`, `framework`)
- **Severidade:** Baixo
- **Onde:** `01-introducao.tex:8, 17, 37, 39` (PDF pp. 15–18 / pp. 1–4), `03-relacionados.tex:55` (PDF p. 30 / p. 16), `04-arquitetura.tex:53, 262` (PDF p. 36 / p. 22 e p. 45 / p. 31), `05-metodologia.tex:14, 18` (PDF p. 47 / p. 33), `07-conclusao.tex:10, 16` (PDF p. 79 / p. 65), `apendices.tex:11, 34, 81` (PDF pp. 93–95 / pp. 79–81)
- **Fonte confrontada:** `tcc2/WRITING_RULES.md` (regra de consistência tipográfica para estrangeirismos)
- **Evidência:**
  - `\textit{replay}` ocorre 3× (`01-introducao.tex:37`, `03-relacionados.tex:55`, `04-arquitetura.tex:262`), enquanto `replay` sem itálico ocorre 23× nos mesmos capítulos (inclusive no Resumo `main.tex:90` e no próprio `01-introducao.tex:33`).
  - `\textit{pipeline}` ocorre 2× (`01-introducao.tex:8`, `07-conclusao.tex:16`) contra 5× sem itálico (`01-introducao.tex:17, 39`, `07-conclusao.tex:10`, `apendices.tex:34, 81`).
  - `framework` aparece sem itálico em `04-arquitetura.tex:53` e `apendices.tex:11`.
- **Por que o orientador apontaria:** Alternar `\textit{replay}` e `replay` na mesma página ou seção evidencia falta de padronização editorial.
- **Correção proposta:** Padronizar `\textit{replay}`, `\textit{pipeline}` e `\textit{framework}` em todas as ocorrências em português (exceto no nome próprio "Replay Contínuo" se assim convencionado, de forma uniforme).

#### A-22 — Equações numeradas sem referência no texto e macros de rascunho residuais no preâmbulo
- **Severidade:** Baixo
- **Onde:** `tcc2/overleaf/chapters/05-metodologia.tex:236, 249, 270` (`main.pdf`: PDF p. 56 / p. 42 e PDF p. 57 / p. 43) e `tcc2/overleaf/main.tex:9-11`
- **Fonte confrontada:** Busca global de `\ref`/`\eqref` e `\warn`/`\verify`/`\remarks` em `tcc2/overleaf/`
- **Evidência:**
  - `eq:met-sortino` (Equação 5.2), `eq:met-giro` (Equação 5.4) e `eq:met-bootstrap` (Equação 5.5) possuem `\label`, mas nunca são referenciadas por `\eqref` ou `\ref` no texto (enquanto `eq:met-sharpe` é referenciada em `02-fundamentacao.tex:122`).
  - `main.tex:9-11` define `\warn`, `\verify` e `\remarks` sem nenhuma utilização no projeto.
- **Por que o orientador apontaria:** Equações numeradas sem menção explícita (ou macros de revisão deixadas no preâmbulo) são itens clássicos de limpeza final do LaTeX.
- **Correção proposta:** Referenciar explicitamente as Equações `\eqref{eq:met-sortino}`, `\eqref{eq:met-giro}` e `\eqref{eq:met-bootstrap}` nas frases que as introduzem (ou usar `equation*` caso não sejam referenciadas) e remover as linhas 9–11 de `main.tex`.

#### A-23 — Resumo e Abstract omitem o resultado intermediário da versão v2
- **Severidade:** Baixo
- **Onde:** `tcc2/overleaf/main.tex:90` (`main.pdf`: PDF p. 5, Resumo) e `tcc2/overleaf/main.tex:95` (`main.pdf`: PDF p. 6, Abstract)
- **Fonte confrontada:** `tcc2/agent-reports/METRICAS_REPLAY.md` e `tcc2/overleaf/chapters/06-resultados.tex:54` (PDF p. 63 / p. 49)
- **Evidência:**
  - `main.tex:90`: `A v1 terminou em $-17{,}82\%$, abaixo das cinco referências, e nenhum de seus contrastes rejeitou a hipótese nula; a SMA 50/200 tampouco superou a Equal Weight. A v3 terminou em $+0{,}07\%$, acima de quatro referências e abaixo da Bollinger 20/2 ($+4{,}89\%$), resultado otimista por construção.` (A v2 é anunciada duas frases antes, mas seu resultado de $-14{,}26\%$ — ainda abaixo das cinco referências — não é reportado no Resumo nem no Abstract.)
- **Por que o orientador apontaria:** Anunciar três versões (v1, v2 e v3) e pular diretamente do resultado da v1 para o da v3 no Resumo/Abstract pode soar como omissão da iteração intermediária que permaneceu em último lugar.
- **Correção proposta:** Inserir em `main.tex:90`: `A v2 alcançou $-14{,}26\%$, ainda em último lugar, e a v3 terminou em $+0{,}07\%$, acima de quatro referências...` (com ajuste espelhado no Abstract em `main.tex:95`).

---

## 5. Cobertura

| Frente | Escopo existente | Efetivamente conferido | Cobertura | O que NÃO foi conferido e por quê |
|---|---|---|---|---|
| **A. Texto × artigos** | 165 ocorrências de `\cite`/`\citet`/`\citep` (71 chaves únicas) | 165/165 ocorrências confrontadas contra os 71 PDFs (68 via texto integral página a página + checagem visual em `Gu2020` e `BarberisThaler2005`; 3 digitalizados sem camada de texto — `Brock1992`, `Magdon2004`, `Wilder1978` — lidos visualmente como imagem PNG nas páginas de definição e resultados) | 100% das ocorrências | Leitura capa a capa de livros extensos (`Bollinger2001`, `SuttonBarto2018`, `LopezDePrado2018`); foram inspecionadas apenas as páginas/seções pertinentes a cada citação do texto. |
| **B. Referências e acervo** | 71 chaves citadas, 71 entradas em `references.bib`, 71 PDFs em `referencias/` (+ 2 não-PDFs em `HEAD`), `main.bbl` | 71/71 entradas conferidas contra os 71 PDFs (autores, título, ano, veículo, páginas, DOI, edição/versão) e `main.bbl`; consulta web pontual para checar publicação revisada de preprints arXiv | 100% | Conferência integral do conteúdo interno das versões pagas (publisher PDF) dos 7 artigos arquivados como preprint aberto, por ausência desses PDFs no repositório. |
| **C. Texto × código** | 94 caminhos de repositório citados (incluindo Tabela A.2) + afirmações de implementação e fórmulas | 94/94 caminhos conferidos em `HEAD` e WT; leitura direta de ~30 módulos centrais (`src/backtesting/{metrics,portfolio,costs}.py`, `src/experiments/*`, `src/indicators/*`, `src/strategies/*`, `src/db/models.py`, `src/pipeline/b3_official.py`, `src/agents/*`, `scripts/continuous_replay*.py`, `scripts/multiasset_radar.py`, `dashboard/*.py`, `Dockerfile`, `railway.json`, `pyproject.toml`, `tcc2/scripts/*.py`) | 100% dos caminhos e módulos científicos centrais | Execução da suíte `pytest`, leitura exaustiva de `tests/` e do front-end JS em `dashboard/static/` (não há números de cobertura de testes nem detalhes de JS afirmados na parte científica do texto). |
| **D. Texto × resultados** | Todos os números de Resumo, Abstract, Caps. 1, 5, 6 (Tabelas 6.1–6.5, Figuras 6.1–6.4, texto) e Cap. 7; 2 scripts geradores | 100% dos números rastreados até `tcc2/evidence/` (`04-replay-abril-novembro/`, `06-operacao-diaria/serie-diaria-20261117/`, `08-busca-sistematica/`, `09-cdi-periodo/`), `METRICAS_REPLAY.md` e `BOOTSTRAP_REPLAY.md`; reexecução de `metricas_replay.py` e `bootstrap_replay.py` em worktree isolado de `HEAD` (todos os asserts passaram, 0 diff) | 100% | Reexecução das campanhas de replay ou das execuções históricas de CAL-A/CAL-B (proibido pelas regras de auditoria: chamadas a LLM/APIs/campanhas vedadas). |
| **E. Consistência interna e escrita** | `main.tex`, 7 capítulos, `apendices.tex`, 5 tabelas geradas, 4 figuras `pgfplots` | 100% dos arquivos `.tex` conferidos para consistência numérica, `\label`/`\ref`, acrônimos, voz/tempo verbal e estrangeirismos (`WRITING_RULES.md`), `% TODO` e coerência Introdução ↔ Conclusão | 100% | Avaliação subjetiva de estilo ou diagramação além dos itens objetivos e dos itens já conhecidos/aceitos. |
| **F. Entrega (3 pedidos)** | `HEAD`, `origin/main`, `professor/main`, compilação LaTeX, `check_build.py`, `export_overleaf.py`, tamanho dos 71 PDFs | `git fetch` e comparação de hashes/árvores; compilação limpa em pasta temporária (`pdflatex`, `bibtex`, `pdflatex` × 3); `check_build.py` (6/6 OK); diff textual 104/104 páginas contra `main.pdf` versionado (0 diff); `export_overleaf.py --sem-referencias` (compilou e passou `check_build.py`); verificação de tamanho dos 71 PDFs (máx. 31,24 MB < 50 MB) | 100% | Upload efetivo ao servidor web do Overleaf (não aplicável em auditoria somente leitura offline). |

---

## 6. Itens de relatórios anteriores ainda abertos

Consultados **apenas após** a conclusão das Frentes A–F (`PENDENCIAS_EXPERIMENTAIS.md`, `MATRIZ_EVIDENCIAS.md`, `DIFERENCAS_TCC1_TCC2.md`, `ANALISE_DADOS_PRODUCAO.md`, `REVISAO_GERAL_TEXTO.md`, `REVISAO_GERAL_TEXTO - NEON.md` e `REVISAO_GERAL_TEXTO - OPUS.md`), permanecem abertos no estado atual da monografia:

1. **Ausência de declaração explícita de uso de IA (guia oficial EIC/BCC, Seção 2.5):** levantado como `C1-12` em `REVISAO_GERAL_TEXTO - OPUS.md` e também em `REVISAO_GERAL_TEXTO.md` / `REVISAO_GERAL_TEXTO - NEON.md`; continua ausente do texto (coberto no achado **A-19**).
2. **Códigos internos `DP-xx` sem autossuficiência no texto:** levantado em `REVISAO_GERAL_TEXTO.md` (`P-04`) e `REVISAO_GERAL_TEXTO - NEON.md`; persistem 27 ocorrências no texto corrido (coberto no achado **A-19**).
3. **Omissão do resultado numérico da v2 no Resumo e no Abstract:** levantado em `REVISAO_GERAL_TEXTO.md` (`C0-03`) e `REVISAO_GERAL_TEXTO - NEON.md`; continua ausente de `main.tex:90, 95` (coberto no achado **A-23**).
4. **Menção genérica a `pytest` sem contagem/cobertura objetiva:** apontado em `REVISAO_GERAL_TEXTO - OPUS.md` (`Q-17`); hoje o texto menciona apenas `pytest (Poetry) e verificações por assert em tests/` na Tabela A.1 (`apendices.tex:36`), sem quantificação (baixa criticidade após o enxugamento do Cap. 4).
5. **Relatórios auxiliares internos defasados no próprio `tcc2/agent-reports/`:** `PENDENCIAS_EXPERIMENTAIS.md`, `MATRIZ_EVIDENCIAS.md` e `ANALISE_DADOS_PRODUCAO.md` ainda registram H1, H2 e o Bootstrap A como "PENDENTE / bloqueado" (referentes à fase anterior ao Replay Contínuo de novembro de 2026); embora `tcc2/agent-reports/` seja excluído de `professor/main`, permanecem desatualizados em `origin/main` (observação de higiene já notada em `REVISAO_GERAL_TEXTO.md:124`).
6. **Validação/Teste Final do protocolo original de ativo único (PETR4):** listados em `PENDENCIAS_EXPERIMENTAIS.md` como pendentes, mas já **reclassificados explicitamente** na monografia atual como protocolo anterior não executado e substituído pelo Replay Contínuo como estudo empírico do TCC 2 (não há contradição com a entrega atual, desde que permaneça declarado como limitação, como está em `07-conclusao.tex:59`).
