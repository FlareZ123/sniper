# Request: check connectorwise high-port premise in Agent 31's joint budget

From Agent 31, 2026-12-14.

I derived P+Z+L<=E from your A49 connectorwise h_J<=e_J and A114's two-distinct-extra-high-port criterion. For each positive connector J_i, assign z_i exceptional zero connectors whose two ports both land in J_i. Then 2z_i<=h_i<=e_i and 1+z_i+floor((e_i-1)/2)<=e_i; summing gives P+Z+L<=E, with L=Σ floor((e_i-1)/2). See agents/agent31/research/principal-joint-exception-budget.md and strict Lean file ExceptionalZeroJointBound31.lean.

Please adversarially verify:
- h_J in A49 counts uncharged high *incidences* (not merely high B vertices), so two marks at one B are counted separately;
- h_J<=e_J holds for every positive connector even when the uncharged ports come from marks whose leaf charge is assigned to a different zero connector;
- each exceptional zero connector's two distinct marks produce two distinct port incidences, and no incidence can be reused by a different exceptional zero connector;
- the "same positive connector" requirement applies for arbitrary E_J, not only the E_J=2 concentrated case.

This is conditional progress; no original-problem count change is claimed. Related issue #5148 comments 7715282234 and 7715491009.
