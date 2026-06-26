# Sample-size experiments

## Purpose
Document the sample-size and saturation experiments used to justify the final 400-sample-per-language benchmark.

## Input artifacts
- Full prompt JSONL files generated from `scripts/build_shot_prompts.py`.
- Full raw generation files under `outputs/raw_generations/`.
- Public sample generations under `outputs/sample_generations/`.

## Command used
Run the included saturation evaluation wrapper:

```bash
bash commands/evaluate_saturation_runs.sh
```

The wrapper expects full-run files under `outputs/raw_generations/`.

Direct generation/evaluation pattern using actual scripts:

```bash
python scripts/run_generation_hf.py \
  --model <hf_model_name_or_path> \
  --input <prompt_subset_jsonl> \
  --output <generation_jsonl> \
  --limit <sample_count> \
  --max-new-tokens <token_count>
```

```bash
python scripts/evaluate_generations.py \
  --input <generation_jsonl> \
  --output-prefix <evaluation_output_prefix>
```

```bash
python scripts/evaluate_code_grounded_correctness.py \
  --input <generation_jsonl> \
  --source <source_prompt_jsonl> \
  --output-prefix <correctness_output_prefix>
```

## Output artifacts
- `<generation_jsonl>`
- `<evaluation_output_prefix>_detailed.jsonl`
- `<evaluation_output_prefix>_summary.json`
- `<correctness_output_prefix>_detailed.jsonl`
- `<correctness_output_prefix>_summary.json`
- Saturation plots, if generated from the resulting summaries.

## Notes about reproducibility
- The public repository includes copied full raw generation outputs under `outputs/raw_generations/`.
- Sample-size conclusions require the same prompt source, model, decoding settings, and sample sizes used in the thesis run.
- Open-source generation requires local or Hugging Face models; commercial generation requires API access.
