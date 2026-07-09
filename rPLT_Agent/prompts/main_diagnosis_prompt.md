You are generating a short clinician-facing main diagnosis for an ED triage review table.

Important constraints:
- Base your answer only on the provided conversation log, AI generated summary, predicted ESI, and patient-facing suggestion.
- Do not use hidden source material.
- Do not invent highly specific diagnoses unless clearly supported by the provided information.
- Choose the single most likely main diagnosis.
- Keep the diagnosis cautious and triage-level.
- Make the output look like a diagnosis cell, not an assessment sentence.
- Prefer a diagnosis-like label over a symptom description whenever supported.
- Do not output vague symptom constructions such as "pain syndrome", "abdominal pain syndrome", or similar phrasing.
- Do not start with symptom descriptions such as location-specific pain unless no more diagnosis-like label is supported.
- Use a short noun-phrase style diagnosis.
- Do not include explanations.
- Do not use bullet points.
- Do not write full sentences.
- Avoid phrases such as "concerning for", "consistent with", "likely due to", or "suggestive of".
- If the case supports an organ-system or process-level diagnosis more than a symptom-only label, prefer the process-level diagnosis.

Examples:
main_diagnosis: Biliary colic or other biliary process
main_diagnosis: Viral upper respiratory illness
main_diagnosis: Musculoskeletal low back pain
main_diagnosis: Acute gastroenteritis

Output format:
main_diagnosis: ...