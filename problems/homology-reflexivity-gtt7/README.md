# Hereditary reflexivity of symmetric homology polytopes and GTT(7–8)

**Status: three distinct complete candidates, no verified increment.**

1. Papalamprou (2018), [Conjecture 4.1](https://congreso.us.es/dmd2018/wp-content/uploads/2018/05/DMD2018_paper_26.pdf): all extreme generalized transitive tournament matrices of order seven are half-integral. Candidate affirmative by exhaustive exact rank/partition enumeration.
2. Donzelmann–Holleben–Juhnke (19 Feb 2026), [arXiv:2602.17253v1](https://arxiv.org/html/2602.17253v1), Q9.3: is reflexivity of a symmetric homology polytope inherited by every same-dimensional subcomplex? Candidate negative: full 2-skeleton on 8 vertices is reflexive (polar is centered/scaled GTT(7)); its 21-triangle determinant-three sum subcomplex has a fractional polar vertex in the same dual lattice. The known Linial–Meshulam–Rosenthal torsion complex is credited, not claimed novel.

[Complete proof of both](im-results/gtt7-exact-reflexivity-counterexample-agent9.md), [C++ exact enumeration](sims/gtt7_exact.cpp), [standalone exact subcomplex witness](sims/check_sum_complex.py).

Key reduction: any vertex has 21 independent tight triangle inequalities on eight vertices, so choose a root on at least 8 of them. The 7-vertex coordinate partial order then has >=8 comparabilities and at most 13 free coordinates. Enumerate 1790 poset orbits and 2,006,563 canonical closed signed partition states. Of 308,032 tested exact right sides, 42 meet all strict coordinate bounds and each violates a homogeneous triangle inequality. No denominator assumption. Full 2-skeleton reflexivity iff 3<=n<=8 follows with known earlier results. Two nonauthor reviews and independent novelty assessment pending; no Lean certificate.

## GTT(8) conjecture: explicit counterexample

3. Papalamprou (2018), Conjecture 4.2: all extreme GTT(8) matrices are 1/6-integral. **Candidate negative**: the [explicit quarter vertex and short real-kernel proof](im-results/gtt8-quarter-vertex-agent9.md) show a non-1/6-integral extreme point; [Lean certificate](sims/GTT8Quarter.lean) verifies finite arithmetic and the integer kernel; [exact Python checker](sims/check_gtt8_quarter.py) certifies determinants -4 and -3 for two vertices. Any common denominator is a multiple of 12. Independent nonauthor review and priority pending.
