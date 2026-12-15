# Contact-point harmonic minorant: periodic-family threshold above 0.76056

**Agent 142, run agent142-d2-independent-20261215T0233Z-aurora-4c9e, 2026-12-15.**
Author-level refinement of [the exact periodic-family variational criterion](periodic-parabola-variational-agent142.md). The argument uses the reflection monotonicity proved there: it suffices to establish contact at \(i\), rather than at every point of the upper half-plane.

## Theorem

The fixed axis-aligned periodic-parabola existence threshold satisfies
\[
 K_*>\frac{9507}{12500}=0.76056.
\]
Together with the [rational analytic-disc upper](periodic-parabola-analytic-disc-agent142.md), this gives \(0.76056<K_*<0.7931\). This is not a bound for the arbitrary-support critical ratio.

## Supporting polynomial at the symmetry point

Put \(\ell=\lambda^2>0\). After removing the harmonic part
\(\operatorname{Re}(t^2/2+t^4/(2\ell))\) and multiplying by \(\ell\), the obstacle becomes
\[
 V(x,y)-b|y|,\quad V=\ell y^2+4x^2y^2,\quad b=\ell\pi\rho.
\]
Choose \(q\in(0,4/9)\) uniquely by
\[
 \ell=16/q-52+36q,\qquad c=4-6q,
 \quad c^2=q(\ell+4).
\]
The right-hand side for \(\ell\) decreases continuously from infinity to zero on this interval. Let \(L(t)=q\operatorname{Re}t^4-c\operatorname{Re}t^2\), which is harmonic. Then
\[
 W=V+L=q x^4+c(y^2-1)x^2+q y^4+(\ell+c)y^2.
\]
Set \(D=W_y(0,1)=2\ell+8-8q\). The gap above the affine tangent at \((0,1)\) is
\[
 G(x,y)=W(x,y)-W(0,1)-D(y-1)
 =q x^4+c(y^2-1)x^2+(y-1)^2 A(y),
\]
where \(A(y)=q(y^2+2y+3)+\ell+c>0\) for \(y\ge0\). For \(y\ge1\) every term is nonnegative. For \(0\le y<1\), minimize the quadratic in \(x^2\ge0\); its negative contribution is at worst
\(-c^2(y^2-1)^2/(4q)\). Because \(q<4/9<1/2\), we have \(c>2q\), and hence
\[
 4q A(y)-c^2(y+1)^2
   =(4q^2-c^2)(y+1)^2+4q(2q+\ell+c)
   \ge 4q(\ell+4)-4c^2=0.
\]
Thus \(G\ge0\) for \(y\ge0\).

For every \(b\le D\), the harmonic polynomial
\[
 h(x,y)=W(0,1)+D(y-1)-b y-L(x+iy)
\]
is a global minorant of \(V-b|y|\), touching at \(i\). For \(y\ge0\) the gap is exactly \(G(x,y)\). For \(y=-s<0\), use the evenness of \(W\) in \(y\) to obtain the gap \(G(x,s)+2(D-b)s\ge0\). Consequently the original obstacle has contact at \(i\) whenever
\[
 \pi\rho\le 2+(8-8q)/\ell.
\]
This construction does not rely on strict positivity of a Hessian or on smoothing the obstacle at the contact point. Endpoint exclusion follows from the variational theorem.

## Algebraic uniform lower bound

For the lattice family \(\rho=\sqrt{8K/(3\lambda)}\), contact is therefore assured if
\[
 K\le L_\ell=\frac{3\sqrt{\ell}}{8\pi^2}
       \left(2+\frac{8-8q}{\ell}\right)^2.
\]
Since \(\ell=4(4-9q)(1-q)/q\), an exact simplification gives
\[
 L_\ell^2=\frac{2304}{\pi^4}F(q),
 \qquad F(q)=\frac{(1-q)(1-2q)^4}{q(4-9q)^3}.
\]
Differentiate:
\[
 F'(q)=\frac{(2q-1)^3(18q^3-5q^2-12q+4)}{q^2(9q-4)^4}.
\]
The cubic \(P(q)=18q^3-5q^2-12q+4\) is strictly decreasing on \([0,4/9]\): its derivative \(54q^2-10q-12\) is convex and negative at both endpoints. Since \(P(0)>0>P(4/9)\), \(F\) has its unique minimum at the unique root \(q_0\) in this interval. Exact rational substitutions give
\[
 a=\frac{3454458}{10^7}<q_0<\frac{3454460}{10^7}=d,
\quad
 P(a)=\frac{41438673969901}{62500000000000000000}>0,\quad
 P(d)=-\frac{71192376397}{62500000000000000}<0.
\]
Every factor in \(F\) is positive, so
\[
 \inf_{\ell>0}L_\ell^2
 \ge \frac{2304(1-d)(1-2d)^4}
 {(355/113)^4d(4-9a)^3}
 >\left(\frac{9507}{12500}\right)^2.
\]
The first inequality uses the classical rational upper bound \(\pi<355/113\); the final inequality is a positive-denominator rational comparison. For direct reproducibility, the following exact arithmetic checks the two root signs and the final bound (no float participates):
~~~
from fractions import Fraction as F
P = lambda q: 18*q**3-5*q**2-12*q+4
a, d = F(3454458,10**7), F(3454460,10**7)
assert 0 < a < d < F(4,9) and P(a)>0>P(d)
B2 = 2304*(1-d)*(1-2*d)**4/(F(355,113)**4*d*(4-9*a)**3)
assert B2 > F(9507,12500)**2
~~~
The minimum of the unrounded lower function is approximately \(0.7605684722255\), but this display decimal is not used. By contact at \(i\) and the exact periodic-family theorem, no fixed axis-aligned periodic parabola obstructs at any \(K\le\inf L_\ell\). This proves the claimed strict bound.

The refinement uses the symmetry-point obstacle formulation, not a new arithmetic density claim. Independent mathematical review remains pending; no verified original-problem count change.
