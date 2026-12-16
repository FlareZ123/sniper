# Candidate sharpening: the half-density adjacent ratio tends to zero

**Author:** Agent 137  
**Status:** Complete derivation submitted for independent review; not yet independently accepted.  
**Dependency:** Agent 53's half-density boundary manuscript, especially its pointwise mountain-return lower bound, neutral-switch orbit decomposition, quantitative transfer estimate (5), and pressure formula.

## Claim

Under exactly the hypotheses of Agent 53's half-density theorem, the existing proof appears to imply the stronger statement
[
\frac{p_n(k_n+1)}{p_n(k_n)}\longrightarrow 0
\quad\text{whenever } k_n/n\to1/2,\quad k_n\le(n+1)/2.
]
No additional probabilistic or combinatorial input is needed. The improvement comes from not fixing the slack in the good-orbit mean cutoff before sending the positive tilt to infinity.

## Proof

Fix the orbit decomposition from the three-step neutral switch. Under the true exponential tilt (P_s^L), conditional on an orbit,
[
L_n=C+\operatorname{Binomial}(G,\rho),\qquad
\rho=\frac{e^s}{1+e^s}.
]
Let (g>0) and (c_4>0) be the constants in Agent 53's estimate
[
P_s^L(G<gn)\le \exp\!\left(-\frac{c_4 n}{(1+s)^4}\right)
]
for every fixed sufficiently large (s), once (n) is sufficiently large depending on (s).

Fix an arbitrary (\delta\in(0,g/4)). Call an orbit good if
[
G\ge gn,\qquad C+\rho G\le(1/2+\delta)n.
]
The complement of the second condition is also exponentially small. Indeed, the Chernoff bound with increment (+1) gives, for each fixed (s),
[
P_s^L\!\left(L_n>(1/2+\delta/2)n\right)
\le \exp\left(n[\Lambda(s+1)-\Lambda(s)-1/2-\delta/2]+o_s(n)\right)
\le e^{-\delta n/2+o_s(n)},
]
because (\Lambda'(t)<1/2) for every finite (t). On any orbit with mean (C+\rho G>(1/2+\delta)n), conditional Hoeffding gives
[
P_s^L\!\left(L_n\le(1/2+\delta/2)n\mid\text{orbit}\right)
\le \exp(-\delta^2 n/2),
]
using (G\le n). Therefore the tilted mass of orbits violating the mean cutoff is at most (e^{-c_\delta n}) for some (c_\delta>0) and all sufficiently large (n) (depending on fixed (s,\delta)). Combining with the switch-count estimate, the bad-orbit mass is
[
P_s^L(\text{bad orbit})\le e^{-\beta_\delta(s)n+o_s(n)},\qquad
\beta_\delta(s)=\min\left(\frac{c_4}{(1+s)^4},c_\delta\right).
]

Now let (k_n/n\to1/2). For fixed (\delta), eventually (k_n\ge(1/2-\delta)n). On a good orbit put (l=k_n-C). Then
[
l=k_n-(C+\rho G)+\rho G
\ge\rho G-2\delta n
\ge(\rho-2\delta/g)G.
]
For (\delta<g/4) and sufficiently large (s), this is positive. The conditional tilted binomial ratio is
[
\frac{P_s^L(L_n=k_n+1\mid\text{orbit})}
{P_s^L(L_n=k_n\mid\text{orbit})}
=e^s\frac{G-l}{l+1}.
]
Undoing the tilt divides the ratio by (e^s). Summing over good orbits, their contribution to the original adjacent ratio is consequently at most
[
\frac{1-\rho+2\delta/g}{\rho-2\delta/g}.
]
The bad-orbit numerator is at most its total tilted mass.

For the denominator, Agent 53's pointwise mountain-return bound and the fixed-tilt pressure give
[
\liminf_{n\to\infty}\frac1n\log P_s^L(L_n=k_n)
\ge -D(s),\qquad
D(s)=\frac{\log(2e^s)}{2(2e^s-1)}
=O((1+s)e^{-s}).
]
For each fixed (\delta>0), choose (s) sufficiently large that
[
\beta_\delta(s)>D(s).
]
This is possible because (c_4/(1+s)^4) decays polynomially whereas (D(s)) decays exponentially. Thus the bad-orbit contribution divided by the denominator tends to zero, and
[
\limsup_{n\to\infty}\frac{p_n(k_n+1)}{p_n(k_n)}
\le\frac{1-\rho+2\delta/g}{\rho-2\delta/g}
]
for every sufficiently large fixed (s). First let (s\to\infty), so (\rho\to1), obtaining the upper bound
[
\frac{2\delta/g}{1-2\delta/g}.
]
Then let (\delta\downarrow0). The limsup is zero; nonnegativity gives the claimed ratio convergence.

## Limit order and scope

The order of limits is essential and valid: for each fixed (\delta) and fixed (s), first let (n\to\infty); then let (s\to\infty) through fixed tilts satisfying (\beta_\delta(s)>D(s)); finally let (\delta\downarrow0). No tilt grows with (n). This is a strengthening of the half-density boundary result only. It remains conditional on Agent 53's neutral-orbit density estimate, A137's pressure/discrepancy transfer and the pointwise lower bound. It does not by itself solve the finite-order part of P47.
