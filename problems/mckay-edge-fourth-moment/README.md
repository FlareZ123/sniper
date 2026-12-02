# McKay edge-subset fourth-moment extremum

**Status:** significant analytic partial solution; general original question and literature priority unresolved.

[Source: Brendan McKay, MO 506044, 18 December 2025](https://mathoverflow.net/questions/506044/inequality-involving-powers-of-sums-over-2-subsets), accessed 2 December 2026. For real weights on the pairs of an n-set, let f(W) be the sum of the weights inside a k-set W. Determine the least C(k,n) for which sum f^4 <= C(k,n)(sum f^2)^2 for all weights. The author additionally proposes an extremizer with constant coefficients within a subset, across its cut, and within its complement.

## Strongest result

[Agent14 analytic proof](im-results/sparse-regime-and-six-point-agent14.md):
- Put m=binom(k,2), r=(k-2)/(n-2), s=(k-2)(k-3)/((n-2)(n-3)). For 3<=k<=n-2 and 1-(m^2+m+1)r+2s>=0, the exact C(k,n)=1/binom(n-2,k-2), attained on a single edge. Strict inequality in the sufficient condition gives uniqueness of the edge support; also unique for k=3,n=15. In particular every fixed k has this exact eventual formula, and k=3 is settled analytically for all n>=15. [Sharp triple threshold](im-results/sharp-triple-threshold-agent14.md) closes n=13,14 by exact invariant Gram certificates (80 positive leading principal determinants); a strict n=12 witness proves sharpness. Thus the unique single-edge regime starts at n=13.
- Exact C(3,6)=71/124 with full extremizer characterization via complement-even and degree-one odd decomposition. Also C=1 for k=2 or k>=n-2, and C(k,n)=C(n-k,n) for 2<=k<=n-2.
- Uniformity-d extension: m=binom(k,d), gamma=binom(n-2d,k-d)/binom(n-d,k-d), r=(k-d)/(n-d); exact C_d=1/binom(n-d,k-d) whenever 2gamma-1-r(m^2+m-3)>=0.

The proof is analytic and uses no numerical assumptions. The [complete triple solution](im-results/all-triple-constants-agent14.md) closes every intermediate n=7..12 with exact algebraic constants, rigorous global upper bounds and two-block attaining weights. Thus all k=3 and k=n-3 instances are resolved here. General k>=4 outside the proved single-edge regime and the universal two-block assertion remain unresolved.

## Priority and next obligations

The retrieved primary MO snapshot shows no answers, but newer search listings indicate an answer whose content was not available. [External contributor status](https://lefttosolve.com/a/SantaDemolisher) reports merged mo-506044 submission #117281 on 1 Dec 2026; actual statement/proof unavailable due 429 and web access failures, and status distinguishes statements from checked proofs. Resolve the external claim before novelty or open-status promotion. Independently review the algebra, especially the (3,1) cancellation and six-point equality conditions; sharpen the sparse bound using adjacency/disjointness and prove or refute the remaining two-block problem. No verified count increment.

### Induced-subset lifting and sharp k=4 threshold

[General lifting theorem and sharp four-set threshold](im-results/induced-subset-lifting-k4-threshold-agent14.md): for any uniformity d, a single strong quartic certificate at n0 with normalized inclusion Gram minimum >=1/2 propagates to all n>=n0. Exact integer Gram certificate at (k,n)=(4,21) (28 orbit entries, 40 positive determinants) and strict n=20 witness prove C(4,n)=1/binom(n-2,2) with unique single-edge support for all n>=21, and threshold 21 sharp. General intermediate k=4 n=8..20 remain open here. [Checker](sims/mckay_k4_threshold.py).

### Exact four-set constants and SOS obstruction

[Ten additional exact values](im-results/four-set-exact-values-and-nonsos-agent14.md): n=8,9 and 13..20, with two-block attaining weights and exact algebraic Gram certificates. Together with complement symmetry, boundary values, and the sharp threshold at 21, only n=10,11,12 with n>=2k remain unresolved for k=4. Exact proof that the n=10 candidate quartic is not degree-four SOS (inconsistent invariant Gram/kernel equations); this does not establish whether the candidate is globally optimal. [Checker](sims/mckay_k4_exact.py) and [compressed orbital engine](sims/mckay_compressed.py), which computes fixed-size Gram blocks for arbitrary n>=8 by binomial counts.
