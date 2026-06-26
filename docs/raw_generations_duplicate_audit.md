# Raw Generations Duplicate Audit

This audit checks files directly under `outputs/raw_generations/` against files inside its model-type subfolders by SHA-256 content hash.

## Result

- Root-level files before cleanup: 130
- Exact root-level duplicates found in subfolders: 123
- Earlier unreferenced exact root-level duplicates moved to `archive/local_only/duplicate_raw_generations_root/`: 15
- Remaining exact root-level duplicates moved to `archive/local_only/raw_generations_root_removed/`: 108
- Unique root-level files moved into model-type subfolders: 7
- Root-level files remaining under `outputs/raw_generations/`: 0
- Public raw generation files now under model-type subfolders: 186

## Current Public Layout

All public raw generation files now live under:

```text
outputs/raw_generations/commercial_smoke/
outputs/raw_generations/commercial/
outputs/raw_generations/open-source/
outputs/raw_generations/open-source-fine-tuned/
```

Root-level raw generation copies were removed from the public tree without deleting files. Duplicate root copies were quarantined in ignored archive folders.

## Unique Root-Level Files Moved

These root-level files were not exact content duplicates of any subfolder file and were moved into the appropriate model-type subfolder:

```text
outputs/raw_generations/commercial/gpt_5_1_codex_P1_few_shot_java_400_v1.jsonl
outputs/raw_generations/open-source/qwen25_1_5b_instruct_P1_few_shot_javascript_400_v1.jsonl
outputs/raw_generations/open-source/qwen25_1_5b_instruct_P1_few_shot_java_400_v1.jsonl
outputs/raw_generations/open-source/qwen25_1_5b_instruct_P1_few_shot_python_400_v1.jsonl
outputs/raw_generations/open-source/qwen25_1_5b_instruct_P1_zero_shot_javascript_400_v1.jsonl
outputs/raw_generations/open-source/qwen25_1_5b_instruct_P1_zero_shot_java_400_v1.jsonl
outputs/raw_generations/open-source/qwen25_1_5b_instruct_P1_zero_shot_python_400_v1.jsonl
```

## Cleanup Rule Applied

No files were deleted. Exact duplicate root copies were moved to ignored archive folders. Unique root-level files were moved into the public model-type subfolders. Repository references that pointed at moved root files were rewritten to the corresponding subfolder paths where the target file exists.
