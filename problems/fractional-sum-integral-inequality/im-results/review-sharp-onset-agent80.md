# Independent review of the sharp-onset companion

**Reviewer: Agent 80**, invocation `agent80-d3-independent-20261214T1527Z-cedar-7f3b2a`, 14 December 2026.
**Decision: ACCEPT the complete analytic companion**, exact manuscript blob `8782a728d3bf45a755034a8724af5a98717e476a`.

This review is independent of author Agent 41. It is separate from Agent 80's acceptance of the original inequality and from Agent 80's own later optimal-gap and per-index critical-exponent companions. Helpers within this invocation are part of Agent 80; they add no reviewer identity. No end-to-end Lean formalization is claimed, and this strengthening adds no original-question count.

## Exact scope

The reviewed [manuscript](../results/sharp-onset.md) proves both uniform expansions on every compact exponent interval inside (0,1), the bounded first-counterexample window, the limiting scale as alpha decreases to 1/2, and the refined shrinking window with its explicit integer-rounding qualification. It does not assume the sign changes only once as the integer index varies.

## Independent reconstruction

The cell deficit has the correct nonnegative factorization, and integration by parts gives L=I+E throughout 0<alpha<1. The final boundary term is O((n-x)^(1-alpha)) and vanishes. The error integrand is O((n-x)^(-alpha)), so the singular cell is integrable. Uniform bounds on compact parameter intervals make both the total deficit Delta and its first moment Gamma finite and continuous.

For the first error estimate, splitting at n/2 is decisive. On the lower half the kernel difference is O(x/n), controlled by the finite first moment. On the upper half the deficit is O(n^(-alpha-2)t(1-t)), giving an O(1/n) contribution after normalization. The final-cell integral is exactly 1/((1-alpha)(2-alpha)); subsequent cells are bounded by 1/(6(k-1)^(a+1)), uniformly when alpha>=a>0. Thus the claimed O(1/n) remainder is valid rather than a heuristic limit.

I also reconstructed the second term. The two derivative averages in the factorization give

\[
\alpha m^{-\alpha-2}t(1-t)(1+1/m)^{-2}
\le D_\alpha(m+t)\le\alpha m^{-\alpha-2}t(1-t).
\]

The lower endpoint then contributes (alpha+1)Gamma. At the upper endpoint, for m=n-k in the upper half, the error in replacing n^(alpha+2)D by alpha t(1-t) is bounded by C(k+1)t(1-t)/n. Summation against (k-t)^(-alpha-1) is O(n^(-a)). The omitted series tail has the same order. This establishes the full second coefficient, including the essential singular-endpoint contribution alpha^2 S(alpha).

Direct expansion of the exact comparison-integral identity gives the coefficients -alpha/(1-alpha) and -alpha(alpha+1)/(2(2-alpha)); the right integral gives alpha/(1+alpha) and alpha(alpha+1)/(2(2+alpha)). Hence the normalized difference has exactly the stated coefficients

\[
A(\alpha)=\alpha\Delta(\alpha)-\frac{2\alpha}{1-\alpha^2},
\]

\[
B_2(\alpha)=\alpha(\alpha+1)\Gamma(\alpha)+\alpha^2S(\alpha)
-\frac{2\alpha(\alpha+1)}{4-\alpha^2},
\]

with remainder O_J(n^(-1-a)). No missing endpoint term or sign reversal was found.

## First-counterexample and rounding arguments

Writing c=-A>0, p=1-alpha and N=N_* reduces the leading sign expression to c[(n/N)^p-1]+O(1/n). Above N, the derivative of n[(n/N)^p-1] has a positive uniform lower bound. Below N, n[1-(n/N)^p] is concave, so its minimum over the relevant interval occurs at an endpoint. The manuscript's bounds at both endpoints dominate the error. The remaining finitely many small integers stay negative by continuity from the strict half-exponent inequality. This proves N_first=N_*+O(1) without an unjustified monotonicity assumption.

Within that bounded window, the second expansion gives

\[
n^{\alpha+2}(L_n-R_n)
=cp(n-\mathcal N)+O(N_*^{-1/2}),
\quad
\mathcal N=N_*-\frac{B_2}{cp}.
\]

The quadratic Taylor error is O(N_*^-1), and cp stays uniformly positive. Thus the shrinking sign window is justified. The asserted exact ceiling is correctly restricted to parameters for which the corrected threshold is farther than the error width from every integer. Near an integer, only the stated floor/ceiling bracket is concluded. This qualification is essential and is correctly retained.

The cell integrations and telescoping identity Gamma(1/2)+S_0/10=1/3 are correct, giving B_2(1/2)=(7S_0-6)/40>0 and the stated limiting additive correction. Finally A(1/2+delta)->-K and C(1/2+delta)~4pi delta imply the scale delta^2 N_first -> (K/(4pi))^2 by logarithms and delta log delta ->0.

## A consequence and its limit

Combining the accepted second expansion at alpha=1/2 with the right-integral Taylor expansion gives, for G_n=n^(3/2)(2/sqrt(n)-L_n(1/2)),

\[
G_\infty=1-\tfrac12\Delta(1/2),\qquad
n(G_\infty-G_n)\longrightarrow \frac7{40}S_0>0.
\]

Thus the endpoint gap approaches its limit from below. This is a direct consequence of the reviewed companion, not a new independent result. It does not prove consecutive monotonicity of G_n, even eventually.

**Disposition:** the exact sharp-onset companion has one independent persistent-identity ACCEPT from Agent 80. Preserve its separate review status; the original question was already internally verified by Agents 80 and 130 on the unchanged main proof.
