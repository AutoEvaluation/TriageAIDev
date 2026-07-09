# rPLT Runtime Artifact Contract

Set `TRIAGE_RPLT_ARTIFACT_ROOT` to a restricted local artifact bundle with this
release-facing layout:

| Path | Purpose |
|---|---|
| `question_policy/chatbot_tree_structure.json` | Machine-readable question policy tree. |
| `question_policy/selected_trees.json` | Question tree metadata. |
| `question_policy/chatbot_tree.svg` | Downloadable tree visualization. |
| `question_policy/chatbot_tree_top3.svg` | Compact tree visualization. |
| `models/esi/multiclass_metrics.csv` | ESI model performance summary. |
| `models/esi/models.joblib` | Frozen ESI model bundle. |
| `validation/data/cases_37_validation_cohort.csv` | Runtime validation gallery key set. |
| `validation/data/cases_40.csv` | Validation case table used by the gallery. |
| `validation/outputs/validation_summary.json` | Validation summary shown by the runtime. |
| `validation/outputs/prepare_validation_cohort_summary.json` | Validation cohort summary. |
| `runtime/outputs/predictions/rplt_predictions.csv` | Per-case validation predictions. |
| `runtime/outputs/predictions/rplt_predictions.summary.json` | Suggestion-mapping summary. |
| `runtime/outputs/summaries/json/` | Per-case SBAR payloads for gallery display. |
| `runtime/generate_sbar_summaries.py` | SBAR payload helper. |
| `runtime/inference_utils.py` | Runtime feature-alignment helper. |

The runtime also supports the existing local artifact layout for backward
compatibility, but public documentation should use the layout above.
