# rPLT Agent

Rule-augmented prompted LLM triage runtime and prompt/rule inventory.

## Contents

```text
rPLT_Agent/
  runtime/       # patient-facing runtime server
  prompts/       # prompt templates used by the rPLT workflow
  rules/         # public-readable question-policy rules
  artifacts/     # placeholder for restricted runtime artifacts
  artifact_contract.md
```

## Prompt And Rule Completeness

The public prompt inventory includes the rPLT prompt templates identified from
the selected development workflow:

- chief complaint normalization
- question answering with case grounding
- patient-friendly question rewriting
- additional question generation
- main diagnosis generation
- differential diagnosis generation
- PheCode interpretation
- SBAR summary generation

The public rule inventory includes `rules/chatbot_tree_rules.md`, which is the
human-readable question-policy rule set. The executable tree JSON, model
bundles, validation case files, and generated summaries remain external
restricted artifacts described in `artifact_contract.md`.

## Run

```bash
export TRIAGE_RPLT_ARTIFACT_ROOT=/path/to/rplt_artifacts
cd runtime
bash run_demo.sh
```
