#!/usr/bin/env bash
# Cria (ou atualiza) os rótulos padrão da org nos repositórios informados. Uso: scripts/rotulos.sh site-FrontEnd site-backend
set -euo pipefail
org="${ORG:-GWNexT-Technologies}"
[ "$#" -gt 0 ] || { echo "uso: $0 <repo>..." >&2; exit 1; }
rotulos=(
  "area:frontend|1d76db|Interface e experiência"
  "area:backend|0e8a16|API, regras de negócio, banco"
  "area:ia|5319e7|Ceres, RAG, modelos"
  "area:infra|fbca04|CI/CD, VPS, Docker, Nginx"
  "area:docs|c5def5|Documentação"
  "bloqueado|b60205|Esperando algo externo"
  "ci-completo|ededed|Força o CI a rodar tudo (usado no site-backend)"
)
for repo in "$@"; do
  for r in "${rotulos[@]}"; do
    IFS='|' read -r nome cor desc <<< "$r"
    gh label create "$nome" --repo "$org/$repo" --color "$cor" --description "$desc" --force > /dev/null
    echo "$org/$repo: $nome"
  done
done
