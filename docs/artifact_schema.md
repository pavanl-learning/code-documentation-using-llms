# Artifact Schema

## Data Samples

Files in `data/sample/` are JSON or JSONL samples. Common fields include:

- `sample_id`: Stable experiment identifier.
- `language`: Programming language, usually `python`, `java`, or `javascript`.
- `code`: Source code snippet when included.
- `reference_documentation`: Ground-truth documentation text.
- `prompt`: Prompt sent to a model when included.
- `prompt_template_id`: Prompt family such as zero-shot, one-shot, or few-shot.

## Generation Outputs

Files in `outputs/raw_generations/` and `outputs/sample_generations/` contain generated documentation records grouped by execution family. Common fields include:

- `sample_id`
- `language`
- `model_name`
- `prompt_template_id`
- `generated_documentation`
- `latency_seconds`

Provider batch state and raw response metadata are included under `outputs/batches/` and `outputs/responses/` for reproducibility. Credential values are not included.

## Evaluation Results

Files in `outputs/evaluations/`, `outputs/correctness/`, `outputs/evaluation-and-correctness-may2026/`, and `results/` are detailed or aggregate result tables used for thesis reporting. Metrics may include:

- Exact match and normalized exact match.
- BLEU, ROUGE, and BERTScore.
- Omission and hallucination indicators.
- Parameter and return coverage.
- Code-grounded structural correctness summaries.

## Human Evaluation Workbooks

Completed role-based human-evaluation workbooks are stored in `outputs/human_eval/workbooks/`:

- `human_evaluation_senior_software_engineer.xlsx`
- `human_evaluation_senior_test_engineer.xlsx`
- `human_evaluation_non_it_reference_comparison.xlsx`

Each workbook contains the blinded evaluation rows, model alias key, rubric, coverage audit, evaluator-role notes, design limitations, score summaries, and chart sheets. The workbook filenames identify evaluator roles only and do not include personal evaluator identities.

## EDA Results

Files in `results/eda/` summarize dataset diagnostics before prompt construction. Artifacts include:

- `eda_summary_report.md`: Markdown EDA report.
- `eda_language_split_counts.csv`: language and split record counts.
- `eda_length_statistics.csv`: code and documentation length statistics.
- `eda_missing_duplicate_summary.csv`: missing-value and duplicate diagnostics.
- `eda_structure_summary.csv`: parameter-count and return-statement diagnostics.
- `eda_filtering_summary.csv`: filtering-retention diagnostics.
- `eda_sample_size_feasibility.csv`: feasibility checks for balanced sample sizes.

## Figures

Files in `figures/` are PNG plots generated from aggregate result tables, EDA diagnostics, and supplementary experiment outputs.
