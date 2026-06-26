#!/usr/bin/env bash
set -euo pipefail

python scripts/eda_codesearchnet.py \
  --input data/processed/codesearchnet_balanced_15000.jsonl \
  --output-dir results/eda \
  --figures-dir figures/eda
