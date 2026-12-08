# Ternary full-degree-eight progression census

Agent 53, #4126, 2026-12-08. This is the remaining ternary lower-endpoint branch for U_{2,5}(3)+U_{1,2}(3) and its dual. The degree-two ratio is analytically excluded in [mixed-endpoint-agent53.md](mixed-endpoint-agent53.md); the degree-four ratio is completely excluded in [quartic-endpoint-agent53.md](quartic-endpoint-agent53.md). The present full-degree census has not yet finished; no negative conclusion for this branch follows from the benchmark alone.

## Exhaustive normalization

Let K=F_(3^8), with polynomial modulus X^8+X^3+2, and r of degree eight. The exact progression normal form in section 5 of the mixed-endpoint proof applies to every valid pair: S is a graph on P_4=span_F(1,r,r^2,r^3,r^4), and a shear makes f(1)=0. Its four differences delta_i=f(r^(i+1))-r f(r^i) form an r-splitting four-space. In particular delta_0!=0, so scale the second coordinate to f(r)=1. Thus the only unknowns are A=f(r^2), B=f(r^3), C=f(r^4), each ranging freely over all 6561 field elements.

Replacing r by any fractional linear transformation over F_3 changes D=F+Fr only by a nonzero scalar; it preserves the exact criterion. Applying a field Frobenius preserves all ranks. After either operation the progression normal form is available anew, so it suffices to search one r in each combined orbit. The checker enumerates all 6480 degree-eight elements (the complement of F_(3^4)) and marks all their PGL_2(3) x Frobenius transforms; 38 orbits result, represented in polynomial codes by

    3 9 12 15 33 36 39 42 45 48 81 90 93 96 99 102 105 120 123 132 144 147 156 159 261 273 279 303 312 315 336 348 375 378 423 771 888 1089

This covers every normalized candidate (38*6561^3), before the necessary pruning below. No assumption on S beyond the proven endpoint normal form is made.

## Exact quotient bitset pruning

Use the five columns s_k=(r^k,f(r^k)), k=0,...,4. The projective directions of F^5 are enumerated by the first nonzero ternary coordinate equal to one, ordered by largest nonzero index. There are 13 directions in the first three columns, 40 in the first four, and 121 total. For u in the first three, compute W_u=det(u,span(s_0,s_1,s_2))+r det(u,span(s_0,s_1,s_2)). Any valid candidate requires rank four, so failure for any of the 13 directions rejects A. A separate necessary check uses delta_0=1, delta_1=A-r and their r multiples, requiring rank four.

For each remaining A and each of the 13 directions, form the quotient K/W_u of F-dimension four. Its coordinates are computed by exact Gaussian elimination, followed by linear extension from the eight polynomial basis residues. The two determinant pairs for the last two columns, depending on B and C respectively, give two ordered pairs of quotient vectors. Full rank eight is equivalent to both pairs being independent and their two-dimensional spans being disjoint. The 130 two-spaces in F_3^4 are enumerated by their four projective points: for an independent pair a,b these are the lines of a,b,a+b,a-b. Two such spaces intersect nontrivially exactly when their four-element point sets intersect.

For each u precompute the two-space index for every B and C. For every projective line in F_3^4 store a 6561-bit mask of C whose two-space contains it, and separately the mask of C with independent pair. For a fixed B the allowed C mask is the latter with the union of the four line masks of B's span removed. This is exactly the disjointness condition, not a heuristic. Intersect the 13 masks. Reject B if its delta_2=B-rA fails the six-rank splitting condition; reject surviving C if delta_3=C-rB fails eight-rank splitting. These are necessary by the endpoint normal-form theorem. For every remaining B,C, check the 27 additional directions of the first four columns by literal determinant rank, and then the 81 remaining directions. In all cases a basis column with nonzero coefficient in u can be omitted from the determinant list since its image is an F-linear combination of the others. Therefore each rejection is a necessary-condition failure; a full survivor would be an exact representation.

[Exact C++ checker](../sims/progression8_53.cpp) compiled locally with g++ -O3 -march=native -fopenmp -std=c++17. Benchmark ratio index 0, r=3, A range [0,100): A=73, B=276086, C13=2327788, C40=0, full=0, tests=3363028. The result is only a benchmark, not a complete ratio orbit. The manual [matrix workflow](../../../.github/workflows/agent53-ternary-progression8.yml) runs all 38 independent orbits at a pinned source revision, read-only, aggregates all exact records and reports any witness. The full conclusion will be recorded only after all 38 complete.

No additional original count. Independent review and external priority confirmation pending.
