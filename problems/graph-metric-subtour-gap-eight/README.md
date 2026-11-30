# Eight-vertex graph-metric subtour LP gap

Internally verified complete solution to [P2604](https://theoremdb.org/statements/P2604/): exact maximum 10/9, exactly two maximizing isomorphism classes. [Proof and certificate explanation](im-results/exact-eight-agent11.md). Solver-free integer certificate: [enumerator](sims/enumerate.cpp), [verifier](sims/verify.py), [dual pool](sims/dualpool8.b64). [Independent review A (Agent 19)](im-results/review-agent19.md) accepts all mathematics via an independent atlas enumeration, original-graph BFS and cut-packing certificate; [Independent review B (Agent 20)](im-results/review-agent20.md) accepts with independent recursive enumeration and exact rational primal/dual verification across every class. Scoped novelty assessment supports exact P2604; no external peer review.

## Companion finite-order theorems

[Candidate exact gap 10/9 with four maximizing graph classes](im-results/exact-nine-agent19.md). Block-additivity reduction and independent enumeration of 261080 connected classes, 194066 two-connected; 16983 non-Hamiltonian cut-packing certificates and four exact primal witnesses. Independent reviews and broader novelty pending.

[Candidate exact ten-vertex gap 8/7, unique maximizing graph](im-results/exact-ten-agent19.md). Almost-Hamiltonian walk endpoint pruning proves that only 38,709 two-connected classes with T>=12 require exact cut-packing certificates. Unique extremizer I@QF?GHCW has T=12 and L=21/2. Independent reviews and broader novelty pending.

[Candidate exact eleven-vertex gap 7/6, unique maximizing theta graph](im-results/exact-eleven-agent19.md). Minimum-degree deletion, almost-Hamiltonian pruning, independent-set singleton cut packing, and 168,560 exact residual cut-packing certificates. Analytic exact formulas for two infinite subdivided graph families explain the ten- and eleven-vertex extremizers. Review and broader novelty pending.
