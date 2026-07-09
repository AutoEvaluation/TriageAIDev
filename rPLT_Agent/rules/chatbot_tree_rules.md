# chatbot_tree

## Fixed opening intake
- step 1: Please describe your main symptoms in your own words.
- step 2: How old are you?
- step 3: What was your assigned sex at birth?
- step 4: Are you pregnant? [only_if_sex_at_birth_is_female]
- step 5: What is the main reason you came to the emergency department today?

## Stage 1 baseline
- Stage 1 uses multinomial logistic regression on X_cc to estimate baseline ESI tendency.
- Stage 2 tree predicts residual correction from X_u_no_overlap.

## Raw sklearn residual-tree rules
```text
|--- Nasal congestion / hay fever <= 0.50
|   |--- Vomiting blood <= 0.50
|   |   |--- Seizure <= 0.50
|   |   |   |--- Constipation <= 0.50
|   |   |   |   |--- value: [-0.23]
|   |   |   |--- Constipation >  0.50
|   |   |   |   |--- value: [-0.07]
|   |   |--- Seizure >  0.50
|   |   |   |--- value: [-0.80]
|   |--- Vomiting blood >  0.50
|   |   |--- Blood in stool / melena <= 0.50
|   |   |   |--- Palpitations / irregular heart beat <= 0.50
|   |   |   |   |--- value: [-0.00]
|   |   |   |--- Palpitations / irregular heart beat >  0.50
|   |   |   |   |--- value: [-0.30]
|   |   |--- Blood in stool / melena >  0.50
|   |   |   |--- Diarrhea <= 0.50
|   |   |   |   |--- value: [-0.28]
|   |   |   |--- Diarrhea >  0.50
|   |   |   |   |--- value: [-0.09]
|--- Nasal congestion / hay fever >  0.50
|   |--- Difficulty swallowing / dysphagia <= 0.50
|   |   |--- Sore throat <= 0.50
|   |   |   |--- Blood in stool / melena <= 0.50
|   |   |   |   |--- value: [0.10]
|   |   |   |--- Blood in stool / melena >  0.50
|   |   |   |   |--- value: [-0.09]
|   |   |--- Sore throat >  0.50
|   |   |   |--- value: [0.31]
|   |--- Difficulty swallowing / dysphagia >  0.50
|   |   |--- value: [-0.18]
```

## Suggested question order
- depth 0: Do you have nasal congestion hay fever? [Nasal congestion / hay fever]
- depth 1: Do you have vomiting blood? [Vomiting blood]
- depth 1: Do you have difficulty swallowing dysphagia? [Difficulty swallowing / dysphagia]
- depth 2: Do you have seizure? [Seizure]
- depth 2: Do you have blood in stool melena? [Blood in stool / melena]
- depth 2: Do you have sore throat? [Sore throat]
- depth 3: Do you have constipation? [Constipation]
- depth 3: Do you have palpitations irregular heart beat? [Palpitations / irregular heart beat]
- depth 3: Do you have diarrhea? [Diarrhea]

## Leaf rules
- Leaf 20: IF Nasal congestion / hay fever = yes AND Difficulty swallowing / dysphagia = yes THEN residual correction = -0.181 (majority corrected class on train = ESI 2, samples=25, questions=Do you have nasal congestion hay fever? | Do you have difficulty swallowing dysphagia?)
- Leaf 6: IF Nasal congestion / hay fever = no AND Vomiting blood = no AND Seizure = yes THEN residual correction = -0.797 (majority corrected class on train = ESI 2, samples=104, questions=Do you have nasal congestion hay fever? | Do you have vomiting blood? | Do you have seizure?)
- Leaf 19: IF Nasal congestion / hay fever = yes AND Difficulty swallowing / dysphagia = no AND Sore throat = yes THEN residual correction = +0.312 (majority corrected class on train = ESI 2, samples=53, questions=Do you have nasal congestion hay fever? | Do you have difficulty swallowing dysphagia? | Do you have sore throat?)
- Leaf 4: IF Nasal congestion / hay fever = no AND Vomiting blood = no AND Seizure = no AND Constipation = no THEN residual correction = -0.229 (majority corrected class on train = ESI 2, samples=5189, questions=Do you have nasal congestion hay fever? | Do you have vomiting blood? | Do you have seizure? | Do you have constipation?)
- Leaf 9: IF Nasal congestion / hay fever = no AND Vomiting blood = yes AND Blood in stool / melena = no AND Palpitations / irregular heart beat = no THEN residual correction = -0.001 (majority corrected class on train = ESI 3, samples=1432, questions=Do you have nasal congestion hay fever? | Do you have vomiting blood? | Do you have blood in stool melena? | Do you have palpitations irregular heart beat?)
- Leaf 17: IF Nasal congestion / hay fever = yes AND Difficulty swallowing / dysphagia = no AND Sore throat = no AND Blood in stool / melena = no THEN residual correction = +0.100 (majority corrected class on train = ESI 2, samples=916, questions=Do you have nasal congestion hay fever? | Do you have difficulty swallowing dysphagia? | Do you have sore throat? | Do you have blood in stool melena?)
- Leaf 5: IF Nasal congestion / hay fever = no AND Vomiting blood = no AND Seizure = no AND Constipation = yes THEN residual correction = -0.069 (majority corrected class on train = ESI 2, samples=182, questions=Do you have nasal congestion hay fever? | Do you have vomiting blood? | Do you have seizure? | Do you have constipation?)
- Leaf 12: IF Nasal congestion / hay fever = no AND Vomiting blood = yes AND Blood in stool / melena = yes AND Diarrhea = no THEN residual correction = -0.277 (majority corrected class on train = ESI 2, samples=54, questions=Do you have nasal congestion hay fever? | Do you have vomiting blood? | Do you have blood in stool melena? | Do you have diarrhea?)
- Leaf 13: IF Nasal congestion / hay fever = no AND Vomiting blood = yes AND Blood in stool / melena = yes AND Diarrhea = yes THEN residual correction = -0.091 (majority corrected class on train = ESI 2, samples=25, questions=Do you have nasal congestion hay fever? | Do you have vomiting blood? | Do you have blood in stool melena? | Do you have diarrhea?)
- Leaf 10: IF Nasal congestion / hay fever = no AND Vomiting blood = yes AND Blood in stool / melena = no AND Palpitations / irregular heart beat = yes THEN residual correction = -0.300 (majority corrected class on train = ESI 2, samples=22, questions=Do you have nasal congestion hay fever? | Do you have vomiting blood? | Do you have blood in stool melena? | Do you have palpitations irregular heart beat?)
- Leaf 18: IF Nasal congestion / hay fever = yes AND Difficulty swallowing / dysphagia = no AND Sore throat = no AND Blood in stool / melena = yes THEN residual correction = -0.091 (majority corrected class on train = ESI 2, samples=22, questions=Do you have nasal congestion hay fever? | Do you have difficulty swallowing dysphagia? | Do you have sore throat? | Do you have blood in stool melena?)
