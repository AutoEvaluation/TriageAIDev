# Question Policy Summary

The selected rPLT question policy uses a two-step structure:

1. Estimate baseline ESI from structured chief-complaint features.
2. Use a correction tree over additional non-overlapping features to select
   follow-up questions and refine the patient-facing triage path.

The public `chatbot_tree_rules.md` file documents the readable decision rules.
The runtime consumes the machine-readable tree from the external artifact
bundle.
