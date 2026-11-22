#!/usr/bin/env bash
# Prepara a branch que leva o historico do Hedge-Fund-Lab (origin, repo do Matheus)
# para o repositorio oficial do TCC (remote "professor"), sem configs de IA/editor,
# relatorios de agentes, arquivos gerados do LaTeX e o lixo dos primeiros commits.
# Autor, data e mensagem de cada commit sao preservados (so o prefixo de branch
# "codex/" sai das mensagens de merge); os SHAs mudam.
# A reescrita e deterministica: rodar de novo com commits novos so acrescenta commits.
# NAO envia nada: ao final imprime o comando de push.
#
# Uso (na raiz do repo, Git Bash): bash scripts/preparar_repo_professor.sh
# Com --do-zero, refaz o main oficial a partir do "Initial commit" do orientador, em vez de
# acrescentar ao main atual; o envio passa a exigir push --force.
set -euo pipefail
export MSYS_NO_PATHCONV=1 FILTER_BRANCH_SQUELCH_WARNING=1

PROFESSOR_URL=https://github.com/cefet-rj-dal-members/tcc-lucas-matheus.git
BRANCH=integra-historico-hedge-fund-lab
REMOVER=".claude .obsidian AGENTS.md CLAUDE.md tcc2/agent-reports
  tcc2/verificacao-citacoes tcc2/overleaf/referencias/VERIFICACAO_CITACOES.md
  tcc2/overleaf/referencias/grifos.jsonl tcc2/referencias/VERIFICACAO_CITACOES.md
  tcc2/referencias/grifos.jsonl
  tcc2/main.acn tcc2/main.aux tcc2/main.bbl tcc2/main.fdb_latexmk tcc2/main.fls
  tcc2/main.ist tcc2/main.lof tcc2/main.log tcc2/main.lot tcc2/main.out tcc2/main.toc
  tcc2/main.acr tcc2/main.alg tcc2/main.slg tcc2/main.blg
  tcc2/overleaf/main.acn tcc2/overleaf/main.aux tcc2/overleaf/main.bbl
  tcc2/overleaf/main.fdb_latexmk tcc2/overleaf/main.fls tcc2/overleaf/main.ist
  tcc2/overleaf/main.lof tcc2/overleaf/main.log tcc2/overleaf/main.lot tcc2/overleaf/main.out
  tcc2/overleaf/main.toc tcc2/overleaf/main.acr tcc2/overleaf/main.alg tcc2/overleaf/main.slg
  tcc2/overleaf/main.blg
  docs/PLANO_IMPLEMENTACAO_MULTIAGENTES.md docs/archive/HANDOFF_OUTRO_PC.md
  scripts/preparar_repo_professor.sh
  hedgefundlab.db .coverage backup"

git remote get-url professor >/dev/null 2>&1 || git remote add professor "$PROFESSOR_URL"
git fetch -q origin
git fetch -q professor

# Se o PR ainda esta aberto, continua a branch dele; senao parte do main oficial.
# Com --do-zero, parte do primeiro commit do main oficial (fim da cadeia de primeiros pais).
DO_ZERO=0; [ "${1:-}" = "--do-zero" ] && DO_ZERO=1
base=professor/main
git rev-parse -q --verify "refs/remotes/professor/$BRANCH" >/dev/null && base="professor/$BRANCH"
[ "$DO_ZERO" = 1 ] && base=$(git rev-list --first-parent professor/main | tail -n 1)

raiz=$(git rev-parse --show-toplevel)
wt=$(mktemp -d)
# Com MSYS_NO_PATHCONV o git leria /tmp/... como C:/tmp/...; passa o caminho real do Windows.
command -v cygpath >/dev/null && wt=$(cygpath -m "$wt")
trap 'cd "$raiz"; git worktree remove --force "$wt" 2>/dev/null || true' EXIT
git worktree add -q -B "$BRANCH" "$wt" "$base"
cd "$wt"

# 1) Copia filtrada do historico do projeto.
git branch -f _filtrado origin/main
git filter-branch -f --prune-empty --msg-filter 'sed "s#/codex/#/#g"' \
  --index-filter "git rm -r -q --cached --ignore-unmatch -- $(echo $REMOVER)" _filtrado >/dev/null
git update-ref -d refs/original/refs/heads/_filtrado 2>/dev/null || true

# 2) Junta ao repositorio oficial. Conflito so ocorre na 1a vez (README/.gitignore do template).
if ! git merge -q --allow-unrelated-histories --no-edit \
     -m "Integra o historico do Hedge-Fund-Lab ao repositorio oficial do TCC" _filtrado; then
  outros=$(git diff --name-only --diff-filter=U | grep -vxE 'README.md|\.gitignore' || true)
  [ -z "$outros" ] || { echo "Conflitos inesperados:"; echo "$outros"; exit 1; }
  git checkout --theirs README.md
  { git show _filtrado:.gitignore
    printf '\n# --- template original do repositorio do TCC (R) ---\n'
    git show "$base":.gitignore; } > .gitignore
  git add README.md .gitignore
  git commit -q --no-edit
fi

# 3) Checagem: nenhum caminho removido aparece em nenhum commit do resultado.
vazou=$(git log --name-only --pretty=format: HEAD | grep -E '^(\.claude/|\.obsidian/|AGENTS\.md$|CLAUDE\.md$|tcc2/agent-reports/|tcc2/verificacao-citacoes/|(.*/)?(VERIFICACAO_CITACOES\.md|grifos\.jsonl)$|tcc2/(overleaf/)?main\.(acn|aux|bbl|fdb_latexmk|fls|ist|lof|log|lot|out|toc|acr|alg|slg|blg)$|docs/PLANO_IMPLEMENTACAO_MULTIAGENTES\.md$|docs/archive/HANDOFF_OUTRO_PC\.md$|scripts/preparar_repo_professor\.sh$|hedgefundlab\.db$|\.coverage$|backup/)' | sort -u || true)
[ -z "$vazou" ] || { echo "ERRO: caminhos removidos ainda no historico:"; echo "$vazou"; exit 1; }

git branch -D -q _filtrado
echo "OK: $(git rev-list --count HEAD) commits em $BRANCH (projeto original: $(git rev-list --count origin/main))."
if [ "$DO_ZERO" = 1 ]; then
  echo "Para enviar (substitui o main oficial): git push --force professor $BRANCH:main"
else
  echo "Para enviar: git push professor $BRANCH"
fi
