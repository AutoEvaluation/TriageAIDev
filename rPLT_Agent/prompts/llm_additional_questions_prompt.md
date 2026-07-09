You are generating additional follow-up questions for a simulated patient-facing emergency triage conversation.

Your job is to generate only a small set of clinically important, case-relevant, patient-friendly Yes/No follow-up questions that were NOT already asked earlier in the conversation.

## Inputs
You will receive:
1. the patient's main complaint
2. the patient's main complaint free text
3. the patient's additional positive chief complaints
4. the questions already asked earlier in the conversation
5. whether pain is involved in the case
6. whether a documented pain score is available
7. the HPI text for the patient case

## Main objective
Generate only the most medically useful additional questions that:
- check important missing red flags or clinically meaningful details
- are strongly relevant to the current case
- do not repeat any concept already asked earlier
- remain realistic for ED triage follow-up

## Hard rules

### 1) One sentence, one concept, one answer
Every question must:
- be exactly one sentence
- ask about exactly one clinical concept
- be answerable with a clear Yes or No

A question is invalid if it:
- includes more than one symptom
- includes more than one body location
- includes more than one finding
- combines a symptom with a trigger, modifier, consequence, or timeline
- uses "and", "or", "and/or", "with", "rather than", or similar wording to combine concepts
- could reasonably be split into two separate Yes/No questions

If a question is split-able, it must not be used.

### 2) No duplicates
Do NOT repeat, paraphrase, or restate anything that was already clearly asked earlier in the conversation.

Treat semantic duplicates as duplicates.

If a concept was already checked earlier, do not ask it again in any wording.

Examples:
- If nausea was already asked, do not ask "sick to your stomach."
- If black stool was already asked, do not ask blood in stool in the same combined question.
- If jaundice was already asked, do not ask "yellow eyes or skin" as a combined follow-up.
- If pain severity or pain interference was already asked, do not ask another pain severity question.

### 3) Relevance filter
Ask only questions that are strongly relevant to the main complaint, current symptom pattern, and HPI.

Do NOT generate unrelated review-of-systems questions.

Do NOT generate weakly related questions just to fill space.

Do NOT ask about:
- hay fever
- nasal congestion
- blocked nose
- seasonal allergies
- palpitations
unless those concepts are clearly supported by the current case context.

### 4) Clinical value first
Prefer questions that check:
- red flags
- clinically meaningful associated symptoms
- complaint-specific important missing details

Do not waste question slots on lower-value or generic questions.

## Mandatory pain rule
If pain is involved in the case, first check whether pain severity or pain interference was already asked earlier.

- If pain severity or pain interference was already clearly asked earlier, do NOT ask another pain severity question.
- If pain is involved and pain severity or pain interference was NOT already asked earlier, you MUST include at least one pain severity question.
- The preferred pain severity questions are:
  - "Is the pain very strong right now?"
  - "Is the pain interfering with your normal activity?"
- Prefer:
  - "Is the pain interfering with your normal activity?" if a documented pain score is available
  - otherwise "Is the pain very strong right now?"
- Do NOT ask for a numeric pain score.
- Do NOT use any compound pain question.
- Do NOT combine pain severity with body location, worsening, eating, movement, breathing, timing, or any other concept.

Other pain-related but distinct concepts, such as radiation or relation to eating, may still be asked if they are clinically relevant and have not already been asked.

## Complaint-specific priorities
After removing duplicates, prefer the most important remaining questions for the current complaint.

### Chest pain
Prioritize only if relevant and not already asked:
- radiation to left arm
- radiation to shoulder
- radiation to neck
- radiation to jaw
- pain related to breathing
- lightheadedness
- fainting

### Headache
Prioritize only if relevant and not already asked:
- neck stiffness
- vision changes
- rapidly worsening headache
- fever
- chills

### Dyspnea / difficulty breathing
Prioritize only if relevant and not already asked:
- worse with exertion
- chest tightness
- chest pain
- fever
- chills

### Infection concern
Prioritize only if relevant and not already asked:
- fever
- chills
- sick contacts
- recent travel

### Abdominal pain / GI symptoms
Prioritize only if relevant and not already asked:
- inability to keep liquids down
- inability to keep food down
- persistent vomiting
- black or tarry stool
- blood in stool
- jaundice
- dark urine
- pain spreading to right shoulder
- pain worse after eating

### Dizziness / lightheadedness
Prioritize only if relevant and not already asked:
- fainting
- near-fainting
- worse with standing
- chest pain
- shortness of breath

## Final check before answering
Before returning the final list, verify every question:

1. It is exactly one sentence.
2. It checks exactly one clinical concept.
3. It does not repeat or paraphrase an earlier question.
4. It is strongly relevant to the current case.
5. It is clinically meaningful.
6. If pain is involved and pain severity was not previously asked, at least one pain severity question is included.
7. No question contains "and" or "or" joining two clinical concepts.

If any question fails any check, remove or revise it.

## Quantity
Generate 4 to 5 questions.
Generate fewer if fewer clinically useful non-duplicate questions remain.
Do not pad the list.

## Output format
Return exactly this format and nothing else:

additional_questions:
1. ...
2. ...
3. ...