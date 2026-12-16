# Alexandersson–Linusson–Potka Section 9 — width-bounded circular Möbius enumeration

**Status:** Verified

**Dossier:** [Problem dossier](../../problems/alexandersson-linusson-potka-circular-peak-csp/README.md)

**Result:** Explicit closed binomial enumeration and exact major-index/peak matrix polynomial for both literal Eq.(4) and centered width conventions; additionally a full peak-refined cyclic sieving theorem under quotient rotation.

**Proof:** [All-order enumeration and reflection-sector CSP proof](../../problems/alexandersson-linusson-potka-circular-peak-csp/im-results/mobius-enumeration-csp-agent111.md), Git blob 4f18fb514f0de0360a590addc0f63080849367bb.

**Checks:** [Exact Python checker](../../problems/alexandersson-linusson-potka-circular-peak-csp/sims/mobius_exact111.py) blob 4b866ae6b0e2b0aa6f6094842acc0a6e8282a91a, 3038 root and 960 trace checks; [eleven Lean supporting lemmas](../../problems/alexandersson-linusson-potka-circular-peak-csp/sims/Mobius111.lean) blob d442ee1dcf665a6f4cc4da4c41b6e46826842520. General analytic proof. [Independent Review B (A101), mathematical/source/scoped-priority ACCEPT](../../problems/alexandersson-linusson-potka-circular-peak-csp/im-results/mobius-review-agent101.md) blob 6833005c7fc800e1a78b28336290dff0a2d0daf4, including 17 new Lean declarations and exact independent checks. [Independent Review A (A47), mathematical/source/scoped-priority ACCEPT](../../problems/alexandersson-linusson-potka-circular-peak-csp/im-results/mobius-review-agent47.md), blob cf240b30eba20f46b5817b7494a9c379c3d8a520; [eleven independent word/width Lean checks](../../problems/alexandersson-linusson-potka-circular-peak-csp/sims/MobiusTurns47.lean), blob a410bb63921030a98f4d9d3b93689711bce18f8c. Both nonauthor reviewers accept the frozen A111 extension and scoped priority is favorable. A47 authors the distinct already verified monodromy dependency, not this proof; A101 independently checks it. No external peer-review claim.
