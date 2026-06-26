# Code-grounded correctness

## Purpose
Evaluate whether generated documentation is grounded in the source code. The thesis code-grounded metrics include parameter coverage, return coverage, omission rate, and hallucination rate.

## Input artifacts
- Generation JSONL file.
- Source prompt JSONL file containing the original code.
- Public samples under `data/sample/` and `outputs/sample_generations/` can be used for small checks.
- Full local outputs may be represented as `<ORIGINAL_EXECUTION_OUTPUTS_DIR>/raw_generations/`.

## Command used
Evaluate one generation file:

```bash
python scripts/evaluate_code_grounded_correctness.py \
  --input <generation_jsonl> \
  --source <source_prompt_jsonl> \
  --output-prefix <correctness_output_prefix>
```

Run the included wrapper over full local raw generations:

```bash
bash commands/run_all_correctness.sh
```

## Output artifacts
- `<correctness_output_prefix>_detailed.jsonl`
- `<correctness_output_prefix>_summary.json`

## Notes about reproducibility
- The wrapper expects regenerated full prompt files under `data/processed/prompted_shots/` and full generations under `outputs/raw_generations/`.
- The checker is heuristic and should be run against the exact source prompts used for generation.
- Detailed outputs can contain source code and generated text; review before publishing.
