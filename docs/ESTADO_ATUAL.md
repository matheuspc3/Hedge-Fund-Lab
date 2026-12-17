# Estado atual do Hedge-Fund-Lab

**17/12/2026 — Aplicação e material acadêmico.** A monografia, os modelos da faculdade, o roteiro da
defesa e o utilitário de preparação do repositório acadêmico ficaram fora
desta árvore de desenvolvimento. Os caminhos acadêmicos abaixo referem-se
ao histórico até `d6be488`. As evidências operacionais em `docs/evidence/`,
os dados locais, os executores e as telas continuam como estavam.

## Histórico

**16/11 — monografia integrada à `main` e material de escrita reunido, DP-37 /
TCC-02/03:** branch `tcc2` (monografia do TCC 2 em LaTeX, autoria de Matheus)
integrada à `main` sem conflito no commit `e5b835e`; pasta `tcc2/` excluída da
imagem do servidor pelo `.dockerignore`. Em tcc2/evidence (`tcc2/evidence/LEIA-ME.md` no histórico)
ficaram cópias byte a byte de 71 arquivos-fonte (direção, arquitetura, método
H2, relatórios e dados do replay abril–novembro, pilotos, operação diária), com
índice e manifesto de hashes; os originais não foram movidos. Achados: a
monografia ainda não cita o replay abril–novembro e há três versões distintas do
texto do TCC 1. Próximo passo: alinhar o foco dos capítulos 5 a 7 com Matheus e
o orientador (TCC-01) e produzir métricas de risco e figuras do replay.

**16/11 — documento mestre da evolução v1/v2/v3 para o TCC, DP-37 /
REPLAY-01–03 → TCC-02/03:** redigido o
[documento mestre](../reports/evolucao_replay_v1_v2_v3_tcc.md) que consolida
desenho experimental, linha de base v1 e seus 5 achados, os 4 ajustes da v2 e
seus limites remanescentes, os 4 pilares da v3, tabelas comparativas das oito
carteiras e as limitações formais. Fontes: relatórios e JSONs de auditoria já
selados e os três runners; nenhum arquivo das campanhas alterado, sem novas
inferências. O texto distingue mecanismos acionados e dormentes na v3 e
registra o ganho como resultado dentro da amostra, sem alegar superioridade.
`check_docs.py` PASS. Próximo passo: revisar com Lucas e portar as seções para
`tcc2/overleaf/chapters/*.tex`, a monografia do TCC 2 (TCC-02).

**16/11 — consulta v3 publicada, DP-37 / REPLAY-03:** deploy Railway
`e46df0c3-cbe0-4568-8355-1dbf237f21c6` (`25577de`) SUCCESS no ambiente `tcc`.
Após Lucas sincronizar a fork e autorizar a transferência, pacote v3 instalado
atomicamente em `/app/data/replays/april-november-2026-flash-v3/`; ZIP
`da0016fe...`, 12 arquivos conferidos e segunda instalação idempotente PASS.
GET/HEAD dos dez exports, gzip e links v1/v2/v3 PASS. Consulta v3 confirma
153 sessões, 918 estados e Multiagentes em R$ 100.067,36. Todos os arquivos
da v1/v2, incluindo pacotes e recibos, preservados por hash. Transporte pelo
comando nativo `railway volume files upload`, após interromper SSH lento;
temporários removidos depois da validação. Recibos privados em
`output/replay-publicacao-v3-20261116/`. Sem novas inferências. Próximo passo:
explorar as três versões na consulta e incorporar o comparativo ao TCC.

**16/11 — código da consulta v3 preparado, DP-37 / REPLAY-03:** rota isolada
`/laboratory/replay/v3/`, atalho Replay v3 e importador `--version v3` incluídos
com runner, exportador, auditoria e relatório. Checks offline da campanha e
GET/HEAD, downloads, isolamento e proteções das três rotas PASS; importador e
hash do ZIP v3 verificados localmente. Symlink real não permitido no Windows.
Dados v3 continuam locais, fora do Git; transferência ao Railway ficou para
depois da sincronização da fork, mediante o próximo pedido de Lucas.

**16/11 — campanha contínua Abril–Novembro v3 concluída, DP-37 / REPLAY-03:** execução real autorizada de `scripts/continuous_replay_v3.py` (`HFL-CONTINUOUS-EXPLORATORY-REPLAY-V3`) concluída em 16/11 (02:59–08:34 São Paulo) sobre 153 pregões (06/04–12/11/2026), após conclusão prévia das 5 referências em `$0,00` (`references_complete.json` `sha256` `f3225f02...`, paridade exata com `v1` e `v2`). **918/918 estados diários reconciliados** (`149` pregões `COMPLETED`; `4` lacunas *fail-closed* `NO_ANALYSIS` na etapa `manager_or_execution` pós-LLM: `2026-07-01`, `2026-09-01`, `2026-10-02` por `SELL` com `quantity="0"` junto ao Core Floor `8%`, e `2026-10-01` por `PETR4` duplicado / `WEGE3` omitido, preservando posições sem fabricar ordens). **Multiagentes v3** encerrou em **R$ 100.067,36 (+0,0674%)**, superando `v1` (`R$ 82.178,71`) em **+R$ 17.888,65 (+17,8887 p.p.)**, `v2` (`R$ 85.743,57`) em **+R$ 14.323,79 (+14,3238 p.p.)**, `Buy & Hold` (`R$ 88.791,11`, `+R$ 11.276,25`), `SMA 50/200` (`R$ 88.866,68`), `Equal Weight` (`R$ 89.869,29`) e `Mínima Variância` (`R$ 95.814,84`), ficando atrás apenas de `Bollinger 20/2` (`R$ 104.887,05`, `-R$ 4.819,69`). Resultados dos **4 Pilares**: (1) unanimidade `5-0` caiu para `4,03%` (`715` divergências entre as 5 lentes únicas) com inversão integral do perfil (`BUY` a `RSI` médio `39,26` vs `SELL` a `RSI` médio `69,00`, `0` ativações dos guardas extremos porque as lentes evitaram `3-2` extremos); (2) **`0` saídas totais** (`153/153` dias com todos os 5 ativos $\ge 2\%$, `56` ajustes `CORE_FLOOR_STEP_SELL`, **20/20 proventos líquidos = R$ 1.425,30** e `avg_sell_price > avg_buy_price` nos 5/5 ativos); (3) `52` vendas parciais já acionadas via consenso `VENDA` (`APROVADO`, `RSI 69,00`), dispensando `Trim-on-Strength` em `MANTER`; (4) caixa médio caiu para `14,94%` (fim `0,75%`, `R$ 751,17`) com `2` compras `Dip-Rebalance` (`WEGE3` 17/04 e `VALE3` 21/09) e `0` compras `< R$ 2.000`. Auditoria de orçamento PASS: `4.703` chamadas lógicas = `4.703` tentativas físicas (`0` retries, `0` erros de transporte, `6.748.394` tokens em `gemini-3.8-flash`), exposição **US$ 8,62763550** abaixo de `US$ 34,78` e inferior ao `v2` (`US$ 10,03082025`). Exportação v3 (`explorer.json` `sha256` `0df082bd...`) espelhada em `data/replays/april-november-2026-flash-v3/exports/` e pacote selado em [output/replay-continuo-v3-20261116/](../output/replay-continuo-v3-20261116/manifest.json); preservação integral de `v1` (`88c3a0e1...`) e `v2` (`4f517224...`) confirmada. [Relatório completo v1 vs v2 vs v3](../reports/replay_continuo_v3_2026-04_2026-11.md).

**16/11 — transferência v2 concluída, DP-37 / REPLAY-02:** deploy Railway
`7f4ccfa6-b208-48dc-8eab-8855d88bbbe5` (`b29aecf`) SUCCESS no serviço/ambiente
TCC. Dados v2 instalados em `/app/data/replays/april-november-2026-flash-v2/`:
ZIP `62998e60...`, 12 arquivos, 153 sessões e 918 estados, hashes e segunda
instalação idempotente PASS. Os 14 arquivos da v1 foram relidos e conferidos,
sem alteração. Recibo local em `output/replay-publicacao-v2-20261116/importacao.json`.
Consulta v2 ainda depende de publicar o ajuste local de `dashboard/server.py`:
rota `/laboratory/replay/v2/` e atalhos v1/v2, mantendo a rota original na v1.
Checks do importador e das duas rotas PASS; symlink real continua sem permissão
no Windows. Nenhuma nova inferência, reinício ou mudança nas carteiras diárias.

**15/11 — campanha contínua Abril–Novembro v2 concluída, DP-37 / REPLAY-02:** execução real de `scripts/continuous_replay_v2.py` (`HFL-CONTINUOUS-EXPLORATORY-REPLAY-V2`) concluída em 15/11 (18:33–23:39 São Paulo) sobre 153 pregões (06/04–12/11/2026), após conclusão prévia das 5 referências em `$0,00` (`references_complete.json` `sha256` `f3225f02...`, paridade exata com `v1`). **918/918 estados diários reconciliados** (`152` pregões `COMPLETED`; `1` lacuna *fail-closed* `NO_ANALYSIS` em `2026-06-26` por `[WinError 10054]` na chamada de risco de `BBAS3` após 5 votos técnicos completos, mantendo posição anterior sem fabricar `HOLD`). **Multiagentes v2** encerrou em **R$ 85.743,57 (-14,2564%)**, melhora de **+R$ 3.564,86 (+3,5649 p.p.)** frente ao `v1` (`R$ 82.178,71`, `-17,8213%`), com `38` operações pós-entrada (`22 C / 16 V`) vs `86` e custos `R$ 119,87` vs `R$ 184,40`, ainda atrás do `Buy & Hold` (`R$ 88.791,11`, `-11,2089%`) e da `Bollinger 20/2` (`R$ 104.887,05`, `+4,8870%`) pelo *cash drag* (`45,86%` em caixa no fechamento; `24,69%` de média) sob teto de 30% em universo de 5 ações. Resultados dos 4 gargalos: `2` `Trim-to-Fund` em `PETR4` (`+R$ 1.812,50` PnL vs `-R$ 1.783,77` no `v1`), `0` compras `< R$ 2.000` (`26` ajustes determinísticos `15 MAX_ASSET_WEIGHT_CAP` + `11 MIN_TRADE_BRL`), máximo `29,98%` em proposta `BUY` (`32,23%` pós-deriva), `2` saídas sob veto `R7` (`ITUB4` 27/10 e `BBAS3` 09/11) e unanimidade `5-0` reduzida de `83,01%` para `15,13%` (`632` divergências tendência vs reversão). Auditoria de orçamento PASS: `4.702` chamadas lógicas (`4.701` com `usageMetadata`), `4.711` tentativas físicas (`9` retries), `6.712.903` tokens, exposição **US$ 10,03082025** (`US$ 8,92490025` conhecido + `US$ 1,105920` em `10` `UNKNOWN_TRANSPORT`) abaixo de `US$ 34,78`. Exportação v2 (`explorer.json` `sha256` `4f517224...`) espelhada em `data/replays/april-november-2026-flash-v2/exports/` e pacote selado em [output/replay-continuo-v2-20261115/](../output/replay-continuo-v2-20261115/manifest.json); preservação integral do `v1` confirmada (`explorer.json` `88c3a0e1...`, `calls.json` `b5ef9585...`). [Relatório completo v1 vs v2](../reports/replay_continuo_v2_2026-04_2026-11.md).

**15/11 — auditoria dos 5 achados do replay v1 e plano Abril–Novembro v2, DP-37 / REPLAY-01 → REPLAY-02:** coletados os cinco CSV e dois JSON completos do pacote preservado, com manifest e 10 derivados reproduzíveis em `output/auditoria-replay-20261115/`. Documentados e verificados por assert os **5 achados do v1**: (1) `VALE3` zerada por 94 pregões (14 `COMPRA` aprovadas mantidas em `HOLD`) e `ITUB4` com 27 `COMPRA` seguidas em `HOLD` por trava de caixa (`< R$ 200` em 69/153 dias) e proibição de reduzir ativos sobrealocados em `MANTER`; (2) compra no topo e venda no fundo em 4/5 ativos (`WEGE3` comprada a R\$ 47,41 e vendida a R\$ 44,79; `RSI` médio `63,17` em `COMPRA` vs `35,07` em `VENDA`); (3) 25 pares ativo/pregão com consenso `VENDA` e posição aberta bloqueados pelo veto de volatilidade (`HARD_ASSET_VOLATILITY_RULE`); (4) concentração em apenas 2 ativos $\ge 2\%$ em 101/153 pregões (pico `77,49%` em `VALE3`, `71,40%` em `PETR4`) e compras residuais de 3 ações em `BBAS3`; (5) `83,01%` (`635/765`) de unanimidade `5x0` no comitê. Definido o **Plano de Melhoria para o Replay Abril–Novembro v2 (`REPLAY-02`)** sobre os 4 gargalos, preservando o `v1` intacto. [Relatório dos 5 achados e plano v2](../reports/auditoria_posicoes_replay_2026-04_2026-11.md). Check: `.venv/Scripts/python.exe scripts/audit_replay_positions.py` (PASS). Sem novas inferências ou alterações nas fontes seladas. Próximo passo: implementar e qualificar offline o adaptador do `v2` (`REPLAY-02`).

**15/11 — reorganização da navegação para o TCC, DP-23 / DP-37:** menu principal
atualizado para `Carteira` (`/`), `Operações` (`/operations`), `Agentes` (`/radar`),
`Comparação` (`/comparison`) e `Replay abril–novembro` (`/laboratory/replay/`),
refletindo a campanha contínua de 153 pregões como eixo empírico central do TCC.
Atalhos diretos para `/laboratory/replay/` adicionados em `/comparison` e no
cabeçalho de `/laboratory`. Sub-links sintéticos de `/portfolio`, banner
demonstrativo `/?demo=1` na abertura de `/laboratory` e atalhos redundantes
(`/data`, `/market`, `/legacy/backtests`) removidos da navegação visível, sem
apagar arquivos nem desativar rotas HTTP. Auditoria prioriza `/logs` e `/agents`;
Legacy mantém `/legacy`, `/legacy/paper` e `/legacy/h2`. Checkout local alinhado
à `main` (`b673e55`), preservando pacotes selados (`restore_frozen_bytes.py` PASS,
`check_replay_server.py` PASS, **141 testes aprovados** e 1 skip).

**14/11 — consulta do replay no servidor, DP-37 / REPLAY-01:** rota de leitura
`/laboratory/replay/` integrada às seções do Laboratório. Reutiliza o explorador
arquivado, com seis carteiras e 153 pregões, sem reabrir a campanha ou executar
Gemini. O pacote original de 14 arquivos foi transferido pelo Tailscale e
instalado atomicamente em pasta própria do volume persistente; hashes dos
arquivos relidos no servidor PASS e livro diário com o mesmo hash antes/depois.
Os dados completos continuam fora do Git e separados das carteiras ativas.

Checks do importador e da rota PASS: pacote selado, membros explícitos,
idempotência, recusa de sobrescrita/corrupção, GET/HEAD, downloads e proteção de
origem/caminho. Regressão: **133 aprovados, um skip opcional de navegador**.
O teste de symlink real não foi permitido neste Windows; a guarda de resolução
fora da raiz está implementada. Consulta e download CSV também verificados no
navegador local, sem erros. O fluxo de publicação usa o original, sincroniza a
fork e mantém o acesso privado do Railway; o aceite final é a consulta pelo
endereço do deploy com os mesmos arquivos após seu reinício.
[Instalação e consulta](REPLAY_MULTIATIVOS.md#consulta-no-servidor-pessoal).

**14/11 — integração autorizada dos ramos, DP-35/36/37:** Lucas aprovou manter
as melhorias do Matheus em logs/votos/navegação e as decisões já operacionais na
fork: universo fixo, SMA/Bollinger com guardas e execução intradiária simulada.
A integração acontece em worktree separada da campanha histórica, preservando os
fontes, livros e envelopes do replay concluído. DP-37 passa a identificar o replay;
os rótulos antigos DP35-replay continuam como
[aliases documentados](DIRECAO_DO_PROJETO.md#correspondência-dos-identificadores-históricos).
Verificação final integrada: **133 testes aprovados, um ignorado**, em 32 s.
Preservação lógica dos 69 arquivos existentes do dashboard em relação à fork;
somente o HTML do replay é adicional. Reconstrução do explorador reproduzindo
os bytes originais de HTML, chamadas e inicializador, sem nova inferência.
Nenhum deploy, transferência de dados ou chamada Gemini nesta integração.
Próximo passo: versionar a integração e preparar publicação/transferência separada.


**Registro anterior de 14/11 — commit do replay no original:** código, checks e relatos do replay
em uma branch de trabalho do repositório do Matheus, sem dados privados
ou troca das fontes seladas. [Revisão das 28 diferenças da fork implantada](../reports/revisao_railway_vs_matheus_2026-11-14.md).
Nessa etapa, incorporar as mudanças da produção ainda dependia dessa revisão;
a transferência dos resultados e o deploy não foram executados. O Tailscale exige
autenticação adicional para a cópia SSH, a ser concluída com Lucas nessa etapa.


**13/11/2026 — campanha contínua DP-37 (regras DP-36) concluída:** seis carteiras,
06/04–12/11, 153 pregões completos, sem lacunas nem reset. Cinco referências
concluídas antes dos agentes; inferência de 17:41 a 22:28 (São Paulo), com processo
continuando durante a interrupção do acompanhamento. Reconciliação dos 918 estados PASS.
Multiagentes encerrou em R$ 82.178,71 (-17,8213%), R$ 6.612,40 abaixo do Buy & Hold.
Bollinger teve o maior patrimônio nesta execução: R$ 104.887,05 (+4,8870%).
[Seis resultados, método e limites](../reports/replay_continuo_2026-04_2026-11.md).

4703 chamadas lógicas / 4709 tentativas; seis retries recuperados, máximo duas
por chamada e uma resposta consumida por voto. 40 vetos determinísticos
suprimiram a chamada de risco sem tornar a análise incompleta. Uso conhecido
estimado US$ 7,44444225; reserva incerta US$ 0,663552; exposição final
US$ 8,10799425 e pico reconstruído US$ 8,26302975, abaixo de US$ 34,78.
São estimativas auditadas pelos envelopes, não fatura nem saldo promocional.

Qualificação pré-paga de retry/cap/crash, identidade por componente JCP e escala
numérica positiva do SLSQP preservada. Igualdade inicial, causalidade, 252 retornos
passados, fills RAW na abertura, custos de 0,03%, caixa e recebíveis por componente
PASS; KKT nas três covariâncias de Mínima Variância também PASS. Conferência de
preservação: 1069 arquivos anteriores, 157 diagnósticos e 76 fontes seladas intactos.
`qualified-v2/` contém a execução final; `budget.sqlite` permanece na raiz pai.

Explorador local das seis carteiras entregue depois dos resultados, com recibos,
decisões, operações, proventos, chamadas e exportações. Navegador: desktop 1280 px
e celular 390 px, sem erro de execução ou overflow horizontal. A política do
navegador bloqueou o teste direto file://; o fluxo HTTP local foi verificado.
[Inicializador e pacote](REPLAY_MULTIATIVOS.md#explorador-local-e-entrega-final).
Nenhuma escrita em produção ou deploy. A consulta Tailscale confirmou o Railway
atualizado até 12/11; a cópia local pré-migração terminava em 20/10 e os 16 snapshots
recentes conferiram com a base preparada. Próximo passo: exploração e relato
no TCC, com limites retrospectivos explícitos.

**13/11/2026 — seleção exploratória de queda, DP-37 / REPLAY-01:** três candidatos
investigados somente na base local, sem IA ou lançamentos: 20/04–05/05,
26/05–09/06 e 04–17/08/2026. Recomendação para avaliação: 20/04–05/05 (cesta
−7,20%, quatro ativos negativos). Zero lacunas/splits nos candidatos e 150
snapshots causais verificados. [Relatório completo](../reports/janelas_queda_multiativos_2026-11-13.md).
Lucas depois escolheu e autorizou 20/04–05/05 com novo teto US$ 34,78. A execução
real terminou na raiz própria `april-may-2026-flash`: oito análises completas,
duas lacunas de conexão, nove operações e dez marcações reconciliadas. Agentes
R$ 92.668,80 versus B&H R$ 92.800,14; diferença −R$ 131,34. Proventos PASS,
recebíveis R$ 252,54 / R$ 252,49 sem antecipação de caixa. Custo conhecido estimado
US$ 0,4645395, até US$ 0,5751315 incluindo as duas respostas incertas; teto único
preservado nas retomadas. Os 528 arquivos do primeiro ensaio ficaram idênticos.
[Resultado da segunda janela](../reports/replay_multiasset_2026-04-20_2026-05-05.md).

**12/11/2026 — REPLAY-01 / DP-37:** reprodução exploratória de 06–17/04 pronta
em `scripts/replay_multiasset.py`, com armazenamento isolado e preflight próprio.
Dez sessões offline exercitam os componentes atuais; não são resultados Gemini.
Execução real concluída no teto autorizado US$ 34,78: sete análises completas,
três dias sem parecer final por falha de conexão, uma compra de 1 VALE3 e dez
marcações reconciliadas (check PASS). Multiagentes R$ 102.503,49 e Buy & Hold
R$ 102.498,88; uso conhecido estimado US$ 0,4650735, até US$ 0,6309615 incluindo
as três respostas incertas. [Resultado real](../reports/replay_multiasset_2026-04.md).
[Componentes, checks, diferenças e execução](REPLAY_MULTIATIVOS.md).

Estado em **16/10/2026**, base V7.6.5 e incrementos datados abaixo, incluindo APP-01/02 e cadastro de análises por carteira.
Foram lidos código, relatórios e resultados de qualificação existentes.
Não foram reexecutados experimentos nem auditados os estados financeiros
correntes. Na organização inicial foram executados apenas checks de
documentação, lint e preservação. DATA-01 chegou a 47 checks direcionados
na extensão abaixo (19 novos, 24 anteriores e 4 do parser);
PAPER-02 reexecutou checks direcionados da integração e contratos reutilizados,
conforme registro abaixo. Os resultados da suíte completa são históricos.
Estado financeiro corrente exige leitura datada.

## Tela de Atividade e registros — DP-23/DP-33, 03/11/2026

A rota `/logs` passa a se chamar "Atividade e registros" e segue a identidade
de produto (tema claro DP-23, sem CSS escuro próprio). Conteúdo em três
partes: cartões "Agora" projetados de `/api/platform/market-base`
(ciclo diário DP-34 e último fechamento DP-27) e `/api/platform/jobs`
(jobs em andamento); o mesmo stream narrativo SSE de `/api/logs` com filtros
por dia, nível e módulo; e a trilha de registros (log narrativo, registros
selados dos runs, journal CallBank), indicando onde cada coisa é guardada.
Cópia antiga que instruía rodar o pipeline ETL legado foi removida. Nenhum
endpoint novo, nenhuma escrita; página keyless-safe.

Incrementos de identidade DP-23 aplicados em produto: cabeçalho padrão
`product-heading` na tela de Mercado (antes usava `ds-title` avulso) e
estado vazio do explorador com próxima ação explícita. Em `product.css`,
chips de estado com vocabulário único (`product-status` sobre `--state-*`)
e cabeçalho de tabela fixo dentro de `ds-table-wrap`. Páginas históricas
(H2, paper, legacy, portfolio, index) ficam intocadas — DP-16.

Nova tela `/agents` (área **Auditoria** · "Voto por agente", ao lado de "Registros e processos" e "Atividade e registros"; Agentes como área principal aponta para `/radar` — ciclo diário): consulta por run selado via projeções existentes (`radar-runs` e `radar-view`), sem endpoint novo, que expande os votos do comitê técnico por agente (Analista 1–5), pregão e ativo, com sinal, confiança e evidências (código · papel) de cada voto, consenso e risco do parecer, além de panorama por agente (último voto e alinhamento ao consenso). Um voto ausente nunca é fabricado: parecer PREPARED aparece sem sinal e falhas como recuperação por replay. Nesta instância keyless, sem registro selado de runs, a tela mostra estado vazio honesto apontando o repositório imutável. Sanity de contrato em `tests/test_agents_ui.py` (a função `expand` da página é executada em node contra a forma de `multiasset_radar.detail`; skip sem node).

Navegação DP-23 revisada: a barra lateral ("sidebar") ganha identidade de produto permanente — seções "Produto" e "Acervo" com rótulos pequenos (hfl-eyebrow), ícones planos por área (`⌂ ⇄ ◉ ◫ ▦`), breadcrumb compacto "Você está em", seções da área visíveis só quando há ao menos duas, acervo e seções com hover, rodapé com perfil e faixa de ambiente, e painel off-canvas abaixo de 1100px (Menu revela/fecha, scroll da página trava). Marca exibida no topo da sidebar; barra superior estreita desaparece em desktop.

Verificação: `scripts/check_docs.py` OK; HTTP externo smoke da tela e das
duas projeções 200. Causa-raiz do "aguardando" corrigida no mesmo ciclo: o
dashboard só logava em console (stderr cru) e `data/logs/hedgefund.log`
nunca existia; o servidor agora anexa handler rotativo (5 MB × 3, `RotatingFileHandler`)
reutilizando o formato de `src/logger.py`, e as linhas de requisição HTTP do
`BaseHTTPRequestHandler` passam pelo logger, então chegam ao arquivo e ao SSE da tela.
Limites: sem Chrome nesta máquina, os browser checks não
rodam aqui; `tests/test_ui_v762.py` apresenta 19 falhas pré-existentes
(asserção de contagem da navegação global espera 5 áreas, shell tem 8) —
reproduzidas idênticas com e sem os arquivos alterados via stash.
O catálogo de preservação continua divergindo deste clone por falta dos
dados selados (mesmo achado B de 02/11).

## SMA/Bollinger na comparação — DP-36, PAPER-05, 23/10/2026

Publicada no Railway em 23/10 após autorização específica de Lucas. As duas carteiras usam o
livro `manual-v1`: mesma cesta, preços, caixa e capital independente de 14/10,
20% do capital por ativo, quantidades inteiras e proventos sem reinvestimento.
Custos posteriores fixados na criação pelo percentual da última configuração
dos agentes (0,03%, também confirmado por GET HTTPS no servidor em 23/10).
SMA 50/200 e Bollinger 20/2 reaproveitam os sinais causais existentes; histórico
de 201/21 pregões serve ao cálculo, sem série de patrimônio anterior a 14/10.

`dashboard/rule_portfolios.py` inicializa as duas carteiras atomicamente e
registra `RULE_DECISION` com dados/versão/sinais congelados e `RULE_EXECUTION`
com as operações no OPEN RAW B3 da sessão seguinte. Também registra manter,
compra com posição já aberta e ausência de operação. Repetir ou interromper não
duplica nem deixa meia cesta. Preço/histórico faltante bloqueia, e a home mostra
atraso. A atualização de mercado avança carteiras já inicializadas; GETs apenas
consultam. Controle manual e agentes não podem movimentá-las; a rotina paga
continua selecionando só a Multiagentes. Home, seletor, operações/sinais e
comparação usam as mesmas projeções existentes. CDI/Ibovespa seguem externos;
Equal Weight e Mínima Variância não entram neste incremento.

Limites: reconstrução produzida agora, identificada pelo horário real do
registro; fator Yahoo da versão disponível, sem afirmar disponibilidade
histórica desse ajuste. O snapshot e os inputs usados ficam vinculados ao
recibo; fechamentos futuros não entram no cálculo. Política/fontes das regras
ficam seladas na criação; alteração exige revisão, sem reescrever o histórico.
Caixa econômico do livro existente, sem liquidação de corretora D+2; sem
shorts, alavancagem ou eventos de ações além dos já suportados pelo livro.

Verificação: 126 testes existentes passaram, um optativo ignorado, mais quatro
testes novos (`tests/test_rule_portfolios.py`) de sinais causais, fonte
congelada, abertura ausente, isolamento de caixa/dividendos, rollback da cesta,
retomada, idempotência, direito a proventos após venda e preservação da referência.
Rodada integrada: **130 aprovados, um ignorado, nove subchecks aprovados**.
Ruff/sintaxe JS aprovados. O verificador global encontra divergências antigas de
baselines nesta árvore Windows; nenhum arquivo alterado nesta entrega está na
lista de divergências de evidências seladas. Não foram recalculados selos.
Prévia em cópia SQLite isolada em `data/cache/rules-preview`: comparação
desktop/celular e telas das duas carteiras/operações verificadas sem POSTs,
sem erros de console, com controles manuais/agentes ocultos e aviso de atraso.
Nas fontes reais locais, ambas acompanharam Buy & Hold de 14 a 20/10; dados
necessários desde 21/10 estão ausentes, sem preenchimento fictício. O SQLite
operacional local e as evidências Legacy não foram alterados.

Publicação e criação no servidor **concluídas**. Acesso recuperado em 23/10: novo fluxo SSH com Google autenticou;
o servidor confirmou que o TCC é o ambiente `tcc` do projeto Centauro ERP
(a conexão antes descartada pelo nome é a correta). Identificadores no
[guia de deploy](DEPLOY_RAILWAY.md). GETs confirmaram taxa de 0,03% e duas
carteiras originais. Backup consistente, `integrity_check=ok`, em
`/app/data/backups/before-rule-wallets-20261023T232120Z`; duas revisões e três
hashes de ordens preservados em `before.json`. Fonte `2baa6c3` enviada ao fork;
uma única alteração de source ficou staged exclusivamente no `tcc` (patch
`561360ca-ef0c-4f50-befa-6293626a8fe2`). A revisão automática inicialmente
recusou o disparo; Lucas respondeu **“Autorizo esse deploy no tcc”**. Deploy
`38c9ee72-2541-4ade-b28a-613f0b8dee46` concluiu SUCCESS, com fonte `2baa6c3`;
restauração de bytes selados aprovada no build, Tailscale/Serve e servidor ativos
às 20:28 de Brasília. Atualização de mercado terminou sem erro; HTTPS 200 e
JavaScript novo conferidos.

Inicialização executada no servidor com `/opt/venv/bin/python` e taxa 0,03%:

| Carteira | ID | Estado observado |
|---|---|---|
| SMA 50/200 | `manual-2c502a1d13774277b647f6e0bc92ec2f` | 5 compras iniciais, 7 decisões e 7 sessões seguintes conferidas; nenhum negócio adicional |
| Bollinger 20/2 | `manual-e671a60b08d54c52991b93ed7cbff122` | 5 compras iniciais, 7 decisões e 7 sessões seguintes conferidas; nenhum negócio adicional |

Ambas começam em 14/10, caixa R$ 177,44, custos R$ 0,00 até a observação; patrimônio
R$ 95.036,38 no fechamento disponível de 22/10, igual ao Buy & Hold. Repetição da
inicialização e do processamento confirmou mesmos IDs e revisões; integridade
SQLite `ok`. As revisões de Buy & Hold/Multiagentes e os hashes das três ordens
anteriores continuam idênticos aos do backup. A rotina continua selecionando
somente Multiagentes; as regras não entram no cadastro de análises dos agentes.
Dados necessários para calcular o sinal de 23/10 ainda faltam na base oficial:
`rule_signal_history_missing:PETR4:2026-10-23`, sem preencher com outra fonte.

Verificação publicada: GETs de catálogo/histórico/seleção e Chrome pela entrada
principal → Comparação mostraram quatro carteiras, seis séries incluindo
Ibovespa/CDI e tabela consistente. Captura em
`data/cache/rules-preview/live/comparison.jpg`. Limite de navegação já existente:
abrir `/comparison` diretamente de uma origem externa pode receber
`local_origin_required`; entrar pela home e usar o menu funciona. Não foi
alterado o guard de origem nesta publicação. Próximo passo: acompanhar a chegada
da base de 23/10 e as próximas sessões. Não copiar o SQLite antigo do PC sobre
o volume da nuvem.

## Execução simulada durante o pregão — DP-35, APP-05, 22/10/2026

Publicada no `tcc` a escolha de Lucas: novas aprovações a partir de 22/10,
entre os cortes de abertura e fechamento, registram `PENDING_INTRADAY`. Antes
do corte inicial continua OPEN oficial B3. O preço usado é o Open da primeira
barra Yahoo de 1 minuto coerente, com volume, iniciada estritamente depois da
aprovação e completa no instante da coleta, na mesma sessão. Não é um tick ao
vivo nem comprovação de execução real. Atraso aproximado de 15 minutos.

O servidor verifica pendências a cada minuto, sem depender da tela ou de
`HFL_DAILY_CYCLE`. Reutiliza o coletor DP-26, os horários/calendário existentes,
o ajuste determinístico de compras ao caixa e a cesta atômica de operações.
Todos os preços precisam estar disponíveis; não lança uma cesta parcial por
falta de cotação. `execution-prices.json` preserva payload completo, hashes,
horários e preço escolhido antes de gravar no livro. Recuperação reaproveita
essa captura e não duplica operações. Sem captura até 30 min após o período
contínuo, registra `NOT_EXECUTED`, sem fallback de fechamento ou do próximo dia.

Prévia e aprovação vinculam modalidade e sessão; se mudarem, exige nova prévia.
Painel, recibo, home, resumo do ciclo e aviso da rotina distinguem intradiário
de leilão. O ciclo automático usa a mesma regra nas tentativas de 12h/16h.
Nova origem reconhecida no histórico como operação do gestor; marcação diária
e prompts continuam usando suas bases anteriores. Não há dependência nova.

Verificação offline integrada: **118 aprovados, um teste de navegador optativo
ignorado** (gestor, intradiário, rotina, universo e histórico). Node confirmou
estados do ciclo e sintaxe dos JS alterados; Ruff aprovado. Casos incluem
cotação antiga/futura/sem fuso/NaN/OHLC inválido, cesta incompleta, prazo final,
falha de escrita e retomada após prazo, idempotência, nova prévia quando muda
a modalidade e ordem CLOSE histórica sem campo de política. Prévia Chrome
do painel real, com estado demonstrativo isolado e sem POSTs, confirmou acentos
e a espera intradiária; evidência privada
`output/railway-migration-20261020/execucao-intradiaria-previa.png`.

**Publicação autorizada em 22/10.** Lucas confirmou o envio e deploy; commit
`4fefe40cf82fccbf5126ea4ecd37962e3f47a559` enviado ao seu fork e fonte do
serviço fixada nessa versão, sem alterar volume ou variáveis. Deploy
`5b2b7739-d8db-44ce-a990-514db37b54ae` aceito às 11:44:20 de Brasília,
inicialmente `QUEUED`, sem iniciar build. O Railway informava incidente de builds
([status oficial](https://status.railway.com/incident/QH8L8B3E)); não foram
criadas tentativas duplicadas. Durante a fila, a versão anterior atendia HTTPS 200.
[PR #2 em rascunho](https://github.com/LuquinhasPS/Hedge-Fund-Lab/pull/2)
registra o novo incremento; PR #1 já estava merged. A ordem WEGE3 aprovada às
10:35 conserva CLOSE: não foi migrada, executada ou reenviada. Nenhuma
inferência real foi acionada por esta verificação.

**Ativação confirmada às 13:41 de Brasília.** Deploy `SUCCESS`, versão ativa no
Chrome após atualizar o painel. Logs: restauração dos bytes selados sem mudar
hashes, Tailscale Running/Serve, servidor iniciado às 12:01:05 e rotina DP-34
habilitada às 09h/12h/16h. GETs HTTPS da home, gestor, cadastro de análises,
mercado e JS retornaram 200. API do gestor oferece `INTRADAY` para novas
aprovações; o JS publicado contém a modalidade e acentos corretos. Cadastro
Multiagentes retorna PETR4/VALE3/ITUB4/WEGE3/BBAS3. Ordem antiga tem exatamente
o mesmo hash da captura anterior ao deploy, ainda CLOSE e sem execução.
Sem erro de mercado ou de inicialização do processador DP-35 observado. Não se
provocou uma operação para testar o fill; esse caso permanece coberto offline.
Evidências privadas: `postdeploy-35-health.json`, `postdeploy-manager-35.json`
e `deploy-intradiario-ativo.png` em `output/railway-migration-20261020/`.

Lucas esclareceu que usa seu fork para disponibilizar o projeto do amigo no
Railway. Origem de deploy confirmada: `LuquinhasPS/Hedge-Fund-Lab`, branch
`fix/railway-daily-cycle-20261021`, fixada no código `4fefe40`. A main do fork
foi sincronizada por Lucas (`212992a`); isso não troca a versão fixada nem
incorpora a branch do PR #2. Não foi feito merge nem push ao repositório do
amigo. Próximo passo operacional: acompanhar a próxima nova aprovação e seu
recibo intradiário, mantendo a ordem antiga sob sua política original.

## Textos do gestor e leilão-alvo — DP-17/DP-33, 22/10/2026

Lucas reportou acentos corrompidos no painel do gestor e perguntou qual preço
executaria a ordem. Corrompidos os literais do próprio `wallet-manager.js`
(UTF-8 interpretado como Windows-1252 e salvo novamente); HTML e texto da
resposta do gestor estavam corretos. Busca nos JS/HTML/Python do dashboard
encontrou os padrões desse erro somente nesse arquivo. Restaurados 226
caracteres, preservando os textos que já estavam corretos. Sem correção em
tempo de execução, novo codec HTTP ou alteração de dados/propostas seladas.

Regressão de rótulos UTF-8 e caso de leilão 22/10 às 10:35 adicionados aos testes
do gestor: 57 aprovados, um browser check optativo ignorado. Sintaxe JS e Ruff
aprovados. Prévia Chrome do painel real, usando somente a resposta capturada,
mostrou leilão, preço, posições, referência e demais acentos corretos. Evidências
privadas em `output/railway-migration-20261020/manager-pending-22.json` e
`gestor-textos-corrigidos.png`. Ainda falta publicar com as correções anteriores.

Registro consultado: proposta `fdf671fcb8cb47fc9970402b8c72a79b`, análise
`radar-ui-1102ef2bde644f1b8220c695df3ffeb7`, ordem aprovada às
10:35:22-03:00 em 22/10, `leg=CLOSE`, sessão 22/10, venda de 293 WEGE3,
sem execução registrada. Usa o fechamento oficial de 22/10 quando publicado e
coletado pela atualização DP-27. R$ 45,21 na prévia é o fechamento de 21/10,
não o preço final. O registro pode acontecer posteriormente, com data econômica
do leilão de 22/10. Nenhuma ordem foi reenviada ou antecipada nesta verificação.

## Etapas do ciclo durante os analistas — DP-17/UX-M4, 22/10/2026

Lucas mostrou Dados aguardando verificação e Orçamento pendente enquanto
Analistas já executava; ao passar ao Gestor, as etapas se corrigiam. Causa no
frontend: `invalidate()` limpa corretamente o preflight/consentimento após
confirmar o lote, mas o resumo do ciclo dependia desse estado temporário e só
reconhecia as etapas anteriores quando todos os pareceres terminavam.

Correção local em `radar-analysis.js`: Dados usa a contagem de inputs com
integridade OK do servidor; Orçamento reconhece a reserva registrada. Erros
atuais por ativo continuam bloqueando; falha antiga de preparo não sobrepõe
inputs já verificados. Consentimentos e validações do backend preservados.
Check `node tests/agent_cycle_check.js dashboard/radar-analysis.js` cobre
execução com preflight limpo, autorização consumida/stale, resultado parcial,
erros atuais e falta real de autorização. Check e sintaxe aprovados.

Consulta apenas de leitura à análise manual
`radar-ui-1102ef2bde644f1b8220c695df3ffeb7`: cinco inputs, integridade OK, quatro
pareceres concluídos, lote RUNNING e reserva US$ 3,31776 naquele instante. Inclui
VALE3, adicionada por Lucas na nova análise; não é a análise automática anterior
de quatro ativos. Prévia local com o estado capturado e os arquivos reais da
interface validada no Chrome: Dados/Orçamento concluídos e resumo em Analistas.
Evidências privadas: `output/railway-migration-20261020/cycle-state-22.json` e
`ciclo-corrigido-previa.png`. Nenhuma chamada ou operação foi disparada.

Ainda não publicado no Railway; próximo passo é publicar junto da correção de
universo após a execução manual, sem reiniciá-la para atualizar a tela.

## Universo após venda total — DP-07/DP-24/DP-34, 22/10/2026

Lucas observou VALE3 ausente após a venda integral. Causa: formulário e rotina
usavam posições atuais como lista de ativos. Correção local em
`radar_analysis_api.default_tickers`: estratégia MULTIAGENT usa sempre os cinco
ativos existentes; a API fornece esse padrão ao formulário e a rotina o reutiliza.
Campo da Multiagentes somente leitura, com explicação de posição zerada; backend
recusa novas análises incompletas. Outras carteiras mantêm seleção editável e
padrão pelas posições. O gestor já considera zero unidades para ativos ausentes
e permite compra sob seus controles; nenhuma nova regra de alocação foi criada.

Verificação offline: 86 testes de análise/rotina/gestor aprovados, um browser
check optativo ignorado; sintaxe JavaScript e check dos estados do ciclo aprovados.
Regressões cobrem VALE3 ausente, carteira inteiramente em caixa, recusa de novo
universo incompleto, criação automática com cinco ativos e preservação exata do
contexto de uma análise antiga com quatro ativos. Nenhuma chamada de provedor.

Ainda não publicado no Railway: Lucas estava executando manualmente a análise
de hoje, cujo universo de quatro ativos permanece imutável. Próximo passo é
publicar a correção em uma janela que preserve esse teste; só novas análises
passam a incluir os cinco. A falha de download diagnosticada abaixo não foi
alterada por esta correção.

## Diagnóstico da tentativa das 09h — DP-27/DP-34, 22/10/2026

Consulta solicitada por Lucas, sem execução manual, novo preparo, inferência ou
alteração do serviço. Registro da rotina pela API: início 09:00:56, término
09:06:32, estado RETRY, e-mail enviado e reserva diária US$ 0. Análise
`radar-ui-0337de26db59410289a78fbc80b0fecd`, alvo 22/10, referência 21/10:
BBAS3, ITUB4 e WEGE3 com inputs congelados; PETR4 sem input, bloqueado por
`IncompleteRead(24005935 bytes read, 62697231 more expected)`. Zero chamadas
de agentes; nova tentativa agendada para 12h. APIs responderam HTTP 200.

Fluxo rastreado: rotina chama `radar_api.post("prepare", ...)`, o mesmo caminho
do botão, que executa `multiasset_radar.prepare`. O extrator de eventos
corporativos herda `_cotahist` do Radar: nova instância por ativo, ano corrente
baixado novamente e inteiro via `urlopen(...).read()`, sem retentativa nesse
download. Recebidos 24.005.935 de 86.703.166 bytes; fechamento prematuro da
resposta, não ausência comprovada da sessão. A exceção ocorre antes da escrita
atômica, e os inputs dos outros ativos são preservados. O agendador disparou;
a falha está na coleta usada também pelo caminho manual. Retry manual pode
funcionar se a transferência completar, sem demonstrar defeito do agendamento.

Railway consultado pelo navegador: mesmo deploy ativo e serviço online;
logs mostram servidor atendendo consultas. O bloqueio de dados é tratado e
persistido no registro/diagnóstico, sem traceback no log da tentativa. CLI
recusou autenticação e o conector não retomou após autenticar. O
[incidente oficial do Railway](https://status.railway.com/incident/QH8L8B3E)
informa invalidação de tokens/sessões e problemas de builds; não comprova relação
com o download interrompido. O [comunicado de segurança de 21/10](https://blog.railway.com/p/security-disclosure-wednesday-october-21st)
recomenda trocar os segredos armazenados na plataforma. Não foi verificada a
validade atual das chaves Gemini/Resend; não foram lidas ou alteradas.

Evidências privadas em `output/railway-migration-20261020/market-22.json`,
`analysis-22.json` e `readiness-22.json`; os arquivos de captura do CLI estão
vazios porque a autenticação foi recusada. Próximo passo autorizado por Lucas:
ele repetir apenas o preparo na mesma análise antes das etapas pagas; correção
de robustez do download permanece proposta, não aplicada.

## Recorrência do acesso Chrome — DP-34, 21/10/2026

Às 01h de São Paulo, Lucas voltou a relatar falha de acesso. Deploy
`5a1c528f-6eac-45dc-a3a9-ec9a99e267b9` concluído, SUCCESS, uma réplica online,
sem trabalho pendente. Aplicação local HTTP 200, Tailscale Running/Online,
Serve correto e nenhuma advertência de saúde. Confirmado `TS_DEBUG_MTU=1280`
no processo do daemon; ainda assim, HTTPS clássico respondia 200 e TLS imitando
Chrome expirava em 12 segundos. O ajuste anterior não resolveu a recorrência.

Configurado `TS_DEBUG_ALWAYS_USE_DERP=true` só no serviço de `tcc`, sem rebuild,
e reiniciado apenas o daemon Tailscale com essa variável. Identidade, Serve,
processo Python, agendador e dados preservados. Dez novas conexões Chrome ao
longo de 34 segundos responderam HTTP 200 (0,57–0,84 s); cliente confirmou relay
`iad`, sem endereço UDP direto. A própria aba antes em `ERR_CONNECTION_RESET` carregou patrimônio,
cotações e gráfico após recarregar. Evidências privadas ignoradas pelo Git:
`output/railway-migration-20261020/relay-acceptance.json` e `acesso-relay.png`.

O relay contorna o caminho UDP direto; a causa exata da falha nesse caminho não
foi determinada. Mantidos TLS, validação de certificado e acesso só pela tailnet.
A variável está salva na configuração para próximos deploys; nesta verificação
não houve reinício completo da aplicação. Limite: relay pode aumentar a latência.
Próximo passo continua conferir a primeira rodada automática e seu aviso.

## Cotações e agentes no Railway — DP-27/DP-34, 21/10/2026

Corrigido o bloqueio de integridade da imagem: finais de linha das fontes
congeladas restaurados somente quando reproduzem seus SHA-256 originais;
recuperadas as três capturas HTML com finais mistos, com hashes e tamanhos
idênticos aos do catálogo selado. Nenhum selo recalculado. `.gitattributes`
preserva as capturas e o build roda `scripts/restore_frozen_bytes.py`, recusando
conteúdo que não reproduza o original.

Deploy de verificação `ab25ae1b-15ea-43fd-bbb4-ae5f0ce0915a`: APIs HTTPS de histórico
e agentes voltaram a responder. Fechamento RAW B3 de 20/10, cinco posições sem
preços faltantes: Buy & Hold R$ 98.777,70; Multiagentes R$ 99.113,82. Oito análises
anteriores preservadas. Download diário da B3 testado no servidor: 470.840 bytes,
pregão 20/10, uma linha para cada ativo, SHA-256
`cc1d527231edc8d473492439453997b19c5af2977739aad83d8e8e6a88dfc784`.
Modelo configurado disponível na consulta gratuita do Google; e-mail de teste
aceito pelo Resend. Não foi executada inferência paga nesta verificação.

Gestor da carteira passa a ter teto de reservas de US$ 4 por dia de São Paulo,
sem consumir o teto acumulado selado do Global PM Legacy. O teto combinado da
rotina (analistas + gestor, todas as tentativas) continua US$ 4. Datas de reserva
entram no preflight/token; reservas incertas continuam contando. Ordem já
aprovada aguardando preço oficial adia a rotina antes de criar análise/gastar:
há uma ordem para OPEN de 21/10, preservada sem execução antecipada.
CDI ainda não publicado, quando devolvido pelo SGS como envelope 404 em HTTP
200, vira lacuna; outros envelopes continuam recusados.

Verificação offline: 96 testes ativos aprovados e um browser check optativo
ignorado; 20 checks de restauração/calendário aprovados (20 subchecks), 37 de
mercado/web e 11 da rotina após o gate de ordem pendente; quatro do CDI. Um
check histórico de exportação sintética Legacy mantém divergência de
fingerprints de implementação; não alterado o fixture/ledger selado para fazê-lo
passar.

**Ativação concluída em 21/10:** `tcc` fixado no commit
`60020aca758ec86e4879401c62c0a95d818f6046`, branch
`fix/railway-daily-cycle-20261021`, [PR em rascunho](https://github.com/LuquinhasPS/Hedge-Fund-Lab/pull/1).
Deploy `78fe344b-ad78-4fab-85e8-62459dbc182f` ativo e SUCCESS; flags
`HFL_DAILY_CYCLE=1` e `HFL_MARKET_BASE_AUTOUPDATE=1`. Logs confirmam o agendador
09:00/12:00/16:00; API confirma teto US$ 4 e rotina habilitada. Atualização ao
iniciar terminou sem erro: Yahoo/IBOV, CDI e proventos consultados, nenhum provento
novo ou ordem lançada; ordem OPEN 21/10 continua aguardando preço oficial.
Primeira tentativa agendada: 21/10 às 09:00, ainda futura na verificação.

**Rede:** reproduzido timeout de TLS do Chrome (inclusive com `curl_cffi`
imitando Chrome); cliente clássico e HTTP/2 funcionavam. `TS_DEBUG_MTU=1280`
no contêiner fez o teste Chrome retornar 200 em três conexões novas e a página
real exibir cotações, patrimônio e gráfico das duas carteiras. Ajuste configurado
nas variáveis do serviço e aplicado ao daemon em execução, com a identidade
preservada. Sem troca de cifra, desativação de TLS ou exposição pública. Houve
uma falha de builder ao aplicar a variável; nova tentativa usa o mesmo commit,
sem interromper o deploy saudável anterior. Evidências locais:
`output/railway-migration-20261020/final-acceptance.json` e
`cotacoes-restauradas.png`. Próximo passo operacional: conferir o registro/e-mail
da tentativa das 09:00 e a chegada do preço oficial da ordem pendente.

## Volume do Railway — DP-34, 20/10/2026

A pedido de Lucas, criado o volume `hfl-data` (20 GB, ID
`8f660448-45ed-4a61-b145-118915e7b924`) no projeto Centauro ERP, ambiente `tcc`,
serviço `impartial-comfort`, região `us-east4-eqdc4a`, montado em `/app/data`.
Verificação pela API: volume live e montagem associada ao serviço. O deploy
`a200b35e-d20e-4b73-a547-692da2421cc6` chegou a SUCCESS; logs confirmam Tailscale
Running, Serve ativo e servidor Python iniciado. O novo endereço anunciado é
`https://hedge-fund-lab-1.tail2f2f04.ts.net/` (sufixo `-1`, diferente do primeiro
nó efêmero). O certificado estava em emissão no último log observado; acesso
pelo navegador, migração de `data/` e ativação da rotina continuam pendentes.
O volume passa a preservar os dados e a identidade do Tailscale dos próximos boots.
Nenhuma migração ou inferência foi executada nesta etapa.

## Migração para o Railway — DP-34, 20/10/2026

Lucas autorizou a cópia de `data/`. Dashboards locais parados; destino sem eventos
financeiros anteriores e rotina/coleta automática em `0`. Transferência pelo SSH
do Railway (SSH Tailscale não respondeu): 23.112 arquivos, 2.592.611.142 bytes de
dados, excluindo cache, tmp, logs e `radar/tmp*`; arquivo de transporte com
2.640.168.960 bytes. Cada arquivo conferido por SHA-256 após a extração e novamente
em `/app/data`; registro Radar com hash
`68ec52811290b53786ef0e5e4d7d063aec4ff622b190b60ec361ff94b19fa689`.
SQLite íntegro, mesmos 20 eventos; API HTTPS retorna Buy & Hold e Multiagentes
com projeções integralmente iguais às locais. Histórico do cadastro excluído
também preservado. Identidade Tailscale mantida após reinício; home HTTPS 200.

Railway passa a ser a cópia de trabalho. Dados locais preservados, servidor local
parado. Arquivo de transporte local e relatórios em
`output/railway-migration-20261020/` (ignorados pelo Git); arquivo temporário de
transporte removido do servidor após a conferência. Manifestos da migração e
backup pré-migração preservados em `/app/data/.migration-20261020/`.

**Limites observados no código publicado:** o histórico de patrimônio retorna
400 por `original_source_changed` em `multiasset_radar.frozen_sources`; a página
dos agentes retorna 400 por `observed_evidence_bytes_mismatch`. Três capturas de
`pilot_market_data_2026` no Git não correspondem aos bytes esperados pelo catálogo
selado (`official_notices.html`, `cash_equities_week_ion.html`,
`download_selector.html`); há também divergências entre fontes Git e o manifesto
congelado. São verificações de arquivos da imagem, não divergências da cópia de
`data/`. Não alterados selos/evidências para contornar esses bloqueios. Rotina e
coleta seguem desligadas; próximo passo é resolver a compatibilidade dos bytes
selados no deploy e o teto acumulado do gestor antes da ativação diária.

## Ciclo diário autônomo da Multiagentes — DP-34, 20/10/2026

`dashboard/daily_cycle.py`, ligado só com `HFL_DAILY_CYCLE=1` (thread no processo do
servidor). Em pregão B3, 09:00, 12:00 e 16:00 (America/Sao_Paulo; a última janela vai
até o corte do leilão de fechamento): atualização de mercado (DP-27) → análise com alvo
hoje e dados até o último pregão encerrado, que precisa estar publicado pela B3 →
preparo gratuito → analistas pagos → gestor (taxa da proposta anterior da carteira) →
prévia DP-33 → aprovação automática só sem alerta de tese velha e sem recusa do backend.
Teto de US$ 4,00 de reserva por dia (analistas + gestor, todas as tentativas). Cada
autorização fica registrada como "DP-34 rotina diária" em
`data/platform/daily-cycle/<dia>/` (`attempt-*.json` e `day.json`, selados e imutáveis);
retentativas reaproveitam a análise e a proposta do dia. Aviso por e-mail via Resend
(`HFL_RESEND_API_KEY`, `HFL_NOTIFY_TO`, `HFL_NOTIFY_FROM`); sem chave, registra "e-mail
não configurado". Últimos registros em `GET /api/platform/market-base` → `daily_cycle`.
Tentativa manual: `python dashboard/daily_cycle.py` (com o servidor parado). Servidor
aceita `HFL_PUBLIC_HOST` (nome MagicDNS do Tailscale, Origin https). Verificação: testes
offline com fakes (`tests/test_daily_cycle.py`); nenhuma execução real.
Limites: o teto global do Gestor (US$ 5 acumulados, contrato selado) bloqueia o gestor
após ~31 chamadas; a tentativa das 16:00 pode passar do corte das 16:50; reinício no meio
de uma tentativa repete o horário, sem repetir chamada paga já reservada.

## Pregão encerrado e ainda não publicado pela B3 — DP-27, 20/10/2026

Incidente: análise `radar-ui-2a50db4164c84195a7d8cae2728e24f4` (alvo 21/10, dados
até 20/10) criada às 20:56; o preparo terminou às 20:59 (job `COMPLETED`, não
travado: ~3 min baixando o COTAHIST anual) com os cinco ativos bloqueados por
`KeyError: Timestamp('2026-10-20')`. Causa: o formulário usava o calendário
(`last_closed`, fechado a partir das 18:00), mas o arquivo da B3 só trazia até
19/10; o preparo selado (`scripts/multiasset_radar.py:307`, `rawbars.loc[end]`)
indexa a sessão antes da própria checagem `no_trading_on_reference_session`.
Correção fora dos módulos selados: `market_base_api.published()` (último pregão na
base oficial); o formulário oferece e aceita no máximo esse pregão, com
`reference_note` explicando a lacuna; o gate do `/radar` recusa preparo oficial de
sessão não publicada (`reference_session_not_yet_published_by_b3`), sem baixar nada;
a conferência por ativo mostra a lacuna e a próxima ação em português. Limite: base
vazia volta ao calendário; base desatualizada exige "Atualizar" após a publicação;
a mensagem do topo do `/radar` ainda lê o `last_prepare.json` selado (KeyError cru).

## Tela dos agentes mais direta — DP-17, 20/10/2026

Pedido de Lucas: menos cliques e rolagem no ciclo diário. Passos gratuitos agora
andam sozinhos; os quatro consentimentos (orçamento, chamada paga dos analistas,
chamada paga do gestor e aprovação financeira) continuam separados e explícitos.
- Cadastro: a carteira Multiagentes vem selecionada; criar a análise já inicia a
  verificação de dados (`auto=1`, sem custo).
- Dados e custo: ao ficar pronto, o foco vai para o próximo consentimento
  (teto de orçamento, que continua digitado, ou a chamada paga); durante o lote
  pago, progresso "X/Y pareceres"; quórum completo abre Resultados sozinho.
- Gestor: a última taxa digitada é lembrada no navegador (`localStorage`); sem
  proposta, a proposta é preparada sozinha; proposta só preparada mostra a
  estimativa e o consentimento pago; plano aprovável abre a prévia sozinho.
- Barra de etapas fixa no topo.

Verificação: harness do Radar (`radar_budget_ui_check.js`, com progresso e troca
para Resultados), check Chrome do gestor (`HFL_MANAGER_BROWSER=1`, preparação e
prévia sem clique, foco no consentimento, taxa lembrada) e check Chrome de
orçamento aprovados; 116 testes Python direcionados aprovados. O check Chrome de
criação de análise (`radar_analysis_browser_check.mjs`) já falhava antes desta
mudança (foco inicial e POST intradiário da home) e não foi corrigido.
Limite: o início automático da verificação após criar não tem check próprio.
Próximo passo: usar alguns dias e decidir com Lucas se um consentimento pago
único para analistas + gestor vale a mudança de regra (DP-13/16/24).

**Segunda passada, 20/10:** a tela vira um ciclo visual no topo de /radar
("Ciclo da análise"): barra-resumo (carteira, dia-alvo, dados até, início e
próxima ação) e 8 etapas ligadas (Análise criada → Dados → Orçamento →
Analistas X/Y → Gestor → Prévia → Aprovação → Leilão) com estado ao vivo
(concluído, em andamento, aguardando você, bloqueado com motivo e "Ver
diagnóstico", aguardando o mercado). Clicar numa etapa leva ao controle dela; as
abas foram removidas; comparação recolhida; consentimentos e APIs inalterados.
Estados derivados por `HFLCycle.nodes()` (`dashboard/radar-analysis.js`) a
partir do que radar.js, radar-analysis.js e wallet-manager.js já buscam (evento
`hfl:cycle`). Verificação: `tests/agent_cycle_check.js`, harness do Radar, check
Chrome do gestor e 108 testes Python/navegador aprovados. Limites: duração só do
último job; sair da etapa Dados descarta o preflight (segurança de consentimento).

**Yahoo provisório, 20/10 22:11:** com a B3 já publicada, o preparo de 20/10
bloqueou com "no adjustment factor around 2026-10-20": o Yahoo já tinha a linha
diária de 20/10, mas com volume 0 (provisória), e o extrator selado descarta
linhas sem volume. Mudanças: o diagnóstico (`platform_api.provisional_yahoo`)
explica "Yahoo ainda não consolidou o pregão… prepare mais tarde ou use dados
até <pregão anterior>" quando o fator ausente é o do próprio pregão; cada
atualização de mercado registra em
`data/platform/stock-history-v1/yahoo-consolidation.json` o último horário com
volume zerado e o primeiro com volume (`stock_history_api.consolidation`, só
para ativos ainda pendentes; resultado em `last.yahoo_volume`). Limite: sem
agendador (DP-13), o registro é um intervalo entre atualizações, não a hora
exata. Verificação: 82 testes direcionados aprovados (2 novos), ruff limpo.

## Execução no leilão oficial — DP-33, APP-05, 19/10/2026

Decisão de Lucas sobre o [relatório de relógio de dados e preço de
execução](../reports/Relógio%20de%20dados%20e%20preço%20de%20execução.md).
`dashboard/auction_orders.py`: grade com cortes 09:45 e 16:50
(America/Sao_Paulo) e regimes de horário de verão dos EUA como dados editáveis
(troca de 03/11/2025 com fonte; 09/03/2026 e 02/11/2026 inferidas, a confirmar
por ofício da B3). Aprovar grava ordem selada e imutável na pasta da proposta,
uma por carteira, sem alterar caixa ou posições; a atualização de dados
(`_run`) liquida ao PREABE/PREULT oficial da sessão-alvo pelo `batch()`
existente: vendas antes, compras reduzidas em ações inteiras se faltar caixa
(registrado), ativo sem preço não executado, nada inventado, idempotente pelo
livro. Validade até os leilões do pregão-alvo; expirada grava dados de custo
de oportunidade. Prévia: retrato selado da cotação atrasada (DP-26 reutilizada,
valor, fonte, atraso, horários, estado do pregão, hash); fora do pregão usa o
último fechamento oficial marcado como tal. Faixa por volatilidade (σ60 de
log fechamento/abertura, dobrada nos 30 minutos iniciais) recusa a aprovação
com pedido de nova prévia, sem chamada paga; alerta de tese velha exige
ciência explícita (`acknowledge_stale`). Os quatro preços chegam ao `source`
da operação. A alocação aplicada em 19/10 10:43 segue a regra antiga.

Faixas reais (σ de 60 pregões até 16/10): tolerância de 15 min entre 0,74% e
1,19%, de 60 min entre 1,49% e 2,00%; alerta de tese velha na abertura entre
2,61% e 4,16%.

Verificação: `poetry run pytest tests/test_wallet_manager.py tests/test_market_base.py tests/test_portfolio_history.py tests/test_dividends.py tests/test_manual_portfolio.py tests/test_legacy_web.py tests/test_stock_history.py tests/test_backtest.py tests/test_radar_network_isolation.py -q` → 149 aprovados, 1 ignorado; check de navegador do gestor com provedor falso (`HFL_MANAGER_BROWSER=1`) aprovado; checks da home, Proventos e Comparação PASS.

Limites: troca de horário de novembro não confirmada; travas só no processo;
ordem sem preço bloqueia nova aprovação da carteira até liquidar; σ sem ajuste
de desdobramento; alterar `wallet_manager_api.py` tornou não aplicáveis as
propostas anteriores. Primeiro uso real previsto para 20/10.

**Correção de 20/10 (prévia depois do pregão):** no primeiro uso real, a prévia
das 17:10 mostrou o fechamento de 19/10 como "cotação atrasada" (WEGE3 a
R$ 47,67 com o pregão de 20/10 em +1,9%), porque fora do pregão contínuo o
retrato caía no último fechamento da base, e o COTAHIST do dia só chega na
manhã seguinte. Variação, faixa e alerta de tese velha ficavam cegos
justamente para aprovações que vão ao leilão de abertura seguinte. Agora o
retrato usa o fechamento oficial do pregão relevante (hoje, se ele já terminou,
senão o último fechado) quando ele está na base; sem ele, usa a última barra
coerente do Yahoo desse pregão (registro vivo até 18:00, arquivo selado da DP-26
depois), marcada como pregão encerrado e contada como sessão inteira no alerta.
Yahoo indisponível aparece como `INTRADAY_UNAVAILABLE`, não como pregão fechado.
Limite: a última barra do Yahoo é o último negócio do contínuo, não o leilão de
fechamento. Verificação: mesmo conjunto direcionado acima → 150 aprovados,
1 ignorado (teste novo para 17:10 e para a manhã seguinte antes do COTAHIST);
check de navegador do gestor aprovado.

## Proventos no livro, backtest de regras e pesquisa — DP-30 A, DP-31, 18/10/2026

Proventos (DP-30 opção A): recebidos viram lançamento `DIVIDEND` no livro
(`manual_portfolio_api`), validado como operação, com chave idempotente
carteira+ativo+data-com+pagamento+tipo; o replay credita o líquido no
pagamento e o invariante fecha com proventos recebidos. A atualização de
dados lança os RECEBIDO ainda não lançados (Buy & Hold incluído); a receber e
anunciados seguem calculados na leitura. O histórico deixou de somá-los na
leitura (patrimônio idêntico antes e depois do lançamento). O gestor usa o
caixa do livro, agora com proventos; lançar provento invalida proposta aberta
("A carteira mudou (provento lançado ou nova operação). Abra uma nova
análise."). Alterar o módulo contábil torna não aplicáveis propostas criadas
antes (apenas consulta), como já previsto pelo contrato do gestor. Nenhum
provento real a lançar hoje.

Backtest de regras (DP-31): `GET /api/lab/backtest` e painel no Laboratório,
sobre preços ajustados da base local, com Ibovespa e CDI nas mesmas sessões e
métricas de `src/backtesting/metrics`. Rodada real 2016-01-04 → 2026-10-16,
cinco ativos com pesos iguais: 25,6% a.a. sem rebalanceamento e 25,4% a.a.
trimestral, contra 16,1% do Ibovespa e 9,8% do CDI; drawdown máximo −45,3% e
−42,6% (covid). Viés de seleção: ativos escolhidos hoje; resultado histórico,
não previsão.

Pesquisa ([documento](PESQUISA_MUNICAO_AGENTES.md)): recomenda começar por
resumos determinísticos selados por sessão, só com dados locais, entregues ao
gestor (analistas seguem cegos); estatística de padrões com taxa base, n e
intervalo de Wilson ("5 de 6" tem IC 95% de 43,6% a 97,0%); avaliação por
braço sombra pareado; aponta que o fator Yahoo mais recente em `series()` não é
as-of e que o orçamento acumulado de US$ 5 limita a ~12–15 sessões pareadas.
Decisões listadas no documento, a registrar como DP-32.

Verificação: `poetry run pytest tests/test_manual_portfolio.py tests/test_dividends.py tests/test_portfolio_history.py tests/test_wallet_manager.py tests/test_market_base.py tests/test_legacy_web.py tests/test_radar_network_isolation.py -q` → 91 aprovados, 1 ignorado; `tests/test_backtest.py` + legacy + histórico → 53 aprovados; checks de navegador backtest, home, Comparação, Proventos e atualização PASS (desktop/celular). Testes da base de mercado deixaram de acessar a rede e o livro real pelo job.

Limites: lançamento de provento sem correção/anulação; correção de operação
após lançamento é reportada como divergência, não ajustada; backtest com
frações, sem lotes, e Sharpe com CDI médio do período.

Próximo passo: decisões da pesquisa (DP-32); fator Yahoo as-of se padrões
forem usados.

## Proventos — DP-30, APP-04, 17/10/2026

Entrega na árvore de trabalho até o commit. Fonte: consulta pública da B3
`listedCompaniesProxy/CompanyCall/GetListedSupplementCompany` (uma chamada por
emissor, sem autenticação, user-agent do projeto), lista `cashDividends` com
data-com, pagamento, valor por ação, tipo e ISIN. Classe pelo ISIN (ACNOR = ON,
ACNPR = PN); outros instrumentos descartados; parcelas ficam como linhas próprias.
`dashboard/dividends_api.py` valida os campos, normaliza (DIVIDENDO, JCP, OUTRO com
o rótulo original) e grava snapshots selados imutáveis por ativo em
`market-base-v1/dividends/`, com ponteiro `latest.json`; snapshot igual ao anterior
não é regravado. A atualização da base (DP-27) chama a coleta; falha de um ativo
não interrompe os demais.

Direito pela posição ao fim da data-com (replay existente); JCP líquido de 15%,
dividendo integral; Anunciado quando a data-com é futura (quantidade atual,
marcada como estimada), A receber entre data-com e pagamento (ou pagamento a
definir), Recebido a partir do pagamento. O histórico de patrimônio ganha
`dividends`, `dividends_received`, `dividends_receivable` e `cash_available`; o
patrimônio inclui recebidos e a receber; o caixa do livro não muda e o a receber
nunca entra como caixa. Telas: página Proventos (totais, eventos, fonte e horário
da consulta), caixa da home com recebidos, "A receber" no card de patrimônio,
linha de proventos na Rotina do dia, coluna na tabela de patrimônio e nota da
Comparação que deixa de dizer que as carteiras ignoram proventos.

Carga real em 17/10: PETR4 12 eventos, VALE3 5, ITUB4 16, WEGE3 8, BBAS3 10
(data-com de 31/10/2025 a 30/09/2026). Nenhuma data-com desde 13/10: as duas
carteiras mostram R$ 0,00 recebido, a receber e anunciado, valor real.

Verificação:
- `poetry run pytest tests/test_market_base.py tests/test_reference_rates.py tests/test_dividends.py tests/test_portfolio_history.py tests/test_legacy_web.py tests/test_wallet_manager.py tests/test_manual_portfolio.py tests/test_market_update.py tests/test_radar_network_isolation.py tests/test_stock_history.py -q` → 101 aprovados, 1 ignorado.
- `node tests/dividends_browser_check.mjs <base> <out>` PASS com dados reais (desktop/celular, somente GET); com `MOCK_DIVIDENDS=1` exercita eventos sintéticos rotulados como teste. Checks da home, Comparação e diálogo de atualização continuam PASS.

Limites:
- Histórico da fonte de cerca de 12 meses; o endpoint com histórico longo não traz data de pagamento.
- JCP sempre a 15%; sem bonificação, desdobramento ou units.
- Data de pagamento não interpretável faz o ativo falhar de forma explícita.
- O gestor (APP-05) ainda lê o caixa do livro, sem os proventos recebidos.

Próximo passo: acompanhar o primeiro provento real das carteiras; levar
`cash_available` à prévia do gestor.

## CDI, códigos antigos e user-agent da B3 — DP-28/29, 17/10/2026

Entrega na árvore de trabalho, sem commit, aguardando revisão de Lucas. Lucas incluiu o CDI na DP-28 (Banco Central, SGS série 12) e decidiu normalizar códigos antigos da B3 (DP-29). `dashboard/reference_rates_api.py` busca a série em janelas de 9 anos desde 03/01/2000 e, depois, em incrementos; cada janela vira um JSON selado e imutável em `market-base-v1/rates/`, e datas sobrepostas divergentes são registradas como conflito. Acúmulo: a taxa da data d rende de d até o próximo dia útil; índice 1,0 na âncora. A mesma atualização da base (job DP-27) atualiza o CDI; `benchmark` inclui `cdi`; a Comparação mostra o CDI em linha pontilhada e a linha "CDI (referência)" na tabela. Carga real: 6.728 dias de 03/01/2000 a 15/10/2026; 16/10 ainda não publicado pelo BC.

Códigos antigos (DP-29): `ALIASES = {"ITAU4": "ITUB4"}` em `dashboard/market_base_api.py`; linhas de ITAU4 viram ITUB4 com `source_symbol: "ITAU4"`; registros suplementares imutáveis `b3/COTAHIST_A<ano>.ZIP+ITAU4.json` para 2000–2009, extraídos de anuais rebaixados só para o código antigo. ITUB4 agora desde 03/01/2000 (6.642 linhas, 1 lacuna, 0 conflitos).

User-agent (Radar, 403): a B3 recusa o user-agent padrão do Python. O servidor instala ao iniciar um opener que envia "HedgeFundLab/1.0 (uso local; TCC)" somente para hosts `*.bmfbovespa.com.br` (`market_base_api.install_b3_user_agent`), sem editar o módulo selado `src/pipeline/b3_official.py` e sem alterar chamadas a outros domínios (ex.: inferência).

Verificação:
- Renome ITAU4 → ITUB4: ITAU4 de 03/01/2000 a 19/05/2009, ITUB4 desde 20/05/2009, zero pregões sobrepostos; último fechamento ITAU4 29,45 vs primeiro ITUB4 30,03 (+1,97%).
- `poetry run pytest tests/test_market_base.py tests/test_reference_rates.py tests/test_portfolio_history.py tests/test_legacy_web.py tests/test_wallet_manager.py tests/test_manual_portfolio.py tests/test_market_update.py tests/test_radar_network_isolation.py tests/test_stock_history.py -q` → 97 aprovados, 1 ignorado. Os testes usam `HFL_RATES_OFFLINE=1` (conftest) e não chegam à rede.
- `node tests/comparison_browser_check.mjs <base> <out>` PASS com Ibovespa e CDI (desktop e celular, somente GET); captura revisada.
- Ao vivo: urlopen simples da B3 retornou 200.

Limites:
- WEGE4 não traduzido: negociou junto com WEGE3 (61 pregões em comum, classes distintas até 31/05/2007); WEGE3 segue desde 08/09/2004 com 616 pregões sem negócio; misturar exige decisão de Lucas.
- CDI com defasagem de publicação: 16/10 ainda não publicado pelo BC.
- Lacunas de datas do CDI não são detectadas.
- O opener existe só no servidor; CLIs fora dele não instalam o opener.
- O servidor do Lucas na porta 8081 foi iniciado antes da consulta do Ibovespa e precisou ser reiniciado para ela aparecer.

Próximo passo: commit desta entrega após revisão de Lucas; APP-04 (proventos) conforme DP-30, ainda não entregue.

## Comparação com retorno acumulado e Ibovespa — DP-28, APP-03/UX-M5, 16/10/2026

Entrega na árvore de trabalho, sem commit, aguardando revisão de Lucas. Lucas decidiu (DP-28, 16/10) a opção A
(retorno acumulado em %, não índice base 100) e a inclusão do Ibovespa. A página Comparação
(`/comparison`) usa `GET /api/portfolio/history` de cada carteira. O gráfico mostra o retorno
acumulado em % das carteiras do mesmo grupo desde o início comum (ponto "Início" = 0%); lacunas ficam sem valor,
nunca viram zero. O Ibovespa aparece como linha tracejada de referência externa. A tabela, acessível por sessão,
traz patrimônio marcado e data, retorno desde o início, dia, diferença vs Buy & Hold em p.p. (mesmo grupo e mesmas
datas), caixa, operações e custos, e a linha "Ibovespa (referência)". O subtítulo da página é próprio. Carteiras
pessoais ficam fora do grupo (DP-19); carteira do grupo com início diferente fica fora do gráfico, com aviso.

Ibovespa: `^BVSP` do Yahoo, coletado pela mesma atualização da base de mercado (job DP-27; baixa só quando falta o
último pregão), guardado como snapshot "IBOV" no acervo Yahoo, fora do intradiário e do explorador. O endpoint
`GET /api/platform/market-base/benchmark?since=YYYY-MM-DD` é somente leitura e estrito (400 em data inválida ou
parâmetro extra); devolve o fechamento-âncora, o último antes de `since` (as carteiras entraram com fechamentos de
13/10, DP-20), e os pregões seguintes. Classificação: referência externa; não marca patrimônio nem alimenta agentes.
Carga real: 8.292 pregões desde 27/04/1993; 178 dias sem fechamento válido viram lacuna.

Nota da tela: retorno sobre o capital inicial, por fechamentos B3 marcados. O Ibovespa inclui proventos reinvestidos
e as carteiras ainda não (APP-04). A diferença é descritiva e não indica superioridade (DP-09).
Valores em 16/10: Buy & Hold −1,55% e Multiagentes −1,52% (14/10 → 16/10; diferença +0,03 p.p.); Ibovespa −0,70%
(13/10 → 16/10).

Verificação:
- `poetry run pytest tests/test_market_base.py tests/test_portfolio_history.py tests/test_legacy_web.py tests/test_wallet_manager.py tests/test_manual_portfolio.py tests/test_market_update.py tests/test_radar_network_isolation.py tests/test_stock_history.py -q` → 92 aprovados, 1 ignorado.
- `node tests/comparison_browser_check.mjs <base> <out>` → PASS em desktop e celular com Ibovespa real (somente GET); capturas revisadas.
- Checks de navegador da home e do diálogo de atualização continuam PASS.

Limites:
- Amostra de 3 pregões.
- CDI ainda não incluído (decisão futura, DP-28).
- Fator Yahoo vem do snapshot mais recente, não as-of.
- Ibovespa é fonte Yahoo, não oficial B3.

Próximo passo: commit após revisão de Lucas; depois APP-04 (proventos), aliases ITAU4/WEGE4 e decisão com Lucas sobre o Radar ler a base.

## Base de mercado local — DP-27, APP-03/DATA-01, 16/10/2026

Entrega na árvore de trabalho, sem commit, aguardando revisão de Lucas. Lucas autorizou
(DP-27, 16/10) o download automático da B3 para uso local, sem redistribuição. A
implementação ([módulo](../dashboard/market_base_api.py)) guarda um JSON selado por
arquivo COTAHIST em `data/platform/market-base-v1/b3/`, com URL, `raw_sha256`, bytes,
`acquired_at` e parser; só as linhas dos cinco ativos são mantidas (o ZIP é descartado).
Parser de uma passagem com os mesmos filtros de `b3_official.read_cotahist`; teste confere
igualdade. Por sessão: OHLC, preço médio, quantidade, número de negócios e volume financeiro
RAW. `series()` acrescenta fator de ajuste Yahoo e fechamento ajustado do snapshot Yahoo
mais recente. Consultas "as-of" veem só sessões até a data da decisão.

Atualização incremental: anuais de 2000 ao último ano uma vez; anual do ano corrente quando
faltam mais de 10 sessões; caso contrário, diários. 404 = "B3 ainda não publicou" (retentado
na próxima vez). Roda em segundo plano ao iniciar o servidor (`main()`; desativável com
`HFL_MARKET_BASE_AUTOUPDATE=0`, que os testes definem) e pelo botão "Atualizar dados da
bolsa" (`GET /api/platform/market-base`, `POST /api/platform/market-base/update`, com as
verificações de CSRF/origem existentes). A mesma rotina atualiza o snapshot diário Yahoo só
quando falta o último pregão fechado, sob o lock do explorador.

Cabeçalho: mostra cobertura por ativo, último pregão fechado, progresso e resumo; a
preparação das análises do Radar sai do diálogo e fica em Agentes. Home: `quote_book` também
usa a base; divergência com referências do Radar vira lacuna explícita.

Carga real em 16/10, 22h: 27 arquivos anuais (2000–2026), 4,1 MB. PETR4, VALE3 e BBAS3 desde
03/01/2000; ITUB4 desde 20/05/2009 (antes, ITAU4); WEGE3 desde 08/09/2004, com 616 sessões
sem negócio, provavelmente quando a classe mais negociada era a WEGE4 (a confirmar). Fechamentos de 13 e 14/10 iguais às referências do
Radar, sem conflito; financeiro/(média×quantidade) entre 1,0000 e 1,0003, confirmando os
deslocamentos de layout. 15 e 16/10 agora disponíveis nas duas carteiras; período "Dia"
preenchido.

Achados: a B3 responde HTTP 403 ao user-agent padrão do Python; a base envia
"HedgeFundLab/1.0 (uso local; TCC)". O módulo selado `src/pipeline/b3_official.py`, usado
pela preparação de análise do Radar, baixa com o agente padrão, então novas sessões do Radar
provavelmente falharão com 403. Não alterado (selado). Resolvido em 17/10 pelo opener de user-agent da B3 no servidor (seção acima). Anuais descompactados chegam a centenas
de MB; limites de 2 GB por membro e 512 MB de download, com leitura em streaming.

Verificação:
- `poetry run pytest tests/test_market_base.py tests/test_portfolio_history.py tests/test_legacy_web.py tests/test_wallet_manager.py tests/test_manual_portfolio.py tests/test_market_update.py tests/test_radar_network_isolation.py tests/test_stock_history.py -q` → 90 aprovados e 1 ignorado.
- `node tests/market_update_ui_check.js dashboard/shell.js` → PASS.
- `node tests/personal_charts_browser_check.mjs <base> <out>` e `node tests/market_update_browser_check.mjs <base> <out>` → PASS em desktop e celular. O segundo ignora o POST de coleta intradiária da home (DP-26); o primeiro deixou de afirmar valores de dia específico.

Limites:
- Sem aliases de ticker: histórico de ITAU4 e WEGE4 pendente, a acrescentar com verificação de preços na data da troca.
- Fator Yahoo vem do snapshot mais recente, não as-of.
- 404 não é memorizado.
- `coverage()` é recalculado a cada GET de status (leituras de arquivo com cache).

Próximo passo: commit após revisão de Lucas; aliases ITAU4→ITUB4 e WEGE4/WEGE3; decidir com Lucas a leitura do Radar a partir da base. Futuro (DP-27, não agora): janelas de eventos, indicadores e padrões consultáveis pelos agentes, com corte pela data da decisão e tamanho de amostra explícito.

## Home: indicadores, rotina e rastreabilidade — DP-01/03/04/05/13/17/21, APP-03/05, UX-M5, 16/10/2026

Entrega na árvore de trabalho, sem commit, aguardando revisão de Lucas. A home
passa a ser o acompanhamento diário da carteira selecionada.

A API `GET /api/portfolio/history` ([leitor](../dashboard/portfolio_history_api.py))
devolve `periods` (Dia, 5 dias, Mês, Ano, 12 meses, Desde o início) calculados só
entre fechamentos **disponíveis**. Âncora anterior ao início da carteira ou sem
fechamento retorna `INSUFFICIENT_HISTORY`, nunca zero nem extrapolação. Cada ponto
diário lista as operações da sessão com origem MANUAL ou MANAGER (gestor).
Nova `GET /api/platform/wallet-manager/latest?wallet=` ([API](../dashboard/wallet_manager_api.py)):
proposta mais recente da carteira entre execuções, com estado, dia-alvo, operações
propostas e link para resultados; somente leitura, sem inferência nem escrita.
Simplificação: varredura linear sobre as execuções; contexto adulterado é ignorado,
não exibido como erro de integridade.

Cards da home: **Patrimônio estimado** (seletor de período; a linha do período diz que
a variação é entre fechamentos, enquanto o destaque é a estimativa atual),
**Caixa econômico** (% do patrimônio) e **Investido em ações** (% do patrimônio, com
custos e resultado realizado; substitui o card "Custos registrados").
"Rotina do dia" substitui "Movimentos e proventos": último fechamento marcado,
pregões pendentes ou sem cotação, policy Buy & Hold (manter, sem rebalanceamento,
proventos em caixa — DP-11), estado da última proposta do gestor nas carteiras
simuladas com link "Revisar proposta" e operações da última sessão com selo gestor/manual.
Só links: nada dispara inferência, pagamento ou escrita.
O gráfico de patrimônio marca dias com operações (tooltip lista) e a tabela acessível
ganhou coluna "Operações". "Suas posições" tem barras de alocação por ativo e caixa;
a marca-alvo inicial de 20% aparece só para carteiras do grupo-piloto (DP-07/18).
Linha neutra de comparação com as outras carteiras do mesmo grupo, "desde o início",
só quando ambas têm mesma âncora e fechamentos finais; nunca soma carteiras.
Backtesting foi discutido e deixado fora da home; continua no laboratório, a tratar com Lucas.

Verificação:
- `poetry run pytest tests/test_portfolio_history.py tests/test_manual_portfolio.py tests/test_legacy_web.py tests/test_wallet_manager.py -q` → 60 aprovados e 1 ignorado.
- `node tests/personal_charts_browser_check.mjs <base> <out>` → PASS em desktop e celular (390 px, sem rolagem horizontal), somente GET.
- Capturas manuais de Buy & Hold e Multiagentes revisadas.

Limites:
- Não verificados no navegador: estados de proposta além de APPLIED, "sem análise", falhas de busca, comparação com datas diferentes e linhas "Indisponível" de alocação.
- Os chips de período mostram "histórico insuficiente", exceto "Desde o início", porque as carteiras começaram em 14/10.

Próximo passo: commit após revisão de Lucas; depois APP-04 (proventos) e qualificar mais fechamentos diários para os períodos preencherem.

## Acervo intradiário Yahoo — DP-26 / APP-03, 16/10/2026

O mesmo **Histórico das ações** passou a mostrar o preço ao longo do dia. Até 60
pregões no período, o gráfico usa barras intradiárias, sem ajuste: 1 pregão em
1 min, até 5 em 5 min, até 15 em 15 min e até 60 em 1 hora. Acima disso, e na série
ajustada por proventos, continua o diário. Novo botão **1D**; 1D/5D/1M incluem o
pregão aberto, com última barra, horário da consulta e aviso de ~15 min de atraso.

Medido em 16/10: o Yahoo guarda 1 min por ~30 dias (7 por consulta), 5 min por
60 e 1 hora por 730. Por isso, [o leitor/coleta](../dashboard/stock_history_api.py)
grava cada pregão fechado uma única vez em
`data/platform/stock-history-v1/<ativo>/intraday/<dia>/<intervalo>.json`
(selado, imutável, OHLCV como recebido), na melhor resolução ainda disponível.
O dia aberto fica só em memória e é arquivado depois das 18h. Uma resolução
mais grossa só ocupa um dia recente se a mais fina já foi consultada sem barras.
A coleta roda ao abrir a página, no botão **Atualizar histórico Yahoo** e a cada
2 min enquanto o período inclui o pregão aberto e a aba está visível; sem scheduler.
Abrir a página ao menos a cada ~3 semanas evita perder dias em 1 min.

Carga inicial real: 5 ativos × 496 pregões (17/10/2024 a 15/10/2026), sem
pregão faltando: 20 em 1 min, 21 em 5 min e 455 em 1 hora por ativo; 35
consultas, 19 s, 22 MB no total do diretório. Minutos de leilão sem negócio
(10:00–10:04 e 16:55–16:59) vêm vazios, ficam no arquivo e não viram lacuna.
Barras incoerentes viram lacuna, sem reparo. A última barra de 1 min é 16:54,
sem o leilão de fechamento, então difere em centavos do fechamento diário
(ex.: VALE3 13/10: 67,26 contra 67,16). Desdobramento futuro deixa os dias
antigos na escala antiga. Nada disso vira marca B3, preço de operação ou input
dos agentes.

Verificação: **9 testes** do explorador (2 novos: camadas, pregão em memória,
sem repetir consultas, lacuna, falha da camada fina e cópia corrompida);
Chrome desktop/celular com coleta respondida localmente validou 1 min, 5 min,
15 min e 1 hora a partir do acervo real, arraste, tabelas e troca de carteira.
Endpoint real às 14:57 devolveu barras de hoje até 14:42 nos cinco ativos.
O check de navegador também deixou de fixar a curva de patrimônio em três pontos.
Suíte completa: 1.991 passaram e 39 falharam, nenhuma em teste que use o
explorador. As falhas são de testes antigos em desacordo com o estado atual:
menu DP-23 com 8 links (esperavam 5), Legacy somente consulta (403 onde
esperavam 400), hashes de preservação/selos e `pipeline/test_flows`. Sem
linha de base limpa para comparar; ficam para uma revisão própria.

## Explorador de histórico das ações — DP-25 / APP-03, 15/10/2026

**Histórico das ações**, abaixo das posições, agora permite selecionar uma ação
ou várias, 5D/1M/6M/YTD/1A/5A/Máx, datas personalizadas, reais/percentual e série
Close/Adj Close. Arraste com mouse ou toque mede duas datas efetivas e apresenta
preços, diferença em reais e percentual por ativo. Campos de data oferecem o
mesmo cálculo sem depender do arraste. Endpoint ausente não é substituído por
outro dia; lacunas continuam visíveis.

[Leitor/coleta](../dashboard/stock_history_api.py) e
[interface](../dashboard/stock-explorer.js) usam yfinance já instalado e Chart.js.
Coleta real autorizada pelo pedido DP-25: **33.367 registros diários** dos cinco
ativos, desde janeiro de 2000 (ITUB4 desde dezembro de 2000) até 14/10/2026.
**81 barras incompletas/inconsistentes** ficaram como lacunas, sem reparo.
CSV recebido e snapshots com hashes são preservados em
`data/platform/stock-history-v1/<ativo>`; só o ponteiro latest é substituível.
Falha de atualização conserva a cópia anterior. Abrir/trocar filtros só lê o
cache; **Atualizar histórico Yahoo** dispara coleta explícita protegida por
Host/Origin/CSRF/JSON estritos, sem scheduler ou IA.

Close Yahoo é identificado como ajustado por desdobramentos; Adj Close inclui
ajustes por proventos. Nenhuma dessas séries vira marca contábil B3, operação
ou input selado dos agentes. Gráfico diário não oferece intradiário/tempo real;
Máx significa o máximo devolvido pelo provedor, sem garantia de toda a vida do ativo.
Sem preço em um dos extremos, o percentual é indisponível. Histórico recebido
agora pode incorporar revisões posteriores às datas históricas.

Verificação: **44 testes e 9 subchecks** passaram; sete checks do explorador,
incluindo fonte/ajustes/corte, lacunas, preservação, corrupção, falhas, concorrência,
CSRF/origem/JSON e transporte gzip. Chrome desktop/celular validou Máx desde 2000,
filtros, seleção, percentual, arraste por mouse/toque, tabelas e troca de carteira,
com POSTs/rede externa bloqueados. A coleta real foi feita separadamente; ledger
pessoal permaneceu idêntico. Suíte completa não executada.
Ruff, documentação (341 links), whitespace e preservação aprovados
(`violations: []`). Servidor 8085 recarregado; resposta completa dos 33.367
registros conferida em HTTP 200/gzip (cerca de 500 KB), sem mudança no ledger.
Próximo passo: qualificar atualização/mark-to-market e comparação patrimonial,
mantendo este explorador independente das regras de execução.

## Gráficos pessoais e patrimônio de referência — DP-02/04/05/17/23, APP-03, 15/10/2026

Incremento anterior deste dia; o gráfico de ações RAW curto abaixo foi substituído
pelo explorador DP-25 acima. Patrimônio e posições continuam usando esse leitor B3.

Na home, a carteira selecionada mostra patrimônio estimado, posições marcadas,
gráfico de evolução e, abaixo de **Suas posições**, preços das ações dia a dia.
O segundo gráfico alterna reais/variação percentual; legendas permitem selecionar
séries e tabelas apresentam os valores sem depender do canvas.

[Leitor](../dashboard/portfolio_history_api.py) e
[interface](../dashboard/personal-charts.js) reutilizam replay/Decimal e Chart.js,
sem novo escritor financeiro. GET verifica inputs congelados de execuções Radar
registradas não sintéticas; usa somente o CLOSE **RAW**, nunca o fechamento
ajustado ou custo médio. Hashes, disponibilidade e OHLCV são conferidos; conflito
de referências fica como lacuna. A consulta não baixa preços nem chama agentes.

Há referências locais de **09, 13 e 14/10**. As carteiras começaram em 14/10:
o ponto inicial é capital cadastrado, distinto do fechamento desse dia.
Na Multiagentes, o fechamento de 14/10 resulta em **R$ 99.835,33**. As posições
atuais, incluindo operações de 15/10 e custos corrigidos, valem **R$ 99.831,60**
aos mesmos preços de 14/10; essa estimativa não vira fechamento de 15/10.
Falta de cotação interrompe a linha, inclusive no dia ainda não encerrado.

Histórico é reconstruído pela data econômica, com as correções atuais; originais
continuam no ledger. Referências foram conhecidas/preparadas agora, sem alegar
disponibilidade retroativa. Cobertura curta, calendário limitado e ausência de
proventos/eventos registrados impedem tratar isso como série completa de retorno.
Comparação entre carteiras, coleta contínua, preços ao vivo, APP-04 e ativação
prospectiva permanecem pendentes. DATA-01/PAPER não são promovidos por essa consulta.

Verificação: **53 testes e 9 subchecks** passaram, incluindo replay histórico,
correções, lacunas, conflitos, RAW/ajustado, disponibilidade, cache e GET sem escrita.
Chrome desktop/celular conferiu os dois gráficos, valores, troca de carteira,
modo percentual e ausência de overflow, com POSTs e rede externa bloqueados.
Ruff, documentação (339 links), whitespace e preservação passaram, com
`violations: []`. Servidor 8085 atualizado; home, script e API responderam 200,
com bytes do ledger pessoal inalterados após as consultas.
Suíte completa não executada. Próximo passo: ampliar cobertura RAW com origem,
data e disponibilidade, mantendo eventos e preços ao vivo como integrações próprias.

## Gestor da carteira e cesta simulada — DP-21/24, APP-05, 15/10/2026

**Correção autorizada em 15/10:** custos das duas movimentações já registradas
da Multiagentes corrigidos de 5% para 0,03%, por pedido explícito de Lucas.
Total R$ 622,85 → **R$ 3,73**; caixa R$ 7.113,59 → **R$ 7.732,71**. Quantidades
e preços preservados. Duas CORRECTION atômicas/idempotentes, backup verificado e
originais/proposta imutáveis. Tela informa a correção e distingue custos registrados
da taxa original usada pelo gestor. Chrome somente GET, reconciliação e repetição
conferidos. [Registro, escopo e recibo](daily/2026-10-15.md). Não define taxa geral.

Em **Agentes → Resultados**, [gestor](../dashboard/wallet_manager_api.py) e
[interface](../dashboard/wallet-manager.js) recebem o snapshot da carteira,
dia-alvo, pareceres íntegros e CLOSE RAW B3 congelado. O gestor propõe quantidades
de compra/venda/manutenção, inclusive venda parcial ou saída total. O backend
deriva posições/pesos antes/depois, valores, custos declarados e caixa restante;
rejeita venda descoberta, crédito, cesta incompleta, frações e operações contrárias
ao parecer/veto. Não converte confiança em peso nem aplica automaticamente 85%.

Refinamento DP-23/24: ação **Executar plano simulado → Ver prévia** no início do resultado, antes da
justificativa/tabela. Campo de taxa explicita que 5 representa 5% por operação.
Proposta existente e custos preservados, sem executar a cesta de Lucas.
Fluxo revalidado no Chrome desktop/celular com provedor falso e SQLite isolado;
GET da página confirmou os controles antes da justificativa/tabela. Docs/diff passaram.

Lucas escolheu **simulação manual aos preços de referência mostrados**, com
custos informados na tela. Inferência tem preflight/consentimento próprio, uma
chamada sem retries automáticos, reserva conservadora e diário durável reutilizados
do Global PM. O contrato novo não modifica V1/V2 ou resultados antigos. Contexto,
resposta, autorização e evidências ficam em `wallet-manager/<id>` sob a execução
Radar. Contratos anteriores permanecem consultáveis após mudança do código.

Prévia e aprovação financeira separadas registram toda a cesta em uma transação
no SQLite pessoal, reutilizando TRADE/replay/correções/hash chain. Repetição e
concorrência não duplicam; falha reverte a cesta inteira. Cada operação guarda
run/proposta/hashes, referência, custos e data econômica; o histórico de Operações
leva à proposta. Revisão desatualizada exige nova análise. Buy & Hold e carteiras
externas são consultivas para este fluxo, sem rebalanceamento/negócio simulado.

Limites: apenas referência histórica explícita, registro econômico na data de hoje;
sem cotação ao vivo, OPEN futuro, D+2, eventos corporativos ou qualificação de risco
global. O gestor exige todos os pareceres do universo selecionado completos e
todas as posições cobertas. APP-03/04 e ativação prospectiva continuam pendentes.
Histórico de rejeições explícitas, todas as tentativas de prévia/preflight e backup
independente ainda não constituem auditoria integral da aplicação.

Verificação: checks em [test_wallet_manager.py](../tests/test_wallet_manager.py),
incluindo transporte nativo falso/diário/replay offline, venda parcial/total,
caixa/custos/veto, revisão, rollback e concorrência. Chrome desktop/celular percorreu
preparo → consentimento pago → resposta falsa → prévia → aprovação por teclado →
registro → reabertura/histórico, com SQLite isolado. Nenhuma chamada paga ou mudança
nas carteiras de Lucas foi feita durante a implementação. Passaram **66 testes
direcionados e 9 subchecks**, incluindo Chrome e checks adicionais de falhas
preservadas e expiração. Ruff, sintaxe JavaScript, documentação (334 links), whitespace e
preservação passaram, com `violations: []`. GETs do servidor atualizado na porta
8085 conferidos; servidor anterior preservado. Suíte completa não executada.

Próximo passo: usar um quórum vinculado à Multiagentes e revisar a proposta na tela;
depois qualificar cotações recentes/horário e integrar marcação diária em APP-03.

## Frontend aprovado aplicado — DP-23, 15/10/2026

Identidade clara/azul mineral da prévia aplicada à plataforma. Menu permanente
Carteira, Operações, Agentes, Comparação e Dados; Laboratório/Legacy/Auditoria
secundários. Criar carteira fica no grupo de ações do topo, junto de Registrar
operação e Analisar carteira; tem rota própria e encaminha para Operações. Compra,
venda, prévia, confirmação, correção/anulação e histórico usam as mesmas APIs e
SQLite. O seletor compartilha a carteira nos links das áreas ativas; contextos
históricos e sintéticos não recebem a identidade da carteira pessoal.

Agentes dividido em Configurar → Dados e custo → Resultados, sem página única
com todos os controles. O comando guiado prepara dados e, terminado o job,
executa preflight; não chama os modelos. Diagnóstico por ativo, preparação
manual e recuperação continuam disponíveis. Histórico consultável por carteira
e por execução; custo, teto agregado e confirmação paga mantêm seus controles.
Deixar a etapa de custo limpa consentimento pendente. Não altera modelos nem
converte o snapshot em análise da carteira inteira.

Comparação mostra cadastros/capital/caixa/posições com patrimônio indisponível
quando faltam marcas; gráfico, preço e proventos fictícios da prévia não foram
incorporados. A Central de dados lê a prontidão da execução operacional e mostra
fonte, sessão, bloqueio e próxima ação. Cotações do cadastro pessoal continuam
APP-03, proventos APP-04 e proposta/aplicação automática APP-05.

Verificação: cadastro/compra/venda parcial/correção/erro/reabertura no Chrome com
SQLite temporário, desktop/celular/teclado e reinício em processo novo passaram.
Chrome também conferiu cinco áreas com dados reais somente em GET, navegação
primária e ausência de overflow. Orçamento testado no navegador com fixtures de
execução pendente (a histórica real permanece concluída/somente leitura), sem
POST real de autorização ou inferência. Passaram **49 testes direcionados e 9
subtests** (46 de carteiras/análises/rotas/Legacy e 3 de prontidão/troca de execução),
o check JavaScript de fluxo guiado/orçamento, lint, sintaxe e documentação (9 hubs,
331 links locais). Preservação histórica: `violations: []`. Suíte completa não
executada. Sem alteração das
carteiras do usuário, coleta real ou chamadas pagas pelo assistente nesta entrega.

## Nova análise por carteira e dia-alvo — DP-22/APP-05, 15/10/2026

**Ocorrência operacional, 15/10 às 01:48:** preparação da sessão 14/10 na execução
`radar-ui-747084b5790b4f4abf8274b296047e04` bloqueou os cinco ativos com
`URLError/WinError 10061`. O servidor 8084 iniciado pelo assistente herdou o
proxy/restrição de rede do sandbox; ausência de `input.json` no preflight era
consequência desse download recusado. Reiniciado o mesmo servidor fora da
restrição, preservando identidade/seleção, e HEAD ao arquivo B3 respondeu HTTP
200. Isso comprova conectividade, não cobertura das barras de 14/10. Job e
last_prepare originais copiados sem sobrescrita para
`data/radar/analysis-747084b5790b4f4abf8274b296047e04/diagnostics/prepare-bf44cdc23a112e773b33cfd6.json`.
Não foi repetida a coleta nem executada inferência; próximo passo é repetir
Preparar dados na mesma análise e conferir o resultado por ativo.

**Atualização às 01:55–02:00:** Lucas repetiu a preparação. O ZIP B3 2026 foi
baixado (93.509.689 bytes), mas os cinco ativos bloquearam com
`ValueError: no adjustment factor around 2026-10-14`. Falta fator de ajuste
válido na resposta Yahoo usada pelo pipeline; não é mais o erro de conexão.
Nenhum input/parecer de 14/10 foi criado. Preservado o segundo diagnóstico em
`diagnostics/prepare-d2c6913a87c6420ae439efb5.json` na mesma raiz. Correção
DP-22/APP-05 de diagnóstico: prontidão exibe erro registrado e orientação
específica para fator Yahoo, sem sugerir divergência corporativa para qualquer
falha. Preflight lê a prontidão atual, mostra a causa de coleta no lugar de
arquivo ausente e aguarda preparo em andamento; uma preparação nova também
limpa o resultado/consentimento anterior. Reuso dos checks existentes; 20 testes
direcionados passaram, além do check JavaScript de orçamento/diagnóstico,
sintaxe, lint e formatação. Chrome desktop/celular confirmou a causa registrada
na prontidão e no preflight, com POST de preflight simulado e coleta/agentes
bloqueados. Módulos selados e critérios de ajuste intactos;
sem herança de fator na borda, preço inventado ou uso de RAW como ajustado.
O servidor 8084 foi reiniciado para carregar a correção. Próximo passo para a
sessão 14/10 é a fonte fornecer um fator válido; UI mais clara não desbloqueia dados.

Implementado o cadastro de análise na interface: Início → **Abrir quórum para
esta carteira**, ou Radar → **Nova análise para uma carteira**. Escolha de
carteira/ativos, dia-alvo editável com padrão amanhã/próxima sessão planejada,
sessão de dados separada e histórico por carteira. Cada criação preserva
snapshot/revisão e horário real em contexto selado próprio; reanálise histórica
é identificada como produzida agora. Repetição de confirmação não duplica; uma
criação com revisão desatualizada é recusada. Nova execução inicializa seu
universo e assume o runner do processo sem reinício por execução, sob lock
compartilhado com dispatch/autorização. Worker ativo e lock pendente bloqueiam
troca; requisições identificadas com execução antiga continuam recusadas.

Arquivos: `dashboard/radar_analysis_api.py`, `dashboard/radar-analysis.js`,
integração em server/platform API, Radar e link no detalhe da carteira. Reuso
do cadastro SQLite pessoal, registro Radar e pipeline existente; sem novas
dependências nem mudanças nos módulos selados de inferência/registro. Nenhuma
carteira/operação real do usuário foi alterada durante esta implementação.

**Verificação:** 40 testes e 9 subtests direcionados de criação de análises,
carteiras, atualização de mercado e Legacy passaram; 16 testes são do cadastro
novo. Cobrem idempotência, criação interrompida, snapshot/histórico após compra,
calendário/final de semana, datas inválidas, revisão, busy, corrupção e HTTP
Origin/CSRF. Chrome real verificou desktop e celular, carteira vazia/com posição,
troca de carteira/data, histórico, teclado, foco e ausência de overflow; POSTs
interceptados por fixtures, tráfego externo bloqueado. Capturas locais em
`data/cache/radar-analysis-ui/`. Lint, sintaxe JavaScript, documentação (9 hubs,
links locais válidos) e whitespace aprovados. Preservação: `violations: []` nas
baselines históricas. Não executadas suíte completa, coleta real ou inferência paga.

**Limites e próximo passo:** o dia-alvo identifica uso pretendido, e o snapshot
vincula a consulta à carteira; os prompts existentes ainda não consomem posições
ou horizonte da data-alvo. Quórum atual é por ativo. Proposta/aprovação/aplicação
automática no ledger pessoal continuam APP-05; preços/evolução APP-03 e proventos
APP-04 também pendentes. Último job/preparo são resumos substituíveis, não arquivo
integral de todas as tentativas. O [mapa do ciclo completo](CICLO_USO_PLATAFORMA.md)
identifica cada caminho, registro e lacuna. Próximo incremento: APP-03 e contrato
de contexto do agente da carteira em APP-05, sem criar outra base/simulador.

## Base inicial Buy & Hold / Multiagentes — DP-20/21, 14/10/2026

A pedido explícito de Lucas, excluído do seletor o cadastro real externo vazio
“Buy & Hold” e criadas **Buy & Hold** e **Multiagentes**, ambas simuladas, com
R$ 100 mil independentes. Dez compras registradas pelo mesmo fluxo HTTP de
prévia/confirmação da home, cinco em cada carteira. Entrada econômica **14/10**,
referência histórica **CLOSE B3 de 13/10**, custos iniciais **zero**. São o ponto
de partida de uso solicitado; não são fills prospectivos nem decisão dos agentes.

| Ativo | Quantidade em cada carteira | Preço de referência, R$ | Valor inicial, R$ |
|---|---:|---:|---:|
| PETR4 | 351 | 56,85 | 19.954,35 |
| VALE3 | 297 | 67,16 | 19.946,52 |
| ITUB4 | 402 | 49,68 | 19.971,36 |
| WEGE3 | 393 | 50,81 | 19.968,33 |
| BBAS3 | 824 | 24,25 | 19.982,00 |

Cada carteira: **R$ 99.822,56 alocados e R$ 177,44 em caixa**. Alvos de R$ 20 mil
por ativo arredondados para ações inteiras, sem redistribuir sobras; mesmas
quantidades/base de custo nas duas. Estratégia, grupo `manual-initial-20261014`
e nota de referência/custos pertencem ao evento de criação no SQLite pessoal.
Home apresenta essa origem e distingue a base manual do piloto prospectivo pendente.
Patrimônio marcado/retorno continuam indisponíveis sem cotações atuais integradas.

Identidades: Buy & Hold `manual-bf4d687c03594170b0e2a2bcaa39fa46`;
Multiagentes `manual-5be40ea8853a476e94b799b6d45389ed`.
Cadastro anterior `manual-5f60dc15a6384f97bf1197d85fc16096` recebe evento `ARCHIVE`,
sem apagar a criação ou trocar sua natureza. Exclusão limitada a carteiras sem
lançamentos; GET/replay removem do catálogo ativo e recusam novas operações.
Link antigo recupera o seletor com aviso e carteira disponível.

Fonte local já adquirida: COTAHIST B3, ZIP SHA-256
`580d3b0bc768ef86c4b1afdd6d08eb05bae76f21db04f8cbc636d5bec54cdd7e`.
Hash e preços RAW conferidos pelo parser existente; nenhuma coleta/inferência
ou ordem real. Recibos de comandos/eventos, sem saldos paralelos:
`data/cache/initial-allocation-receipt.json`; backup SQLite anterior:
`data/cache/initial-allocation-before.sqlite3`. Ledgers/ensaios selados intactos.
Somente o servidor iniciado pelo agente na 8082 foi atualizado após conferir
jobs inativos e identidade do processo; instância anterior 8081 preservada.

Verificação: sete checks pessoais aprovados, incluindo dois novos de exclusão
rastreável e metadados de estratégia/grupo; Chrome desktop/390 px conferiu as duas
carteiras persistidas, somente GET. Quantidades/custos/caixa iguais; cadastro
antigo ausente, link antigo recuperado, zero exceções JS/tráfego externo/escritas.
Capturas em `data/cache/initial-allocation-ui/`. Lint, documentação/diff e
preservação conferidos; releitura em processo independente também validada.

**Próximo fluxo, DP-21/APP-05:** sugestões sobre **esta** Multiagentes → prévia/
validação → aprovação explícita → registro automático e idempotente das
movimentações simuladas, sem redigitação. Essa integração ainda não está
disponível. APP-03 deve fornecer preços com data/origem; regras futuras de
custos/risco, incluindo 85%, continuam pendentes. Não houve autorização genérica
ou nova chamada paga para inferência.

## APP-01/02 — carteiras pessoais e operações pela home, 14/10/2026

Entregue o fluxo **criar carteira → registrar operação → consultar a mesma
carteira na home**, conforme DP-02/03/16/17/19 e configuração pendente DP-18.
O cadastro aceita simulação manual ou registro de negócio real externo, com
capital/data próprios e início em caixa. Prévia mostra caixa, quantidade e
custo médio antes/depois do histórico inteiro. Confirmação idempotente grava
no SQLite pessoal; seletor, detalhe, posições e histórico usam o mesmo replay.
Não há saldos persistidos no navegador nem cópias JSON.

Operações anteriores a D0 são admitidas desde o início pessoal. Data econômica
e cadastro UTC real permanecem distintos. Inclusão antiga e correção/anulação
recalculam a sequência e rejeitam saldo/venda posterior inválidos. O botão
**Corrigir** exige motivo, permite substituir/anular e preserva o original
na tabela de rastreabilidade. Replay usa data e precedência original no mesmo
dia. Custos declarados, sem taxa automática; caixa econômico, sem afirmar
liquidação na corretora. [Contrato e checks](PILOTO_MULTIATIVOS_SPEC.md#15-app-0102--registro-pessoal-persistente-pela-interface).

`dashboard/manual_portfolio_api.py` reutiliza primitivas e cálculo de base/
quantidade/resultado V5 por vinculação local já usada em PAPER-02, sem editar
fontes selados. Identidade `HFL-MANUAL-PORTFOLIO-V1` e raiz própria
`data/platform/manual-v1/manual.sqlite3`. Transações FULL/IMMEDIATE, eventos
imutáveis/encadeados, comando único, replay e revisão da prévia protegem contra
gravação parcial, concorrência e duplicação. Host/Origin/CSRF existentes mantidos.
Não cria decisões, autorizações ou ordens; nenhum envio à corretora, inferência,
coleta, agendamento, ativação do piloto ou alteração de ledger antigo.

A home passa a ser de carteiras pessoais; a demonstração continua explicitamente
em `/?demo=1`. A antiga página `/portfolio` foi renomeada **Gestor e demonstrações**,
com link às carteiras da home; rotas/cenários/consultas preservados. Legacy segue
somente consulta. Base comum dos agentes/Buy & Hold aparece pendente, com
R$ 100 mil independentes e cinco alvos de 20%; preços, fills, custos e revisão
dos 85% ainda exigem PAPER-01. Não houve venda forçada nem política nova aplicada.

**Limites:** ações com quantidades inteiras, capital inicial único, datas civis
declaradas sem certificação de pregão, sem liquidação/aportes/retiradas/impostos
ou eventos corporativos. Sem referência RAW integrada, patrimônio com posições,
retorno e gráfico diário ficam indisponíveis; custo médio não vira cotação.
Proventos permanecem APP-04; atualização/marcação é APP-03, próximo incremento.
Backup externo e recuperação operacional pela interface continuam pendentes.
Chrome/teclado não substituem ensaio com leitor de tela ou hardware móvel real.

**Verificação:** 50 testes direcionados aprovados (49 de contabilidade/HTTP/home/
navegação e o check geral Chrome), mais 38 subtests. Os cinco checks novos cobrem
compra, venda parcial, histórico, correção/anulação, saldo/quantidade/custos,
prévia obsoleta, idempotência concorrente, rollback, origem local/CSRF e releitura
em processo novo. Jornada Chrome pessoal real desktop/390 px aprovada, com
teclado, foco no erro, recarga e reinício isolado do servidor, sem tráfego externo
ou POSTs de outros módulos. Capturas em `data/cache/manual-portfolio-ui/`
inspecionadas. Leitor de tela e hardware móvel não ensaiados. Suíte completa
não executada; as falhas históricas TECH-02 não foram requalificadas.

O roteiro geral foi atualizado para abrir o laboratório expansível e esperar
o menu atual. Ele revelou o alias `/#wallets` sem redirecionamento numa troca
apenas de hash: `platform.js` agora trata também `hashchange` no mesmo roteador
de Legacy. Check geral aprovado após a correção, sem relaxar guardas financeiros.
Lint/formatação Python, sintaxe JS, 322 links locais e `git diff --check`
aprovados. Preservação antes/depois: `changes: []`, `violations: []`; baselines
históricas mantêm somente as duas diferenças OPERATIONAL Radar já conhecidas.

**Uso imediato:** versão atual servida em `http://127.0.0.1:8082/`, cadastro
vazio pronto para preenchimento, sem exemplos gravados no banco pessoal.
Servidor anterior da porta 8081 preservado; nenhum processo do usuário encerrado.
Servidores/bancos das jornadas foram isolados e encerrados após os checks.
Para iniciar de novo, usar o servidor existente `dashboard/server.py 8082`;
nenhum agendamento foi criado. Próximo incremento: APP-03, referências RAW com
data/origem e marcação sobre esse mesmo histórico; APP-04 para proventos.

## UX-M4 — parametrização/revisão de orçamento na interface, 14/10/2026

Lucas esclareceu que orçamento deve ser parametrizado/autorizado na interface,
sem CLI/chat. Atende DP-01/13/16 e controles consultivos de apoio a PAPER-05.
Após o preflight técnico, painel Radar apresenta execução/sessão/ativos,
reservas anteriores/próprias, novo lote e exposição total. Usuário digita o teto
agregado aceitável para esta autorização, marca consentimento e registra. Teto
insuficiente, ausência de consentimento ou escopo diferente mantêm bloqueio.

Novos GET `radar-budget` e POST `radar-budget-authorization` em `/api/platform/`
reutilizam o mecanismo imutável `radar_runs.budget/authorize_budget`. Wrapper web
valida esquema exato, confirmação booleana, teto positivo/finito, token, owner e
header da execução operacional, modo, permissão de escrita, ausência de job/lock
e cobertura da exposição. Servidor exige origin/CSRF e JSON estrito. O mecanismo
existente revalida token/snapshot e orçamento próprio antes de gravar. Não altera
limite global de US$ 5 ou libera reservas anteriores; autoriza a exposição exata
revisada, sem permissão futura genérica. O valor digitado é um teto de revisão,
não parâmetro persistente de política. O contrato existente cobre todos os ativos
pendentes do run: a UI mostra esse conjunto e exige a seleção correspondente.

Registro de orçamento não chama Gemini. Sucesso refaz consultas/preflight e
limpa o consentimento pago anterior; botão 3 só habilita após novo consentimento
do lote, com o diálogo de custo existente e gates de execução intactos.
Mudanças de seleção/valores/snapshot invalidam revisão; duplo clique não duplica
registro. CLI/runner/contratos selados, ledgers e reservas intactos. Nenhuma
autorização real, chamada paga ou operação criada pelo agente.

Verificação: **71 testes aprovados e 36 subtests** (duas expectativas antigas de
dados locais do lote 09/10, documentadas na entrega anterior, fora desta seleção).
Checks novos cobrem teto insuficiente/NaN/bool/consentimento, token obsoleto,
owner/header incorretos, concorrência, escrita isolada sem provider, revisão UI,
duplo clique, preflight renovado e confirmação paga separada. [Harness UI](../tests/radar_budget_ui_check.js)
e [Chrome](../tests/radar_budget_browser_check.mjs) passaram desktop/390 px;
POSTs de preflight/autorização interceptados com fixtures, zero escrita real,
tráfego externo ou exceção JS. Capturas inspecionadas em
`data/cache/radar-budget-ui/`. Lint/sintaxe JS, links/diff e preservação conferidos.
Dashboard reiniciado após jobs inativos. Próximo passo: Lucas usar F5, refazer
preflight e revisar/autorizar o orçamento na própria tela; inferência é a etapa 3.

## Radar — preparo concluído e alerta antigo corrigido, 14/10/2026

Operador iniciou prepare às 13:00:30; job terminou **13:02:16 -03:00** com
**5/5 PREPARED**, zero pareceres, claims ou chamadas reservadas na execução
`radar-2026-10-14-asof-13`. A mensagem de erro reportada durante a tentativa vinha
do last_prepare das 03:02:51, não do job atual. [Registro diário](daily/2026-10-14.md).
Atende DP-01/DP-16 e UX-M4/preparação consultiva PAPER-05.

Corrigidos `radar.js` e o read model `platform_api.radar_readiness`: sem alerta
histórico como resultado atual durante prepare; erros datados sem diagnóstico
genérico de bonificação; PREPARING para inputs ainda não gerados no job ativo,
com inputs confirmados preservados. Nenhum runner, normalizador, contrato selado
ou gate financeiro alterado. Seis testes e sete subtests direcionados aprovados,
lint/sintaxe JS/links/diff conferidos; reinício somente após jobs inativos.
Não houve nova coleta ou inferência iniciada pelo agente: a preparação concluída
foi a do operador. Próximo passo é preflight/autorização de orçamento, sem
transformar inputs em pareceres/ordens ou ativar PAPER-04.

## UX-M4 — atualizar dados pelo cabeçalho, 14/10/2026

Lucas pediu atualização dos dados da bolsa acessível de qualquer módulo.
Entregue em `dashboard/shell.html/js/css`, sem novo endpoint/dependência e sem
alterar os runners selados. Atende DP-01/04/05/13/16, apoio à preparação consultiva
PAPER-05/DATA-01; não conclui ingestão prospectiva nem ativa PAPER-04.

Botão “Atualizar dados da bolsa” abre diálogo com a sessão/universo da execução
operacional do servidor. “Atualizar agora” reutiliza `/api/radar/prepare`, headers
CSRF/run e gates existentes. Nenhuma consulta/coleta automática ao carregar a
página; abrir o painel faz só GET. Duplo clique não duplica job; polling acompanha
o ID iniciado, retoma preparo em andamento ao abrir em outro módulo e informa
job trocado, falha, bloqueios por ativo ou cobertura completa. Há link ao Radar
e comando para atualizar a visualização atual. Teclado/Escape/foco e layout móvel
verificados. Mesmo no Legacy, o alvo do botão é explicitamente multiativos ativo,
sem acionar `/api/forward/*` ou alterar estados históricos.

Limites: sessão e universo são os do registro operacional, sem avançar data ou
criar novo run; sessão mais recente encerrada produz aviso para escolher seu
registro no Radar. Inputs já congelados permanecem preservados pelo preparador.
Atualizar preços/histórico não recalcula pareceres, patrimônio demonstrativo ou
ledger oficial; Gemini/preflight/autorização/execução seguem ações distintas.
Nenhuma coleta real, preparação, chamada paga, ordem ou autorização foi efetuada
na implementação/verificação; POST do navegador foi interceptado com fixture.

Verificação: **60 testes aprovados, 23 subtests, 1 jornada histórica omitida**
na seleção shell/gates Radar/Legacy/novo botão. **Duas falhas preexistentes de
expectativa sobre dados locais:** os testes
`test_real_recovery_has_five_official_inputs_equivalent_to_original` e
`test_real_itub4_bonus_normalized_and_bbas3_restricted` ainda pressupõem lote
09/10 sem claims/reservas e 30 chamadas planejadas; o lote já estava COMPLETED,
com cinco claims e zero chamadas novas planejadas antes desta entrega. Não
alteradas expectativas ou registros para ocultar essas falhas. Suíte completa
não executada. [Check do novo fluxo](../tests/test_market_update.py) e
[jornada Chrome](../tests/market_update_browser_check.mjs) passaram: todos os
módulos, desktop/390 px, diálogo/teclado/foco, prepare com fixture, zero POST real,
tráfego externo ou exceção JS. Capturas locais em `data/cache/market-update-ui/`.
Lint/sintaxe JS, links e diff conferidos; preservação `violations: []`, mesmas
duas diferenças Radar OPERATIONAL anteriores. Próximo passo é o operador usar
“Atualizar agora” e conferir os bloqueios/resultado antes do preflight pago.

## Radar — vínculo operacional corrigido, 14/10/2026

Atende DP-01/DP-16 e UX-M4/preparação consultiva PAPER-05. Dashboard 8081 ainda
escrevia na execução 09/10 ao consultar 13/10, desabilitando Preparar/Preflight
pelo gate correto. Após confirmar ausência de jobs ativos, selecionada a execução
`radar-2026-10-14-asof-13` pelo CLI existente e reiniciado o dashboard. API/Chrome
confirmaram vínculo correto, isolamento qualificado, cinco ativos selecionados e
botões habilitados. Data/fonte continuam imutáveis por identidade. Zero POSTs na
verificação, nenhuma preparação/inferência/ordem; sem mudança de código.
Snapshot antes/depois: somente registry OPERATIONAL, nenhuma violação; incidente
antigo preservado somente consulta. [Registro diário](daily/2026-10-14.md).
Próximo passo: operador preparar dados e conferir preflight, com orçamento pago
sujeito aos gates/autorização próprios; piloto oficial continua não iniciado.

## Dados de 13/10 — reconsulta de disponibilidade, 14/10 às 12:05

A pedido de Lucas, nova consulta segregada Yahoo encontrou **OHLCV válido nos
cinco ativos**, incluindo ITUB4 antes ausente. Fator `Adj Close / Close` disponível
e positivo; barras de 13/10 conferidas com o COTAHIST previamente adquirido,
com diferença float abaixo de R$ 0,00001 e volumes iguais. [Registro diário e
limites](daily/2026-10-14.md). Atende DP-01/DP-16 e diagnóstico DATA-01/PAPER-05.
Não houve novo download B3, prepare/preflight, agentes, chamada paga, reserva,
ordem, reconciliação ou ativação. Status selado da tentativa das 03h intacto;
consulta resolve a ausência da barra final, sem qualificar histórico completo
ou promover D0 a bundle oficial. Próximo passo é preparação/preflight Radar,
seguindo os gates e autorização próprios de orçamento antes de qualquer Gemini.

## UX-M3/M5/M6 — Legacy somente consulta, 14/10/2026

Decisão explícita de Lucas **DP-16**, atualização de prioridade/navegação da DP-08;
atende UX-M3/M5/M6 e TECH-01 na fronteira web H2. Plataforma ativa permanece
multiativos: carteiras, patrimônio, posições, decisões, operações e comparação
diária, com Mercado/Radar/Gestor Global e auditoria próprios. PETR4 permanece
entre os cinco ativos; apenas o experimento independente PETR4/H2 virou legado.

`/legacy` agora reúne Piloto PETR4 (`/legacy/paper`), Pesquisa H2
(`/legacy/h2`) e Backtests históricos (`/legacy/backtests`). Acesso secundário
na shell, com contexto de etapa anterior e documentação do TCC. `/paper`, `/h2`,
`/index.html` e suas variantes existentes continuam aliases sem reescrever
query/fragmentos. `/#readiness` e `/#wallets` encaminham para consultas históricas,
preservando os demais parâmetros. Carteiras independentes/decisões/operações
históricas permanecem na página paper; o hub liga também o relatório de
integridade/supervisão/processos antes apresentado na home.

Home HTML/JS e `/api/platform/overview` não carregam estados H2: retirados
atalhos destacados, cinco cartões single-asset, alertas e próximas ações daquela
frente. Mantidos seletor, patrimônio/caixa, posições, decisões/operações, comparação
e gráficos sintéticos, opt-in demonstrativo e estado oficial “ainda não iniciado”.
Auditoria ativa consulta processos Radar/Global e integridade demonstrativa
multiativos; ausência de dados não vira prontidão. O overview histórico permanece
no CLI existente e nos GETs `readiness`/`legacy-overview`, sem alteração de CLI.

Removidos os controles/diálogos e POSTs do JS paper. Na fronteira HTTP,
`POST /api/forward/*` é recusado com **403 `legacy_read_only`** antes de CSRF,
jobs ou escritas: prepare, preflight (também grava job), run, benchmarks,
supervision/sync, supervision/approve, supervision/reject, supervision/cancel,
scenario (exclusivo da UI antiga), inclusive nomes futuros naquele namespace.
`POST /api/h2/*` igualmente bloqueado. GETs históricos e status/CSRF compartilhado
continuam disponíveis; POSTs de Radar e Gestor Global mantêm seu despacho e gates.
O acompanhamento reconhece `/legacy/paper` como fonte H2, sem cruzar o catálogo PM.
Simulação local de quórum continua puramente demonstrativa e sem escrita.

**Preservação:** nenhuma execução/cancelamento/reconciliação de intenções antigas,
mudança de autorização, reserva, ledger, pendência, runner, contrato ou CLI selado.
Nenhuma chamada paga, aquisição de preços ou carteira oficial ativada. Legacy não
significa “sem pendências” nem “financeiramente encerrado”. A reorganização não
qualifica operação prospectiva nem faz nova auditoria financeira corrente.

**Verificação:** 119 testes direcionados aprovados (85 dos contratos web/H2/Global,
mais os 13 checks integrados da home reexecutados com TEMP externo; 21 adicionais
de shell/HTTP/acompanhamento), com 65 subtests aprovados. Os 8 checks de métricas
da home aparecem nas duas execuções e foram contados uma vez. Três jornadas
Chrome históricas foram omitidas nessa execução de pytest; a jornada Chrome
específica [legacy_ui_check.mjs](../tests/legacy_ui_check.mjs) passou em 1440 px e
390 px, com queries/fragments, aliases, cinco carteiras H2, home/auditoria sem H2,
menu por teclado e zero POST/tráfego externo/exceções JS. Capturas locais
inspecionadas em `data/cache/legacy-web-check/browser/` (artefatos não selados).
[Checks HTTP](../tests/test_legacy_web.py) envenenam os leitores H2 na home e os
escritores no POST; contratos existentes verificam GET sem escrita/inferência.
Lint, sintaxe JS, links locais e diff sem whitespace inválido aprovados.
Preservação: `violations: []`, mesmas duas diferenças OPERATIONAL Radar já
registradas antes da reorganização. Suíte completa não executada.

Checks de home usam TEMP externo por contrato selado; tentativas iniciais foram
interrompidas por ACL/sandbox e pela recusa correta de SQLite sintético dentro do
repositório. Reexecutados sem mudar o contrato, usando fixtures externas isoladas.
Próximo passo permanece fechar regras PAPER-01, validar o primeiro bundle
observado DATA-01 e concluir revisão PAPER-03, antes de ativar PAPER-04.

## PAPER-01 — risco refinado antes do aceite, 14/10/2026

Por solicitação de Lucas, a [proposta R7 na seção 4.1 existente](PILOTO_MULTIATIVOS_SPEC.md#41-redução-de-posições-sob-veto-ou-excesso-de-risco--proposta-r7)
substitui a recomendação anterior de bloquear inclusive venda sob veto.
Atende PAPER-01 e DP-01/04/05/08/13; nenhuma decisão DP foi reaberta.
Propõe cesta só de vendas de posições detidas/disponíveis, redução de exposição
e projeção de risco antes/depois nas mesmas marcas, sem criar/agravar excessos
de concentração/volatilidade. Redução parcial pode manter excesso remanescente.
Dados, contabilidade, custódia, custos/giro, eventos, prazos e autorização
permanecem obrigatórios; dado/risco ausente não vira permissão de saída.

Drawdown conserva pico, patrimônio e perda mesmo após liquidar; custo pode
piorá-lo. O limite proposto bloqueia novas compras até revisão explícita,
sem exigir drawdown abaixo do teto para vender. Sem reiniciar série/pico ou
comprar com recebíveis. Referência mantém política própria, sem gatilho automático
dos agentes; diferença entre admissão de exposição 85% nos agentes e entrada
até 100% na referência deve acompanhar a comparação descritiva.

Caminho de redução, testes de não agravamento e revisão pós-drawdown aguardam
aceite e qualificação futuros. Todos os demais parâmetros permanecem propostas.
Somente especificação, roadmap e estado ativos revistos; nenhum código,
V5/V2 selado, banco, demonstração ou backup alterado, sem chamadas pagas,
extensão implementada ou ativação. Verificação: **9 índices/304 links locais** e
`git diff --check` aprovados; preservação com `violations: []` e as mesmas duas
diferenças OPERATIONAL preexistentes/hashes. Exemplo de drawdown conferido com
Decimal (22% → 22,06% após custo de R$ 60); nenhuma suíte financeira reexecutada.

## PAPER-01 — proposta técnica consolidada, 14/10/2026

Após revisão da entrega DATA-01, Lucas pediu proposta objetiva enquanto o ZIP
real está pendente. A [tabela na especificação existente, seção 8.1](PILOTO_MULTIATIVOS_SPEC.md#81-proposta-objetiva-para-fechar-regras-técnicas--14102026)
consolida R2–R9 em execução, prazos, custos, risco, eventos corporativos, caixa/
liquidação e autorização, com justificativa e decisão restante de Lucas.
Atende PAPER-01 e DP-01/04/05/08/13/15; DP-01–DP-15 continuam aceitas.
Não há especificação paralela, regra técnica nova aprovada ou ativação.

Valores preservados como propostas: custo paper 0,1% por perna, buffer 2%,
OPEN RAW/slippage zero, prazo até 12h do dia civil seguinte, limites V5 dos
agentes, política independente da referência, caixa sem rendimento e comando
manual D+2. Naquela consolidação, destacados veto que também impedia venda
(recomendação substituída pela revisão R7 acima), convenção fracionária com
RAW de lote padrão e identidade/ACL ainda não qualificadas para autorização real.
Primeiro ZIP/bundle observado segue pendente; quando fornecido, validar pelo
fluxo DATA-01 existente. Canal de aquisição automática continua em avaliação.

Entrega somente documental: estado, roadmap e especificação ativos. Sem mudança
de código, módulos selados, demonstração, bancos ou backups; sem chamadas pagas,
coleta de preços ou ativação. Verificação: **9 índices/299 links locais** e
`git diff --check` aprovados; preservação com `violations: []` e as mesmas duas
diferenças OPERATIONAL preexistentes, com hashes inalterados. Nenhuma suíte
financeira reexecutada nesta consolidação.

## DATA-01 — planejamento e importação local, 14/10/2026

**Mecanismo qualificado; validação com primeiro ZIP real pendente.** Atende
DP-01/04/05/06/08/13/15, preparando PAPER-04 para leitura diária RAW sem operação.
[Extensão versionada](../scripts/pilot_observed_data.py),
[19 checks novos](../tests/test_pilot_observed_data.py) e
[contratos, avaliação de reuso e runbook](PILOTO_MULTIATIVOS_SPEC.md#14-data-01--calendário-planejado-e-importação-local-versionados).
Lucas confirmou que não baixou nenhum diário para este piloto. Não há aquisição
nem bundle observado; testes sintéticos não suprem essa evidência.

Calendário planejado de 13/10–31/12/2026, **53 sessões derivadas** de semana
documentada e exceções B3 para ações à vista. Base semanal do participante Itaú/íon
e alcance limitado da corroboração B3 UP2DATA explicitados; não se alega lista
positiva oficial nem ocorrência. Negociação e Câmara B3 têm listas próprias;
próxima sessão e D+2 qualificados dentro da cobertura, com recusa de extrapolação
para 2027. Horários OC005, vigentes desde 09/03, têm revisão conservadora para
13–14/10; fora dela, `UNAVAILABLE_VIGENCY`. Janelas não são instantes observados.
Documentos novos têm URL, versão, obtenção e hash no
[catálogo próprio](evidence/pilot_market_data_2026/observed_v1/sources.json).
O calendário histórico, o adaptador e o catálogo anteriores permanecem intactos.

Arquivo externo → aquisição com ZIP original/hash, URL declarada, operador,
sessão conferida, instante real e comprovante opcional → validação de todos os
registros antes dos preços → bundle RAW com cinco ativos → OPEN/CLOSE.
Reutiliza parser e funções compatíveis DATA-01, vinculando dependências privadas
com helper já existente. Sem novo motor, dependência ou mudança de fingerprints.
Natureza `ORIGIN_DOCUMENTED_NOT_AUTHENTICATED` distingue integridade/proveniência
de autenticação B3. Disponibilidade só desde importação real; nenhum
`published_at` livre. Retificação exige vínculo explícito e saída nova.
Armazenamento exclusivo `data/platform/observed-market-v1/`; nenhum bundle
novo é conectado ao motor sintético por troca de classificação.

`justfile`, `src/pipeline/b3_official.py` e `scripts/multiasset_radar.py` avaliados
somente por leitura: parser RAW reutilizável; comandos ETL e `prepare` acoplam
coleta anual/histórico ajustado ao Yahoo. RAW para marcação fica separado do
ajustado exigido pelos analistas. **Nenhum downloader criado; canal automático e
condições de uso em aberto.** Arquivo local permanece opção, sem converter
download manual em requisito definitivo. Página oficial/passos de obtenção e
entrada humana exata estão no runbook. Uso local e redistribuição separados,
sem licença presumida ou publicação de preços.

A [avaliação independente do fluxo e dos provedores](AVALIACAO_COLETA_DADOS_2026-10-14.md)
recomenda, como incremento imediato e condicionado à confirmação de uso por
Lucas, validar COTAHIST-D pós-D0 importado pelo operador. Para os agentes,
nenhuma alternativa foi qualificada nos cinco papéis. Sem ZIP/bundle real ou
decisão de uso, DATA-01 permanece pendente; PAPER-04 segue bloqueado.

Verificação: **47 checks aprovados** — 19 novos, 24 DATA-01 anteriores, 4 do
parser/extrator com mocks. CLI em processos novos com rede bloqueada; validações
de calendário/horários, datas pré-D0/múltiplas, metadados, duplicatas, ausência,
OHLC/volume, aquisição/hash/fixture, revisões e disponibilidade. Demonstração
e raiz PAPER-03 existente lidas com sucesso, sem alterar bytes/ledger.
Ruff check/format e `git diff --check` aprovados; documentação: 9 índices,
297 links locais válidos nesta entrega.
Suíte completa, ETL antigo, Gemini/chamadas pagas e ativação não executados.

Preservação antes/depois: **11.402 arquivos** comparados em
scripts/tests/src/dashboard/evidências e demonstração/raiz/backups PAPER-03;
**zero alterados ou removidos**. Adições: CLI, check e pacote documental
`observed_v1`. Resumo local em
`data/platform/data01-observed-checks/preservation-files.json`.
Check de baselines: `violations: []`; mesmas duas diferenças OPERATIONAL
preexistentes, sem mudança de hashes. Alterações anteriores do operador preservadas;
somente estado, roadmap e especificação ativos atualizados por esta etapa.

Próximo passo: Lucas fornecer caminho/sessão do diário pós-13/10 quando obtido;
validar aquisição e primeiro bundle real, mantendo canal/uso automático em
avaliação. PAPER-04 exige ainda contrato prospectivo de preços/fases, eventos,
autorização autenticada, regras técnicas PAPER-01, novas decisões com histórico
ajustado válido e orçamento próprio, ponte financeira qualificada e revisão
operacional. Bases DP-09–DP-15 continuam aceitas; **DATA-01 integral e piloto
oficial não estão concluídos ou ativados**.

## Tentativa de previsão consultiva — 14/10/2026

Pedido de Lucas antes da abertura, dados pretendidos até CLOSE 13/10; DP-01/DP-08
e preparação de histórico para PAPER-05. [Registro diário](daily/2026-10-14.md).
Nova execução `radar-2026-10-14-asof-13`, persistida no registry/raiz próprios.
B3 contém OHLCV de 13/10, mas Yahoo tem barras incompletas/ausentes; os cinco
ativos bloquearam por falta de fator de ajuste na borda final. Agente independente
confirmou a guarda. **Nenhuma previsão, inferência paga, reserva nova ou operação.**
Diagnóstico/preflight/cache preservados; repetir preparação quando a fonte completar
os dados. Antes do lote pago, resolver autorização separada de orçamento agregado
(reservas anteriores US$ 6,63552 > teto US$ 5). Não qualifica ativação do piloto.

## Decisões do piloto — 14/10/2026

Lucas aprovou DP-09–DP-15: piloto operacional com resultados descritivos; agentes
e Buy & Hold com R$ 100 mil independentes; referência sem rebalanceamento ou
reinvestimento, proventos em caixa; sem aportes/retiradas; rotina manual diária
com autorização explícita; revisão após 20 pregões; primeira sessão elegível após
preparação, preservando D0=13/10 como marco. [Registro de direção](DIRECAO_DO_PROJETO.md).
Custos, limites de risco, buffers, fonte, prazos e execução não foram aprovados.
Essa revisão não criou carteira, ordem, gasto ou ativação oficial.

## PAPER-03 — durabilidade e restauração sintéticas, 14/10/2026

**Durabilidade/recuperação do ensaio qualificadas — DP-01–DP-05/07; sem ativação
oficial.** [CLI](../scripts/pilot_trial.py), [checks](../tests/test_pilot_trial.py) e
[runbook/contratos/limites](PILOTO_MULTIATIVOS_SPEC.md#13-paper-03--persistência-e-recuperação-do-ensaio-sintético).
Raiz exclusiva abaixo de `data/platform/paper-synthetic/`, com contenção absoluta/
resolvida e recusa de links/junctions. Criação exige diretório novo. Mantém TEMP
e fontes/contratos do escritor antigo; não converte a demonstração em carteira.

Reutiliza Store/eventos/replay/idempotência/checkpoint/transações V7.6.5, ponte
PAPER-02, motor V5, reconciliação, projeção e leitor da interface. Único fonte
anterior alterado: `qualify_pilot_paper.py`, extraindo o roteiro de **uma** sessão
para uso pelo qualificador TEMP e pelo ensaio durável. Novos: CLI e check acima.
Não há dependência, motor financeiro, política ou interface novos. SQLite guarda
identidade UUID, fingerprints, schema, calendário/bundles normalizados completos,
eventos, checkpoints e recibos. Uma transação confirma as duas carteiras e o
comando; retomada valida tudo antes de escrever, sem reconstruir histórico.

Ensaio mantido em `data/platform/paper-synthetic/paper03-20261014`, identidade
`ee3314b4-7264-4497-ba38-9873d792f752`. Inicialização em processo próprio; avanços
04/11 e 05/11 em processos novos, encerramento, consulta/replay e continuação
06/11–12/11 em outros processos. Transcript local com PIDs em
`data/platform/paper03-checks/acceptance.jsonl`; resumo em `acceptance-result.json`
na mesma pasta. Os oito snapshots por carteira preservam IDs anteriores,
capital e autorizações. Resultado da fixture original: agentes **R$ 100.039,36**,
caixa R$ 97.594,36/custos R$ 5,64; referência **R$ 101.744,07**, caixa
R$ 1.878,57/custos R$ 98,03. Sem reservas/recebíveis/custódia pendentes ao fim.

Backup `backups/completo` via SQLite nativo foi restaurado em
`paper03-20261014-restored`, com igualdade integral do snapshot: metadata,
bundles, comandos, IDs, eventos, checkpoints, saldos, posições, história e
projeção. Cabeças finais: **46 eventos** nos agentes e **47** na referência;
snapshot integral `7f26f09f1e53e58df24011466a634d17fa61519bd42811696c5eb3d97ef22b1d`.
Backup após três sessões restaurado em `paper03-20261014-old-restored`
é **STALE**, explicitamente faltando cinco sessões. Raiz corrente intacta;
retry confirmado da última sessão devolve recibo original e não duplica efeito.
Restaurações são cópias de conferência, sem avanço/publicação; não há adoção
automática como escritor nem perda silenciosa dos eventos posteriores.

`export` publica `projection.json` com temporário/flush/fsync, validação pelo
leitor existente e substituição atômica, serializada com escritores. Leitura
pela API existente qualificada via `HFL_PILOT_DEMO`, ainda `SYNTHETIC_TEST` e
`official_activation=false`. GET segue somente leitura, sem SQLite, comando,
qualificador ou caminho HTTP. Demonstração anterior preservada. O arquivo só
muda por `export` explícito; sua sessão pode ficar atrás do ledger.

Verificação executada: **124 checks direcionados aprovados**:

- `python -B -m unittest discover -s tests -p test_pilot_trial.py -v`: **16** —
  processos independentes, cenário original, retry/conflito/ordem, rollback de
  ambas carteiras, ACK perdido, processo morto antes/depois do commit, processos
  concorrentes, backup concorrente, corrupção/schema/fingerprints/classificação,
  backup incompleto/incompatível, destino existente, STALE e publicação atômica.
- Mesmo comando para `test_pilot_paper.py`: **29**; `test_pilot_market_data.py`:
  **24**; `test_paper_ledger_v765.py`: **34**; `test_pilot_home.py`: **21**, incluindo
  HTTP local e JavaScript real. São 108 checks anteriores reexecutados.
- Ruff check/format dos três Python afetados e `git diff --check` aprovados.
  `check_docs.py`, incluindo a especificação em memória: **9 páginas/280 links**.

Preservação antes/depois: `violations: []`, mesmas duas diferenças OPERATIONAL
preexistentes e mesmos hashes. Comparação adicional de **11.384 arquivos** em
scripts/tests/src/dashboard/evidências: somente `qualify_pilot_paper.py` mudou;
nenhum removido, apenas CLI e check novos. Fontes selados, DATA-01, ponte
PAPER-02, preparador/leitor/tela e alterações preexistentes do operador
preservados. Somente roadmap, estado e especificação ativos foram atualizados.

Os ensaios Python precisaram da execução local fora do sandbox por WinError 5
no TEMP/token isolado, com revisão automática aprovada. Não foram alteradas
permissões de outras pastas. Na raiz final, proprietário `LUCAS\LUCAS` e ACL
explícita criada por `mkdir(mode=0o700)` neste ambiente: proprietário, SYSTEM e
Administradores com controle; entradas não herdadas. **Inspeção de ACL**, sem
teste de outra conta nem autenticação humana/financeira qualificada. Identidade
de ambiente não comprova autorização real.

Hashes são locais, sem assinatura/cabeça externa; backups no mesmo volume não
protegem perda de disco/pasta. Sem teste de energia/hardware, navegador novo,
acessibilidade integral ou suíte completa. Não houve rede externa, Gemini,
preço real, scheduler, mudança financeira ou acesso/reconciliação H2/holdout.
PAPER-01 segue DRAFT, DATA-01 real segue bloqueado. Antes de PAPER-04 faltam
revisão R1–R9, dados/calendário/fases/disponibilidade reais, eventos corporativos,
decisões/autoridade autenticadas, adoção explícita de cópia como escritor,
backup independente e revisão independente. Os registros anteriores abaixo
descrevem os marcos anteriores; esta seção atualiza o estado de PAPER-03.

## UX-M3/M5 — tela inicial de carteiras, 14/10/2026

**Experiência demonstrativa implementada — DP-02–DP-05; ativação oficial pendente.**
[Contrato/comandos](PILOTO_MULTIATIVOS_SPEC.md#12-ux-m3m5--tela-inicial-demonstrativa-integrada).
`/` abre sem carteira oficial; `/?demo=1` exige opt-in sintético e oferece duas
carteiras, sessões, períodos, patrimônio/caixa/investido/posições, gráfico base
100, resumo dos cinco ativos, posições, decisões e operações. Tema, shell,
ajuda e Chart.js local reutilizados; laboratório anterior fica expansível,
com anchors de auditoria/readiness/carteiras e destinos preservados.

Novos: [API de leitura](../dashboard/pilot_api.py),
[preparador](../scripts/prepare_pilot_demo.py), [checks Python](../tests/test_pilot_home.py)
e [check do JavaScript real](../tests/pilot_home_ui_check.js).
Alterados somente servidor/HTML/JS/CSS da página inicial e cinco documentos ativos.
`pilot_paper.py`, qualificador PAPER-02, políticas V5, fontes selados e contratos
anteriores permanecem intactos. Não há outro motor, framework ou dependência.

Preparação explícita `.venv/Scripts/python.exe -B scripts/prepare_pilot_demo.py`
gerou `data/platform/pilot-demo.json`, schema/identidade sintéticos, envelopes e
projeção conferidos por replay. GET `/api/portfolio/pilot?demo=1` não escreve,
abre SQLite, executa qualificador ou inferência. Caminho controlado/configuração
`HFL_PILOT_DEMO`, nunca caminho na URL. Ausência/corrupção não têm fallback.
Arquivo existente válido é reutilizado sem sobrescrita. Consulta limita campos
públicos e mantém H2/consultivo V2 fora do grupo.

Períodos calculados dinamicamente por âncora/cobertura/cadeia diária: virada de
mês/ano e 12 meses civis, inclusive 29/02. No cenário curto, mês/ano/12 meses
continuam insuficientes, com parcial desde início separado. Fonte temporal é
o snapshot reconciliado, não relógio da consulta nem sessão pendente. Gráfico
preserva lacunas nulas, sem interpolação, com tabela acessível e destaque textual.
Preços/variações dos ativos vêm dos bundles; mudanças de posição incluem trades
e não são chamadas de retorno. Pesos da referência diferem de seus alvos iniciais.

Verificação executada nesta entrega: **59 testes aprovados**:

- `.venv/Scripts/python.exe -B -m unittest discover -s tests -p test_pilot_home.py -v`: **21** — métricas, âncoras, lacunas, exportação, GET sem escrita/rede, schema/integridade, seleção/sessão/período, vazio/pendência e JavaScript real com respostas fora de ordem.
- Mesmo comando com `test_pilot_paper.py`: **29** preservados. Não se afirma reexecução dos 87 anteriores combinados.
- `.venv/Scripts/python.exe -B -m pytest tests/test_ui_v762.py -k 'not browser_checks' tests/test_platform_ui.py -q`: **9 passed**, 23 subtests; check headless antigo não executado, substituído aqui por jornada manual real via computer-use/Chrome.
- `node --check` dos dois JS; Ruff check/format dos Python afetados; links/documentação e `git diff --check` aprovados. Sem suíte completa.

Servidor keyless existente em `http://127.0.0.1:8097/`; demonstração explícita em
`http://127.0.0.1:8097/?demo=1`. Chrome real verificou entrada/saída, carteiras,
períodos, datas/selo, sessão indisponível, exportação ausente/inválida e recuperação.
Celular **390×844**: sem overflow horizontal da página; tabelas rolam em regiões
focáveis e abriram por teclado, com outline visível. Capturas reais em
`TEMP/hfl-home-ui-xaD84O`: `desktop-agents.jpg`, `desktop-reference-month.jpg`,
`desktop-not-started.jpg`, `mobile-reference.jpg`, `mobile-accessible-tables.jpg`,
`mobile-not-started.jpg`, `desktop-missing-export.jpg`, `desktop-integrity-invalid.jpg`
e `desktop-session-unavailable.jpg`. Testes de ausência/corrupção usaram cópia
descartável e instância keyless separada; exportação controlada intacta.
Capturas adicionais: `desktop-first-session-cash.jpg` (baseline sem curva),
`desktop-chart-tooltip.jpg` e `mobile-portfolio-viewport.jpg`. Foco da ajuda
Patrimônio no celular ficou em y≈120, abaixo do selo persistente (fim y=99),
com outline visível; margem de rolagem impede o selo de encobrir controles.

Preservação antes/depois: `violations: []`, mesmas duas diferenças OPERATIONAL
preexistentes. Comparação adicional de hashes registra somente os arquivos
autorizados acima, sem remoções. Alterações preexistentes do operador preservadas.
Dos 11.435 arquivos existentes na captura inicial, só os nove autorizados foram
alterados; quatro arquivos novos adicionados. Todos os fontes/artefatos antigos
PAPER-02, DATA-01 e evidências seladas mantiveram seus hashes. Documentação:
9 páginas/270 links locais aprovados, incluindo a especificação em memória.
Sem rede externa, Gemini, dados reais, ordens, scheduler, alteração/reconciliação
H2 ou acesso ao holdout. Não qualifica integralmente leitor de tela/zoom 200%.
PAPER-01 segue DRAFT; DATA-01 real e PAPER-03 continuam pendentes. Próximo passo
operacional: resolver fonte/calendário/fases/disponibilidade/autoridade e
durabilidade/backup, preservando o modo demonstrativo separado.

## PAPER-02 — ensaio integrado entregue, 14/10/2026

Atende DP-01/03/04/05/07. [Contrato e comando](PILOTO_MULTIATIVOS_SPEC.md#11-paper-02--ensaio-integrado-exclusivamente-sintetico),
[ponte](../scripts/pilot_paper.py), [qualificador](../scripts/qualify_pilot_paper.py)
e [checks](../tests/test_pilot_paper.py). Oito sessões sintéticas (03–12/11),
cobertura extra explícita e warm-up de risco sintético, duas carteiras em TEMP:
CLOSE t → roteiro TRADE/HOLD → validação → autorização/reserva antes do OPEN
t+1 → fill com disponibilidade/prazo separados → D+2 → CLOSE/reconciliação.
Referência conserva alvos iniciais de 20%, entra uma vez e mantém; agentes
iniciam em caixa, compram 100 PETR4 e vendem 40 posteriormente. Nenhum parecer
real é fabricado, nenhum OPEN redimensiona a quantidade autorizada.

Exemplo final gerado pelo CLI em `TEMP/hfl-paper-paper02-2fr468ax`: bundles,
`ledger.sqlite3`, duas exportações e `projection.json` selado. Resultado final:
agentes **R$ 100.039,36**, caixa R$ 97.594,36, custos R$ 5,64; referência
**R$ 101.744,07**, caixa R$ 1.878,57, custos R$ 98,03. Todos os snapshots verificam
`E=S+B+ΣQ×RAW=C+realizado+renda+não realizado`; ao fim não há reservas,
recebíveis nem custódia pendente. São resultados da fixture, sem evidência
de retorno real. Catálogo, posições, pesos/alvos, trades, história, variações
R$/%, base 100 e estados de ausência/histórico insuficiente estão no JSON.

Verificação direcionada: **87 testes aprovados**:

- `.venv/Scripts/python.exe -B -m unittest discover -s tests -p test_pilot_paper.py -v`: **29**, incluindo falhas de autorização/tempo/estado, OPEN/CLOSE, saldo/custódia, D+2, divergência, idempotência, rollback/ack perdido, referência, risco, bloqueio corporativo, separação e ausência de rede.
- Mesmo comando com `test_pilot_market_data.py`: **24** preservados.
- Mesmo comando com `test_paper_ledger_v765.py`: **34** preservados, incluindo morte de processo, concorrência, contratos/autorização/V5 e projeção antiga.
- `.venv/Scripts/python.exe -B scripts/qualify_pilot_paper.py`: ensaio completo aprovado, saída somente TEMP; sem rede, Gemini, preços reais ou suíte completa.
- Ruff check/format dos três arquivos novos aprovados; `git diff --check` aprovado. Links e catálogo documental aprovados, incluindo especificação em memória.
- `check_preservation.py` antes/depois: `violations: []`, mesmas duas diferenças OPERATIONAL preexistentes e mesmos hashes. Comparação adicional de **11.377 arquivos existentes** em scripts/src/dashboard/tests/evidências: nenhum modificado/removido, apenas os três arquivos novos. Fontes antigos, calendário histórico, contratos H2 e alterações preexistentes preservados.

A ponte usa o mesmo bytecode de reserva/fill/custos V5 e do Store/replay V765,
com dependências locais explícitas. `POLICY` original permanece 85%; referência
tem política de teste própria. Agentes conservam gates financeiros e risco;
giro/custo são conferidos na prévia e no OPEN observado. Relógios econômicos,
autorização e liberação de fixture são simulados; recibos de importação e
`recorded_at` conservam relógios reais. Nenhum horário B3 ou ato humano real
é alegado. Identidade nova impede leitura cruzada com o contrato anterior.

PAPER-01 permanece **DRAFT** e R1–R9 pendentes; DATA-01 permanece sem cobertura
positiva prospectiva/fonte/bundle real. Isso bloqueia ativação oficial, não o
ensaio sintético concluído. Eventos corporativos não suportados interrompem a
sessão e a continuidade; integração de agentes/pareceres reais, autoridade
autenticada e persistência/backup ainda faltam. A conexão do JSON à tela inicial
foi entregue em UX-M3/M5; ativação operacional continua separada.

[Início](../INICIO.md) · [Roadmap](ROADMAP.md) · [Documentação e evidências](README.md)

## Resumo

| Área | Estado observado/documentado | Limite |
|---|---|---|
| Radar oficial 09/10 | Recuperação separada; cinco pareceres/25 votos; veto BBAS3 | Consultivo; não representa operações |
| Global PM V1 | `REJECTED_BY_VALIDATOR`, tratamento encerrado | Evidência histórica; pendência de encerramento dos caminhos pagos no backend |
| Global PM V2 | `VALID_PROPOSAL`, R$ 100 mil hipotéticos, 100% caixa, zero operações | Snapshot consultivo; não prova rentabilidade |
| Ledger multiativos V7.6.5 | `LEDGER_QUALIFIED_OFFLINE` | SQLite gravável temporário/sintético; nenhuma carteira oficial ativa |
| API do ledger | GET com filtros, sessões e paginação | Lê exportação sintética verificada; GET não avança pregão |
| Fluxo paper oficial multiativos | `OFFICIAL_PAPER_DISABLED` | Sem autorização humana oficial, ingestão diária ou fill causal de abertura integrados |
| PAPER-01 — contrato do piloto | [Bases DP-09–DP-15 aprovadas; regras técnicas pendentes](PILOTO_MULTIATIVOS_SPEC.md) | DRAFT; demais recomendações não aprovadas; sem carteira oficial criada ou prontidão operacional |
| DATA-01 — entrada local | Planejamento 13/10–31/12 e importador RAW versionados; 47 checks aprovados | Primeiro ZIP/bundle observado pendente; horários revisados até 14/10, canal/uso automático em avaliação; nenhuma integração financeira |
| PAPER-02 — integração offline | Duas carteiras sintéticas, oito sessões, autorização/intenção ex-ante, OPEN t+1, D+2 e JSON comparativo | Demonstração TEMP preservada; UI e durabilidade sintéticas ampliadas em UX/PAPER-03, políticas R1–R9 seguem pendentes |
| PAPER-03 — durabilidade/recuperação | SQLite em raiz dedicada, continuidade por CLI, exportação atômica, backup nativo e restauração integral isolada | Exclusivamente sintético; sem adoção automática como escritor, backup externo, autenticação financeira ou revisão independente |
| H2 original em observação V7.6.5 | PENDENTE, sem compra; aguardava processamento/reconciliação de 13/10 | Não aplicar TTL de aprovação da supervisionada; não é consulta atual |
| H2 supervisionada em observação V7.6.5 | EXPIRADA sem aprovação, sem compra | Não autorizar retroativamente |
| H2 OA-1 | Validation provisória exploratória, não ratificada academicamente | Resultados negativos preservados; não libera Final Test |
| H2 Final Test | Bloqueado nos documentos consultados | Ratificação, freeze/release e autorização específicos |
| UX | Início de carteira demonstrativa integrado PAPER-02, seletor/períodos/posições/gráfico; menu e H2 separado preservados | Ativação oficial, Auditoria própria e acessibilidade integral pendentes |

H2/PETR4 e Radar/Global PM são linhas independentes: não compartilhar capital,
autorizações, carteiras, preços ou alegações científicas entre tratamentos.

## Evidência técnica recente

- [Entrega V7.6.5](evidence/hfl_paper_ledger_v765/README.md): eventos, replay,
  idempotência, caixa/custódia/recebíveis, D+2 e reconciliação exercitados offline.
- [Limitações](evidence/hfl_paper_ledger_v765/LIMITATIONS.md): calendário novo
  cobre até agosto/2026; sem feed ativo, corporate actions integrado, scheduler,
  backup/restauração de disco ou raiz oficial de escrita.
- [API e dashboard](evidence/hfl_paper_ledger_v765/API_READ_MODELS.md): modo
  sintético explícito, histórico de cinco sessões, caixa puro compacto e H2 separado.
- [Auditoria da pendência H2](evidence/hfl_paper_ledger_v765/H2_PENDING_STATE_AUDIT.md):
  contratos diferentes explicam PENDENTE versus EXPIRADA; nenhuma reconciliação criada.

## Qualificação registrada, sem nova execução nesta organização

V7.6.5 registra **49 testes direcionados e 68 subchecks**, **Chrome 30/30**,
**1801 passed, 14 failed preexistentes e 129 subchecks** na regressão.
Comparação por nome: nenhuma falha nova registrada. A suíte completa permanece
vermelha. [Relatório](evidence/hfl_paper_ledger_v765/REGRESSION_REPORT.md) e
[resultado estruturado](evidence/hfl_paper_ledger_v765/QUALIFICATION_RESULT.json).

## Contexto científico que não pode ser apagado

- [Síntese OA-1](H2_V6_OA1_VALIDATION_SCIENTIFIC_SUMMARY.md): avaliação
  descritiva e exploratória; não é teste confirmatório.
- [Integração H2 de avaliação](H2_V6_EVALUATION_PRODUCTION_INTEGRATION.md):
  caminho qualificado offline; manifesto candidato e aprovação/freeze pendentes
  naquela entrega. A OA-1 posterior tem autorização provisória própria.
- [Consolidação V7.5](evidence/hfl_scientific_consolidation_v75/README.md) e
  [protocolo V7.6](evidence/hfl_experimental_protocol_v76/README.md): conformidade,
  robustez, proveniência e ameaças à validade; campanhas não autorizadas por este resumo.
- [Erratas](evidence/hfl_methodology_ux_review_v761/FORMAL_ERRATA.md): correções
  não destrutivas; não substituem resultados selados nem confirmam a fatura real.

## Entrega documental PAPER-01 — 13/10/2026

[Especificação produzida](PILOTO_MULTIATIVOS_SPEC.md), em **DRAFT — AGUARDANDO
REVISÃO**, ligada a DP-01–DP-08. Apenas contrato ativo, índice, roadmap e este
estado foram alterados pela tarefa; alterações preexistentes preservadas.

- `.venv/Scripts/python.exe -B scripts/check_docs.py`: aprovado; 8 índices,
  214 links locais e catálogo completo. O mesmo check incluindo a especificação
  em memória aprovou 9 páginas e 220 links locais; script mantido intacto.
- `.venv/Scripts/python.exe -B scripts/check_preservation.py`: aprovado antes
  e depois; `violations: []`. As duas diferenças OPERATIONAL históricas em
  `job.json`/`last_prepare.json` já existiam e mantiveram os mesmos hashes.
- Comparação adicional antes/depois: 342 arquivos em `scripts`, `src`,
  `dashboard`, `tests` e pacote V7.6.5 mantiveram seus hashes (excluídos caches
  Python); nenhuma adição/remoção nessas áreas. `git diff --check` aprovado.

Esses checks não qualificam o contrato prospectivo nem reexecutam os testes
citados. Sem suíte da aplicação, download, operação, banco novo ou aprovação.

## DATA-01 — primeira implementação, 13/10/2026

[Adaptador local](../scripts/pilot_market_data.py) e
[checks](../tests/test_pilot_market_data.py), ligados a DP-01/04/05.
[Contrato de entrada/saída e comandos](PILOTO_MULTIATIVOS_SPEC.md#9-data-01--mecanismo-implementado-e-qualificado-offline).
Reusados parser COTAHIST, validador OHLCV, JSON canônico e consulta da lista de
sessões fixada; fontes selados intactos. Exemplo em TEMP com 15 barras sintéticas,
reimportação com mesma identidade e retificação v2 em processos novos.

Checks direcionados: **16 aprovados**; lint/formatação dos dois arquivos novos
aprovados. A primeira execução no sandbox encontrou WinError 5 no TEMP/Python
3.13; a execução isolada fora dele passou com rede bloqueada. Sem suíte completa,
download, Gemini, indicador novo, UI, ordens ou acesso a preços protegidos H2.
Resultado oficial explícito: **13/10/2026 bloqueado por cobertura de calendário**,
antes de ler arquivo de preços. O calendário histórico não foi alterado.

Verificação final DATA-01: `check_docs.py` aprovado (8 índices/221 links);
incluindo a especificação em memória, 9 páginas/229 links. `check_preservation.py`
aprovado antes/depois com `violations: []` e as mesmas duas diferenças
OPERATIONAL preexistentes. Comparação adicional: os 342 arquivos existentes de
`scripts`, `src`, `dashboard`, `tests` e pacote V7.6.5 mantiveram seus hashes;
somente adaptador e check novos foram acrescentados nessas áreas. `git diff
--check` e whitespace dos arquivos novos aprovados. Alterações preexistentes
do operador preservadas. Foram atualizados apenas os cinco documentos ativos
(contrato, índice, roadmap, estado e arquitetura), além dos dois arquivos novos.

## DATA-01 — segundo incremento, 13/10/2026

[Contrato atualizado](PILOTO_MULTIATIVOS_SPEC.md#10-data-01--segundo-incremento-evidencias-b3-e-formato-diario)
e [catálogo de evidências](evidence/pilot_market_data_2026/sources.json): nove
documentos públicos B3 com URL, versão, obtenção UTC, escopo, bytes e hashes.
Adaptador/checks existentes ampliados; parser, calendário histórico e H2 intactos.

- Calendário: feriados/suspensões documentados de 01/01–31/12/2026 (OC041/2026).
  Intervalo técnico 13/10–30/11 e duas sessões seguintes **não comprovados como
  lista positiva**, sem inferência por dias úteis. `b3-2026` verifica evidências
  e retorna bloqueio positivo/D+2, mantendo sessões observadas vazias.
- Fonte/formato: ZIP/TXT COTAHIST diário confirmado no seletor oficial. Formato
  diário, datas de todos os instrumentos antes do parser, FATCOT unitário e ISIN
  qualificados com fixtures. OPEN/PREABE e CLOSE/PREULT não trazem instante exato.
- Bundle real: **indisponível**; nenhum arquivo explicitamente disponibilizado
  para esta tarefa. Registro de aquisições vazio; aparência, URL/manifest e hash
  isolados não promovem dados a fonte oficial. Disponibilidade na importação.
- Uso/publicação: página de cotações restringe coleta automatizada; termos
  restringem redistribuição/difusão. Uso no piloto/TCC ainda precisa de
  esclarecimento. SLA de publicação e cronograma de retificação não encontrados.
- Verificação: **24 checks aprovados, incluindo os 16 anteriores**; Ruff e
  formatação aprovados. CLI diária em processos novos com rede bloqueada; exemplo
  V1 anterior legível sem reescrita. Sem suíte completa ou download de preços.

Verificação final do segundo incremento: `check_docs.py` aprovado (8 índices,
226 links; incluindo a especificação em memória, 9 páginas/236 links).
`check_preservation.py` antes/depois: `violations: []`, mesmas duas diferenças
OPERATIONAL preexistentes. Comparação de 346 arquivos existentes: apenas
`scripts/pilot_market_data.py` e `tests/test_pilot_market_data.py` alterados;
344 mantiveram seus hashes, incluindo fontes selados e calendário histórico.
Nova evidência: nove documentos públicos e um catálogo JSON nesta entrega,
sem relatório adicional. `git diff --check` aprovado. As cinco páginas ativas
foram atualizadas; alterações preexistentes do operador preservadas.

## Próxima ação

**Validar o primeiro diário pós-D0 quando Lucas fornecer o caminho; manter a
definição do canal automático e condições de uso em aberto, avaliando reuso antes
de outro downloader.** O [contrato em DRAFT](PILOTO_MULTIATIVOS_SPEC.md) registra
bases DP-09–DP-15 já aceitas, planejamento e importação qualificados. Antes de
PAPER-04 faltam regras técnicas de execução/custos/risco, fonte/disponibilidade,
eventos, novas decisões/autorização autenticada, revisão independente e recuperação
como escritor corrente. Ampliar revisão dos horários para as sessões utilizadas;
não exigir enumeração literal futura nem tomar planejamento por ocorrência.
RAW de marcação e histórico ajustado dos analistas têm requisitos distintos.
Nenhuma execução, ingestão financeira oficial, inferência paga ou leitura de preços
do holdout/H2 foi feita nesta tarefa. A ordem e os critérios de saída estão no
[roadmap](ROADMAP.md).
O [estado anterior](archive/ESTADO_ANTERIOR_2026-10-13.md) foi preservado: acumulava
fotografias históricas, inclusive status depois superados, e não orienta a operação atual.
