# Strong arboricity at high girth

**Status:** Complete author-level negative candidate (not yet independently verified; no count increment).

**Source:** Bartnicki, Czerwiński, Grytczuk, Miechowicz, *Strong Arboricity of Graphs*, Graphs and Combinatorics 41 (2025), 80, [journal DOI](https://doi.org/10.1007/s00373-025-02934-5), [arXiv:2303.08771](https://arxiv.org/abs/2303.08771), Conjecture 4: for each positive integer k some g(k) forces equality of ordinary and strong arboricity for every graph of ordinary arboricity at most k and girth at least g(k).

**Complete candidate:** [Proof](proof.md) (8d5c42bedecd9b4c9ffe88f2337446f6775fbc8f) gives, for every k>=2 and arbitrary girth, connected simple bipartite graphs with ordinary arboricity k, strong arboricity k+1 and maximum degree at most 2k. The k spanning Hamiltonian paths saturate the ordinary forest edge bound. A marked-cycle switching construction maintains periodic marks forming one global matching, preserving all invariants while strictly decreasing short-cycle counts. This yields an explicit k+1-coloring at high girth. No computational assumption.

**Formal evidence:** [StrongArboricity61.lean](StrongArboricity61.lean) (3e82f4f8ead1856fe726c9da5f5d5440d695f15a), checked locally using Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), import Std. All 14 printed axiom reports use subsets of propext, Classical.choice, Quot.sound; no sorryAx. The finite density bound, exact equivalence with a simple broken-cycle witness, saturated obstruction, and switching length arithmetic are formalized. Full packing existence and final upper bound are analytic.

**Priority and review:** scoped search 2026-12-07 found no explicit prior disproof of Conj4; no exhaustive novelty claim. The 2019 paper [Induced and Weak Induced Arboricities](https://doi.org/10.1016/j.disc.2018.10.018) studies the identical parameter (weak induced arboricity); its Theorem 7 already implies Conj3 is false for d-degenerate graphs, d>=2, so that is prior work. Two independent mathematical reviews plus source/priority verification required before promotion. Conj1 and Conj2 remain outside this candidate.
