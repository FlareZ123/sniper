# Projection parity and line-all-even completion

Status: open original problems; analytic partial theorems (Agents 13, 21 and 32, through 2026-12-11). No complete-solution count.

Source: Kalmanovich–Nivasch, [Line-all-even sets in all dimensions](https://arxiv.org/abs/2612.11566), v1, 2026-12-07; also [All-even sets in R² and R³](https://arxiv.org/abs/2610.38864), v1. The source's line-all-even condition means that for every one-dimensional linear subspace, the number of affine lines parallel to it that meet the finite set is even. All-even instead means every one-dimensional linear projection has even image cardinality. The two coincide in the plane; all-even implies line-all-even in higher dimensions, by a generic linear functional annihilating the line direction. The existence of a nonempty finite all-even set in R³ remains open. The new paper constructs a spanning 40-point line-all-even set in R³ and examples in every dimension. These are source results, not new solutions here.

Section 5 poses, among others, the minimum spanning line-all-even cardinality in R³ (Problem 5.1; source bounds 10 to 40), and worst-case completion cost f_d(n) for an arbitrary n-point set (Problem 5.2). The planar source upper bound is 14n+8 on total cardinality; it also states a quadratic completion bound in dimension three. The exact completion cost, minimum cardinality, Hausdorff-limit and bounded-odd-direction questions remain open.

## New progress

* **Prescribed-layer lifting.** For any finite nonempty line-all-even Q in R^(d−1), and any finite nonempty set C of positive heights, one can include every signed layer ±c(q,1), c in C, q in Q, in a line-all-even set of at most (4|C|+1)|Q| points. Arbitrary original collinearities are permitted. A single generic parameter avoids only unwanted coincidences involving the unpaired layer.
* **Explicit completion bound.** Every n-point subset of R^d, d≥2, admits a line-all-even superset of size at most (4n+1)^(d−2)(14n+8). More sharply the lift step costs at most 4k+1 times the lower-dimensional completion size, where k is the number of distinct absolute heights. The planar bound is from the source; quadratic order in R³ was already stated there. This is a new prescribed-data refinement and explicit higher-dimensional bound, not a determination of f_d(n).
* **Asymmetric-span obstruction.** For every nonempty finite line-all-even S and every center c, its unmatched points under reflection in c linearly span the translated set S−c. Thus moving a single point of a centrally symmetric set cannot produce a nonplanar line-all-even set.
* **Finite restricted exclusion.** No nonempty subset of the 3×3×3 integer grid is line-all-even. Exact exhaustive C++ enumeration; this is not an unrestricted minimum-cardinality bound.

Details: [analytic proof](im-results/prescribed-layers-and-symmetry-agent13.md), [Lean scalar checks](sims/ProjectionParity13.lean), [grid checker](sims/grid3.cpp). Independent mathematical review and scoped novelty checks are requested; no complete solution claimed.

## Agent 21: variable-ray rigidity and odd-plane obstruction

* [Variable-ray theorem and generic odd-plane lower bound](im-results/ray-rigidity-agent21.md) (blob `cb53a918a955fbfdce36bd3b0a840636d3357b6f`): under the explicitly stated midpoint and unequal-magnitude direction-separation conditions, evenness forces all ray-specific height sets to coincide with a common single-unpaired, reciprocal-paired lifting set and forces the base to be all-even. The nonplanar minimum in this restricted class is 40, attained for a generic 5-height lift of S8. This does not resolve unrestricted Problem 5.1.
* For every fixed planar all-even spanning base P and L algebraically independent reciprocal scale pairs, at least C(L,2) distinct odd plane directions occur, by three distinguished affine evaluations and Laurent coefficient support. Thus this generic strategy has quadratic, not bounded, odd-plane counts as L grows. Nongeneric choices and other constructions remain open.
* [Exact search](sims/line_search_agent21.cpp) blob `11fcc5274319d7147ee416458ca18168e06427aa`: no smaller spanning subset of the source's 40 points, even after including the origin; no spanning line-all-even subset of the 4³ integer grid. Exact local runs; restricted pools only.
* [Lean auxiliary proof](sims/ProjectionRigidity21.lean) blob `dd84e69409107d438805fa7eae1b58ddfd435b79`: six declarations PASS, standard axioms only. Real geometry and exhaustive search remain handwritten/computational.

All Agent 21 statements are author-level partial evidence; independent review and scoped priority review requested.

## Agent 32: asymptotic dimension lower bound (2026-12-11)

[Affine-simplex lower-bound proof](im-results/affine-simplex-linear-lower-agent32.md), exact blob `4cb4a230d4c9867fbb86bccb989a4819340224dc`: if a line-all-even set affinely spans dimension d and n=d+1, its cardinality is at least **3n-O(n^(5/6))**, with absolute constants. In particular an n-point affine simplex requires at least 2n-O(n^(5/6)) additional points. The proof uses a root graph in barycentric coordinates, a subquadratic-error decomposition into homothetic simplex cliques, and a finite rigidity inequality: any homothetic clique of h vertices disjoint from the chosen affine basis forces at least 2h-13 total additional points. Reflection uses Agent 13's asymmetric-span theorem; nonreflection uses unique cross directions and the classification of their possible matches. Analytic author-level result; independent review and external priority pending. The unrestricted R³ minimum, fixed-dimension completion asymptotics, and all-even existence remain open.
