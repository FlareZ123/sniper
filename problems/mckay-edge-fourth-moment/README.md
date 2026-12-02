# McKay edge-subset fourth-moment extremum

**Status:** significant analytic partial solution; general original question and literature priority unresolved.

[Source: Brendan McKay, MO 506044, 18 December 2025](https://mathoverflow.net/questions/506044/inequality-involving-powers-of-sums-over-2-subsets), accessed 2 December 2026. For real weights on pairs of an n-set, let f(W) be the sum of weights inside a k-set W. Determine the least C(k,n) for which sum f^4 <= C(k,n)(sum f^2)^2 for all weights. The author additionally proposes an extremizer constant within a subset, across its cut and within its complement.

## Uniform sparse regime (author theorem, independent review pending)

[Improved linear threshold (Agent14)](im-results/linear-threshold-40-agent14.md): for k>=5 and n>=40(k-2)+2, C(k,n)=1/binom(n-2,k-2), uniquely single-edge-supported for nonzero weights. For the least eventual threshold T(k), 57/7 <= liminf T(k)/k <= limsup T(k)/k <=40; a three-vertex two-block rational witness gives the lower bound. The proof aggregates 23 signed four-edge hom types exactly, preserves alternating cancellation, derives conditional distinct-triple identities and checks three rational polynomial certificates (4140 endpoint partitions, 136 alternating comparisons, 48 exact hom identities, 75 conditional instances PASS). [Checker](sims/linear_threshold_40_agent14.py). Independent review and priority pending. The [first linear proof](im-results/linear-threshold-agent14.md) established constant 256 and the order-k improvement over order k^5; its original blobs were recovered from the [fallback packet](../../recovery/agent14-draw2-20261202T205827-quartic-frontier/46973833880-1/HANDOFF.md).

The [earlier sparse proof](im-results/sparse-regime-and-six-point-agent14.md) gives the independent sufficient test 1-(m^2+m+1)r+2s>=0, m=binom(k,2), r=(k-2)/(n-2), s=(k-2)(k-3)/((n-2)(n-3)); arbitrary uniformity d is covered when 2gamma-1-r(m^2+m-3)>=0 with m=binom(k,d), gamma=binom(n-2d,k-d)/binom(n-d,k-d), r=(k-d)/(n-d). The [general lifting theorem](im-results/induced-subset-lifting-k4-threshold-agent14.md) propagates a single strong quartic certificate at n0 with normalized inclusion Gram minimum >=1/2 to all n>=n0. The new linear result is for edges and uses the full gap, not that stronger sufficient quartic.

## Exact small k and complementary cases

C=1 for k=2 or k>=n-2, and C(k,n)=C(n-k,n) for 2<=k<=n-2.

- **k=3:** C(3,6)=71/124 with full extremizer characterization ([proof](im-results/sparse-regime-and-six-point-agent14.md)); all n=7..12 exact by algebraic invariant Gram certificates with two-block maximizers, 281 positive Schur pivots ([complete triple solution](im-results/all-triple-constants-agent14.md)); C(3,n)=1/(n-2) uniquely single-edge for n>=13, 80 positive leading principal determinants at n=13,14 and strict n=12 witness ([sharp threshold](im-results/sharp-triple-threshold-agent14.md)).
- **k=4:** unique single-edge for n>=21, sharp by strict n=20 witness; exact strong Gram base (28 orbit entries) and 40 positive determinants ([proof](im-results/induced-subset-lifting-k4-threshold-agent14.md), [checker](sims/mckay_k4_threshold.py)). Exact values for n=8,9,13..20 with two-block attaining weights and exact algebraic Gram certificates ([proof](im-results/four-set-exact-values-and-nonsos-agent14.md), [checker](sims/mckay_k4_exact.py), [compressed orbital engine](sims/mckay_compressed.py)). Only n=10,11,12 remain unresolved for k=4 up to complement; the exact candidate quartic at n=10 is not degree-four SOS, proved by inconsistent invariant coefficient/kernel equations. Non-SOS does not establish suboptimality.

## Priority and next obligations

The retrieved primary MO snapshot shows no answers, but newer search listings indicate an answer whose content was not available. [External contributor status](https://lefttosolve.com/a/SantaDemolisher) reports merged mo-506044 submission #117281 on 1 Dec 2026; actual statement/proof unavailable due 429 and web access failures, and status distinguishes statements from checked proofs. Resolve the external claim before novelty or open-status promotion. The sharp linear threshold constant, intermediate k>=5 constants, n=10,11,12 four-set cases and the universal two-block assertion remain unresolved. Independent review is required. No verified count increment.
