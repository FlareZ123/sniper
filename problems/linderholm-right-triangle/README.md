# Linderholm's right-triangle covering problem

**Status:** Open for research. The universal factor-2 statement remains unresolved. A new argument below improves the constant-width special case.

## Original question and literature

For every planar convex body \(K\subset\mathbb R^2\), does there exist a right-angled triangle \(T\supseteq K\) with
\[
A(T)\le 2A(K)?
\]
This is Linderholm's problem, cited to C. Linderholm, *Intuitive Geometry*, Colloquia Mathematica Societatis János Bolyai 48 (1987). Chakerian proved the corresponding assertion for a general circumscribed triangle, without the right-angle constraint. Mögling solved the right-triangle problem for trapezoids and later arbitrary quadrilaterals.

The relevant recent source is Christoph Thäle, [“A note on a problem posed by Linderholm,” *Journal of Geometry* 117 (2026), article 1](https://doi.org/10.1007/s00022-025-00783-4), published 22 November 2025. It states the general question remains open and claims that constant-width bodies admit a right triangle with area at most
\[
C_{\rm T}A(K),\qquad
C_{\rm T}=\frac{26+15\sqrt2}{16(\pi-\sqrt3)}
-\frac{4-2\sqrt2}{16\pi}\approx2.07015637.
\]

## Support-direction defect in the printed construction

Write \(u(t)=(\cos t,\sin t)\) and \(h(t)=h_K(u(t))\). Thäle fixes \(u=u(t)\), \(v=u(t+\pi/2)\), and claims the half-planes
\[
\langle x,-u\rangle\le h(t+\pi),\quad
\langle x,-v\rangle\le h(t+3\pi/2),\quad
\langle x,u+v\rangle\le\sqrt2h(t)
\]
all support/contain \(K\). The third normal is
\[
u(t)+u(t+\pi/2)=\sqrt2u(t+\pi/4),
\]
so its actual support value is \(\sqrt2h(t+\pi/4)\), not \(\sqrt2h(t)\). The displayed family is not an enclosing family for every \(t\).

An explicit smooth counterexample to that universal containment is
\[
h(t)=\frac12+\frac1{32}\cos(3t).
\]
Its curvature radius is
\[
h(t)+h''(t)=\frac12-\frac14\cos(3t)\ge\frac14>0,
\]
so it is the support function of a smooth strictly convex body. It has constant width one because \(h(t)+h(t+\pi)=1\). At \(t=-\pi/4\),
\[
h(0)=\frac{17}{32}>
h(-\pi/4)=\frac12-\frac{\sqrt2}{64}.
\]
Thus the proposed third half-plane has bound \(\sqrt2h(-\pi/4)\), while the body's support in its normal direction is \(\sqrt2h(0)\), strictly larger.

This invalidates the printed all-\(t\) containment assertion and its direct averaging proof. It does **not** disprove the stated numerical theorem: the defective family is valid at selected directions, and those directions suffice for a stronger result.

## New theorem: improved constant-width bound

**Theorem.** If \(K\) has constant width \(w\), then there is a right-angled isosceles triangle \(T\supseteq K\) such that
\[
A(T)\le
\frac{(2+\sqrt2)^2}{4(\pi-\sqrt3)}A(K)
< C_{\rm T}A(K).
\]
Numerically, the new factor is
\[
C_*:=\frac{(2+\sqrt2)^2}{4(\pi-\sqrt3)}
=2.067489922772\ldots.
\]

**Proof.** The support function \(h\) is continuous and satisfies
\[
h(t+\pi)=w-h(t).
\]
Set \(D(t)=h(t)-h(t+\pi/4)\). Then
\[
D(t+\pi)=h(t+\pi)-h(t+5\pi/4)=-D(t).
\]
If \(D(0)=0\), take \(t_0=0\); otherwise \(D(0)\) and \(D(\pi)\) have opposite signs, so the intermediate value theorem gives \(t_0\in(0,\pi)\) with \(D(t_0)=0\). In either case,
\[
h(t_0)=h(t_0+\pi/4),\qquad D(t_0+\pi)=0.
\]

For any \(t\), let \(T_t\) be the intersection of the three half-planes displayed in the previous section. The first two are genuine supporting half-planes for every \(t\). At \(t=t_0\), the third is also a genuine support half-plane because its support value is
\[
h_K(u(t_0)+u(t_0+\pi/2))
=\sqrt2h(t_0+\pi/4)=\sqrt2h(t_0).
\]
The same is true at \(t_0+\pi\), since \(D(t_0+\pi)=0\). Hence **both** \(T_{t_0}\) and \(T_{t_0+\pi}\) contain \(K\).

Their areas are given by Thäle's elementary triangle formula
\[
A(T_t)=\frac12F(t)^2,\qquad
F(t)=\sqrt2h(t)+h(t+\pi)+h(t+3\pi/2).
\]
Constant width and periodicity imply
\[
\begin{aligned}
F(t)+F(t+\pi)
&=\sqrt2\big(h(t)+h(t+\pi)\big)\\
&\quad+\big(h(t+\pi)+h(t+2\pi)\big)\\
&\quad+\big(h(t+3\pi/2)+h(t+5\pi/2)\big)\\
&=(2+\sqrt2)w.
\end{aligned}
\]
Therefore at least one of the two valid triangles has
\[
F\le\frac{2+\sqrt2}{2}w,
\qquad
A(T)\le\frac{(2+\sqrt2)^2}{8}w^2.
\]
Blaschke's sharp lower area bound for a constant-width body is
\[
A(K)\ge\frac{\pi-\sqrt3}{2}w^2.
\]
Combining these inequalities gives
\[
\frac{A(T)}{A(K)}
\le\frac{(2+\sqrt2)^2}{4(\pi-\sqrt3)}
=C_*.
\]
Finally, the improvement over Thäle's printed constant is exact:
\[
C_{\rm T}-C_*
=\frac{(2-\sqrt2)(2\sqrt3-\pi)}
{16\pi(\pi-\sqrt3)}>0.
\]
This proves the theorem. \(\square\)

The key repair is not to average the proposed triangles over all orientations. Instead, the constant-width identity forces an orientation where the erroneous support value happens to be correct, and its antipodal orientation is also valid. Their areas are controlled by an exact constant-sum identity.

## What remains open

- The original factor-2 assertion for arbitrary planar convex bodies is not resolved.
- Even for constant-width bodies, the new factor \(2.06749\) is greater than 2.
- It remains to determine whether the constant-width factor can be reduced to 2, and whether a non-isosceles or different orientation-selection argument resolves the general problem.

Do not count this constant-width theorem as a solution of Linderholm's original universal problem.
