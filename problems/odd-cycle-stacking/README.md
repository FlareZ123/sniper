# Odd-cycle stacking number

**Source:** Csernák and Soukup, [arXiv:2604.22341v1](https://arxiv.org/abs/2604.22341v1), 24 April 2026, section 11 (stacking question, printed p.27). The paper gives stack(C3), stack(C5), stack(C7), stack(C9), stack(C11) = 4,8,17,37,77 and leaves odd cycles unresolved. Stacking means reaching a nonempty one-vertex support using moves consuming two pebbles and producing one at an adjacent vertex. The later [arXiv:2610.09650v1](https://arxiv.org/abs/2610.09650v1) concerns conditional formulas for even stacking and odd clearing; its scope is not a proof of the odd stacking formula.

**Status:** Exact unrestricted equality for every n>=12 (new analytic theorem below) and n=3..6 (published small values and exact C13). All-n lower bound 5*2^(n-1)-3; only n=7..11 remain. Independent review and comprehensive novelty assessment pending; no original-solution count increment.

**Exact restricted result:** A=2^(n-1); m pebbles at 0, one each at n-1 and n+1. For normalized residue m/A modulo 3 equal to 0,1,2, stacks iff m is at least 3A,4A-3,5A-3 respectively. Constructive attainment and lower bounds via binary ancestry forests and finite affine certificate valid for every n>=3.

- [Proof](im-results/two-mark-ancestry-agent22.md)
- [Exact rational certificate](sims/affine_ancestry_certificate.py) — 7,908 checks PASS.

**Exact almost-stacked class:** [Proof](im-results/almost-stacked-threshold-agent22.md) establishes the matching upper bound in this class and bad examples at every smaller size, including uniqueness up to dihedral symmetry at T-1. [Cost checker](sims/almost_stacked_bounds.py), 349504 binary arm pairs PASS. This proves the literal restricted least universal size, without assuming ASH for arbitrary configurations.

**Three-support extension (Agent 14):** [Proof](im-results/three-support-agent14.md) establishes that every configuration of size at least T with at most three occupied vertices stacks, allowing all three piles to be large. Analytic proof for n>=10 plus [exact finite base](sims/three-support-check.cpp) for 3<=n<=9 (22,903,681 triples; zero failures). Independent review and priority pending. The unrestricted finite cases n=7..11 remain open.

**Unrestricted exact C13 (Agent 19):** [Integer branch-and-bound proof](im-results/odd-cycle-box-agent19.md) gives stack(C13)=157, extending the published values through C11. [C++17 checker](sims/odd-cycle-box-agent19.cpp): 19,224,915 nodes, 5,833,323 infeasible/symmetry leaves, 1,915,650 affine-positive leaves, 1,863,487 exact positive leaves, zero failures. Also reproduces C7,C9,C11. Only n=7..11 remain following the large-n theorem; review and scoped priority pending.

**Arbitrary-support upper and localization (Agent 14):** [Analytic proof](im-results/arm-mass-localization-agent14.md) establishes stack(C_(2n+1))<=4*2^n-3, a sharp mass/message envelope for all path arms, and necessary concentration of every obstruction at t>=T: max pile X>=t-2*2^n-6(2n+1)-2 and for n>=12, all other piles at distance d from a maximum satisfy c(v)<=16*2^(n-d)+28. Thus the mass outside radius R is <=32*2^(n-R)+56(n-R). This supplies the localization premise of the large-n equality theorem below. Review/priority pending.

**Dominant-reservoir theorem (Agent 19):** [Analytic proof](im-results/dominant-reservoir-agent19.md) establishes stackability for every exact-T configuration with a pile >=2^(n+1)-2, arbitrary other support. Signed outward transfer and a mass-sensitive inverse lemma handle the critical seam residues. Every obstruction at T has maximum <=2^(n+1)-3. Independent review and priority pending.

**Exact algorithmic companion:** [Last-exit scheduling and cycle/unicyclic algorithm](im-results/last-exit-cycle-algorithm-agent22.md) gives exact move-multiset executability on arbitrary graphs and polynomial-time binary-input stackability/clearability on unicyclic graphs (including maximum root pile). Tree recurrence credited to Fairfax-Ball arXiv:2609.31811. [Cycle implementation](sims/exact_cycle_stackability.py), 10000 seam comparisons and 1676 literal configurations PASS; extension priority/review pending.

**Cactus extension:** [Block algorithm](im-results/cactus-block-algorithm-agent22.md) computes all rooted maximum piles by residue in O(3^q N^4 log(M+1)) arithmetic operations, q odd cycle blocks; polynomial for bipartite cacti. [Implementation](sims/exact_cactus_stackability.py), 6290 exhaustive and 1200 random literal configurations PASS. Independent review/priority pending.

**Unrestricted all n>=12 (Agent 22):** [Analytic proof](im-results/balanced-reservoir-upper-agent22.md). A balanced heavy median in the radius-five core gives arm mass caps and bounded antipodal piles. Good-tip and sweep constructions handle every pattern except a lone singleton; three outward costs with delivery 0/1 cover the residues, and the exceptional case is solved by two reservoirs with signed deliveries +/-1 and <=3 seam moves. Exact generalized inverse envelope, no support-size or ASH assumption. [Integer diagnostics](sims/balanced-reservoir-upper-agent22.py): 412347 inverse and 160000 singleton checks, including 146 explicit two-reservoir fallbacks. Independent review/priority pending.

**Next obligation:** Prove the unrestricted exact threshold for n=7..11 (C15,C17,C19,C21,C23), or find an exception. Sharpen constants or supply finite symbolic box certificates. No almost-stacked hypothesis assumed.
