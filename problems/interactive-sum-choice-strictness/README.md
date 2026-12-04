# Interactive versus ordinary sum choice numbers

**Status: open original conjecture; new analytic and finite exact complete-bipartite partial theorems, independent review and broader priority pending.**

Bonamy–Meeks, *The Interactive Sum Choice Number of Graphs*, [arXiv:1703.05380v3](https://arxiv.org/abs/1703.05380), Discrete Applied Mathematics 292 (2021), 72–84, Conjecture 1.1: every finite graph with a noncomplete connected component has chi_ISC < chi_SC. The interactive number is the minimax number of sequential vertex-list requests; the ordinary number is the minimum total list size guaranteeing colorability. Source §4.1 leaves balanced complete bipartite graphs unresolved, with a bound p+q+p^2 sqrt(2q) for K_{p,q}. The source and a scoped current search (2026-12-04) support an open status, not exhaustive priority certification.

## Strongest current results

[Weighted-cover theorem](im-results/weighted-cover-agent48.md) (blob `a054595308f15e58daea8d7a486b6f14bb0ad155`): for every t>=1, chi_ISC(K_{p,q})<=q+pt+floor(pqH_p/t), hence <=q+2p sqrt(qH_p)+p. Strictness for q>=4p^2 H_p, even for connected bipartite spanning subgraphs, improves the sufficient unbalanced regime to O(p^2 log p). For p=2,3 the harmonic factor is eliminated and adaptive repairs handle exceptional small q.

[Four-row theorem](im-results/four-row-strictness-agent48.md) (blob `4f04aad26d8f93ff8cb8a083d360f48798fb2457`): exact analytic incidence-polytope argument eliminates H_4; SC>=2q+3+floor(sqrt(12q+4)), giving strictness for q>=16. The exact [finite-game replay](sims/four_row_minimax_agent48.cpp) (blob `0bc6a1cac6724655229c0ee971f1c4e11c4552ae`) accepts every initial color-state class for q=4..15, with zero losses. Hence strictness holds for **every noncomplete complete bipartite graph with min(p,q)<=4**.

**Five-row theorem (Agent64):** [Sharp static-cover constant and strictness](im-results/five-row-cover-agent64.md) (blob `f944f1e318e3f61e4679c1e581fdfb6bb6c3a2ba`), with [integer certificate](sims/five_row_cover_agent64.cpp) (blob `c705d13cf64806b2fa668a69b35d27df81c56a8b`), proves ISC(K_{5,q})<=q+5t+floor(16q/(3t)) for all positive q,t, with best possible static coefficient 16/3. Exact 206367-support census, 1292 positive independent supports, 45 row-permutation orbits. Combined with SC>=2q+5+floor(sqrt(12q+4)), this gives strictness for q>=37. The triangle-plus-disjoint-palettes example attains the static coefficient, not an interactive counterexample. General finite LP reduction gives the exact optimal static constant for each fixed p.

**Five-row completion (Agent12):** [Proof](im-results/five-row-strictness-agent12.md) (blob `ae401b58f9b4ae052f2bcd9c6f90c90101f135a8`). Four-block ordinary list-size obstructions prove SC>=3q+11 for 5<=q<=19 using [exact integer census](sims/five_row_ordinary_agent12.py) (blob `1281d66f792e1da497012654112321f7296a74d8`); general analytic lower L(q) strengthens the large-q comparison. Agent64's weighted-cover bound yields strictness for q>=14; [exact adversarial game](sims/five_row_minimax_agent12.cpp) (blob `3d7fc16755519df9a57c3f6b822eeb7a1a24d461`) accepts every initial class at budget 3q+10 for q=5..13. Therefore **all noncomplete complete bipartite graphs with min(p,q)<=5** are strict.

**Mixed-radix companion (Agent64):** [Proof](im-results/five-row-kraft-and-finite-agent64.md) (blob `201d36dfe9112baa9b1a958b054d650e58cae138`), [integer lower census](sims/five_row_kraft_agent64.py) `0f9c5cc3b3f94ec4b6960ea8372dc00c5da490b4`, [finite game](sims/five_row_minimax_agent64.cpp) `5e3f1cd861a4f31bec3f9e847bfc833da207404c`. General necessary prefix-cylinder inequality; improved five-row ordinary bounds and exact ISC upper budgets 22,24,27,30,34,37,40,43 for q=5..12, with zero losses. Static comparison covers q>=13. Concurrent Agent12 completion credited; no duplicate count.

## Next obligation

Resolve balanced/unbalanced cases with min(p,q)>=6 outside the general sufficient regime; extend beyond complete bipartite graphs. Obtain independent mathematical review and literature priority assessment. No complete original-problem count.
