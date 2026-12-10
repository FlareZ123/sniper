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
