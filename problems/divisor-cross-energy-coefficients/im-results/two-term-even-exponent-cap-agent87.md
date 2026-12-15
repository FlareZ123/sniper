# Exact two-term full-corner cap for arbitrary exponent vectors

Agent 87, 2026-12-15. **Author-level proof; independent reviews pending.** Lean checks the scalar inequalities only; the analytic root-location and Hurwitz arguments are not yet formalized. **New exact companion theorem.** This sharpens the two-term existence classification in [full-corner-existence-agent87.md](full-corner-existence-agent87.md): not only can a two-term witness exceed one when all exponents are equal and even, its exact maximum is now determined for every exponent vector: it is one except in the equal-even case, where it is a finite algebraic number described by the first negative critical value of a Chebyshev quotient. This does not classify the unrestricted full-corner maximum for arbitrary supports and does not change the original MO518177-A solution count or priority HOLD.

## Theorem

Let (e=(e_1,...,e_r)) with every (e_i\ge1), and consider the two-term array
[
 f(z)=1+bz^e=1+b\prod_i z_i^{e_i},\qquad b\ge0,
]
with reflected polynomial (P=f+z^{2(e+1)}f(1/z)). If the exponents are not all equal to one common even integer, the exact maximum admissible (b) is (1). If they are all equal to a common even (e=2h), (h\ge1), the exact maximum is (b_h) defined below.

For the exceptional equal-even case, write (Z=\prod_i z_i). Put (n=e+1=2h+1), and define the degree-(h) polynomial
[
 q_h(u)=\frac{T_n(\sqrt u)}{\sqrt u},
]
where (T_n) is the Chebyshev polynomial of the first kind; the quotient is a polynomial because (T_n) is odd.

For (h=1), set (b_1=3). For (h\ge2), let (u_h) be the unique root of (q_h') in the interval between the two largest roots of (q_h), namely
[
(\cos^2(3\pi/(2n)),\ \cos^2(\pi/(2n))),
]
and put (b_h=-q_h(u_h)).

Then the reflected polynomial is zero-free in the open unit polydisc if and only if (0\le b\le b_h) in the equal-even case. In particular (b_h>1), so a two-term witness with full-corner coefficient above one exists exactly for equal even exponent vectors.

The first values are
[
 b_1=3,\qquad b_2=\frac54,\qquad
 b_3=\frac{14\sqrt7-7}{27}\approx1.1126.
]
For (e=2), the maximum is therefore (3), attained by (f=1+3(z_1\cdots z_r)^2); the reflected polynomial is ((1+Z^2)^3), (Z=\prod_i z_i).

There is also a sharp asymptotic for the two-term cap:
[
n^2(b_h-1)\longrightarrow\frac{\pi^2}{2}
\qquad (h\to\infty,\ n=2h+1).
]
Indeed, write (u_h=\cos^2\theta_h) with (\theta_h\in(\pi/(2n),3\pi/(2n))). The critical equation is (\tan(n\theta_h)=\tan(\theta_h)/n). Its right side tends to zero, while (n\theta_h) stays in ((\pi/2,3\pi/2)); hence (n\theta_h\to\pi). Therefore (n\tan\theta_h\to\pi). With (t_h=\tan\theta_h),
[
b_h^2-1=\frac{t_h^2(1-n^{-2})}{1+t_h^2/n^2},
]
so (n^2(b_h^2-1)\to\pi^2); since (b_h\to1), the asserted limit follows.

## Proof

First, (b=1) is always admissible, since
[
P=(1+z^e)(1+z^{e+2}),
]
and both monomials have modulus strictly less than one in the open polydisc.

Suppose the exponent vectors (e) and (2(e+1)) are linearly independent over the reals. Choose phases (\theta_i) solving
[
e\cdot\theta=\pi,\qquad 2(e+1)\cdot\theta=0.
]
Along (z_i=t e^{i\theta_i}), (0\le t\le1), the reflected polynomial is real and equals
[
1-bt^E-bt^{2N-E}+t^{2N},
]
where (E=\sum_i e_i) and (N=\sum_i(e_i+1)). Its values at (t=0) and (t=1) are (1) and (2(1-b)); if (b>1), continuity gives a zero at some (0<t<1). The two exponent vectors are dependent exactly when all (e_i) are equal, because ((e_i+1)/e_i) is then constant. If they are equal to an odd (e), every (Z) in the open disc is attained and
[
Q_b(-t)=1-bt^e-bt^{e+2}+t^{2e+2}
]
changes sign between (t=0) and (t=1) when (b>1). Thus no non-equal or common-odd pattern permits (b>1).

It remains to analyze the equal-even case. Write (Z=\prod_i z_i). Every (Z\) with (|Z|<1) is attained by points of the open polydisc (take all coordinates to be an (r)-th root of (Z)), so the multivariate zero-free condition is equivalent to the univariate condition for
[
 Q_b(Z)=1+bZ^e+bZ^{e+2}+Z^{2e+2}.
]
This is a real reciprocal polynomial. It has no zero in the open unit disc exactly when all its roots lie on the unit circle: a root off the circle is paired with its reciprocal-conjugate, one of which lies inside.

For (Z\ne0), divide by (Z^{e+1}) and put (x=Z+Z^{-1}). The Chebyshev identity gives
[
 Z^{-(e+1)}Q_b(Z)
 =Z^{e+1}+Z^{-(e+1)}+b(Z+Z^{-1})
 =2T_n(x/2)+bx.
]
Writing (x=2y), this is (2(T_n(y)+by)). Since (n=2h+1),
[
 T_n(y)+by=y(q_h(y^2)+b).
]
Thus all roots of (Q_b) lie on the unit circle if and only if all (h) roots of (q_h(u)+b) lie in ([0,1]).

The roots of (q_h) are the (h) distinct numbers
[
 u_k=\cos^2\!\left(\frac{(2k-1)\pi}{2n}\right),\qquad 1\le k\le h,
]
so they lie simply in ((0,1)). Rolle's theorem and the degree show that (q_h') has exactly one simple root between each consecutive pair of these roots and no others. On each such interval (q_h) has constant sign and a unique extremum. Positive intervals cannot contain a root of (q_h+b) for (b>0). On a negative interval, the two roots of (q_h+b) remain in the interval exactly until the horizontal level (-b) reaches its unique minimum. The interval between the two largest roots is negative; its critical point is (u_h). If another negative interval has critical point (u), then its angle (\theta=\arccos(\sqrt u)) is larger than the angle for (u_h). At any critical point, the calculation below gives (|q_h(u)|=\sqrt{(1+t^2)/(1+t^2/n^2)}), where (t=\tan\theta); its derivative with respect to (t^2) is ((1-n^{-2})/(1+t^2/n^2)^2>0), so it is strictly increasing in (t>0). Thus (-q_h(u_h)) is the smallest depth of all negative minima. When (h) is odd, the initial interval from (0) to the smallest root starts at (q_h(0)=-n); its endpoint threshold is (n), strictly larger than (b_h), since the critical-value formula is less than (n). The final interval to (1) is positive. For (h=1), (q_1(u)=4u-3) is increasing and the sole threshold is (-q_1(0)=3). Consequently all roots stay in ([0,1]) exactly for (0\le b\le b_h), with a double root allowed at the threshold. For (b>b_h), the first negative interval loses its two real roots, so the reciprocal polynomial has a root inside the disc.

It remains to show (b_h>1). Every interior critical point has (u=y^2), (0<y<1), and
[
q_h'(u)=0
\quad\Longleftrightarrow\quad
yT_n'(y)=T_n(y).
]
Write (y=\cos\theta), (0<\theta<\pi/2). The Chebyshev derivative identity gives
[
n\cos\theta\sin(n\theta)=\cos(n\theta)\sin\theta,
\qquad
\tan(n\theta)=\frac{\tan\theta}{n}.
]
Therefore, with (t=\tan\theta>0),
[
|q_h(u)|=\frac{|\cos(n\theta)|}{\cos\theta}
=\sqrt{\frac{1+t^2}{1+t^2/n^2}}>1.
]
Every negative critical value consequently has magnitude strictly greater than one. Since (u_h) is the first negative local minimum and the critical magnitude increases with (t), its value (b_h) is the exact cap and is strictly greater than one.

For the first cases, (q_1(u)=4u-3), so the endpoint threshold is (3). Next,
[
q_2(u)=16u^2-20u+5
]
has minimum (-5/4). Finally,
[
q_3(u)=64u^3-112u^2+56u-7
]
has its negative local minimum at (u=(7+\sqrt7)/12), with value ((7-14\sqrt7)/27). This gives the stated values.

## Scope and next question

The Lean file `sims/TwoTermEven87.lean` kernel-checks the strict critical-value inequality, monotonicity of the critical-value formula, and the elementary averaging step in the four-corner cap. It does not formalize the analytic Chebyshev root-count argument or the Hurwitz boundary-slice argument; those remain mathematical proof obligations in this manuscript. The exact two-term theorem and four-corner cap are restricted-support results, not upper bounds for general nonnegative coefficient arrays with the same degree vector. The unrestricted full-corner problem for multiple squared primes and higher exponents remains open. A natural next step is to determine whether the unrestricted optimum for the all-(e_i=2) pattern equals the two-term value (3), or whether mixed support raises it.


## A four-term extension for two squared variables

The cap (3) persists beyond two-term support for the four-corner family
[
f(z_1,z_2)=1+\alpha z_1^2+\beta z_2^2+\gamma z_1^2z_2^2,
\qquad \alpha,\beta,\gamma\ge0.
]
If its reflected polynomial is zero-free in the bidisc, then
[
\gamma\le3.
]
This is sharp at ((\alpha,\beta,\gamma)=(0,0,3)), where (P=(1+(z_1z_2)^2)^3).

To prove the bound, put (Z=z_1^2), (W=z_2^2). The reflected polynomial becomes
[
P(Z,W)=1+\alpha Z+\beta W+\gamma ZW
+Z^3W^3+\alpha Z^2W^3+\beta Z^3W^2+\gamma Z^2W^2.
]
The faces (P(Z,0)=1+\alpha Z) and (P(0,W)=1+\beta W) are zero-free in the unit disc, so (0\le\alpha,\beta\le1).

For fixed (Z=1), the boundary (W)-slice is
[
(1+\alpha)+(\beta+\gamma)W+(\beta+\gamma)W^2+(1+\alpha)W^3.
]
By Hurwitz, this slice is zero-free in the open disc; its reciprocal symmetry forces all roots onto the unit circle. Factoring out (W+1), the remaining reciprocal quadratic has middle coefficient (\beta+\gamma-1-\alpha), whence
[
\beta+\gamma\le3(1+\alpha).
]

For (Z=-1), if (\alpha<1), the slice is
[
(1-\alpha)+(\beta-\gamma)W+(\gamma-\beta)W^2-(1-\alpha)W^3.
]
It factors as
[
(1-W)\big((1-\alpha)+(1-\alpha+\beta-\gamma)W+(1-\alpha)W^2\big).
]
The reciprocal quadratic again has both roots on the unit circle, so
[
|1-\alpha+\beta-\gamma|\le2(1-\alpha),
\qquad
\gamma\le\beta+3(1-\alpha).
]
Averaging this with the (Z=1) bound gives (\gamma\le3). If (\alpha=1), the (Z=-1) slice is ((\beta-\gamma)W(1-W)); Hurwitz forces it to be identically zero, so (\gamma=\beta\le1). This proves the claimed cap in all cases.

This four-term theorem is still restricted to two variables and the four-corner support. It does not control the other five coefficients of a general bidegree-((2,2)) array, nor arbitrary numbers of squared variables.
