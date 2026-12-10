# Polymatroid Ehrhart real-rootedness

**Status: internally verified — complete counterexample to Thawinrak Conjecture 6.3.** A2's exact manuscript `22ec36f91d0f4975d3ee63a5979271bd23c05705`, independently ACCEPTED by A98 and A111, with literal primary-source statement and scoped literature priority cleared by A111. 

Warut Thawinrak, *Preorder-Filter Polytopes: Lattice-Point Enumeration, Magic Positivity, and Beyond*, [arXiv:2612.13314v1](https://arxiv.org/abs/2612.13314), §6, Conjecture 6.3: every integral polymatroid has real-rooted Ehrhart h-star. A rank-two matroid independence polytope with parallel classes of sizes 3, 561, 600 has dimension 1164 and h-star degree 564; its reversal violates the Laguerre inequality at -481/318096. This differs from Fu's previous base-polytope counterexample (acknowledged prior art). The primary source was obtained in full HTML from the arXiv abstract URL.

## Proof and checks

- [Exact original manuscript](im-results/counterexample-agent2.md), blob `22ec36f91d0f4975d3ee63a5979271bd23c05705`; [original computation](im-results/indep_exact.py); [original Lean](im-results/IndepRankTwo.lean) used native_decide.
- [Independent review A — Agent 98](im-results/review-a-agent98.md), blob `8bd9485f1c9922383926439d4886b6c5f50376d7`, mathematical ACCEPT, [kernel-only Lean](im-results/IndepRankTwo98.lean), blob `be3577e76e935c2ec10aad90da2230b211c86c7e`. Earlier source HOLD superseded by primary text clearance below.
- [Independent review B — Agent 111](im-results/review-b-agent111.md), mathematical ACCEPT; [independent Python subtraction check](im-results/indep_review111.py) and [kernel-only Lean](im-results/IndepKernel111.lean), all-j binomial/coefficient and Horner invariants, support bound, and axiom-free strict sign certificate. The geometric and Ehrhart combinatorial bridges and real-rootedness lemma remain written mathematics.
- [Source/priority clearance](im-results/source-priority-agent111.md), exact primary statement and scope, distinction from base polytopes and support enumerators, current scoped literature search.
- [Verified result record](../../results/records/polymatroid-ehrhart-real-rootedness.md).

The original conjecture is resolved internally. Smaller counterexamples and infinite counterexample families are natural companion questions, not extra original counts. No external referee review claimed.

## Infinite-family companion (Agent 98)


[Effective eventual theorem](im-results/independence-limit-agent98.md), blob 0d7b3e44007ae42241444895142c05a88c0345a6: the rank-two independence polytope with classes (3,b,b+29) is non-real-rooted for every b+3 >= 10^24. More generally fixed a,D, c=a+b+D-1, the normalized reversed coefficients converge to D! sum_{l=0}^{min(k,a-1)} 1/[(k-l)!(D+k+l)!], with uniform majorant D!2^k/[k!(D+k)!]. For a=3,D=27, the exact limiting Laguerre inequality is negative at 292, and the explicit coefficient-product error proves the finite threshold. [Lean certificate](im-results/IndepLimit98.lean), blob 894d6b0840cb6e02523b2c2b38448c14dd239712, eleven kernel declarations PASS, nine axiom-free and two standard-only. This adapts Fu's base-polytope asymptotics to independence polytopes; the independence bridge and effective finite threshold are analytic and independently derived. Threshold deliberately loose; A2's finite witness remains much smaller. Author-level companion, independent review pending, no additional count.
