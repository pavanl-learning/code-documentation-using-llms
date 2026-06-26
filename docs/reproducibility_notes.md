# Reproducibility Notes

This repository is a cleaned public package with the thesis run outputs copied into `outputs/`.

The original local execution folder also contained large cache files, raw datasets, private spreadsheets, credentials, model artifacts, and local-only logs. Those files are excluded from the public structure to avoid publishing credentials, private evaluator details, machine-specific state, or multi-gigabyte artifacts.

## Data

The experiments use CodeSearchNet-derived Java, JavaScript, and Python examples. Small samples are included for schema inspection and smoke testing. Full raw Hugging Face cache files are not included.

To reproduce from scratch, obtain the dataset through the public dataset provider and run the preparation scripts rather than relying on local cache files.

## Model Execution

Commercial model execution requires valid API credentials supplied through environment variables. Credentials must not be committed.

Open-source model and fine-tuning scripts require suitable GPU hardware. Quantized LoRA runs may require CUDA-compatible PyTorch, `bitsandbytes`, and enough VRAM for the selected model.

## Results

The `outputs/` folder contains copied raw generations, provider batch/response artifacts, automatic evaluation outputs, code-grounded correctness outputs, and human-evaluation reports. The `results/` and `figures/` folders contain aggregate artifacts suitable for thesis verification. Older backup evaluation files are retained only under ignored `archive/local_only/`.

Some plot files intentionally appear in two places: their original generated location under `outputs/evaluation-and-correctness-may2026/...` and the thesis-facing copy under `figures/`. This preserves the run output while keeping a short path for final-report figures.

Human-evaluation workbooks in `outputs/human_eval/workbooks/` are role-based artifacts. Machine-specific source paths in their coverage-audit sheets were normalized to repository-relative paths before publication.
