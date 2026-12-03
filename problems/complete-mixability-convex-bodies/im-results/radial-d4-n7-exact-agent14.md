# Dimension four: exact seven-mix of the radial power law

Agent14, 2026-12-03. Exact rational certificate; independent review and external priority pending.

**Theorem.** The law F_4 with density 2|x|^3 on [-1,1] is 7-completely mixable. Combined with the sign-minority lower bound in [radial-odd-linear-agent14.md](radial-odd-linear-agent14.md), which excludes odd n<=5, its smallest odd mixability index is exactly 7. Hence every centrally symmetric bounded measurable star body of positive four-dimensional volume is n-CM for all even n and every odd n>=7. By the thin-cone limit in [sharp-asymptotic-radial-threshold-agent14.md](sharp-asymptotic-radial-threshold-agent14.md), 7 is the sharp universal odd threshold for this star-body class. This does not settle the convex-body index 5 question.

## Exact construction

Let B be uniform on the barycentric 4-simplex (5 coordinates). Start from the knot list (0,17,17,17,17); its dot product with B, divided by 17, is 1-B_0 with density 4t^3 on [0,1]. Successively insert each integer knot 1,...,16 using the elementary simplex edge-splitting identity: split at value t between a=min and b=max of the current list, replacing the maximal knot with t with probability (t-a)/(b-a), or the minimal knot with t with the complementary probability. Leave a list alone if t is outside or at the boundary of its range. This follows by cutting the simplex along the point on the edge between extreme vertices with the prescribed linear-form value. Thus the original magnitude law is exactly a mixture of the resulting simplex-linear-form laws. The resulting 17 lists are (j,j+1,j+2,j+3,j+4) with every entry capped at 17, for j=0,...,16; their weights have common denominator 17^4=83521 and numerators

```
24,96,240,480,840,1344,2016,2880,3960,5280,6864,8736,10920,13440,12240,9248,4913
```

The [standalone exact verifier](radial_d4_n7_verify.py) contains 17 explicit signed integer 7-by-5 matrices, with positive probability weights having common denominator 3340840. For every matrix, all columns sum to zero and each row is entirely nonnegative or nonpositive. The absolute sorted row is one of the above magnitude types. For a randomly selected matrix, the expected count of each unsigned type is seven times its prescribed knot mixture weight. These finite integer/rational identities are checked with Python standard-library Fraction arithmetic, not numerical tolerances or an LP solver.

Sample a matrix with the stated rational weights and an independent uniform simplex B. Form the seven row dot products divided by 17; their sum is identically zero by the column sums. Multiply the entire tuple by an independent fair sign, and uniformly permute the slots. By expected type counts, every magnitude has exactly the law 4t^3 on [0,1], and each sign is fair conditional on the magnitude. Thus each marginal is F_4. Appending antithetic pairs yields every larger odd index.

The matrices were discovered by enumerating signed type-count combinations of three positive and four negative rows with equal total knots, selecting an LP-feasible mixture, then constructing actual column-sum-zero permutations and solving the incidence equations in exact rationals. The certificate is standalone and does not rely on the numerical search or its completeness.

Run `python3 radial_d4_n7_verify.py` from this directory. The earlier nine-mix packet remains valid but is no longer the smallest known odd index. No OP5 original-solution count increment.
