# Merge and plotting

## Purpose
Create thesis-ready merged result tables and plots from automatic evaluation and code-grounded correctness artifacts.

## Input artifacts
- Merged evaluation/correctness JSON expected by the plotting script:
  - `outputs/evaluation-and-correctness-may2026/all_results_combined_full_merged.json`
- Public aggregate result tables included under `results/`.
- Public plots included under `figures/`.
- Full merged artifacts from the original run are copied under `outputs/evaluation-and-correctness-may2026/`.

## Command used
Generate final result tables and plots. This script uses fixed in-script paths:

```bash
python scripts/generate_final_results_tables_and_plots.py
```

Generate per-language comparison summaries. This script uses fixed in-script paths:

```bash
python scripts/per_language_comparison.py
```

Compare prompt result summaries. This script uses fixed in-script paths:

```bash
python scripts/compare_prompt_results.py
```

## Output artifacts
- `outputs/evaluation-and-correctness-may2026/final-results-tables-and-plots/tables/`
- `outputs/evaluation-and-correctness-may2026/final-results-tables-and-plots/plots/`
- Public copied summaries:
  - `results/`
  - `figures/`

## Notes about reproducibility
- Final public CSVs, PNGs, merged JSON artifacts, and detailed copied outputs are included.
- Rebuilding final results from scratch requires full generation, automatic evaluation, and code-grounded correctness artifacts.
- The exact merge step preceding `scripts/generate_final_results_tables_and_plots.py` is represented by the merged JSON artifact; if regenerated, document the merge procedure used.
