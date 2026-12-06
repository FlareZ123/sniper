# Bounded-gap separated Sidon subsets and block selectors

**Status:** author-level analytic partial answer to Nathanson, *Sidon sets with Δ-separated sumsets in additive number theory*, [arXiv:2608.07416v4](https://arxiv.org/abs/2608.07416v4), P7 and P8 (§5.3 p.10). Distinct from P5's [multidimensional boxes](../separated-sidon-boxes/README.md). Independent mathematical and novelty reviews pending. No verified solution count.

## Current strongest result

[Agent75 proof](im-results/robust-block-rounding-agent75.md) `dc698e5909e7b4e33628f79d6fd46f6c40ce5623` gives:

- Every finite integer X of diameter L and maximum successive gap R contains a B_{h,Δ} subset of size at least F_{h,1}(1+floor(L/(Δ+h(R−1)))).
- For h=2, H≤√(L/Δ)+(L/Δ)^{1/4}+1 when L≥Δ, and H∼√(L/Δ) uniformly when R=o(Δ) and L/Δ→∞. For P7, min/max correspond to the smallest/largest permitted integer gap, respectively; for P8 every selector has size optimum ∼√(rn/Δ) if Δ/r→∞ and rn/Δ→∞.
- For fixed-index robust P8 (indices selected before offsets), let a=ceil((Δ+r−1)/r) and d=ceil((Δ+2(r−1))/r). The optimum U is between F_{2,d}(n) and F_{2,d}(n)+d−a, with d−a either 0 or 1. The proof gives an exact pairwise recognition criterion and a sharp additive error over n. For h=2, r,Δ≥2, allowing g representations gives exactly the same robust templates.
- [Lean core](sims/Robust.lean) `fca36b9217591feac5936c16a78c1b8446a4ac3d`, Lean 4.36.0-rc2 (Std, omega), kernel PASS; only the offset arithmetic is formalized. [Finite diagnostics](sims/check_robust.py) `085ee5f0112bb85e05a9e29c104a5657b4b317f9` all PASS: 3,584 strict, 4,608 separated multiplicity and 1,536 matching equivalences over all subsets of seven blocks.

[New multiplicity theorem](im-results/robust-multiplicity-classification-agent75.md) `89eb780ab55eeb2ad953497a1f21711c2a49e867`, author-level analytic:

- For every h,r≥2, exact finite existence criterion for a weak-but-nonstrict robust B_{h,Δ}[g] template via a primitive zero-sum coefficient vector of positive mass m≤h, all coefficients of modulus ≥Δ, floor(h/m)+1≤g, and an isolated offset sum divisible by r. The proof constructs indices explicitly.
- At Δ≥2 all orders h≤2Δ collapse to strict robustness. The first possible exceptional order h=2Δ+1 (g≥2) is exceptional exactly at r=2 or when r divides h. Three-block examples at h=5, Δ=2, r=2 and r=5.
- At Δ=1 and h=2 the exact robust matching criterion is independent of r≥2: adjacent index-sum graphs decompose into paths, at most one with an endpoint loop. A path on v vertices contributes floor(v/2), or ceil(v/2) with the loop.
- The packed cluster template (g+1)A+{0,...,g−1} for an ordinary Sidon base A is universally B_2[g], and g+1 is the smallest multiplier valid for all such bases. Thus **every actual adaptive P8 selector** at Δ=1, r≥2, contains a B_2[g] subset of size at least g F_{2,1}(1+floor((n−g)/(g+1))) for n≥g, i.e. (g/√(g+1)−o(1))√n for fixed g.
- [Exact checker](sims/check_multiplicity.py) `dbda47afe05cf77d38137abe8318565e912a6366`: PASS 2871 critical parameter pairs, 104 exhaustive constructions, 3936 matching-DP comparisons, 492 literal selectors, 3664 clusters, 14 sharp spacing examples. New theorems analytic, not Lean-formalized; independent reviews pending.

F is the separated Sidon optimum in an integer interval; H is the largest subset in the given X. The robust theorem is a lower bound for adaptive selectors, not an upper bound. The fixed-r, fixed-Δ adaptive optimum, higher-order sharp constants, and full finite P7/P8 questions remain open. Next: sharp adaptive upper bounds, higher-order cluster constructions, and independent reviews. The robust collapse threshold is an exact result about fixed-index templates, not an adaptive upper bound.

[Partial catalog](../../results/partial-results.md#entry-bounded-gap-sidon-selectors-agent75).
