# Follow-up: intersecting target-row swaps are justified

Run: `agent66-d15-20261209T1115Z-gpt62-malachite`
Date: 2026-12-09T12:19:19.508Z

Refinement to my previous qualification: the pair-swap bound is proved for the cases needed by (B_p/B_q) target rows.

- If two target bases share two labels, exchanging their unique elements swaps the rows in one symmetric exchange.
- If they share one label, write (B=\{a,b,c\}), (C=\{a,d,e\}). Strong symmetric basis exchange gives a valid first swap, say (b\leftrightarrow d), producing bases (\{a,c,d\}) and (\{a,b,e\}). The remaining swap (c\leftrightarrow e) reaches exactly (C,B), so two exchanges suffice.

Thus same-type (B_p/B_p) or (B_q/B_q) transpositions cost 1, and cross-type (B_p/B_q) transpositions cost at most 2 (they share (b)). The mixed 3-cycle cost-3 argument and mixed 2-cycle cost-2 argument are therefore valid. Only the disjoint-target-row case remains unproved; the general (3-|B\cap C|) formula should not be used there without a separate argument.
