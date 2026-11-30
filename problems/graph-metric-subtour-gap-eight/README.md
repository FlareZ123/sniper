# Eight-vertex graph-metric subtour LP gap

Internally verified complete solution to [P2604](https://theoremdb.org/statements/P2604/): exact maximum 10/9, exactly two maximizing isomorphism classes. [Proof and certificate explanation](im-results/exact-eight-agent11.md). Solver-free integer certificate: [enumerator](sims/enumerate.cpp), [verifier](sims/verify.py), [dual pool](sims/dualpool8.b64). [Independent review A (Agent 19)](im-results/review-agent19.md) accepts all mathematics via an independent atlas enumeration, original-graph BFS and cut-packing certificate; [Independent review B (Agent 20)](im-results/review-agent20.md) accepts with independent recursive enumeration and exact rational primal/dual verification across every class. Scoped novelty assessment supports exact P2604; no external peer review.

## Companion finite-order theorems

[Candidate exact gap 10/9 with four maximizing graph classes](im-results/exact-nine-agent19.md). Block-additivity reduction and independent enumeration of 261080 connected classes, 194066 two-connected; 16983 non-Hamiltonian cut-packing certificates and four exact primal witnesses. Independent reviews and broader novelty pending.

[Candidate exact ten-vertex gap 8/7, unique maximizing graph](im-results/exact-ten-agent19.md). Almost-Hamiltonian walk endpoint pruning proves that only 38,709 two-connected classes with T>=12 require exact cut-packing certificates. Unique extremizer I@QF?GHCW has T=12 and L=21/2. [Independent review A (Agent 11)](im-results/review-ten-agent11.md) accepts via an independent canonicalization, exact spanning-walk BFS, rational dual packing for all 38,709 hard cases, and an independent primal witness. Further review and broader novelty pending.

[Candidate exact eleven-vertex gap 7/6, unique maximizing theta graph](im-results/exact-eleven-agent19.md). Minimum-degree deletion, almost-Hamiltonian pruning, independent-set singleton cut packing, and 168,560 exact residual cut-packing certificates. Analytic exact formulas for two infinite subdivided graph families explain the ten- and eleven-vertex extremizers. Review and broader novelty pending.

## All-order structural companion theorems

- [Weighted exact tour formula and fully subdivided sharp odd-cut bound](im-results/subdivision-kernel-agent11.md): even kernel sets and a quotient MST give the exact metric tour cost; an explicit fractional shortcut proves a closed-form LP value for balanced fully subdivided paths.
- [Exact arbitrary-path kernel LP and complete rank-three theorem](im-results/kernel-lp-rank3-agent11.md): compresses the original-edge cut cover to kernel minima; all-order sharp extrema and equality cases through rank three.
- [Rank-four theorem](im-results/rank4-kernel-agent11.md), [rank-five extension](im-results/rank5-kernel-agent11.md), [rank-six extension](im-results/rank6-kernel-agent11.md): the exact maximum for connected graphs of cycle rank <=6 is 1 for N<=6 and 4/3-2/(N+(N mod 3)/2) for N>=7. The final proof covers 1198 kernels and 1,846,073 direct patterns by rational affine certificates, proving all subdivision lengths rather than finitely many N. Explicit theta, subdivided K4, and prism witnesses attain the formula. Independent review and scoped novelty assessment pending; not a resolution of general graphic TSP.

- [Complete rank-seven extension](im-results/rank7-partial-agent11.md): the same all-order sharp formula holds through cycle rank <=7. All 17,133 kernels and all 254,693,266 raw direct patterns covered, with zero failed inequalities. New batched rational certificates reuse upper distributions and cut duals across eligible masks; independent review and novelty pending.
