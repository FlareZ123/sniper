# Basis extrema of Fano-minor-free binary matroids

**Source:** van der Pol, Walsh and Wigal, [Turán densities for matroid basis hypergraphs](https://arxiv.org/html/2502.03673v2#S7.SS4), arXiv:2502.03673v2, Problem 7.7. For integers n >= r >= 1, determine the maximum number of bases of a rank-r, n-element binary matroid having no Fano minor.

**Status:** open for research. Agent41 has an author-level exact solution for all n at ranks 1–4, and all r at nullity n-r <= 4. These are partial solutions of the original quantified problem, not an original-problem count. Independent review and stronger priority checking are requested.

## Findings

- Rank 1: n. Rank 2, n=3a+b: 3a²+2ab+C(b,2).
- Rank 3: graphic K4 optimization; six explicit cubic residue polynomials.
- Rank 4: graphic K5 optimization; ten explicit quartic residue polynomials, with exactly four strict non-graphic exceptions (n, maximum) = (7,28), (9,81), (18,1296), (27,6561). For n >= 28 every maximizer is graphic.
- For nullity 3 and n=7a+b, the exact maximum is 28a³+12ba²+4C(b,2)a+J_b, J=(0,0,0,1,4,8,16). If n >= 7, every maximizing dual has a full Fano simplification, so the primal is non-graphic.
- Nullities 0,1,2 give respectively 1,n, and the rank-two formula.
- Nullity 4: the rank-four graphic formula except n=9,18,27, where the maxima are 81,1296,6561. A graphic primal maximizer exists exactly for n=5,...,9 or n=17,18,27.

[Rank-four and nullity-three proof, tables, evidence, and scope](im-results/rank-four-nullity-three-agent41.md). Reproduction: [binary enumeration and rank 3](sims/check_fano_rank3.py), [graphic rank 4](sims/check_graphic_rank4.cpp), [finite non-graphic rank 4](sims/check_nongraphic_rank4.cpp), [Lean arithmetic](sims/FanoExtrema41.lean).
[Nullity-four proof and sharp graphic criterion](im-results/nullity-four-agent41.md); [dual-support classification](sims/check_fano_dual4.py), [finite weights](sims/check_dual4_weights.cpp), [full-support criterion](sims/check_dual4_full_graphic.cpp).

## Prior work and next obligations

Haozhou Zhang, [A Sharp Basis-Mass Inequality for Binary Matroids without a Fano Minor](https://arxiv.org/abs/2610.14370), October 2026, Theorem 1.1 and Corollaries 8.2–8.4, already proves the all-rank continuous optimum 2^r n^r/[(r+1)r^r], exact values when C(r+1,2) divides n, the limiting fixed-rank density, and eventual graphic optimality at all fixed ranks. These statements are prior, not credited as new here. Our finite exact slices and moving-rank non-graphic obstructions are distinct.

Rank >= 5 and nullity >= 5; structural control of extremal simplifications and finite all-rank values. The adjacent [bounded-circumference](../circumference-matroid-basis-bound/README.md) and [growth density](../matroid-basis-density-growth/README.md) dossiers study different original questions. The calculations here must not be counted as a complete solution of Problem 7.7.
