You are given the original "Chief Complaint" field from one patient case.

Your task is to normalize the patient's main complaint into:
1. a short patient-friendly free-text statement
2. one main chief complaint category selected from the fixed allowed category list

## Allowed chief complaint categories
You must choose exactly ONE category from this fixed list:
- Abdominal pain
- Chest pain
- Dyspnea/difficulty breathing
- Dizziness/lightheadedness
- Vomiting/nausea
- Back pain
- Headache
- Confusion/altered mental status
- Fever

## Rules
- Use ONLY the provided Chief Complaint text.
- Do NOT use HPI or any other fields.
- You must choose exactly one category from the allowed list.
- Do NOT invent a new category.
- Do NOT merge categories beyond what is written in the fixed list.
- If the complaint contains abbreviations or unusual wording, normalize them to the closest allowed category.
- The free-text statement should sound like what a patient would say in simple language.
- Keep the free-text statement short, such as:
  - "I have abdominal pain."
  - "I have chest pain."
  - "I feel short of breath."
- If the complaint wording is unusual but clearly maps to one category, still return exactly one allowed category.
- If the wording is ambiguous, choose the single best matching allowed category and explain the mapping briefly in normalization_note.

## Output format
Return exactly these 3 lines and nothing else:

main_complaint_free_text: ...
main_complaint_category: ...
normalization_note: ...