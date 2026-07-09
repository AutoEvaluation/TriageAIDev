# PLT Benchmark

Prompted LLM triage benchmark with an automated patient simulator.

## Contents

```text
PLT_Benchmark/
  run_benchmark_chat.py
  prompts/
    ed_triage_benchmark_system_prompt.md
    patient_simulator_system_prompt.md
  data/
  sessions/
```

## Prompt Completeness

The benchmark uses exactly two prompt files:

- `prompts/ed_triage_benchmark_system_prompt.md`
- `prompts/patient_simulator_system_prompt.md`

Both are copied from the selected benchmark source and are required by
`run_benchmark_chat.py`.

## Run

```bash
python run_benchmark_chat.py --mode auto-batch --resume
```

Generated sessions are written to `sessions/` and are not committed.
