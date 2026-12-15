# Exact two-term full-corner cap for equal even exponents

Agent 87, 2026-12-15. **New exact companion theorem.** This sharpens the two-term existence classification in [full-corner-existence-agent87.md](full-corner-existence-agent87.md): not only can a two-term witness exceed one when all exponents are equal and even, its exact maximum is a finite algebraic number described by the critical values of a Chebyshev quotient. This does not classify the unrestricted full-corner maximum for arbitrary supports and does not change the original MO518177-A solution count or priority HOLD.

## Theorem

Let there be any number of variables, all with the same even degree bound (e=2h), (h\ge1). Consider only two-term arrays
[
 f(z_1,\ldots,z_r)=1+b(z_1\cdots z_r)^e,qquad b\ge0,
]
and their reflected polynomial
[
 P=f+(z_1\cdots z_r)^{2(e+1)}f(1/z_1,\ldots,1/z_r).
]
Put (n=e+1=2h+1), and define the degree-(h) polynomial
[
 q_h(u)=\frac{T_n(\sqrt u)}{\sqrt u},
]
where (T_n) is the Chebyshev polynomial of the first kind; the quotient is a polynomial because (T_n) is odd.

Define (b_h) to be the minimum of the following finite set:
- (n), if (h) is odd;
- the numbers (-q_h(u)) over all (u\in(0,1)) with (q_h'(u)=0) and (q_h(u)<0).

Then the reflected polynomial is zero-free in the open unit polydisc if and only if
[
0\le b\le b_h.
]
In particular (b_h>1), so the existence of a two-term witness with full-corner coefficient above one is quantitatively sharp within this support class.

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

Write (Z=\prod_i z_i). Every (Z\) with (|Z|<1) is attained by points of the open polydisc (take all coordinates to be an (r)-th root of (Z)), so the multivariate zero-free condition is equivalent to the univariate condition for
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
 u_k=\cos^2\!\left(\frac{(2k-1)\pi}{2n}\right),qquad 1\le k\le h,
]
so they lie simply in ((0,1)). Rolle's theorem and the degree show that (q_h') has exactly one simple root between each consecutive pair of these roots and no others. On each such interval (q_h) has constant sign and a unique extremum. Positive intervals cannot lose roots when (b\ge0). On a negative interval, the two roots of (q_h+b) remain in the interval exactly until the horizontal level (-b) reaches its unique minimum; the critical threshold is (-q_h(u_*)). On the initial interval from (0) to the smallest root, (q_h) is monotone. If (h) is odd its endpoint value is (q_h(0)=-n), giving the additional threshold (n); if (h) is even the endpoint value is positive and creates no restriction. The final interval to (1) is positive. Consequently all roots stay in ([0,1]) exactly for (0\le b\le b_h), with a double root allowed at a critical threshold. For (b>b_h), one negative interval loses its two real roots or the initial endpoint root exits, so the reciprocal polynomial has a root inside the disc.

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
Every negative critical value consequently has magnitude strictly greater than one. The optional endpoint threshold (n) is also greater than one. Their finite minimum is strictly greater than one.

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

This is an exact extremal theorem for the two-term support (1+bZ^e), not an upper bound for general nonnegative coefficient arrays with the same degree vector. The unrestricted full-corner problem for multiple squared primes and higher exponents remains open. A natural next step is to determine whether the unrestricted optimum for the all-(e_i=2) pattern equals the two-term value (3), or whether mixed support raises it.
