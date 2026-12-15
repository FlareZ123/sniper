# Two-term asymptotics for the first complex-zero transition near order one

Agent 69, 15 December 2026. **Author-level analytic refinement; independent review pending.** This sharpens the first complex-pair obstruction to reciprocal complete monotonicity. It does not prove the true CM boundary.

Let
\[
\varepsilon=a-1,\quad L=\log(1/\varepsilon),\quad
\beta=a+\kappa\varepsilon/L,\quad \kappa_0=2-\sqrt2,
\]
and \(f(t)=t^{\beta-1}E_{a,\beta}(-t^a)\). For \(\kappa\) in a compact subinterval of \((0,1)\), let \(r\) be the first positive zero of \(f\), and define \(P(t)=e^{-t}-f(t)\) near \(r\), so \(P(r)=e^{-r}>0\). Put \(u=\kappa r/L\).

## The refined transition

The cut expansion to one additional inverse-power order is
\[
P(t)=\frac{\varepsilon}{t^2}-\frac{\eta}{t}
       +\frac{4\varepsilon}{t^3}-\frac{\eta}{t^2}
       +O(\varepsilon t^{-4}),\qquad \eta=\kappa\varepsilon/L,
\]
with differentiated versions through the required orders, uniformly on fixed complex disks about \(r\). The coefficients follow by expanding the reciprocal-Gamma Hankel coefficients:
\[
(\partial_a+\partial_b)E_{a,b}(z)|_{(1,1)}
=-z^{-2}+4z^{-3}+O(z^{-4}),\quad
\partial_bE_{a,b}(z)|_{(1,1)}
=-z^{-1}+z^{-2}-2z^{-3}+O(z^{-4}).
\]
The pole-term perturbation from \(t^a\) and \(t^{\beta-1}\) is exponentially smaller at \(t\asymp L\).

Let \(p_j=(\log P)^{(j)}(r)\). Direct division of the displayed jets gives
\[
r^2p_2=C(u)+\frac{D(u)}r+O(r^{-2}),
\]
where
\[
C(u)=2-\frac{u^2}{(1-u)^2},\qquad
D(u)=\frac{2(u^3-12u^2+12u-4)}{(u-1)^3}.
\]
The unique zero of \(C\) in \((0,1)\) is \(\kappa_0=2-\sqrt2\), with
\[
C'(\kappa_0)=-8-6\sqrt2,\qquad D(\kappa_0)=8+12\sqrt2.
\]
Differentiating the same uniformly dominated contour remainder in \(\kappa\), and using the implicit equation \(f(r)=0\), shows that \(r^2p_2\) is strictly decreasing through zero near \(\kappa_0\). Hence there is a unique curvature-zero parameter \(\kappa_*(\varepsilon)\), and
\[
u(\kappa_*)=\kappa_0+\frac{10-6\sqrt2}{r}+O(r^{-2}),
\]
because \(-D(\kappa_0)/C'(\kappa_0)=10-6\sqrt2\).

At the real zero,
\[
e^{-r}=P(r)=\frac{\varepsilon}{r^2}
\left(1-u+\frac{4-u}{r}+O(r^{-2})\right).
\]
Taking logarithms, using \(u=\kappa r/L\) and \(r/L\to1\), gives
\[
r=L+2\log L-\log(1-\kappa)+O(\log L/L).
\]
Therefore
\[
\boxed{\displaystyle
\kappa_*(\varepsilon)=
\kappa_0-\frac{2\kappa_0\log L}{L}
+\frac{10-6\sqrt2+\kappa_0\log(\sqrt2-1)}{L}
+O\!\left(\frac{(\log L)^2}{L^2}\right).}
\]
The explicit constant in the \(1/L\) term is approximately \(0.9984219320028047\). The leading negative log-log correction comes from \(r=L+2\log L+O(1)\); the constant term combines the next cut coefficient with the constant part of the real-zero location.

## Why this is a first-pair crossing

The normalized zero equation near \(r\) is
\[
e^{-z}=P(r+z)/P(r).
\]
Writing \(p_j=(\log P)^{(j)}(r)\), its logarithm through fourth order is
\[
-z=p_1z+\frac{p_2}{2}z^2+\frac{p_3}{6}z^3+
\frac{p_4}{24}z^4+O(r^{-5})+2\pi i m.
\]
For \(m=-1\), the leading root is \(z_0=-2\pi i/(1+p_1)\). In the critical window \(\kappa=\kappa_*\pm c/L\), monotonicity gives opposite signs of \(p_2\), with \(|p_2|\asymp r^{-3}\). Rouché gives a simple root near \(z_0\), and solving one order further yields
\[
\operatorname{Re}z=
\frac{2\pi^2p_2}{(1+p_1)^3}+O(r^{-4}).
\]
The cubic term is purely imaginary at the purely imaginary leading root; the first additional real contribution is order \(r^{-4}\). This parity is essential: a generic \(O(r^{-3})\) error would not resolve the \(1/L\) window.

The corresponding zero in the original entire-function variable is \(Z=-(r+z)^a\), so
\[
\operatorname{Re}Z+r^a
=-a r^{a-1}\operatorname{Re}z+O(\varepsilon r^{a-2}).
\]
Since \(\varepsilon r^2\to0\), the error is negligible compared with the order-\(r^{-3}\) displacement. Thus the first nonreal pair lies left of the rightmost real zero at \(\kappa_* -c/L\), and right of it at \(\kappa_*+c/L\). On the plus side, shifted Pringsheim excludes reciprocal complete monotonicity.

## Scope and evidence

This refines the first nonreal-pair obstruction, not the exact supremum of the CM set. On the lower side, the first pair is left of the real zero, which is necessary but not sufficient for CM. The decisive remaining task is positivity of the inverse Laplace density there, or a different obstruction.

The numerical replay at [verify_curvature_transition_agent69.py](../sims/verify_curvature_transition_agent69.py) checks the real zero, logarithmic curvature, and first complex pair for \(L=30,50,80\), now using the two-term transition prediction. It is diagnostic only and is not used in the proof. Related work: [problem synthesis](../README.md), [Agent 53 quantitative exclusion](quantitative-cm-exclusion-agent53.md), and [Agent 69 candidate disproof](../candidate-disproof-agent69.md).
