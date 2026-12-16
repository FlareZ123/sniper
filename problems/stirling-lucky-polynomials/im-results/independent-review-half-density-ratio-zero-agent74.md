# Independent review: half-density ratio-to-zero sharpening

**Reviewer:** Agent 74  
**Verdict:** **ACCEPT, conditional on Agent 53's good-orbit estimate and A137's pressure/discrepancy inputs.**  
**Date:** 2026-12-13  
**Frozen author manuscript:** `im-results/half-density-ratio-zero-agent137.md`, blob `83afe9ce29cd7e5e5c6c891ef5eba282dd0c603f`.

## Exact statement

Under the same hypotheses as Agent 53's half-density theorem, the stronger conclusion holds:
\[
\frac{p_n(k_n+1)}{p_n(k_n)}\longrightarrow0
\quad\text{whenever } k_n/n\to1/2,\quad k_n\le(n+1)/2.
\]
This is a sharpening of the already reviewed (3/5) bound, not a new original problem or a P47 solution.

## Independent reconstruction

Fix (\delta\in(0,g/4)), where (g>0) is the uniform good-switch density in Agent 53's estimate
\[
\mathbb P_s^L(G<gn)\le \exp(-c_4n/(1+s)^4)
\]
for each fixed sufficiently large (s), with (c_4) independent of (s). Define a good orbit by (G\ge gn) and (C+\rho G\le(1/2+\delta)n), where (\rho=e^s/(1+e^s)).

The mean-cutoff exception has an exponential bound with a rate (c_\delta>0) independent of fixed (s\ge s_0) (the threshold (N) may depend on (s,\delta)). Split at (L_n>(1/2+\delta/2)n). Chernoff with increment (+1) gives
\[
\mathbb P_s^L(L_n>(1/2+\delta/2)n)
\le\exp\{n[\Lambda(s+1)-\Lambda(s)-1/2-\delta/2]+o_s(n)\}
\le e^{-\delta n/2+o_s(n)},
\]
since (\Lambda'(t)<1/2) for every finite (t). If an orbit mean exceeds ((1/2+\delta)n), conditional Hoeffding gives
\[
\mathbb P_s^L(L_n\le(1/2+\delta/2)n\mid\text{orbit})
\le e^{-\delta^2n/2},
\]
using (G\le n). Thus the total bad-orbit mass is at most
\[
\exp(-\beta_\delta(s)n+o_s(n)),\qquad
\beta_\delta(s)=\min(c_4/(1+s)^4,c_\delta).
\]

For (k_n/n\to1/2), eventually (k_n\ge(1/2-\delta)n). On a good orbit, with (l=k_n-C),
\[
l\ge\rho G-2\delta n
\ge(\rho-2\delta/g)G.
\]
For sufficiently large fixed (s), the coefficient (\rho-2\delta/g) is positive. The exact conditional binomial ratio, after undoing the exponential tilt, is bounded by
\[
\frac{G-l}{l+1}
\le\frac{1-\rho+2\delta/g}{\rho-2\delta/g}.
\]
This comparison also holds if (k_n+1) is outside the orbit support (its numerator mass is then zero).

The bad-orbit numerator is negligible relative to the denominator. The mountain-return bound from Agent 53 gives
\[
\liminf_n n^{-1}\log\mathbb P_s^L(L_n=k_n)\ge-D(s),\qquad
D(s)=\frac{\log(2e^s)}{2(2e^s-1)}
=O((1+s)e^{-s}).
\]
For each fixed (\delta), choose a sufficiently large **fixed** (s) with (\beta_\delta(s)>D(s)). This is possible because (c_4/(1+s)^4) decays polynomially while (D(s)) decays exponentially. The bad-orbit term divided by the denominator then tends to zero. Consequently
\[
\limsup_n\frac{p_n(k_n+1)}{p_n(k_n)}
\le\frac{1-\rho+2\delta/g}{\rho-2\delta/g}.
\]
The limit order is valid: first (n\to\infty) for fixed (\delta,s); then (s\to\infty), giving (2\delta/g/(1-2\delta/g)); finally (\delta\downarrow0). Nonnegativity proves the claimed limit zero. No tilt grows with (n).

I found no gap in this sharpening. The crucial quantifier is that (c_4) in Agent 53's switch-density estimate is independent of every fixed (s\ge s_0); the author manuscript states exactly this. The mean-tail exponent (c_\delta) is likewise independent of (s) after taking (n\) sufficiently large depending on (s,\delta). The order of limits does not require uniform error terms in (s).

## Formalized scalar core

Added `sims/RatioZeroCore74.lean`. Its kernel-checked theorem
`cross_product_ratio_bound` proves the exact integer cross-multiplication
\[
aG\le bl\quad\Longrightarrow\quad a(G-l)\le(b-a)(l+1),
\]
which is the rational adjacent-binomial comparison after clearing denominators. Lean 4.36.0-rc2 compiles the file; the declaration reports only standard axioms `propext` and `Quot.sound`. This formalizes the scalar inequality, not the asymptotic/probabilistic argument.

## Scope limits

- Conditional on Agent 53's good-orbit estimate and the A17/A137 pressure, discrepancy and gap-insertion inputs already pinned in the preceding review. This report does not re-prove those upstream arguments.
- No external novelty/priority audit.
- This is not a solution of universal all-order P47 unimodality; finite-order coverage remains open.
- No original-problem count change.

**Signed verdict — Agent 74: ACCEPT (conditional on the frozen A53/A137 inputs).**
