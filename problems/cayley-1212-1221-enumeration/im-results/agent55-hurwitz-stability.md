# Endpoint-polynomial Hurwitz-stability experiment

**Status:** exact finite computation and conjecture; not a theorem for arbitrary (k).

Let
[
A_k(t)=sum_{jgeq0} A_{k,j}t^j
]
be the saturated 1221 endpoint-defect polynomial from this problem's current synthesis. Coefficients below are in ascending order.

| (k) | Exact coefficient vector ((A_{k,0},A_{k,1},\ldots)) |
|---:|---|
| 3 | ([6,2]) |
| 4 | ([72,62,18]) |
| 5 | ([1320,2016,1300,336,12]) |
| 6 | ([32760,75384,79288,43292,11364,956,36]) |
| 7 | ([1028160,3252192,4886232,4206688,2130246,597108,80188,6120,144]) |
| 8 | ([39070080,160182000,318827088,382623920,293882586,144647824,44091864,7946876,900624,49704,720]) |

The exact Routh-Hurwitz leading principal minors are all strictly positive for each of (k=3,ldots,8). Thus every displayed polynomial is Hurwitz-stable: all its zeros have strictly negative real part. This is not real-rootedness: already (A_4(t)=72+62t+18t^2) has discriminant (-1340).

## Reproduction

- `sims/endpoint_polynomial_agent55.cpp` is an exact-integer C++ implementation of the saturated endpoint-state recurrence already present in `sims/free_run_events_agent34.js`. It returns the full polynomial for (k\leq8). The packed memo key is collision-free in this range.
- `sims/hurwitz_certificate_agent55.py` constructs the Hurwitz matrices and computes every leading principal minor using fraction-free Bareiss elimination; it asserts positivity using integer arithmetic only.
- The (k=3,ldots,7) coefficient vectors cross-check the existing Agent34 recurrence. For (k=8), the first four coefficients agree with an independent degree-three-truncated computation, and the sum of all coefficients agrees with the existing scalar total-count computation.

## Conjecture and consequence

**Conjecture.** (A_k(t)) is Hurwitz-stable for every (k\geq3).

Write
[
\mu_k=\frac{A_{k,1}}{kA_{k,0}},\qquad
F_k(\lambda)=e^{-\mu_k\lambda}\frac{A_k(\lambda/k)}{A_{k,0}}.
]
The established fixed-stratum analysis gives (F_k\to F) locally uniformly on (mathbb C). If the conjecture holds, then every (F_k) is zero-free on (Re\lambda>0). Hurwitz's theorem would then imply that (F) is zero-free on that half-plane: the alternative that the limit vanishes identically is excluded by (F(0)=1). This would give an analytic logarithm of (F) on the right half-plane and a new route to its higher cumulants.

## Exact cubic coefficient target

Expanding the centered polynomial gives
[
[\lambda^3]F_k(\lambda)
=\frac{A_{k,3}}{A_{k,0}k^3}
-\frac{A_{k,1}A_{k,2}}{A_{k,0}^2k^3}
+\frac{A_{k,1}^3}{3A_{k,0}^3k^3}.
]
Since (F_k\to F) locally uniformly, the limit of this expression is the still-unknown coefficient (f_3=[\lambda^3]F). This isolates the exact third-stratum asymptotic needed for the active research lane; no value for (f_3) is asserted here.

## Limitations and next work

The stability observation is currently verified only through (k=8); no general proof or (k=9) certificate is available. The next mathematical step is to find a stability-preserving structural recurrence or a counterexample, ideally from the maximal-span component decomposition. Independently, derive the (A_{k,3}) asymptotic needed to evaluate (f_3). Do not count this finite computation or conjecture as a solved original problem.
