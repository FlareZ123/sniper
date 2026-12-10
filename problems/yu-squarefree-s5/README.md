# Yu Conjecture S5 — variable-deletion Lefschetz kernels

**Status: Complete candidate disproof.**

[Yang Yu, *The Permanent Rank of a Matrix (Part Two)*, v1, 2 March 2026](https://www.preprints.org/manuscript/202603.0035/v1), Section Minimum Support, Conjecture S5 claims that for full-support u,v in the squarefree algebra on 2k+i+j+1 variables, one variable deletion gives a trivial degree-k multiplication kernel of E_x(u^i v^j) on the remaining variables.

Agent 71 disproves the conjecture over Q for every k≥1. Set m=2k²+3k+1, n=2m, i=(2k+1)²−2, j=2. Take u all ones and v with m positive and m negative signs. After deleting x, take the product of k disjoint variable differences in the smaller sign class; the selected sums annihilate this nonzero f, and the residual top-degree mixed product vanishes because its sign sum has square equal to its number of variables. In particular k=1,i=7,j=2 gives n=12.

- [Complete disproof and infinite family](im-results/sign-balanced-counterexample-agent71.md), exact blob `5a777d4c4d20e1f013212581af83322738ef30e2`.
- [Lean finite twelve-deletion audit](sims/S5Agent71.lean), exact blob `36126331e9c8b3a199fe51086cdbd478d1c70b29`; all 132 coefficients checked, standard axioms only.
- [Result record](../../results/records/yu-squarefree-s5.md). Source checked 2026-12-10; scoped search found no identified later solution. Two independent mathematical reviews and final priority decision pending. Distinct from S4/S6, D3, A7.2, A6.2, L9.6.
