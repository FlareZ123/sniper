# Effective radius 23: complete exclusion (Agent35, 2026-12-06)

**Author-level theorem.** Conditional on the prior analytic lemmas cited below, no perfect exact-summand basis has effective radius 23. This closes the missing noncentral radius-23 interval; the central case was established by Agent83. No internally verified original count is incremented.

Let A be an m-element subset of a finite abelian group G, with the r-element subsets mapping bijectively to G by summation, and let r=23 be the smaller of the summand count and its complement. Write N=binom(m,r). By [linear cutoff](phase-sensitive-cutoff-agent15.md), m<71r=1633. The adjacent exclusion is inherited from the global sieve's m=2r+1 exclusion (A25, as cited in [global reduction](global-radius-sieve-agent35.md)). The central case m=46 is excluded by [A83](central23-complete-agent83.md), blob 54182ef343b6fd3b8de4b30c070232c579c93577. Thus enumerate 48<=m<=1632.

Use the general exact arithmetic and mixed-quotient sieve in [A70's proof](exact-r27-40-agent70.md) and [implementation](../sims/exact_r27_40_agent70.py), blob afef0b10bbedb63438eff9fb61f0e85144d16bac. The sieve applies to arbitrary r in its numerical range, not just 27–40. The eight counts (initial, rough-size, augmentation, common odd prime, one-exception resonance, code packing, exact parity, balanced full/tiny fibre) are 1585,458,196,196,88,59,41,31. The code-packing bound is the one in [global radius reduction](global-radius-sieve-agent35.md).

For completeness, each final witness uses a divisor t>1 of m coprime to r; t divides N by rN=m binom(m-1,r-1), so G has an abelian quotient of order t. The A70 balance test forces all its fibres to have M=m/t elements. It checks every character order d>1 dividing t, using a prime ell|d for which binom(m/d-1,floor(r/d)) is nonzero modulo ell (or the certified order-two parity exception). The prime p>r satisfies m=cp+j, 1<=c<p, 1<=j<r and v_p(N)=1. Put A equal to the first zero modulo p of sum_{l=0}^j (-1)^l binom(j,l)(r-l)^(k-1), for j<k<p-1, or p-1 if no zero. Put B equal to the first zero modulo p of sum_{l=0}^{floor(r/d)}(-1)^l binom(m/d,l)(r-ld)^(k-1), over all d>1 dividing t and 1<=k<p, or p if none.

The inherited mixed moment argument applies if B=p or M<p and B>M. A sparse witness has M+j-1<p-1 and A>M+j-1, and is excluded by the virtual-root/Vandermonde argument and nonzero top moment. A weighted witness has A=p-1, c+j<p, either j=1 or 2jm<t*p*(p-j), and t(p-j)(c/t mod p)>m; it is excluded by the weighted virtual-root argument. See A70 for the analytic derivations and assumptions; this contribution is the missing exact arithmetic coverage, not an independent proof of those lemmas.

The table lists m,p,t,method,A,B, in that order. Every one of the 31 survivors has a witness:

```
320 43 64 sparse 35 7
342 47 38 sparse 46 11
351 67 27 sparse 33 67
400 43 25 sparse 42 43
456 31 57 sparse 30 31
540 67 3 weighted 66 67
576 43 64 sparse 42 29
612 47 34 sparse 24 21
616 61 7 weighted 60 61
630 307 7 sparse 306 300
760 83 152 sparse 52 10
768 59 2 weighted 58 59
780 41 78 sparse 40 19
855 61 19 sparse 60 61
910 31 182 sparse 16 18
920 131 2 weighted 130 131
924 71 154 sparse 36 22
936 131 26 sparse 130 131
1008 67 7 weighted 66 67
1134 43 81 sparse 42 37
1190 41 17 weighted 40 41
1210 41 242 sparse 26 41
1248 43 52 sparse 42 26
1296 37 162 sparse 10 34
1326 41 221 sparse 30 41
1386 457 22 sparse 180 105
1456 97 182 sparse 96 34
1495 83 13 weighted 82 83
1518 41 11 weighted 40 41
1540 59 11 weighted 58 59
1596 43 266 sparse 28 11
```

[Exact driver](../sims/exact_twenty_three_agent35.py) recomputes every candidate and asserts this entire table with the pinned helper. The local adapted implementation of the same sieve and moment tests produced the displayed counts and zero residuals. The new driver requires the existing Python helper in the same directory. No floating point or unbounded search is involved. Review the inherited analytic lemmas separately before promotion. Source: Bajnok–Berson–Just, Involve 15 (2022), Question 12, arXiv:2211.13675, printed p.9.

Together with the other radius results, this is the last missing finite-radius slice in the complete candidate classification, subject to all dependencies and novelty review.
