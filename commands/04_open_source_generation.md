# Open-source generation

## Purpose
Generate documentation with local or Hugging Face open-source models for Python, JavaScript, and Java prompts.

## Input artifacts
- Prompt JSONL files, usually under `data/processed/prompted_shots/` after regeneration.
- Public samples under `data/sample/` may be used for format inspection or small dry runs.
- Hugging Face model IDs or local model paths.

## Command used
Run base Hugging Face generation:

```bash
python scripts/run_generation_hf.py \
  --model <hf_model_name_or_path> \
  --input <prompt_jsonl> \
  --output <generation_jsonl> \
  --max-new-tokens <token_count> \
  --limit <optional_limit>
```

Run sampled decoding:

```bash
python scripts/run_generation_hf.py \
  --model <hf_model_name_or_path> \
  --input <prompt_jsonl> \
  --output <generation_jsonl> \
  --max-new-tokens <token_count> \
  --do-sample \
  --temperature <temperature> \
  --top-p <top_p> \
  --top-k <top_k>
```

Run through the Codex CLI wrapper if the Codex CLI is available:

```bash
python scripts/run_generation_codex_cli.py \
  --input <prompt_jsonl> \
  --output <generation_jsonl> \
  --model-name <stored_model_name> \
  --codex-cmd <codex_executable> \
  --limit <optional_limit>
```

## Output artifacts
- `<generation_jsonl>`
- Copied full-run outputs under `outputs/raw_generations/`.
- Public curated samples are stored under `outputs/sample_generations/open-source/`.

## Notes about reproducibility
- Hugging Face model availability, model revisions, GPU hardware, and decoding settings affect results.
- Do not commit downloaded model weights, Hugging Face caches, credentials, or checkpoint artifacts.
- Full copied open-source generation outputs are included under `outputs/raw_generations/`.
