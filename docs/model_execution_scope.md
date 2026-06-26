# Model Execution Scope

The experiment code supports several execution paths:

- Commercial API generation through provider-specific scripts.
- Open-source Hugging Face generation.
- LoRA fine-tuned model generation.
- Metric evaluation and code-grounded structural checks.

## Included Publicly

- Execution scripts.
- Command wrappers.
- Small sample generation outputs.
- Full copied raw generation outputs.
- Provider response and batch artifacts.
- Detailed automatic evaluation and code-grounded correctness outputs.
- Role-based completed human-evaluation workbooks.
- Final aggregate result tables.
- Figures.

## Excluded Publicly

- API keys and usage exports.
- Full Hugging Face dataset cache.
- Model checkpoints, adapter checkpoints, and optimizer state.
- Private evaluator identities and unrelated private evaluator notes.

## Credential Handling

Use environment variables for provider credentials. Example names used by scripts may include provider-specific API key variables. Keep `.env` files local and ignored.
