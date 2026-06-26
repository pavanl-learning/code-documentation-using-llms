# Automatic evaluation

## Purpose
Compute automatic documentation-generation metrics. The thesis metrics include BLEU, ROUGE-L, and BERTScore F1.

## Input artifacts
- Generation JSONL file containing generated documentation and reference documentation.
- Public sample generations under `outputs/sample_generations/`.
- Full run generation files, if available locally, represented as `<ORIGINAL_EXECUTION_OUTPUTS_DIR>/raw_generations/`.

## Command used
Evaluate one generation JSONL:

```bash
python scripts/evaluate_generations.py \
  --input <generation_jsonl> \
  --output-prefix <evaluation_output_prefix>
```

Run the included wrapper over full local raw generations:

```bash
bash commands/run_all_evaluations.sh
```

Evaluate historical one-shot 400-run outputs:

```bash
bash commands/evaluate_one_shot_400.sh
```

## Output artifacts
- `<evaluation_output_prefix>_detailed.jsonl`
- `<evaluation_output_prefix>_summary.json`

## Notes about reproducibility
- The wrapper expects `outputs/raw_generations/`, which is not populated with full outputs in the public repository.
- BERTScore may download model resources on first use.
- Keep package versions stable when comparing metrics across runs.
- Full detailed evaluation outputs are not all included publicly.
