# Human Evaluation Protocol

Human evaluation artifacts should be handled conservatively because workbooks may contain evaluator names, comments, timestamps, or other private details.

## Public Scope

The public repository includes the completed role-based workbooks in `outputs/human_eval/workbooks/` because they are part of the thesis evidence package. The included files use role labels rather than personal evaluator identities:

- `human_evaluation_senior_software_engineer.xlsx`
- `human_evaluation_senior_test_engineer.xlsx`
- `human_evaluation_non_it_reference_comparison.xlsx`

The thesis report refers to the three evaluator perspectives as Senior Software Engineer, Senior Test Engineer, and Non-IT evaluator. The included workbook set matches the role-level overall scores reported in the thesis and aligns with the role-level clarity values in the thesis summary table.

## Private Scope

The following should remain local unless explicitly anonymized:

- Marker feedback.
- Personal evaluator names, contact details, or private notes outside the role-based workbook fields.
- Identifying metadata.

## Recommended Protocol Description

Evaluators compare generated documentation against the reference documentation and source code context. Ratings should be recorded using predefined criteria such as correctness, completeness, clarity, and presence of hallucinated behavior. Public reporting should aggregate scores without exposing evaluator identities.
