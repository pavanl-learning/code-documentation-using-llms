# Folder Naming Conventions

This repository keeps folder names aligned with the existing experiment artifacts. For reproducibility, current output folder names are treated as canonical even when they mix hyphens and underscores, because CSV, JSON, shell scripts, and summary files already reference those paths.

## General Rules

- Use lowercase names.
- Preserve current artifact paths for existing files.
- Prefer the existing experiment-family names when adding files to an existing run.
- Avoid spaces, uppercase letters, and typo-preserving names for brand-new folders.
- Use plural nouns for collections: `scripts`, `commands`, `figures`, `results`, `outputs`.
- Use stable experiment-family names consistently across `raw_generations`, `sample_generations`, and evaluated outputs.
- Do not rename existing output folders when CSV, JSON, shell scripts, or summary files already reference those paths.

## Top-Level Folders

| Folder | Purpose | Naming status |
| --- | --- | --- |
| `archive/local_only/` | Ignored local-only quarantine for duplicates, runtime files, and uncertain material. | Keep. |
| `commands/` | Reproducibility command guides and shell wrappers. | Keep. |
| `configs/` | Configuration placeholders or future public config files. | Keep. |
| `data/sample/` | Small public data samples. | Keep. |
| `docs/` | Repository documentation. | Keep. |
| `figures/` | Public thesis figures. | Keep. |
| `outputs/` | Raw generations, provider artifacts, evaluation outputs, and correctness outputs. | Keep. |
| `prompts/samples/` | Prompt samples or prompt schema examples. | Keep. |
| `results/` | Final aggregate CSV tables. | Keep. |
| `scripts/` | Executable Python scripts. | Keep. |

## Output Folder Names

| Folder | Contents | Status |
| --- | --- | --- |
| `outputs/raw_generations/` | Normalized generation JSONL files. | Canonical. |
| `outputs/sample_generations/` | Small generation samples. | Canonical. |
| `outputs/evaluations/` | Automatic metric outputs. | Canonical. |
| `outputs/correctness/` | Code-grounded correctness outputs. | Canonical. |
| `outputs/evaluation-and-correctness-may2026/` | Combined evaluation/correctness run artifacts, final tables, plots, saturation, and decoding sensitivity outputs. | Canonical for this run. |
| `outputs/batches/` | Provider batch request/output/state artifacts. | Canonical. |
| `outputs/responses/` | Provider response/state artifacts. | Canonical. |
| `outputs/human_eval/` | Human-evaluation reports and role-based completed workbooks. | Canonical. |

## Experiment Family Names

| Folder | Meaning | Status |
| --- | --- | --- |
| `commercial/` | Current commercial API generation/evaluation family. | Canonical for existing artifacts. |
| `commercial_smoke/` | Older commercial API smoke/pilot outputs, mostly 3-, 10-, and 50-sample runs. | Canonical for existing artifacts. |
| `open-source/` | Base open-source model family. | Canonical for existing artifacts. |
| `open-source-fine-tuned/` | LoRA/fine-tuned open-source model family. | Canonical for existing artifacts. |

## Analysis Subfolders

| Folder | Contents | Naming status |
| --- | --- | --- |
| `decoding_sensitivity/` | Decoding parameter sensitivity outputs and plots. | Good. |
| `saturation_experiment/` | Sample-size saturation outputs and plots. | Good. |
| `final-results-tables-and-plots/` | Final tables and figure outputs from plotting scripts. | Canonical for existing artifacts. |
| `publication_bar_plots/` | Publication-style bar plots. | Good. |
| `publication_highlighted/` | Highlighted publication-style plots. | Good. |
| `saturation_publication_fixed_axis/` | Saturation plots with fixed axes. | Good. |
| `saturation_smoothed_publication/` | Smoothed saturation plots. | Good. |

## Pattern For Future Files In This Repository

Use this pattern when adding files to this repository so paths continue to match the existing artifacts:

```text
outputs/
  raw_generations/<experiment_family>/
  evaluations/<experiment_family>/
  correctness/<experiment_family>/
  evaluation-and-correctness-may2026/
    <experiment_family>/
    decoding_sensitivity/
    saturation_experiment/
    final-results-tables-and-plots/
```

Current experiment-family names:

```text
commercial
commercial_smoke
open-source
open-source-fine-tuned
```

These names are retained because the current result CSVs, JSON summaries, and command wrappers use those paths as provenance.
