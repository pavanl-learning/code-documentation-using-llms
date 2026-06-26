# Data preparation

## Purpose
Prepare CodeSearchNet-derived samples for the thesis pipeline. The source languages are Python, JavaScript, and Java. This stage creates balanced datasets, smaller prompt subsets, demonstration examples for shot-based prompting, fine-tuning splits, and human-evaluation sample IDs.

## Input artifacts
- Public dataset source: CodeSearchNet, downloaded through the Hugging Face `datasets` library.
- Public sample files for inspection only: `data/sample/`.
- Full regenerated local artifacts expected by scripts:
  - `data/processed/codesearchnet_balanced_15000.jsonl`
  - `data/processed/prompted/P1_zero_shot.jsonl`
  - evaluation JSONL files used for human-evaluation sample selection.
- Full raw Hugging Face cache files are not included in the public repository.

## Command used
Create the main balanced CodeSearchNet dataset. This script has fixed in-script settings for languages and sample counts:

```bash
python scripts/prepare_codesearchnet_balanced.py
```

Run exploratory data analysis on the prepared dataset:

```bash
bash commands/run_eda.sh
```

Equivalent direct command:

```bash
python scripts/eda_codesearchnet.py \
  --input data/processed/codesearchnet_balanced_15000.jsonl \
  --output-dir results/eda \
  --figures-dir figures/eda
```

Create a smaller balanced prompt subset. This script uses fixed in-script paths:

```bash
python scripts/create_balanced_prompt_subset.py
```

Create a demonstration bank for one-shot and few-shot prompting. This script uses fixed in-script paths:

```bash
python scripts/create_demo_bank.py
```

Prepare supervised fine-tuning splits:

```bash
python scripts/prepare_sft_data.py \
  --input <source_jsonl> \
  --train-output <train_jsonl> \
  --val-output <validation_jsonl> \
  --test-output <test_jsonl> \
  --language <python|java|javascript> \
  --train-ratio <train_ratio> \
  --val-ratio <validation_ratio> \
  --test-ratio <test_ratio> \
  --seed <seed>
```

Build multilingual fine-tuning datasets:

```bash
python scripts/build_finetune_dataset.py \
  --input <source_jsonl> \
  --train-out <train_jsonl> \
  --valid-out <validation_jsonl> \
  --smoke-out <smoke_jsonl> \
  --train-per-language <count> \
  --valid-per-language <count> \
  --smoke-per-language <count> \
  --seed <seed>
```

Select human-evaluation samples:

```bash
python scripts/select_human_eval_samples.py \
  --python_file <python_eval_jsonl> \
  --javascript_file <javascript_eval_jsonl> \
  --java_file <java_eval_jsonl> \
  --n_per_language <count> \
  --seed <seed> \
  --output <selected_ids_txt>
```

Select stratified human-evaluation samples from multiple files:

```bash
python scripts/select_human_eval_samples_stratified_multifile.py \
  --python_eval <python_eval_jsonl> \
  --javascript_eval <javascript_eval_jsonl> \
  --java_eval <java_eval_jsonl> \
  --n_per_language <count> \
  --seed <seed> \
  --output_ids <selected_ids_txt> \
  --output_report <selection_report_json>
```

Validate selected human-evaluation IDs:

```bash
python scripts/validate_human_eval_selection.py \
  --project_root <repo_or_execution_root> \
  --selected_ids <selected_ids_txt> \
  --report_json <validation_report_json>
```

## Output artifacts
- `data/processed/codesearchnet_balanced_15000.jsonl`
- `data/processed/codesearchnet_balanced_15000_summary.json`
- `results/eda/`
- `figures/eda/`
- `data/processed/prompted/P1_zero_shot_balanced_300.jsonl`
- `data/processed/demo_bank.jsonl`
- `<train_jsonl>`, `<validation_jsonl>`, `<test_jsonl>`
- `<selected_ids_txt>` and `<selection_report_json>`
- Public sample copies remain under `data/sample/`.

## Notes about reproducibility
- The public repository includes samples and summaries, not full raw CodeSearchNet cache files.
- Regenerating the full dataset requires internet access and the Hugging Face `datasets` package.
- EDA report generation requires `tabulate` for Pandas Markdown tables.
- Use fixed `<seed>` values whenever exposed by the scripts.
- Human evaluation reports are included under `outputs/human_eval/`; private evaluator details and completed workbooks are not included in the public repository.
