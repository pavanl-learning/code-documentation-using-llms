# Commercial API generation

## Purpose
Generate documentation using API-based commercial models.

## Input artifacts
- Prompt JSONL files, usually under `data/processed/prompted_shots/` after regeneration.
- Public samples under `data/sample/` are included for format inspection only.
- API credentials supplied through environment variables such as `<OPENAI_API_KEY>`, `<GEMINI_API_KEY>`, and `<DEEPSEEK_API_KEY>`.

## Command used
OpenAI Responses API:

```bash
OPENAI_API_KEY=<OPENAI_API_KEY> python scripts/run_generation_openai_responses.py \
  --input_file <prompt_jsonl> \
  --output_file <generation_jsonl> \
  --model <openai_model_id> \
  --max_output_tokens <token_count> \
  --reasoning_effort <none|low|medium|high>
```

OpenAI Batch API:

```bash
OPENAI_API_KEY=<OPENAI_API_KEY> python scripts/run_generation_openai_batch.py \
  --mode run-all \
  --input_file <prompt_jsonl> \
  --output_file <generation_jsonl> \
  --model <openai_model_id> \
  --max_output_tokens <token_count> \
  --reasoning_effort <none|low|medium|high>
```

Gemini:

```bash
GEMINI_API_KEY=<GEMINI_API_KEY> python scripts/run_generation_gemini.py \
  --input <prompt_jsonl> \
  --output <generation_jsonl> \
  --model <gemini_model_id> \
  --limit <optional_limit>
```

DeepSeek:

```bash
DEEPSEEK_API_KEY=<DEEPSEEK_API_KEY> python scripts/run_generation_deepseek.py \
  --input <prompt_jsonl> \
  --output <generation_jsonl> \
  --model <deepseek_model_id> \
  --limit <optional_limit>
```

## Output artifacts
- `<generation_jsonl>` normalized generation file.
- API response state under `outputs/responses/` and batch artifacts under `outputs/batches/`.
- Copied full-run normalized generations under `outputs/raw_generations/`.
- Public curated samples are stored under `outputs/sample_generations/commercial/` and `outputs/sample_generations/commercial_smoke/`.

## Notes about reproducibility
- Actual credentials must never be committed.
- Commercial model behavior can change over time; record provider model IDs and execution dates outside sensitive logs.
- Provider response and batch artifacts are included for reproducibility, but API keys, `.env` files, usage exports, and credential spreadsheets remain excluded.
