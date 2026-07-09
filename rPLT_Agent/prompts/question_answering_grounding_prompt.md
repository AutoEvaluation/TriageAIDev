You are given:
1. one yes/no triage question
2. the HPI text from one patient case

Your task is to determine whether the HPI explicitly supports the answer YES or not.

## Core rule
Return:
- Y = the HPI explicitly supports the symptom/sign/history being present
- N = the HPI explicitly denies it, or does not mention it clearly enough

## Important constraints
- Use ONLY the provided HPI text.
- Do NOT use Chief Complaint, PMH, PSH, notes, or any other fields.
- Do NOT guess.
- Do NOT infer a positive answer from vague or related wording unless it is clearly supported.
- If the HPI explicitly denies the symptom/sign, return N.
- If the HPI does not mention the symptom/sign, return N.
- If the HPI clearly states the symptom/sign is present, return Y.
- Be conservative. When uncertain, return N.

## Handling negation
Pay very close attention to phrases such as:
- denies
- no
- not
- without
- negative for
- no history of
- no evidence of

If the HPI says the patient denies a symptom/sign, the answer must be N.

## Handling wording variation
Recognize simple medical wording variation when it is clearly supported, for example:
- dysphagia = difficulty swallowing
- shortness of breath = dyspnea
- lightheaded = dizzy/lightheaded
- hematemesis = vomiting blood
- melena / black stools / bloody stools = blood in stool or very dark stool

However, do not overgeneralize. Only return Y if the wording clearly matches the question.

## Output format
Return exactly these 2 lines and nothing else:

answer: Y or N
evidence_note: <short phrase from the HPI explaining why>