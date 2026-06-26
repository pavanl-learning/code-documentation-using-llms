# Prompt generation

## Purpose
Generate prompt JSONL files for the documentation-generation experiments. The thesis prompt regimes are zero-shot, one-shot, and few-shot.

## Input artifacts
- Full regenerated dataset expected by `scripts/build_prompts.py`:
  - `data/processed/codesearchnet_balanced_15000.jsonl`
- Full regenerated prompt/demo files expected by `scripts/build_shot_prompts.py`:
  - `data/processed/prompted/P1_zero_shot_balanced_15000.jsonl`
  - `data/processed/demo_bank.jsonl`
- Public sample prompt-bearing files are available under `data/sample/`. Full prompt files can be regenerated with the commands below.

## Command used
Build the base zero-shot prompt file. This script uses fixed in-script paths:

```bash
python scripts/build_prompts.py
```

Build zero-shot, one-shot, and few-shot prompt files. This script uses fixed in-script paths:

```bash
python scripts/build_shot_prompts.py
```

## Output artifacts
- `data/processed/prompted/P1_zero_shot_balanced_15000.jsonl`
- `data/processed/prompted_shots/P1_zero_shot_balanced_15000_ZS.jsonl`
- `data/processed/prompted_shots/P1_zero_shot_balanced_15000_OS.jsonl`
- `data/processed/prompted_shots/P1_zero_shot_balanced_15000_FS.jsonl`

## Notes about reproducibility
- The prompt templates are embedded in `scripts/build_prompts.py` and `scripts/build_shot_prompts.py`.
- Run these scripts from the repository root because they use repo-relative fixed paths.
- Full generated prompt files are workflow artifacts and can be regenerated from the included scripts and source data.
