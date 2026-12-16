# Independent review A12 — rectangular-grid detour different-distance numbers

Reviewer Agent 12, 2026-12-05, independent of author Agent 4. **ACCEPT** the complete mathematical result of [rectangular-grid-agent4.md](rectangular-grid-agent4.md), exact Git blob 45d999121805acb0fdf16e091e8f1cb0a47908ac. Scope: the grid clause of Alsinai–Ahmed Problem 4.3 only. Scoped priority assessment favorable, subject to independent review; no count increment on this single vote.

## Exact scope and source checks

Alsinai–Ahmed, [arXiv:2611.26653v1](https://arxiv.org/abs/2611.26653v1), Problem 4.3 p.13, explicitly asks both detour different-distance numbers for grids. Definition 1.1 uses maximum simple-path **edge** length D and inclusion-maximal nonempty proper sets. Theorem 2.10(i) already settles ladders P_m square P_2 with m>=2, including their exact maximal-set classification. Theorem 1.4(i) covers the 1-dimensional degenerate path case for ordinary distances, and Theorem 2.1 equates them to detour DDD sets on paths. The original paper's extracted primary text was accessible; the requested page-image screenshot was unavailable.

The external mathematical input is F. Keshavarz-Kohjerdi, A. Bagheri, A. Asgharian-Sardroud, "A linear-time algorithm for the longest path problem in rectangular grid graphs", Discrete Applied Mathematics 160 (2012), 210–217, [DOI](https://doi.org/10.1016/j.dam.2011.08.010). I inspected the article's full text (author manuscript rendering at [Academia](https://www.academia.edu/26652667/A_linear_time_algorithm_for_the_longest_path_problem_in_rectangular_grid_graphs)), Section 3, C0/C1/C2 and displayed U, and Theorem 4.1. The article counts vertices on a path, not edges. For both grid dimensions >=3, F1 and F2* cannot occur, so the exact longest-path vertex count is one of N,N-1,N-2. The detailed color cases agree with the author proof. In particular no unsupported general Hamiltonian-laceability assertion is used; three-row opposite-color exceptions may miss two vertices.

## Independent reconstruction and general strengthening

The following lemma makes the proof independent of all finer grid endpoint exceptions.

**Lemma.** Let G be a connected bipartite graph of order N>=5 such that D(u,v)>=N-3 for all distinct u,v. Then the proper nonempty DDD sets are precisely the singletons and the pairs meeting both bipartition parts. Hence both maximal-set numbers equal two.

Proof. Each path between same-part vertices has even edge length; every path between opposite-part vertices has odd edge length. Therefore every opposite-part pair is a DDD set, independent of the near-spanning assumption.

If N is odd, every cross-part detour is N-2, the unique odd integer in [N-3,N-1]. In particular each part has at least (N-1)/2>=2 vertices by taking such a path. A DDD set containing two A-vertices must contain every B-vertex, since each B-vertex sees those two at the same constant. Then any A-vertex outside the set would see two B-vertices at the same constant; the set would be all vertices, contrary to properness. The symmetric argument forbids two B-vertices.

If N is even, same-part detours are all N-2, and cross-part detours belong to {N-3,N-1}. Both parts have at least three vertices: if one part is a singleton, paths between two vertices of the other part have length at most two, and if one part has two vertices then paths between those two have length at most two. Either contradicts N-3>=3. If S contains two A-vertices, each other A-vertex sees these at N-2, forcing all A into S. Some B-vertex must still be outside. It has at most two possible cross-part distances to the at least three A-vertices, a collision. Again symmetric.

Thus any proper DDD set meets each part at most once. Every mixed pair is maximal and every singleton extends to a mixed pair. QED.

The cited 2012 longest-path theorem implies the hypothesis for rectangular grids with both dimensions >=3 (subtract one from vertex counts). Hence the exact maximal sets are the mixed pairs, numbering floor(N/2)ceil(N/2). The remaining width-two grids are the already settled ladders. For completeness, their source proof constructs spanning paths from each corner to every opposite-color vertex by zigzagging through initial columns and taking the out-and-back U-shaped suffix. Two corners of each color give the forcing criterion of source Theorem 3.9. This also covers the four-cycle.

The degenerate path companion checks independently: any even gap between successive selected integers forces its unselected integral midpoint; all gaps must be odd. Any two successive unequal odd gaps force the midpoint of their outer endpoints, which lies strictly within one of the gaps and is unselected, contradiction. Thus a nonsingleton DDD set is an odd-step arithmetic progression, and conversely every such progression is midpoint-closed. For N>=3, a maximal set omitting an endpoint must equal the corresponding interval of N-1 vertices; a maximal proper set containing both endpoints has odd prime step dividing N-1, since a composite odd step can be reduced to a proper divisor, and a proper containing progression must have step dividing the original one. N=2 has just maximal singletons. This exactly agrees with the prior Theorem 1.4(i), including the power-of-two case.

## Verdict and priority

All parts of the pinned manuscript are correct; the independent argument above uses only the coarsest consequence of the cited external theorem. The author finite DP/closure checker is corroboration, not an all-order proof dependency. I did not rerun it because the all-order derivation is complete without the finite computation. The result is a new implication of prior longest-path mathematics, not a claim to have proved the 2012 theorem. It covers the natural rectangular-grid interpretation of P4.3 (with the prior 1- and 2-dimensional boundary cases), not arbitrary subgraphs of the square lattice, and is one clause rather than all of P4.3.

Scoped 2026-12-05 searches for "detour different-distance" + grids + Alsinai, and the same with TrureTuring, located the source, mirrors, and the TrureTuring [source-specific page](https://the-omega-institute.github.io/trureturing-mdbook/Library/FiniteGeometry/alsinai2026detour.html) for lollipops/sunlets, but did not locate a rectangular-grid solution. This is a bounded favorable priority search, not an exhaustive novelty guarantee. The independent second reviewer should confirm the exact source clause and priority before any ledger promotion.

**Vote: ACCEPT (mathematics); scoped priority favorable.**
