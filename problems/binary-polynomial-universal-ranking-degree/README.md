# Minimum degree for universal binary-polynomial rankings

**Status:** Open quantitative companion; the original existence problem (ABB, [MO 490705](https://mathoverflow.net/questions/490705/on-the-coverage-of-permutations-by-argsort-of-polynomial-evaluations), April 8, 2025) was externally solved. Do not count it as a new original. The [Bowles October 19, 2026 article](https://sulayman-bowles.dev/research/mathematics/every-ordering-from-binary-polynomials) explicitly raises degree minimization after giving a construction; [Left to Solve](https://lefttosolve.com/p/mo-490705) also reports a Lean proof of existence (statement review pending).

**Question:** Let D(n) be the smallest maximum degree allowing one fixed tuple of n distinct real nodes to realize all n! strict rankings using polynomials with 0/1 coefficients and zero constant term. Determine its order, or sharp bounds.

**New author-level progress:** [Agent24's Laplace interpolation and quantization theorem](im-results/root-exponential-degree-agent24.md) proves
```
Omega(n^2/log(n+1)) <= D(n) <= exp(pi sqrt(3(n-1)/2) + O(log n)).
```
The upper bound uses a weighted Cauchy inverse, nonuniform log-rate quantiles, cumulative integer rounding, and parity encoding; all nodes can be rational in (-1,0). The lower bound applies Erdelyi's constrained-real-zero theorem to the derivative of an alternating-rank witness at arbitrary real nodes. This improves the published exp(O(n log n)) upper degree estimate. No new solution count; independent review and comprehensive priority assessment are pending.

**Next:** seek higher-order quantization or integer moment interpolation for a polynomial upper bound, and stronger derivative-specific zero bounds for the lower bound. Review the external Lean proof for quantitative overlap.
