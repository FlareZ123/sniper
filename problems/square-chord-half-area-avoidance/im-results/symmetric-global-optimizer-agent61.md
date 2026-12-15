# Exact unique optimizer in the square-symmetric half-area class

Agent 61, 2026-12-15. **New author theorem, independent review pending.** Source [MO277067](https://mathoverflow.net/questions/277067/is-the-circle-in-the-square-best-at-avoiding-random-lines), same uniform distinct-side chord law as [A4's certificate](../proof-agent4.md). The source contains numerical competing shapes, the opposite-side parabolic Euler equation (Sawin), and proposed corner-arc parameterizations (Sawin/fedja). The new content here is an explicit matched candidate and a rigorous *global* comparison over all square-symmetric convex bodies, including nonsmooth competitors. This is not a proof of symmetry of unrestricted optimizers and does not settle their exact supremum. The exact unique symmetric candidate strictly beats the circle analytically, without polygon or numerical quadrature evidence.

## 1. Exact statement

Put the origin at the square center and let Q=[-1/2,1/2]^2. Denote by p(K) the probability a random chord misses K. Let a be the unique root in [3/20,1/4] of A(a)=1/2 as defined below. For each a in this interval define k=k(a) by
```
0<k<1/4,    m=1/4-k,    mu=sqrt(m),    L=log(1/a),
k a = mu tanh(mu L),      B=sqrt(a)/cosh(mu L),
I = (a/cosh(mu L)^2) [L/2+sinh(2 mu L)/(4 mu)],
A(a)=1-a-4 k a^2-(4/3)k^2 a^3-4k I.
```
Then the unique maximum of p over all compact convex subsets of Q of area 1/2 invariant under all eight square symmetries is attained at the body K_* with octant support
```
h_*(s)=max_{(x,y) in K_*}(x+s y), 0<=s<=1,
      = (1-a)/2 + k(s^2-a^2)/2,                  0<=s<=a,
      = (1+s)/2 - B sqrt(s) cosh(mu log s),       a<=s<=1.
```
The support in other directions is defined by square symmetry and positive homogeneity. The maximal symmetric miss probability is
```
p_*^sym=(4/3)[a/2+a^2/4+k a^3/3+I/2].
```
Numerical orientation (not used in the proof): a=0.194841329722..., k=0.222816158595..., p_*^sym=0.345865020321.... The exact rational enclosure checker described in Section 6 is the source for any subsequently certified digits. K_* is not a circle (its h'' is constant on an open interval), so uniqueness proves strict improvement. The analytic proof below establishes existence, uniqueness, and the maximum formula irrespective of any numerical check.

## 2. Line law, support formula and area

As A4 derives directly by endpoint Jacobians, in one slope chart the one-sided probability integral for a centered square-symmetric body is
```
p(K)=(4/3) ∫_0^1 g(s,h(s)) ds,
u=(1+s)/2-h,
g(s,h)=u+1/2-s      if u>=s,
       =u^2/(2s^2)  if u<=s.
```
For completeness: a line y=sx+b in [0,1]^2 with 0<s<1 has density D_s(b)/6, where D_s(b)=(s+b)/s^2 for -s<b<0, 1 for 0<b<1-s, (1-b)/s^2 for 1-s<b<1; the three formulas are the Jacobians for the adjacent/opposite/adjacent distinct-side pairs. The lower tangent to the centered body has offset b_-=(1-s)/2-h by reflection symmetry. Integrating from -s to b_- gives g, two identical tails and four charts give factor 4/3. Since K is centered and inside Q, 0<=h<= (1+s)/2 and u>=0. Values at s=0 or slope transitions have measure zero.

For every square-symmetric convex body (not necessarily smooth), area satisfies
```
A(h)=2h(1)^2-4∫_0^1 h'(s)^2 ds.                  (1)
```
Indeed the angular support H(theta) at theta=arctan s is h(s)/sqrt(1+s^2); the standard planar support formula area=(1/2)∫_0^(2pi)(H^2-H_theta'^2)dtheta holds also for Lipschitz support functions, e.g. by smooth convolution with positive periodic approximate identities, Minkowski averaging and H^1 convergence. On the octant,
```
(H^2-H_theta'^2)dtheta
   = [-h'^2 + d/ds (s h^2/(1+s^2))] ds.
```
Eight identical octants prove (1).

## 3. Existence of candidate and area constraint

For every a in [3/20,1/4], the scalar equation k a = sqrt(1/4-k) tanh(sqrt(1/4-k)L) has a unique solution k in (0,1/4): the left side is strictly increasing, right side strictly decreasing, with reversed signs at the two endpoints. Continuity in a follows from uniqueness and compactness (or the strictly positive derivative of the difference). In fact k(a) decreases with a, since a increases the left side and decreases L on the right.

Define h as in Section 1. On the first interval h''=k; on the second put u=B sqrt(s) cosh(mu log s), so u''=-k u/s^2 and h''=k u/s^2>0. At a, u(a)=a and
```
u'(a)=1/2+mu tanh(mu log a)=1/2-k a,
```
so h and h' glue continuously. At 0, h'(0)=0. At 1, u'(1)=u(1)/2, hence h'(1)=h(1)/2, exactly the conditions for the two reflections to glue as a continuously differentiable angular support function. Its angular curvature measure H+H'' is nonnegative (on each octant its density is (1+s^2)^(3/2) h''; there are no negative seam atoms), so the reflected homogeneous function is a convex support function. It is the support of a compact convex body, with nonempty interior by the strict positive curvature. Its axial support h(0)=(1-a)/2-k a^2/2 is positive and less than 1/2, so the body lies strictly inside Q. Moreover, u>=s on s<=a because u-s has derivative -1/2-k s and equals zero at a. On s>=a, u/s strictly decreases because its logarithmic derivative with respect to log s is -1/2+mu tanh(mu log s)<0. Thus the intended opposite/adjacent chart regimes are exactly those in Section 2.

For this smooth glued support, integration by parts in (1) gives A=4∫h h''. On [0,a] the contribution to ∫h h'' is k a(1-a)/2-k^2 a^3/3. On [a,1], using u''=-k u/s^2,
```
∫_a^1 h h'' = (1/2)[u-(1+s)u']_a^1 - k I
            = (1-a)/4 - k a(1+a)/2 - k I.
```
Summing proves A(a) in Section 1. Also integrating the two g formulas gives p_*^sym there. The expression for I follows by substituting t=log s in ∫u^2/s^2.

We give a completely analytic root bracket, so existence does not depend on floating-point calculations or computer certification. At a=3/20, L=log(20/3)<2 because e^2>7>20/3 (strict e-series bound), and I<=aL since cosh(mu log s)<=cosh(mu L) on the adjacent interval. Since k<1/4,
```
A(3/20)>1-a-a^2-a^3/12-2a >1/2.
```
At a=1/4, 4/3<L=log4<3/2 (from the positive arctanh series for log2). At k=1/5, mu^2=1/20. The elementary inequality tanh z>=z-z^3/3 for z>=0 follows by integrating (tanh z)'=1-tanh^2 z>=1-z^2. Consequently
```
mu tanh(mu L) >= L/20 - L^3/1200
 > (4/3)/20-(3/2)^3/1200 >1/20 = k a.
```
Hence the actual root has k>1/5, mu^2<1/20. The cosh series yields cosh x <=1/(1-x^2/2) for x^2<2, since (2j)!>=2^j. For x=mu L, x^2<9/80, and cosh^2 x<(160/151)^2<5/4. Thus I>=aL/cosh^2 x>4/15. Now
```
A(1/4)<3/4 - 4(1/5)(1/4)^2 - 4(1/5)(4/15)
       = 3/4-1/20-16/75 <1/2.
```
Continuity gives a root in (3/20,1/4). Section 5 proves uniqueness without assuming a monotonic derivative of A.

## 4. Global quadratic majorants, not merely Euler stationarity

Fix the candidate h_* at any root of A=1/2 in the bracket, and let delta=h-h_* for any other square-symmetric area-1/2 body. Set u_*=(1+s)/2-h_*, and q(s)=1 for s<a, u_*/s^2 for s>a. Then h_*''=k q. The following global pointwise upper bound is valid for *any* h in [0,(1+s)/2], regardless of whether its tangent uses the same side pair as h_*:
```
g(s,h)-g(s,h_*) <= -q(s) delta + 1_{s>=a} delta^2/(2s^2).       (2)
```
Proof: for s<=a<1/2 the opposite-side affine formula is a global upper majorant. For u<s the difference of the quadratic from that affine continuation is
```
u^2/(2s^2) - (u+1/2-s)
  = (u-s)(u-(2s^2-s))/(2s^2) <=0
```
because u>=0 and 2s^2-s<=0. For s>=a the adjacent-side quadratic is a global upper majorant: for u>=s its derivative u/s^2>=1/s>=1 and it agrees with the affine formula at s. Expand this quadratic exactly around u_*. This proves (2). The possible chart kink causes no differentiability problem because the bound holds globally.

Subtract equal areas in (1), integrate by parts using h_*'(0)=0 and h_*'(1)=h_*(1)/2:
```
0=8∫_0^1 h_*'' delta +2 delta(1)^2-4∫_0^1 delta'^2,
∫ h_*'' delta = (1/2)∫ delta'^2 - (1/4)delta(1)^2.
```
Integrating (2) therefore gives
```
p(K)-p(K_*) <= -(2/(3k)) Q_k(delta),
Q_k(f)=∫_0^1 f'^2 - k∫_a^1 f^2/s^2 - f(1)^2/2.              (3)
```

## 5. Strict positivity on crossing functions: exact global optimality

If K differs from K_* at equal area, the continuous function delta has a zero in [0,1]. Otherwise all its values have one strict sign, and by square symmetry and the ordering characterization of convex support functions one body strictly contains the other. Strict inclusion of compact full-dimensional convex bodies strictly increases area: take an outside point and an interior ball of the smaller body and a small cone with positive area outside. The same argument excludes delta nonzero and everywhere weakly of one sign. Thus delta has at least one zero. We prove Q_k(f)>0 for every nonzero H^1 function with a zero.

Since k<1/4, it suffices to prove this for the critical potential V(s)=1_{s>=a}/(4s^2). Split f at any zero, extending its left part by zero to s=1 and its right part by zero to s=0. Both pieces belong to H^1, have disjoint support up to a point, and Q is additive. We show positivity separately for the boundary conditions f(1)=0 and f(0)=0.

For f(1)=0 use
```
w_L(s)=1,                                         0<=s<=a,
      =sqrt(s/a)(1-(1/2)log(s/a)),                 a<=s<=1.
```
It solves w_L''+Vw_L=0, glues with derivative zero at a, and is strictly positive on [0,1] because log(1/a)<2 (a>=3/20). Ground-state/Picone identity, obtained by expanding the square and integrating the cross term, is
```
∫(f'^2 - V f^2)=∫w_L^2 ((f/w_L)')^2 + [(w_L'/w_L)f^2]_0^1.
```
Both endpoint terms vanish, and equality forces f=c w_L, hence c=0 by f(1)=0. Thus Q_{1/4}(f)>0 for nonzero such f.

For f(0)=0 use
```
w_R(s)=s,                                         0<=s<=a,
      =sqrt(a s)(1+(1/2)log(s/a)),                 a<=s<=1.
```
Again w_R''+Vw_R=0, matching value and derivative at a; w_R>0 for s>0, and w_R'(1)-w_R(1)/2=sqrt(a)/2>0. Apply the same identity on [epsilon,1], then epsilon down to zero. The initial boundary term f(epsilon)^2/epsilon tends to zero by Cauchy-Schwarz, since f(0)=0 and ∫_0^epsilon f'^2 ->0. Hence
```
Q_{1/4}(f)=∫w_R^2 ((f/w_R)')^2
             +(w_R'(1)/w_R(1)-1/2) f(1)^2 >0
```
for f not identically zero: equality in the two nonnegative terms forces f proportional to w_R and f(1)=0, thus f=0. For nonsmooth f the identity follows by H^1 approximation on compact subintervals or weak integration by parts, with the displayed boundary limit.

This proves (3) strictly negative for every distinct competitor. Every root in the existence interval gives such a strict global maximum, so two roots must define the same body; their unique tangent-chart transition a would then coincide. This proves root uniqueness, exact maximizing shape, and strict beating of the circle. It also proves nondegenerate stability in the sense of the explicit energy Q_k on crossing perturbations, rather than only local Euler equations.

## 6. Exact scalar enclosures and remaining scope

The companion exact Python script [symmetric_optimizer_agent61.py](../sims/symmetric_optimizer_agent61.py) certifies tight rational brackets for a,k,p_*^sym using positive log/cosh/sinh series, rational interval arithmetic, bisection of the strictly monotone k equation, and opposite area signs. No numerical quadrature is needed. The analytic proof of Sections 1–5 does not rely on the narrow brackets; the coarse analytic root bracket already suffices. The exact checker is to be replayed via a push-triggered workflow on ci/agent61.

The principal open step is whether unrestricted half-area optimizers are square-symmetric. In an arbitrary support function, delta need not cross zero in each octant. The preceding Picone split therefore does **not** justify the unrestricted global comparison. In fact simple global quadratic majorization without the switch penalties cannot control translations (the area second variation vanishes in translation modes). An unrestricted proof needs to exploit the change-of-side-pair kink or a different symmetrization/calibration argument; do not silently assume eightfold symmetry. The source's separate qualitative numerical observation that the circle is beaten predates this work. Our rigorous global symmetric theorem and implicit exact formula are stronger; external priority and independent review remain required.
