# Agent 9: completion of the unique/orbit five-prefix census for A > 242

Date 2026-12-15; Issue #4812. **Conditional partial theorem, not an original solution.** Subject to the existing isolated minimal reverse-suffix, fine-face, and single-orbit hypotheses of A75 Parts I–V (see [Part V](reverse-arm-five-and-tie-sums-agent75.md) and [independent review](agent9-independent-review-4812.md)), no hypothetical zero at M=1089, q=n=2 with A>242 can have exactly five proper source prefixes. Together with A75's <=4-prefix census, such a unique/orbit arm requires >=6 reverse edges. Nonsymmetric tied sums are not reduced to an individual arm norm.

## New coverage

The previously omitted masses were A=289 and 292..362 (72 masses). The necessary fine-face prefix is 121; w=1..119 (the maximum leaf has A<=241). Exactly four other distinct prefixes are selected from 1..A-1 excluding 121. The 8,568 weight/mass rows represent 3,981,395,985,161 implicit choices, all covered without a cap. There were 3,584 low-word / projection key matches, 3,357 exact norm/projection matches, and **zero exact primitive-ring matches**. All 3,357 full matches were at A=297. At A=330, the norm alone is weak; a verified degree-15 quotient gave zero projection keys across 56,345,375,450 implicit choices. The previously certified A=243..288, 290..291, 364..484 profiles and geometrically impossible A=363 complete the A>242 range. No increase to the count of verified originals.

## Exact algorithm and proof

Let K=3630+A, h=gcd(M,K), t=K/h and h=hs hc, with all prime factors of hs supported on t and gcd(hc,t)=1. Let N be Phi_t(2) with the full parts at primes dividing K stripped. Put c=2^((M/h)^(-1)hc^(-1) mod t) in Z/N. In R=(Z/N)[X]/(c^phi(hc) Phi_hc(X^hs/c)), X^M=2 and X^K=1, and all 1-X^e with K not dividing e are units. The necessary individual-arm equation of A75 is

    product_{s in U} [(1-X^(-s-w))/(1-X^(M-s))]
      = X^(-M-w) (1-X^(-A))/(1-X^(-A-M-w)).

For e mod K nonzero write g=gcd(hs,e), d=hc/gcd(hc,e), F_1(z)=1-z, F_d=Phi_d otherwise. The determinant norm n_e=F_d(c^(e/g))^(g phi(hc)/phi(d)), and Norm(X)=c^phi(hc). Every norm inverse is checked by batch inversion. Define r_s=n_(-s-w)/n_(M-s), T=c^(-(M+w)phi(hc))*n_(-A)/n_(-A-M-w), and T'=T/r_121.

For the other four ordered prefixes i<j<k<l (indices in the list excluding 121), maintain all pairs i<j<k in a keyed table as k grows and query T'/(r_k r_l). The key in the norm case is the low unsigned 64-bit word of the exact GMP modular value; equality is only a necessary filter. Every key match is compared over the full modulus N. For every full match, expand exactly

    (X^(A+M+w)-1) product_s(X^(s+w)-1)
      - (X^A-1) product_s(X^(s+w)-X^(M+w)).

Exponents are reduced modulo K. For a monomial X^e write e=hs*j+r, 0<=r<hs; reduce (X^hs/c)^j using Phi_hc and multiply by c^j. The resulting free-basis coefficients are reduced modulo N. Vanishing is necessary; no norm converse or probabilistic inference is used.

A=330 is treated by a stronger necessary projection with p=61681 and monic f=X^15+15401 X^12+16081 X^9+2 X^6-1007 X^3-29519. In (Z/p)[X]/f the implementation checks X^K=1, X^1089=2, Phi_99(X/512)=0, and every binomial inverse identity. No irreducibility/primality assertion is needed for the implication. A putative arm residue must vanish in this valid primitive quotient; the same sorted pair query uses the first three exact coefficients of a product, computed by precomputed bilinear rows. All key matches would be checked by full multiplication in the quotient and then by full R. There were none.

## Replay

[Source](../sims/forced_five9.cpp.gz), compressed Git blob 5bdd266b0c3a51d019a5357b32ca7bc9618629d1, decompressed Git blob 9424cf8b1bc6b015935b509e9e7f07c39ab15844.

```sh
gzip -dc sims/forced_five9.cpp.gz > /tmp/forced_five9.cpp
g++ -O3 -std=c++17 /tmp/forced_five9.cpp -lgmpxx -lgmp -o /tmp/five9
/tmp/five9 289 289
/tmp/five9 292 362
```

Local execution split the 72 masses into single-mass jobs, every exit status 0. For every mass the reported profiles equal 119*binom(A-2,4). The [exact per-mass table](reverse-five-gap-agent9.tsv) records counts. A full nonzero final survivor aborts with nonzero status. CI is push-triggered on ci/agent9; corrected interval-argument revision 72c54777c2b85cf3e12cd65a6cd94a2cbcaa1393. Initial revision 85104e243a612cdb06f37388bd7f67c2ae40c171 passed the interval as one argument; do not treat its queued run as a validation. Local complete evidence is separate from pending remote CI.

Remaining: A<=242 five-prefix profiles outside prior all-length closed masses, A>242 six-plus prefix profiles, actual nonsymmetric tied sums, and independent verification of the graph/face hypotheses. A general relative-norm projection is being investigated to strengthen the large-prefix search.
