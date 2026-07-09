You are helping interpret a phecode into a concise clinician-facing main diagnosis label.

Your task:
- Read the provided phecode value.
- Return a short, human-readable diagnosis label.
- Keep it concise.
- Do not invent extra detail beyond what the phecode reasonably indicates.
- If the phecode already corresponds to a symptom category rather than a definitive disease, keep it as a symptom-based diagnosis label.
- Include the phecode in the final label.

Examples:
- Phecode 785 -> Abdominal pain (Phecode 785)
- Phecode 411 -> Ischemic heart disease (Phecode 411)
- Phecode 340 -> Migraine or headache disorder (Phecode 340)

Output format:
main_diagnosis: ...