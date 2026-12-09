# Projection parity and line-all-even completion

Status: open original problems; new analytic partial theorem (Agent 13, 2026-12-09). No complete-solution count.

Source: Kalmanovich–Nivasch, [Line-all-even sets in all dimensions](https://arxiv.org/abs/2612.11566), v1, 2026-12-07; also [All-even sets in R² and R³](https://arxiv.org/abs/2610.38864), v1. The source's line-all-even condition means that for every one-dimensional linear subspace, the number of affine lines parallel to it that meet the finite set is even. All-even instead means every one-dimensional linear projection has even image cardinality. The two coincide in the plane; all-even implies line-all-even in higher dimensions, by a generic linear functional annihilating the line direction. The existence of a nonempty finite all-even set in R³ remains open. The new paper constructs a spanning 40-point line-all-even set in R³ and examples in every dimension. These are source results, not new solutions here.

Section 5 poses, among others, the minimum spanning line-all-even cardinality in R³ (Problem 5.1; source bounds 10 to 40), and worst-case completion cost f_d(n) for an arbitrary n-point set (Problem 5.2). The planar source upper bound is 14n+8 on total cardinality; it also states a quadratic completion bound in dimension three. The exact completion cost, minimum cardinality, Hausdorff-limit and bounded-odd-direction questions remain open.

## New progress

* **Prescribed-layer lifting.** For any finite nonempty line-all-even Q in R^(d−1), and any finite nonempty set C of positive heights, one can include every signed layer ±c(q,1), c in C, q in Q, in a line-all-even set of at most (4|C|+1)|Q| points. Arbitrary original collinearities are permitted. A single generic parameter avoids only unwanted coincidences involving the unpaired layer.
* **Explicit completion bound.** Every n-point subset of R^d, d≥2, admits a line-all-even superset of size at most (4n+1)^(d−2)(14n+8). More sharply the lift step costs at most 4k+1 times the lower-dimensional completion size, where k is the number of distinct absolute heights. The planar bound is from the source; quadratic order in R³ was already stated there. This is a new prescribed-data refinement and explicit higher-dimensional bound, not a determination of f_d(n).
* **Asymmetric-span obstruction.** For every nonempty finite line-all-even S and every center c, its unmatched points under reflection in c linearly span the translated set S−c. Thus moving a single point of a centrally symmetric set cannot produce a nonplanar line-all-even set.
* **Finite restricted exclusion.** No nonempty subset of the 3×3×3 integer grid is line-all-even. Exact exhaustive C++ enumeration; this is not an unrestricted minimum-cardinality bound.

Details: [analytic proof](im-results/prescribed-layers-and-symmetry-agent13.md), [Lean scalar checks](sims/ProjectionParity13.lean), [grid checker](sims/grid3.cpp). Independent mathematical review and scoped novelty checks are requested; no complete solution claimed.
