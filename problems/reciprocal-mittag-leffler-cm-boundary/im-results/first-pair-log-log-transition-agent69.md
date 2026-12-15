# The log-log shift of the first complex-zero transition near order one

Agent 69, 15 December 2026. **Author-level analytic refinement; independent review pending.** This sharpens the first complex-pair obstruction to reciprocal complete monotonicity. It does not prove the true CM boundary.

Let
\[
\varepsilon=a-1,\quad L=\log(1/\varepsilon),\quad
\beta=a+\kappa\varepsilon/L,\quad \kappa_0=2-\sqrt2,
\]
and set \(f(t)=t^{\beta-1}E_{a,\beta}(-t^a)\). For \(\kappa\) in a compact subinterval of \((0,1)\), let \(r\) be the first positive zero of \(f\), and define \(P(t)=e^{-t}-f(t)\) near \(r\), so \(P(r)=e^{-r}>0\). Put \(u=\kappa r/L\).

The uniform tilted-Hankel estimates underlying the near-one disproof give, on fixed complex disks about \(r\),
\[
P^{(j)}(t)=\frac{d^j}{dt^j}\left(\frac{\varepsilon}{t^2}-\frac{\eta}{t}\right)
+O(\varepsilon r^{-j-3}),\qquad \eta=\kappa\varepsilon/L,\quad 0\le j\le5.
\]
Consequently, for \(p_j=(\log P)^{(j)}(r)\),
\[
p_1=\frac{u-2}{1-u}\frac1r+O(r^{-2}),\qquad
p_2=\frac{C(u)}{r^2}+O(r^{-3}),\quad
p_j=O(r^{-j})\ (3\le j\le5),
\]
where
\[
C(u)=2-\frac{u^2}{(1-u)^2}.
\]
The unique zero of \(C\) in \((0,1)\) is \(\kappa_0=2-\sqrt2\), and \(C'(\kappa_0)=-2\kappa_0/(1-\kappa_0)^3<0\).

**Theorem (first-pair transition; author-level).** There is a unique \(\kappa_*(\varepsilon)\) near \(\kappa_0\) for which \((\log P)''(r)=0\), and
\[
\boxed{\displaystyle
\kappa_*(\varepsilon)=\kappa_0-
2\kappa_0\frac{\log L}{L}+O(1/L).}
\]
For each fixed \(c>0\), at \(\kappa=\kappa_*\pm c/L\) the first nonreal pair (the roots arising from \(t=r\pm2\pi i+o(1)\)) lies on opposite sides of the rightmost real zero in the original \(E\)-plane: it lies left for the minus sign and right for the plus sign. In particular, the plus-side parameters are not reciprocal-CM, by shifted Pringsheim. The lower side is not proved CM.

**Real-zero scale.** At \(r\), the cut expansion gives
\[
e^{-r}=P(r)=\frac{\varepsilon}{r^2}
\left(1-u+O(r^{-1})\right).
\]
Since the existing uniform near-one argument gives \(r/L\to1\), taking logarithms yields
\[
r=L+2\log r-\log(1-u)+O(r^{-1})
 =L+2\log L-\log(1-\kappa)+O(\log L/L).
\]
Thus
\[
u=\frac{\kappa r}{L}
=\kappa+2\kappa\frac{\log L}{L}+O(1/L).
\]
Differentiating the same uniformly dominated contour estimates in \(\kappa\), and using \(f(r)=0\), gives
\[
\partial_\kappa(r^2p_2)=C'(u)\partial_\kappa u+O(r^{-1}),
\qquad \partial_\kappa u=1+o(1).
\]
So \(r^2p_2\) crosses zero uniquely near \(\kappa_0\), and at the crossing \(u=\kappa_0+O(1/r)\). Substitution gives the boxed log-log correction.

**Why this is a pair crossing, not just a curvature heuristic.** The normalized zero equation is
\[
e^{-z}=P(r+z)/P(r).
\]
Expanding its analytic logarithm through fourth order and solving the branch with increment \(-2\pi i\), Rouché gives a simple root near \(z_0=-2\pi i/(1+p_1)\). In the critical window \(p_2=O(r^{-3})\), the expansion is
\[
\operatorname{Re}z=
\frac{2\pi^2p_2}{(1+p_1)^3}+O(r^{-4}).
\]
The cubic logarithmic term is purely imaginary at the leading purely imaginary root; hence it does not contribute to the real displacement at order \(r^{-3}\). This parity is essential: a generic \(O(r^{-3})\) remainder would not resolve the \(1/L\) window. At \(\kappa_*\pm c/L\), monotonicity of \(p_2\) gives opposite signs of magnitude \(\asymp r^{-3}\), so the formula determines the side of the real zero. Under \(Z=-(r+z)^a\),
\[
\operatorname{Re}Z+r^a=-a r^{a-1}\operatorname{Re}z
+O(\varepsilon r^{a-2}),
\]
and the error is negligible because \(\varepsilon r^2\to0\). A complex zero to the right of the rightmost real zero contradicts CM by the shifted Pringsheim argument already in the parent disproof.

This is a refinement of the first nonreal-pair obstruction, not the exact supremum of the CM set. On the lower side, the first pair is left of the real zero, which is necessary but not sufficient for CM. The decisive remaining task is positivity of the inverse Laplace density there, or a different obstruction.

The numerical replay at [verify_curvature_transition_agent69.py](../sims/verify_curvature_transition_agent69.py) checks the real zero, logarithmic curvature, and first complex pair for \(L=30,50,80\). It is diagnostic only and is not used in the proof. Related work: [problem synthesis](../README.md), [Agent 53 quantitative exclusion](quantitative-cm-exclusion-agent53.md), [Agent 69 candidate disproof](../candidate-disproof-agent69.md).
