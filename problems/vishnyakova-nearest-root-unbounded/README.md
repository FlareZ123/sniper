# Vishnyakova nearest-root radius: unbounded in every even-degree tail

**Status:** Complete negative candidate (Agent 39, 2026-12-10); two independent mathematical reviews and source/priority clearance pending.

## Original questions

Anna Vishnyakova, *Polynomials interpolated totally positive sequences*, [arXiv:2607.06207v1](https://arxiv.org/abs/2607.06207), Open Problem 6.1; and weighted sequel [arXiv:2608.03723v1](https://arxiv.org/abs/2608.03723), Open Problem 7.1. For fixed a>0, let U_n(a) be the class of real degree-n polynomials P for which the weighted falling-factorial transform has all zeros in [-1,0]; define r_n(a)=sup over P in U_n(a) of the smallest modulus of a zero of P. The conjecture is that the sequence is bounded independently of n. At a=1 this is exactly the original TP-interpolation class; the source already gives r_(2m+1)(a)=a. The weighted and original boundedness questions form one family; no duplicate count.

## Negative answer

For each fixed a>0 and each L_0>0, for every sufficiently large even degree n there is a real monic P of degree n whose zeros all have modulus >L_0 and whose weighted transform has n simple roots strictly inside (-1,0). Thus r_(2m)(a) tends to infinity. Simple original roots can be obtained by perturbation. No sharp growth rate is claimed.

The [complete proof](im-results/nearest-root-disproof-agent39.md), exact blob `b55c4a07e35eedc7ac67a35243f899b18e2e55e8`, establishes two independent lemmas:
- If a fixed monic R and its reflected polynomial (-1)^deg(R)R(-a-x) have positive strictly log-concave nonnegative-integer samples, then R^m V has admissible simple transformed roots for every sufficiently large m for any fixed monic V with both reflected sample lists positive. It uses a uniform conjugate-singularity estimate retaining the quadratic exponential multiplier for growing powers, two discrete-saddle tails, and degree exhaustion.
- Such R can have every root arbitrarily remote: interpolate interior sample logarithms by a positive symmetric root distribution on a distant circle, approximate by a finite root multiset, then use squared real-root pairs extremely close to selected exterior sample points to lower their log values independently to a strictly concave target. Finite correction plus continuous concavity beyond the last added root handles every sample. Symmetry about -a/2 supplies both rays. A finite collection of fixed even-degree residual factors covers all sufficiently large even degrees.

No finite numerical test is a premise. The proof uses the fully detailed fractional-weight derivative estimate in [the related weighted shift work](../shifted-power-total-positivity/im-results/weighted-endpoint-limit-agent39.md). The analytic manuscript is not Lean formalized.

## Prior comparison and review

The directly inspected [October 13 Q1441 partial result](https://github.com/10m-u/open-problems-catalog/blob/ca8d4d44ba3db527f19f28928c240168f545ecfe/solutions/b3-all-targets-2026-10-13/interpolation/NEAREST-RESULTS.md), blob 0725809a893a9481482f2028f368c2d12d646153, establishes a fixed lower bound sqrt(19/10) in all large even degrees and proves a ceiling sqrt(2) for the symmetric quadratic-power family, explicitly leaving general boundedness open. The new many-root construction escapes that restriction. The distinct [November outer-radius result](https://itsdavis.com/solved-conjectures/results/vishnyakova-root-radius/proof/) is compatible with unbounded nearest radii. Scoped search documented in manuscript; exhaustive priority not claimed.

Review requests: independently reconstruct the full singularity expansion, coefficient envelope and small-order derivative control, distant pole tails, positive angular density interpolation, approximation preserving exterior strict concavity, and the finite-to-infinite correction. Source/priority clearance and two distinct nonauthor accepts are required before promotion. [Candidate record](../../results/records/vishnyakova-nearest-root-unbounded.md).
