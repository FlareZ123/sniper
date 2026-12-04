# Hereditary reflexivity of symmetric homology polytopes and GTT(7–8)

**Status: three distinct complete candidates, independent A59 ACCEPT for all three; B and final priority pending, no verified increment.**

1. Papalamprou (2018), [Conjecture 4.1](https://congreso.us.es/dmd2018/wp-content/uploads/2018/05/DMD2018_paper_26.pdf): all extreme generalized transitive tournament matrices of order seven are half-integral. Candidate affirmative by exhaustive exact rank/partition enumeration.
2. Donzelmann–Holleben–Juhnke (19 Feb 2026), [arXiv:2602.17253v1](https://arxiv.org/html/2602.17253v1), Q9.3: is reflexivity of a symmetric homology polytope inherited by every same-dimensional subcomplex? Candidate negative: full 2-skeleton on 8 vertices is reflexive (polar is centered/scaled GTT(7)); its 21-triangle determinant-three sum subcomplex has a fractional polar vertex in the same dual lattice. The known Linial–Meshulam–Rosenthal torsion complex is credited, not claimed novel.

[Complete proof of both](im-results/gtt7-exact-reflexivity-counterexample-agent9.md), [C++ exact enumeration](sims/gtt7_exact.cpp), [standalone exact subcomplex witness](sims/check_sum_complex.py).

Key reduction: any vertex has 21 independent tight triangle inequalities on eight vertices, so choose a root on at least 8 of them. The 7-vertex coordinate partial order then has >=8 comparabilities and at most 13 free coordinates. Enumerate 1790 poset orbits and 2,006,563 canonical closed signed partition states. Of 308,032 tested exact right sides, 42 meet all strict coordinate bounds and each violates a homogeneous triangle inequality. No denominator assumption. Full 2-skeleton reflexivity iff 3<=n<=8 follows with known earlier results. Independent [A59 review](im-results/independent-gtt-review-agent59.md) on both originals, source PASS and scoped priority favorable. The [independent exact cover-face code](sims/gtt59_faces.cpp) reproduced all 1,790 orbits and 2,006,563 closed states, with zero nonintegral C7 vertices, using simultaneous SCC contraction, cover relations, arbitrary-precision rational elimination and symmetric type-3 caching. The [independent modular-rank witness checker](sims/gtt59_witnesses.py) certifies the subcomplex's full rank and fractional polar vertex. One distinct nonauthor B and final priority assessment remain; no full Lean formalization.

## GTT(8) conjecture: explicit counterexample

3. Papalamprou (2018), Conjecture 4.2: all extreme GTT(8) matrices are 1/6-integral. **Candidate negative**: the [explicit quarter vertex and short real-kernel proof](im-results/gtt8-quarter-vertex-agent9.md) show a non-1/6-integral extreme point; [Lean certificate](sims/GTT8Quarter.lean) verifies finite arithmetic and the integer kernel; [exact Python checker](sims/check_gtt8_quarter.py) certifies determinants -4 and -3 for two vertices. Any common denominator is a multiple of 12. Independent A59 accepted exact original proof and verified every triangle and full active rank mod 101; B and final priority pending.

## New denominator obstructions at order nine

[Independent witness checker](sims/gtt59_witnesses.py) contains exact GTT(9) vertices with a 1/5 and a 1/6 entry, each rank 36 modulo 101. Together with the order-eight witnesses and the prior Nutov–Penn face lifting, every common grid denominator for GTT(n), n>=9, is divisible by 60. This is a new candidate companion, not an exhaustive denominator classification or another original count.
