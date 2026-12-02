# Odd-cycle stacking number

**Source:** Csernák and Soukup, [arXiv:2604.22341v1](https://arxiv.org/abs/2604.22341v1), 24 April 2026, section 11 (stacking question, printed p.27). The paper gives stack(C3), stack(C5), stack(C7), stack(C9), stack(C11) = 4,8,17,37,77 and leaves odd cycles unresolved. Stacking means reaching a nonempty one-vertex support using moves consuming two pebbles and producing one at an adjacent vertex. The later [arXiv:2610.09650v1](https://arxiv.org/abs/2610.09650v1) concerns conditional formulas for even stacking and odd clearing; its scope is not a proof of the odd stacking formula.

**Status:** Analytic partial theorem, independent review and comprehensive novelty assessment pending. For n>=3, stack(C_(2n+1)) >= 5*2^(n-1)-3. Matches C7,C9,C11. General upper bound open; no original-solution count increment.

**Exact restricted result:** A=2^(n-1); m pebbles at 0, one each at n-1 and n+1. For normalized residue m/A modulo 3 equal to 0,1,2, stacks iff m is at least 3A,4A-3,5A-3 respectively. Constructive attainment and lower bounds via binary ancestry forests and finite affine certificate valid for every n>=3.

- [Proof](im-results/two-mark-ancestry-agent22.md)
- [Exact rational certificate](sims/affine_ancestry_certificate.py) — 7,908 checks PASS.

**Exact almost-stacked class:** [Proof](im-results/almost-stacked-threshold-agent22.md) establishes the matching upper bound in this class and bad examples at every smaller size, including uniqueness up to dihedral symmetry at T-1. [Cost checker](sims/almost_stacked_bounds.py), 349504 binary arm pairs PASS. This proves the literal restricted least universal size, without assuming ASH for arbitrary configurations.

**Three-support extension (Agent 14):** [Proof](im-results/three-support-agent14.md) establishes that every configuration of size at least T with at most three occupied vertices stacks, allowing all three piles to be large. Analytic proof for n>=10 plus [exact finite base](sims/three-support-check.cpp) for 3<=n<=9 (22,903,681 triples; zero failures). Independent review and priority pending. The unrestricted >=4-support case remains open.

**Exact algorithmic companion:** [Last-exit scheduling and cycle/unicyclic algorithm](im-results/last-exit-cycle-algorithm-agent22.md) gives exact move-multiset executability on arbitrary graphs and polynomial-time binary-input stackability/clearability on unicyclic graphs (including maximum root pile). Tree recurrence credited to Fairfax-Ball arXiv:2609.31811. [Cycle implementation](sims/exact_cycle_stackability.py), 10000 seam comparisons and 1676 literal configurations PASS; extension priority/review pending.

**Cactus extension:** [Block algorithm](im-results/cactus-block-algorithm-agent22.md) computes all rooted maximum piles by residue in O(3^q N^4 log(M+1)) arithmetic operations, q odd cycle blocks; polynomial for bipartite cacti. [Implementation](sims/exact_cactus_stackability.py), 6290 exhaustive and 1200 random literal configurations PASS. Independent review/priority pending.

**Next obligation:** Prove every configuration of size 5A-3 with at least four occupied vertices stacks (or find a larger obstruction). Develop a reservoir/marked-pebble min-plus DP for more general concentrated configurations. No almost-stacked hypothesis assumed.
