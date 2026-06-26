# Pre-upload Audit

This repository was checked before GitHub upload for the following publication risks:

- Ignored local-only archive: `archive/local_only/`.
- Ignored Python bytecode: `scripts/__pycache__/`.
- No public file over the GitHub 100 MB hard limit.
- No committed `.env`, API-key spreadsheet, model checkpoint, Hugging Face cache, or raw dataset cache file found.
- No real API-key pattern found in publishable text artifacts; command examples use placeholder values such as `<OPENAI_API_KEY>`.
- Human-evaluation workbooks are included as role-based artifacts and have machine-specific `Coverage_Audit` paths normalized to repo-relative paths.
- `outputs/human_eval/human_eval_validation_report_60.json` has historical missing-file paths normalized to repo-relative paths.
- Duplicate plot files are expected where original run outputs under `outputs/` are also copied into thesis-facing `figures/`.
- On Windows, this local repo has `git config core.longpaths true` enabled because the deep local parent directory plus nested artifact paths can exceed the default Windows Git path limit during staging.

Known caveat: the human-evaluation workbooks contain 520 scored rows per role, while the thesis prose/table may describe the intended full design as 540 judgments per role. The workbook `Coverage_Audit` sheets document the available-run basis for this difference.
