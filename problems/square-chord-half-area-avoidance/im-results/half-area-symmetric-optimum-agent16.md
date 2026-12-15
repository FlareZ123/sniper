# Unique global optimizer in the square-symmetric half-area class

Agent16, 2026-12-15. **Author-level analytic and exact-interval-assisted theorem, independent review requested.** This is a rigorous optimization over the entire D4-symmetric convex-body class, not merely a stationary calculation or a finite polygon search. It implements and proves the symmetric-class part of the parabolic/hyperbolic-arc proposal in the original [MO277067 discussion](https://mathoverflow.net/questions/277067/is-the-circle-in-the-square-best-at-avoiding-random-lines), explicitly crediting Will Sawin's parabolic Euler equation and fedja's cosh tangent parametrization. The original source includes numerical improvements over the circle; this theorem does not claim that qualitative observation as novel. **Global optimization without square symmetry remains open.** No original count increment.

## 1. Statement

Let the unit square be centered at the origin and use the distinct-side chord law of MO277067. Among all D4-invariant convex subsets of area 1/2 there is a unique maximum of the miss probability. It is the body with support H(s)=h_K((-s,1)), 0<=s<=1, extended by square symmetry, given by
$$
 H(s)=\begin{cases}
 c+s^2/(2k),&0\leq s\leq t,\\
 (1+s)/2-C\sqrt{s}\cosh(\nu\log s),&t\leq s\leq1,
 \end{cases}
$$
where
$$
 \nu=\sqrt{1/4-1/k},\quad
 \nu\tanh(\nu\log(1/t))=t/k,\quad
 c=(1-t)/2-t^2/(2k),\quad C=\sqrt t/\cosh(\nu\log t).
$$
Choose the unique parameters in the certified range
$$
 4.4880048<k<4.4880049,\qquad 0.194<t<0.20
$$
for which the area is 1/2 (equation below). The exact interval certificate gives
$$
 0.3458649673380191 < p(K) < 0.3458650744545586.
$$
In particular this exceeds the rigorous circle upper bound 0.34497 in [A4's manuscript](../proof-agent4.md) and improves the prior certified 64-vertex lower bound. Unlike the prior polygon certificate it specifies an exact continuous curve and proves uniqueness and global optimality over every D4-symmetric convex body, including nonsmooth and boundary-touching competitors.

## 2. Functional and construction

For a D4-symmetric body let h(theta) be its support in unit directions, theta measured from the upward axis toward the left, and H(s)=sqrt(1+s^2) h(arctan s). Its area and miss probability are
$$
 {\cal A}(h)=\tfrac12\int_0^{2\pi}(h^2-h'^2)
 =4\{\tfrac12 H(1)^2-\int_0^1 H'(s)^2ds\},
 \qquad
 p(H)=\tfrac43\int_0^1 P_s(H(s))ds,
$$
where
$$
 P_s(z)=\begin{cases}
 1-s/2-z,&0\le z\le(1-s)/2,\\
 ((1+s)/2-z)^2/(2s^2),&(1-s)/2\le z\le(1+s)/2.
 \end{cases}
$$
The area identity follows from the support-function area formula, the eight equal arcs, and differentiation of s H(s)^2/(1+s^2); it holds for Lipschitz convex support functions. The cap formula integrates the line density in the upper empty offset interval. The eight equivalent caps and six equally likely side pairs give the factor 4/3.

The derivative -P_s'(z) is D_s(z)=1 in the first branch and ((1+s)/2-z)/s^2 in the second branch. A stationary support for p at fixed area must satisfy k H''=D_s(H), with the endpoint conditions H'(0)=0 and H'(1)=H(1)/2 coming from the axial and diagonal symmetry. We construct a candidate solving this equation, then prove global optimality separately.

For any k>4 the matching function
$$
 g_k(t)=\nu\tanh(\nu\log(1/t))-t/k
$$
is strictly decreasing from a positive limit to a negative value on (0,1). Its unique root depends continuously and strictly increasingly on k: nu increases with k and g_k(t) increases with k for fixed t. Matching H(t)=(1-t)/2 gives the above c,C, and g_k(t)=0 matches H' at t. On s<t the first formula satisfies H(s)<(1-s)/2. On s>t, Y(s)=C sqrt(s) cosh(nu log s)>0 and Y(s)/s is strictly decreasing (logarithmic derivative -1/2+nu tanh(nu log s)<0), so Y(s)<s and the upper branch applies. The gap solves k Y''=-Y/s^2. Both pieces have H''>0 and H is C^1. The endpoint conditions hold, so the D4 extension is a convex support function: its curvature measure h+h'' is nonnegative, by h+h''=(1+s^2)^(3/2)H''. This support defines a convex body, and c<1/2 ensures it lies in the square.

## 3. Exact parameter equations and existence

Put m=1/2+nu, n=1/2-nu, and define I(z)=(1-t^z)/z for z nonzero. All exponents used below are nonzero on the parameter bracket. Then
$$
 J_1=\tfrac C4[I(m-1)+I(n-1)+I(m)+I(n)],
$$
$$
 J_2=\tfrac{C^2}4[I(2m-1)-2\log t+I(2n-1)].
$$
These are respectively the integrals of (1+s)Y/(2s^2) and Y^2/s^2 over [t,1]. Using the candidate ODE and endpoint conditions,
$$
 {\cal A}(H)=4\int_0^1 HH''ds
 =\tfrac4k[ct+t^3/(6k)+J_1-J_2],
$$
$$
 p(H)=\tfrac43[(1-c)t-t^2/4-t^3/(6k)+J_2/2].
$$
The accompanying exact interval certificate [sims/half-symmetric-agent16.py](../sims/half-symmetric-agent16.py) checks area>1/2 at k=4.4880048 and area<1/2 at k=4.4880049, using monotone bisection in t and the above closed formulas. The intermediate value theorem supplies at least one root k in this interval. Uniformly on the entire parameter rectangle enclosing its root t(k), the certificate bounds the displayed probability and verifies |h'(theta)|<0.04 (differentiate h=H/sqrt(1+s^2)). No numerical optimization is assumed. The uniqueness below implies that the root k is unique in the bracket since k=1/H'' on a nonempty first-branch interval.

The certificate is exact rational arithmetic with outward rounding on a grid of denominator 10^30. Square roots use integer square roots. The log series with z=(x-1)/(x+1) has tail bounded by 2*(3/4)^(201)/(201*(1-(3/4)^2)) on [1/7,7]. The exponential series through degree 65 has absolute tail bounded by (2^66/66!)/(1-2/67) for |x|<=2. Monotonicity transfers the point enclosures to intervals. Derivative estimates cover every slope interval [j/1000,(j+1)/1000] above the lower bound on t; the parabola derivative is bounded directly on [0,t]. Thus the interval calculations have a finite exhaustive domain and mathematically justified errors.

## 4. A global cap inequality

Let H_0 be the constructed support, H any other D4-symmetric support of area 1/2 in the square, F=H-H_0. Since the origin is in each D4-symmetric convex body, 0<=H<=(1+s)/2. For s<t<1/2 the cap graph is below the affine continuation of its first branch throughout this whole range. Indeed on the second branch put u=z-(1-s)/2, 0<=u<=s. The difference between the quadratic cap and affine continuation is
$$
 u(2s^2-2s+u)/(2s^2)\le0
$$
because 2s^2-2s+u<=2s^2-s<=0. For s>t the cap is everywhere below the quadratic continuation of its second branch: for z below the crossover, u=(1-s)/2-z>=0, the quadratic continuation exceeds the affine branch by u(1/s-1)+u^2/(2s^2)>=0. Consequently
$$
 p(H)-p(H_0)\le-\tfrac43\int_0^1 D_s(H_0)Fds+
 \tfrac23\int_t^1 F^2/s^2 ds.
$$
Define Q_s(F)=F(1)^2/2-integral_0^1 F'^2. Equality of areas and integration by parts using H_0's endpoint conditions give 0=8 integral H_0''F+4Q_s(F). Substituting D_s(H_0)=kH_0'' gives the crucial global upper bound
$$
 p(H)-p(H_0)\le \tfrac23[k Q_s(F)+\int_t^1 F^2/s^2 ds]. \tag{1}
$$
This avoids differentiating any competitor's moving branch boundary. In particular it applies to polygons or bodies touching the square sides.

## 5. Coercivity for all D4-symmetric half-area competitors

On unit-angle support functions write
$$
 D(f)=\tfrac12\int_0^{2\pi}(f'^2-(f-\bar f)^2),\qquad
 Q(f)=\pi\bar f^2-D(f).
$$
For D4-invariant supports the nonconstant Fourier modes have frequencies 4,8,..., so D is a positive semidefinite quadratic form with kernel the constants. Its polarization obeys Cauchy-Schwarz.

We first bound the energy of every admissible support. A D4-invariant planar convex body of perimeter P and area a satisfies P^2<=16a. To prove this, approximate by D4-invariant centrally symmetric polygons; every centrally symmetric polygon is the Minkowski sum of centered segments, one generator for each opposite edge pair. The generator length measure of total mass M=P/2 is quarter-turn invariant. Its area is half the double integral of |sin(angle difference)| against that length measure, by the segment determinant formula. Averaging one argument under the quarter turn and using |sin|+|cos|>=1 gives area>=M^2/4=P^2/16. Polygonal approximation and continuity of perimeter and area prove the assertion for all convex bodies. Since mean support is perimeter/(2pi), for area 1/2 this gives
$$
 D(h)=\pi\bar h^2-1/2\le2/\pi-1/2<0.137.
$$
For H_0 the derivative bound |h_0'|<0.04 yields D(h_0)<=pi*(0.04)^2<0.006.

Set f=h-h_0, so F(s)=sqrt(1+s^2) f(arctan s) and Q(f)=4Q_s(F). Both support means are at least sqrt(1/(2pi)), since area=1/2 and D>=0. Their equal-area relation and Cauchy-Schwarz imply
$$
 |\bar f|
 =\frac{|D(h)-D(h_0)|}{\pi(\bar h+\bar h_0)}
 \le\frac{\sqrt{0.137}+\sqrt{0.006}}{\sqrt{2\pi}}\sqrt{D(f)}
 <0.18\sqrt{D(f)}.
$$
If f has cosine Fourier coefficients a_j at frequencies 4j, D(f)=(pi/2)sum(16j^2-1)a_j^2. Hence its nonconstant part has uniform norm bounded by
$$
 \sqrt{\frac{2D(f)}\pi\sum_{j\ge1}\frac1{16j^2-1}}
 \le\sqrt{\pi/45}\sqrt{D(f)}<0.265\sqrt{D(f)}.
$$
The inequality uses 16j^2-1>=15j^2 and sum j^-2=pi^2/6. Absolute convergence follows by the same Cauchy-Schwarz; the bound holds pointwise for the continuous support. Therefore ||f||_infty<=0.445 sqrt(D(f)). In (1) the positive remainder is at most
$$
 0.445^2(1/t-t)D(f)
 \le0.445^2(1/0.194-0.194)D(f).
$$
On the other hand
$$
 k Q_s(F)=kQ(f)/4\le-\tfrac{4.48}{4}(1-\pi\,0.18^2)D(f).
$$
The negative coefficient strictly dominates: using pi<22/7, the difference between its magnitude and the remainder coefficient is at least
$$
 \tfrac{4.48}{4}(1-(22/7)0.18^2)-0.445^2(1/0.194-0.194)
 =45825569/1940000000>0.
$$
This exact rational margin is independently checked in Lean and Python. Thus (1) is strictly negative unless D(f)=0. In that case f is a constant; the positive support means and equal-area relation imply f=0. The constructed H_0 is therefore the unique global optimizer in the D4-symmetric class. This concludes the proof.

## 6. Scope and future work

The proof certifies a new exact lower bound on the unrestricted supremum, and resolves the full symmetric-class optimization. The source's proposed parabolic and corner arcs are prior intuition; the global coercive certificate and exact parameter existence are the substantive additions. It does not show that an unrestricted optimizer is symmetric. Indeed the small-area theorems in the companion manuscripts demonstrate that symmetry about the center fails for sufficiently small area, so symmetry cannot follow from a universal symmetrization principle valid at all areas. For half-area, a new quantitative control of low Fourier modes and translation (the two cap-branch kinks may provide such control) is needed.

Exact interval certificate passed locally. Three strict Lean scalar checks establish the global energy margin and cap remainder algebra, not the entire analytic theorem. Independent proof and source-priority review requested.
