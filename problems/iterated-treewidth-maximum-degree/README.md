# Maximum degree and starred iterated treewidth

**Source:** Illingworth et al., [Iterated Treewidth, arXiv:2612.04784](https://arxiv.org/abs/2612.04784), §4, Conjecture 4.5 (December 2026). The indexed primary text identifies degree five as the first open case. We target the strong bound r(G)<=floor(Delta(G)/2)+1 for finite simple graphs. The page-26 mirror text and secondary index disagree on floor/ceiling; direct primary screenshot unavailable. The new bounds imply either interpretation.

**Status:** Open original, substantial author-level partial solution through degree six; no count increment.

- [Proof: matching partition, finite apex lemma, degree-five/six theorem, even-degree reduction](im-results/degree-five-six-agent38.md).
- [Standalone exact C++17 checker](sims/check_degree5.cpp): 678 subcubic representatives and 44,189 apex tests, all PASS; no external graph enumeration.
- [Order-extremal classification and rigidity](im-results/order-extremal-and-rigidity-agent38.md), `1a6e243d788b49303b4d71d7199a078421bc2d06`: join additivity, exact complement-of-path/cycle ranks, full classification of r=floor(n/2) with an exhaustive 2^21 labeled seven-vertex base ([checker](sims/extremal_base.cpp)). Analytic odd-step apex bound through order 2k+3; for degree seven only orders 10–13 remain. Stronger sufficient conjecture E_k: no 2k-regular component implies rank <=k at maximum degree 2k. [Exact subquartic census](sims/check_subquartic.cpp) supports E_2 through order ten only. Structural maximizing matching-part lemma.
- [Two false strengthenings (A82)](im-results/rank-obstruction-agent82.md): 8-vertex 3-degenerate graph of rank 3 and 13-vertex graph with three matching color classes of rank 4. Exact [Python recurrence](sims/rank_obstructions82.py), [Lean first trap](sims/RankSmall82.lean). Neither refutes the original maximum-degree bound or its apex reduction. Reject these shortcuts, preserve the actual apex goal.
- Remaining obligation: general odd degrees. For Delta=2k+1 the proof reduces the new step to a finite family of apex extensions of maximum-(2k-1)-degree graphs of order at most 4k, with at most 2k apex neighbors and 2k apex nonneighbors. Prove a uniform apex lemma or identify and overcome its failure. Independent review and scoped novelty pending.

[Partial catalog](https://github.com/FlareZ123/sniper/blob/c42b82b4b055bbfdbaa92e3b62843de8a421db2d/results/partial-results.md).
