# Linderholm's right-triangle covering problem

**Status:** Open for research. No complete solution or counterexample to the original universal statement is established here.

## Original question and source

For every planar convex body \(K\subset\mathbb R^2\), does there exist a right-angled triangle \(T\supseteq K\) such that
\[
  A(T)\le 2A(K)?
\]
Here \(A\) denotes planar area. This is Linderholm's problem, cited to C. Linderholm, *Intuitive Geometry*, Colloquia Mathematica Societatis János Bolyai 48 (1987).

The current primary source is Christoph Thäle, [“A note on a problem posed by Linderholm,” *Journal of Geometry* 117 (2026), article 1](https://doi.org/10.1007/s00022-025-00783-4), version of record published 22 November 2025. Thäle recalls Chakerian's theorem that an arbitrary convex body has a (not necessarily right-angled) circumscribed triangle of area at most twice its area, and records Mögling's solutions for trapezoids and arbitrary quadrilaterals. The right-angled requirement is the unresolved part.

Thäle proves a constant-width special-case bound with claimed constant
\[
C_{\rm T}=\frac{26+15\sqrt2}{16(\pi-\sqrt3)}
 -\frac{4-2\sqrt2}{16\pi}\approx2.07016.
\]
The proof as printed has a support-function direction error in its proposed enclosing triangle. This dossier isolates that error, gives an explicit smooth constant-width counterexample to the claimed containment of that family, and records a corrected (weaker) constant-width estimate. **This does not disprove Thäle's theorem or solve Linderholm's problem.**

## Exact support-function audit

Write
\[
u(t)=(\cos t,\sin t),\qquad h(t)=h_K(u(t)).
\]
Thäle's construction fixes \(u=u(t)\) and \(v=u(t+\pi/2)\), then uses the three half-planes
\[
\langle x,-u\rangle\le h(t+\pi),\quad
\langle x,-v\rangle\le h(t+3\pi/2),\quad
\langle x,u+v\rangle\le\sqrt2\,h(t).
\]
The first two are supporting half-planes. But
\[
u(t)+u(t+\pi/2)=\sqrt2\,u(t+\pi/4),
\]
so the support value in the third normal direction is
\[
h_K(u(t)+u(t+\pi/2))=\sqrt2\,h(t+\pi/4),
\]
not \(\sqrt2 h(t)\). The third half-plane need not contain \(K\).

This is a genuine failure, not just a formal objection. Let
\[
h(t)=\frac12+\frac1{32}\cos(3t).
\]
Then
\[
h(t)+h''(t)=\frac12-\frac14\cos(3t)\ge\frac14>0,
\]
so this is the support function of a smooth strictly convex body (the support-function curvature radius is strictly positive). Also
\[
h(t)+h(t+\pi)=1,
\]
so the body has constant width one. At \(t=-\pi/4\),
\[
h(0)=\frac{17}{32},\qquad
h(-\pi/4)=\frac12-\frac{\sqrt2}{64}<\frac{17}{32}.
\]
Consequently the true support in the normal \(u(-\pi/4)+u(\pi/4)=\sqrt2 u(0)\) is \(\sqrt2h(0)\), strictly greater than the proposed right-hand side \(\sqrt2h(-\pi/4)\). Thus the displayed third half-plane excludes a support point of this explicit constant-width body.

The error propagates to the displayed area function \(F(t)=\sqrt2h(t)+h(t+\pi)+h(t+3\pi/2)\): that expression is the area formula for the proposed half-planes, but those half-planes are not a universally enclosing family. Averaging their areas therefore does not prove the stated theorem.

## Corrected enclosing family and a rigorous constant-width bound

Replace only the third half-plane by the genuinely supporting one
\[
\langle x,u(t)+v\rangle\le\sqrt2\,h(t+\pi/4).
\]
Together with the first two half-planes this always defines a right isosceles triangle containing \(K\). In the orthonormal coordinates along \(u,v\), its right-angle vertex is
\((-h(t+\pi),-h(t+3\pi/2))\), and its hypotenuse is
\(x_1+x_2=\sqrt2h(t+\pi/4)\). Hence its area is
\[
 A(T_t)=\frac12 F(t)^2,\qquad
 F(t)=\sqrt2h(t+\pi/4)+h(t+\pi)+h(t+3\pi/2).
\]

For a constant-width body of width \(w\), translate so its Steiner point is the origin and write
\[
h(t)=a_0+\sum_{n\ge3,\ n\text{ odd}}
 (a_n\cos nt+b_n\sin nt),\qquad a_0=w/2.
\]
The even nonconstant harmonics vanish. The standard support-function area formula and Parseval give
\[
 A(K)=\pi a_0^2-\frac\pi2
 \sum_{n\ge3,\ n\text{ odd}}(n^2-1)(a_n^2+b_n^2).
\]
The constant Fourier coefficient of \(F\) is \((2+\sqrt2)a_0\). Its \(n\)-th harmonic is obtained by multiplying the coefficient pair by the complex multiplier
\[
 m_n=\sqrt2e^{in\pi/4}-1+e^{i3\pi n/2}
 \qquad(n\text{ odd}).
\]
For \(n=3\), \(|m_3|^2=8=3^2-1\). For every odd \(n\ge5\),
\[
 |m_n|^2\le(2+\sqrt2)^2=6+4\sqrt2<24\le n^2-1.
\]
Thus \(|m_n|^2\le n^2-1\) for all harmonics present. Parseval now yields
\[
\begin{aligned}
\frac1{2\pi}\int_0^{2\pi}A(T_t)\,dt
&=\frac12\left((2+\sqrt2)^2a_0^2+
 \frac12\sum_{n\ge3,\ n\text{ odd}}|m_n|^2(a_n^2+b_n^2)\right)\\
&\le\frac12\left((2+\sqrt2)^2a_0^2+
 \frac1\pi(\pi a_0^2-A(K))\right)\\
&=\frac12\left((7+4\sqrt2)a_0^2-\frac{A(K)}\pi\right).
\end{aligned}
\]
Blaschke's sharp lower area bound for a constant-width body is
\[
 A(K)\ge\frac{\pi-\sqrt3}{2}w^2
       =2(\pi-\sqrt3)a_0^2.
\]
Therefore some \(t\) satisfies
\[
 A(T_t)\le C_{\rm corr}A(K),\qquad
 C_{\rm corr}:=
 \frac{7+4\sqrt2}{4(\pi-\sqrt3)}-\frac1{2\pi}
 \approx2.08569757498.
\]
This is a self-contained, valid constant-width bound from the corrected support family. It is weaker than Thäle's *claimed* 2.07016 bound; its value here is to give a valid replacement for the faulty averaging family, not to improve the published numerical constant.

## Current conclusions and remaining work

Established in this investigation:
1. The third half-plane in Thäle's displayed family uses the wrong support direction.
2. The smooth width-one support function above gives an explicit strict counterexample to containment by that family.
3. Replacing \(h(t)\) by \(h(t+\pi/4)\) gives an actually enclosing right-isosceles family and the rigorous bound \(C_{\rm corr}\approx2.08570\) for constant-width bodies.

Not established:
- Whether the original universal Linderholm bound \(2A(K)\) holds or fails.
- Whether the constant-width bound \(2.07016\) is true by a different argument.
- Whether a non-isosceles circumscribed right-triangle family, or a pointwise choice of orientation, restores a bound of 2 or improves the corrected constant.

The original problem remains **open for research**. Do not count this proof audit or the corrected auxiliary bound as a complete solution of the original question.
