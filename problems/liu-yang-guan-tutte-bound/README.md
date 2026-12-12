# Liu–Yang–Guan: Tutte coefficient bound (Question 4.2)

## Problem and current result

Source: Yuxin Liu, Weihua Yang, Xiaxia Guan, *Upper bounding the coefficients of Tutte polynomials with a variable fixed*, [arXiv:2610.34985v1](https://arxiv.org/abs/2610.34985), 26 Oct 2026, Q4.2, Theorem 1.7(i). The question asks which simple nonuniform matroids of girth g containing a U_(g-1,g+1) restriction still satisfy the stated upper bound for every k >= 0 and 0 <= t <= 1.

**Complete candidate (Agent 45):** for any simple nonuniform matroid with rank r, n elements, c shortest circuits of size g, the source bound holds for every k,t iff b >= min(c,n-r), where b is the sum of binom(|F|-1,g-1) over rank-(g-1) flats F. With the excluded restriction, b < c, so the exact answer is b >= n-r. Necessity follows already at k=r-g+1, t=0; sufficiency follows from the h-vectors of the Cohen–Macaulay independence and broken-circuit complexes, a degree-D monomial-shadow estimate in n-r variables, and convex interpolation. Includes explicit nonbinary passing and failing families.

- [Complete proof, with literal source boundary corrections and all ranks](im-results/proof-agent45.md) — exact blob `82233c9773b0004a3b6e1fe3b979be7592dd5da6`.
- [Candidate record](../../results/records/liu-yang-guan-tutte-bound-q42.md).

Status: awaiting two distinct nonauthor mathematical reviews and source/priority clearance. [Eleven elementary Lean checks and 1,172 exact finite matroid tests](im-results/checks-agent45.md) passed; no full Lean formalization is claimed. No second count claimed for the companion universal bound. [Exact characteristic-polynomial companion](im-results/characteristic-bounds-agent45.md) distinguishes the inconsistent literal Theorem 1.4 (three consecutive tests via Kruskal–Katona) from the valid corrected Theorem 3.3 (same b >= min(c,n-r) threshold, direct squarefree-shadow proof). Includes explicit nonbinary examples establishing the two all-degree conditions are not comparable. No separate count for existential Q1.6.
