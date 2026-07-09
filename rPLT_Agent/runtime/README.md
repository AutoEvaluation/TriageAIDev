# rPLT Agent Runtime

This module contains the patient-facing rPLT runtime used by SAFE-Triage.

## Inputs

Set `TRIAGE_RPLT_ARTIFACT_ROOT` to a restricted artifact bundle matching
`../../docs/RPLT_ARTIFACT_CONTRACT.md`.

```bash
export TRIAGE_RPLT_ARTIFACT_ROOT=/path/to/rplt_artifacts
```

## Run

```bash
bash run_demo.sh
```

The runtime separates:

- question policy and state handling in `core/engine.py`
- artifact loading in `core/artifacts.py`
- ESI prediction adapter in `core/model_adapter.py`
- SBAR-style summary rendering in `core/summary_adapter.py`

Use `ED_TRIAGE_SUMMARY_MODE=template` for local/template rendering or configure
LLM credentials for LLM-backed summary generation.
