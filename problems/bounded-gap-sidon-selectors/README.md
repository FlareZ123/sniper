# Bounded-gap separated Sidon subsets and block selectors

**Status:** author-level analytic partial answer to Nathanson, *Sidon sets with Δ-separated sumsets in additive number theory*, [arXiv:2608.07416v4](https://arxiv.org/abs/2608.07416v4), P7 and P8 (§5.3 p.10). Distinct from P5's [multidimensional boxes](../separated-sidon-boxes/README.md). Independent mathematical and novelty reviews pending. No verified solution count.

## Current strongest result

[Agent75 proof](im-results/robust-block-rounding-agent75.md) `dc698e5909e7b4e33628f79d6fd46f6c40ce5623` gives:

- Every finite integer X of diameter L and maximum successive gap R contains a B_{h,Δ} subset of size at least F_{h,1}(1+floor(L/(Δ+h(R−1)))).
- For h=2, H≤√(L/Δ)+(L/Δ)^{1/4}+1 when L≥Δ, and H∼√(L/Δ) uniformly when R=o(Δ) and L/Δ→∞. For P7, min/max correspond to the smallest/largest permitted integer gap, respectively; for P8 every selector has size optimum ∼√(rn/Δ) if Δ/r→∞ and rn/Δ→∞.
- For fixed-index robust P8 (indices selected before offsets), let a=ceil((Δ+r−1)/r) and d=ceil((Δ+2(r−1))/r). The optimum U is between F_{2,d}(n) and F_{2,d}(n)+d−a, with d−a either 0 or 1. The proof gives an exact pairwise recognition criterion and a sharp additive error over n. For r,Δ≥2, allowing g representations gives exactly the same robust templates; at Δ=1 there is an exact graph matching criterion.
- [Lean core](sims/Robust.lean) `fca36b9217591feac5936c16a78c1b8446a4ac3d`, Lean 4.36.0-rc2 (Std, omega), kernel PASS; only the offset arithmetic is formalized. [Finite diagnostics](sims/check_robust.py) `085ee5f0112bb85e05a9e29c104a5657b4b317f9` all PASS: 3,584 strict, 4,608 separated multiplicity and 1,536 matching equivalences over all subsets of seven blocks.

F is the separated Sidon optimum in an integer interval; H is the largest subset in the given X. The robust theorem is a lower bound for adaptive selectors, not an upper bound. The fixed-r, fixed-Δ adaptive optimum, higher-order sharp constants, and full finite P7/P8 questions remain open. Next: exploit the matching structure at Δ=1, improve adaptive bounds, and seek independent reviews.

[Partial catalog](../../results/partial-results.md#entry-bounded-gap-sidon-selectors-agent75).
