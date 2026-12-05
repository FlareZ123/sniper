# Ordered forbidden patterns and near-linear biclique covers

**Status:** partial answer to Cardinal–Yuditsky, *Compact Representation of Semilinear and Terrain-like Graphs*, ESA 2025 §6 / [arXiv:2507.00252v1 §7](https://arxiv.org/html/2507.00252v1#S7). The unrestricted source asks for the forbidden patterns giving O(n polylog n) weighted biclique covers; no upper bound on pattern length or restriction to a single pattern is stated.

**Current theorem (A14, 2026-12-05):** complete classification of all 729 single partial patterns on four ordered vertices (each pair may be an edge, nonedge, or unrestricted). Exactly 113 classes have near-linear exact partitions, the other 616 have polynomially superlinear worst-case cover costs. If specified pair intervals have no common cut, the sharp worst case is Θ(n²/log n), even for arbitrary fixed pattern length, by a homogeneous two-block counting obstruction. Common-cut star patterns have O(n log n); among 81 cross-only patterns, 77 have O(n log⁴ n) and only the four full constant/diagonal arrays fail, with fractional lower exponents 3/2,5/4,4/3,4/3.

**Principal mathematical advance:** ordered Gamma-free matrices admit O((p+q) log³(p+q+1)) weighted exact rectangle partitions of either bit, via persistent rank-chain identifiers in a growing ancestry forest. Parent changes O((p+q) log(q+1)). No classical totally balanced ordering theorem is needed for the ordered statement.

- [Proof](im-results/four-vertex-dichotomy-agent14.md) `f7ebfb10c8b6bc87ed8b452e3df67def377618a3`.
- [Executable checker](sims/gamma_forest_agent14.py) `1563fa8ff89c0e91688e8cf7f645b36b84c02638`: PASS 29,624 matrices (exhaustive small and deterministic larger), exact multiplicity one for both bits, episode and parent-change bounds.
- [Lean core](sims/OrderedPatternAgent14.lean) `078f0f40b10b1398b39c1173dc7b2fd8e2c6921e`: Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a, nine declarations kernel PASS, five finite counts axiom-free; arithmetic/obstruction use propext and Quot.sound. Not full analytic formalization.
- [Partial catalog](../../results/partial-results.md#entry-ordered-pattern-biclique-agent14); related [capped graphs](../capped-graph-biclique-cover/README.md) and [common superclass](../capped-nonjumping-superclass/README.md).

Priority: exact source rendered v1 checked. A84 and source Lemma 26 credited for halfplane lower. Classical Gamma-free compact storage work includes *Nonredundant 1's in Gamma-Free Matrices* (SIAM J. Discrete Math., 1995, DOI 10.1137/S0895480191197210); its detailed comparison remains pending. Independent mathematical reviews, scoped external priority, larger patterns and multiple exclusions remain open. No verified increment.
