# LoRA fine-tuning

## Purpose
Fine-tune selected open-source models with LoRA or QLoRA-style adapters, then generate documentation from those adapters.

## Input artifacts
- Fine-tuning JSONL files from `scripts/build_finetune_dataset.py` or `scripts/prepare_sft_data.py`.
- Public smoke-format sample: `data/sample/smoke_24_multilang.jsonl`.
- Hugging Face base model IDs or local model paths.
- GPU resources, such as a local GPU or rented GPU instance.

## Command used
General multilingual LoRA fine-tuning:

```bash
python scripts/finetune_lora_multilang.py \
  --train <train_jsonl> \
  --valid <validation_jsonl> \
  --output-dir <adapter_output_dir> \
  --model-name <hf_model_name_or_path> \
  --max-length <token_count> \
  --num-train-epochs <epochs>
```

Qwen-specific LoRA fine-tuning:

```bash
python scripts/finetune_qwen_lora.py \
  --train <train_jsonl> \
  --valid <validation_jsonl> \
  --output-dir <adapter_output_dir> \
  --model-name <hf_model_name_or_path> \
  --max-length <token_count>
```

Alternative SFT trainer path:

```bash
python scripts/train_sft_lora.py \
  --input <training_jsonl> \
  --model <hf_model_name_or_path> \
  --output-dir <adapter_output_dir> \
  --val-ratio <ratio> \
  --seed <seed> \
  --num-train-epochs <epochs> \
  --use-4bit
```

Generate from a LoRA adapter:

```bash
python scripts/run_generation_hf_lora.py \
  --base-model <hf_model_name_or_path> \
  --adapter-path <adapter_output_dir> \
  --input <prompt_jsonl> \
  --output <generation_jsonl> \
  --max-new-tokens <token_count> \
  --limit <optional_limit>
```

Alternative fine-tuned generation script:

```bash
python scripts/run_finetuned_generation.py \
  --input <prompt_jsonl> \
  --output <generation_jsonl> \
  --base-model <hf_model_name_or_path> \
  --adapter-path <adapter_output_dir> \
  --max-new-tokens <token_count> \
  --limit <optional_limit>
```

Historical wrapper scripts:

```bash
bash commands/run_smoke_finetune.sh
bash commands/run_full_finetune.sh
```

## Output artifacts
- `<adapter_output_dir>` containing adapter/checkpoint files.
- `<generation_jsonl>` generated from the fine-tuned adapter.
- Public curated samples are stored under `outputs/sample_generations/open-source-fine-tuned/`.

## Notes about reproducibility
- Full adapter checkpoints and optimizer states are not included in the public repository.
- Reproduction requires compatible GPU resources and the same base model, model revision, LoRA settings, precision, and seed.
- Vast.ai or other GPU rental details, credentials, and machine-specific logs are not included.
