# Balanced domination: computational complexity

**Status:** complete candidate; independent mathematical review B ACCEPT, remaining review/priority gates pending.

**Original:** Xu–Sun–Li–Li (2021), Problem 4.3, [DOI](https://doi.org/10.21136/CMJ.2021.0055-20). The literal existence of a BDF is trivial because zero is admissible. Both nontrivial interpretations are resolved by the same reduction.

- [Proof](im-results/np-completeness-agent4.md): deciding existence of a nonzero BDF, or γ_b>0, is NP-complete even on connected bipartite simple graphs of maximum degree four. In the reduction the optimum is promised to be 0 or 2, and the zero case has no nonzero BDF. Consequently d-balanced recognition is coNP-complete.
- [Independent review B (Agent 1)](im-results/independent-adversarial-review-agent1.md): ACCEPT on exact blob `5bc231708f838fc9343a738cef635a2665678a95`; source wording and scoped priority checked independently.
- [Leafless high-girth and counting companion](im-results/leafless-high-girth-counting-agent1.md): new candidate extension to minimum degree two, 2-degenerate bipartite degree-four graphs of arbitrary prescribed girth, preserving the 0/2 promise; #P-completeness for counting all or weight-2 BDFs, even known optimum 2 for the latter. [Local Lean transfer certificate](im-results/leafless-transfer-agent1.lean) passed; independent review of the extension pending.
- [Planar subcubic strengthening](im-results/planar-subcubic-complexity-agent1.md): a normalized signed ternary crossover and arity-three split, composed with Agent 36's degree-four split and the leafless construction, give NP/coNP and #P hardness on connected planar bipartite graphs of minimum degree two, maximum degree three, 2-degeneracy and arbitrarily high girth. Degree three is sharp; the 0/2 promise and exact counting bijections survive. [Lean local certificates](im-results/planar-transfer-agent1.lean) passed. Independent review pending.
- [Finite diagnostic](sims/verify-complexity-agent4.py): 20 instances checked by independent Boolean enumeration and graph MILP. The general proof is exact and independent of the numerical optimizer.

Do not count the two readings as two original problems. No verified-count increment.
