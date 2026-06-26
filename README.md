# CodeSearchNet Documentation Generation Experiments

This repository contains a cleaned reproducibility package for thesis experiments on code documentation generation using CodeSearchNet-style Java, JavaScript, and Python samples.

The public repository keeps executable scripts, small sample inputs, raw generation outputs, provider batch/response artifacts, evaluation outputs, final aggregate results, and figures. Large raw datasets, Hugging Face cache files, API keys, model checkpoints, private evaluator material, and machine-specific local state are intentionally excluded.

## Repository Layout

- `scripts/`: Python scripts for EDA, data preparation, prompt construction, model execution, fine-tuning, evaluation, and plotting.
- `commands/`: Shell command wrappers used for batch experiment execution.
- `data/sample/`: Small sample and smoke-test data suitable for repository inclusion.
- `outputs/`: Full copied run outputs, including raw generations, automatic evaluations, correctness checks, provider response/batch artifacts, human-evaluation workbooks, and smaller sample generations.
- `results/`: Final aggregate CSV result tables and EDA summary tables/report.
- `figures/`: Thesis-ready plots, EDA figures, and extra experiment figures.
- `docs/`: Reproducibility notes, artifact schema, model scope, human evaluation protocol, and limitations.
- `docs/folder_naming_conventions.md`: Folder naming rules and compatibility notes for existing output paths.
- `docs/pre_upload_audit.md`: Final publication-risk checks and known caveats before GitHub upload.
- `docs/raw_generations_duplicate_audit.md`: Content-hash duplicate audit for `outputs/raw_generations/`.
- `archive/local_only/`: Ignored local-only material copied for convenience but not intended for publication.
- `configs/` and `prompts/samples/`: Reserved public folders with README placeholders where no safe standalone artifacts were found.

## Setup

```bash
python -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
```

Commercial model scripts require provider credentials through environment variables. Do not commit `.env` files or key spreadsheets.

## Typical Workflow

1. Prepare or sample CodeSearchNet data with `scripts/prepare_codesearchnet_balanced.py`.
2. Run dataset EDA with `bash commands/run_eda.sh`.
3. Build prompts with `scripts/build_prompts.py` or `scripts/build_shot_prompts.py`.
4. Run model generation using the relevant provider script.
5. Evaluate generations with `scripts/evaluate_generations.py`.
6. Run code-grounded checks with `scripts/evaluate_code_grounded_correctness.py`.
7. Produce final tables and plots with `scripts/generate_final_results_tables_and_plots.py`.

See `docs/reproducibility_notes.md` for scope and artifact caveats.
