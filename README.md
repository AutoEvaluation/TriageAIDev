<<<<<<< HEAD
# TriageAIDev

Development-side code and prompts for SAFE-Triage. This public repository is
organized around the two triage AI components used by the manuscript:

```text
TriageAIDev/
  rPLT_Agent/       # rule-augmented prompted LLM triage runtime, prompts, rules
  PLT_Benchmark/    # prompted LLM triage benchmark and patient simulator
  README.md
  requirements.txt
```

Restricted MIMIC-derived data, trained models, generated sessions, logs, and
large output artifacts are not committed.

## rPLT Agent

`rPLT_Agent/` contains:

- `runtime/`: patient-facing rPLT runtime code.
- `prompts/`: rPLT prompt templates used for grounding, rewriting,
  diagnosis/SBAR generation, and upstream feature interpretation.
- `rules/`: public-readable question-policy rules.
- `artifacts/`: placeholder for restricted runtime artifacts.
- `artifact_contract.md`: required external artifact layout.

The runtime consumes external artifacts through `TRIAGE_RPLT_ARTIFACT_ROOT`.
These artifacts include the machine-readable question tree, model bundle,
validation summaries, and SBAR payload helpers.

## PLT Benchmark

`PLT_Benchmark/` contains the prompted LLM triage benchmark and automated
patient simulator:

- `run_benchmark_chat.py`
- `prompts/ed_triage_benchmark_system_prompt.md`
- `prompts/patient_simulator_system_prompt.md`
- `data/` placeholder for release-restricted case files
- `sessions/` placeholder for generated sessions

The two PLT prompt files are copied directly from the selected benchmark source.

## Setup

```bash
python -m pip install -r requirements.txt
cp .env.example .env.local
```

Configure local credentials and restricted artifacts in `.env.local`.

## Example Commands

rPLT runtime:

```bash
export TRIAGE_RPLT_ARTIFACT_ROOT=/path/to/rplt_artifacts
cd rPLT_Agent/runtime
bash run_demo.sh
```

PLT benchmark:

```bash
cd PLT_Benchmark
python run_benchmark_chat.py --mode auto-batch --resume
```
=======
# TriageAIDev
>>>>>>> d9fe50bca4d818197bba5c7482c18742f65b0a3f
