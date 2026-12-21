#!/bin/bash
# scripts/run.sh: generate heatmap outputs
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

cd "$ROOT"
echo "==> Generating heatmaps..."
uv run python backend/src/shared/mapping/Geral.py
uv run python backend/src/shared/mapping/Empresas.py
echo "Heatmaps generated in .outputs/."
