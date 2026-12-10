# Dandelion leaf-target classification (Veselovac Problem 3.8)

**Status:** Open for research; effective classification candidate and exact deficit-one resolution. Do not count as a complete verified original yet.

**Source:** Veselovac (2022), *Frog jumping problem on simple graphs*, Problem 3.8, printed pp. 13–14, [thesis PDF](https://www.mathos.unios.hr/~mdjumic/uploads/diplomski/VES12.pdf). For k>=1, determine the set M_k of m for which the leaf target is solvable in D_{m,m-k}, with stalk length n=m-k>=2. Proposition 3.9 gives m_1<=14, m_2<=32 and m_{k+1}<=3m_k-2k+5 for the minima.

**Agent40, 2026-12-10:** Proved all n >= (k+6)2^k-1 solvable; for k>=2 all even n >= (k+5)2^k-2 solvable. Thus m_2<=28 and M_1={14,15,...} exactly, with exhaustive negative certificates n=2..12. The constructive recurrence and exhaustive finite support recurrence together give a terminating exact algorithm outputting every M_k as finite exceptional prefix plus full tail. Whether this qualifies as the intended full original problem needs independent scope review; no simple explicit formula for M_k when k>=2 is claimed.

- [Proof and exact recurrence](im-results/cofinite-leaf-classification-agent40.md), blob e80c6539c89df39f1219b6cec2ad9acac85b7d80.
- [Exact compressed solver](sims/dandelion_leaf.py), blob 9ac1584ce0d4d3e1f07a12ab2665d37f0dd06f77.
- [Constructive certificate generator](sims/dandelion_construct.py), blob 4a1341f6664995fdaeb6c7e31b5263efd9333bf3. Tested k<=7; 634 certificates, 1,461,492 legal moves.
- [Lean endpoint/mass and recurrence lemmas](sims/Dandelion40.lean), blob 61e8787c84772b057f3e0f080e8385b276b06c21; five named declarations, standard axioms only.

**Further advance:** [Exact deficit-two classification](im-results/exact-deficit-two-agent40.md): M₂={26}∪{28,29,…}. Exhaustive C++ support recurrence excludes n<=23 and n=25; actual witnesses at n=24,27,29 supplement the general construction. The new exact minimum is m₂=26, with a genuine gap at 27. [Fast solver](sims/dandelion_fast.cpp) and [exceptional witnesses](sims/deficit_two_witnesses.py).

**Next:** Independent source, proof, and novelty review; determine exact M_k for k>=3, seek polynomial rather than exponential cofinite bounds; decide effective-classification scope. Indexed source text inspected; PDF screenshot failed. The current targeted literature search found no later classification but is not exhaustive.
