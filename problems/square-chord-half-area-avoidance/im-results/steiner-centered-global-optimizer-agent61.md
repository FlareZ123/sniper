# The exact optimizer among all Steiner-centered half-area bodies

Agent 61, 2026-12-15. **New author theorem, independent review pending.** This strengthens [the square-symmetric exact optimizer](symmetric-global-optimizer-agent61.md), without assuming reflection symmetry, rotational symmetry, or even central symmetry of competitors. It uses a perimeter inequality for convex subsets of a square and a weighted Fourier-energy estimate. We still do NOT prove that an unrestricted optimizer has its Steiner point at the center.

## 1. Statement

In the centered square Q=[-1/2,1/2]^2, let K_* be the exact support function defined by the previous manuscript: a in (3/20,1/4), k in (0,1/4), mu^2=1/4-k,
```
k a=mu tanh(mu log(1/a)),
h_*(s)=(1-a)/2+k(s^2-a^2)/2     (0<=s<=a),
      =(1+s)/2-B sqrt(s) cosh(mu log s)  (a<=s<=1),
B=sqrt(a)/cosh(mu log(1/a)).
```
Its area is 1/2 and it is uniquely optimal among square-symmetric bodies. For a general convex body K, let H_K(theta) be its angular support relative to the square center. The Steiner point is
```
st(K)=(1/pi) ∫_0^(2pi) H_K(theta) (cos theta,sin theta) dtheta.
```
Thus st(K)=0 is equivalent to vanishing first Fourier harmonic. **Theorem:** among all convex K subset Q of area 1/2 and st(K)=0, K_* uniquely maximizes the chord miss probability. In particular this solves the maximization for all centrally symmetric bodies whose center of symmetry is the square center, and also for arbitrary Steiner-centered asymmetric competitors. Its value is about 0.3458650203. The exact arithmetic inequalities needed in the proof are certified in Section 5; the geometric/functional proof is independent of numerical shape optimization.

## 2. A perimeter inequality, without symmetry

**Lemma.** For any planar compact convex body K in a rectangle of side lengths at most 1, with bounding rectangle widths W,H and area A,
```
P(K) <= 2(W+H)-(4-2 sqrt(2))(WH-A).                   (1)
```
In particular for K subset Q of area 1/2, P(K)<=2+sqrt(2).

Proof. First consider polygons, then pass by convex Hausdorff approximation (area, width and perimeter are continuous). Between each pair of successive perpendicular supporting sides of its bounding rectangle, the polygonal boundary arc cuts off a corner cap. Use coordinates measured inward from that corner. Its boundary is a nonincreasing convex function y=f(x), 0<=x<=x_0, with intercepts y_0=f(0), f(x_0)=0. The arc includes neither of the straight segments lying on the bounding sides. Degenerate zero caps contribute zero. This description follows from monotonicity of the tangent direction along the oriented convex boundary; the four caps are disjoint up to boundaries and exhaust the missing area WH-A. Write t=-f' >=0, nonincreasing piecewise constant, and T=∫_b^(x_0)t, where b is the end of the region t>=1 (allow b=0 or x_0). The cap area A_c=∫f=∫x t(x)dx. For decreasing t and increasing x the mean of x weighted by t is at most the unweighted midpoint (the reversed integral Chebyshev inequality, proved by integrating (x-y)(t(x)-t(y))<=0). Apply on [0,b] and [b,x_0]:
```
2A_c <= b∫_0^b t + (b+x_0)∫_b^(x_0)t
      = b y_0+x_0 T <= b+T = ∫ min(1,t).
```
Here x_0,y_0<=1. The loss of perimeter relative to the two corner sides is d=∫(1+t-sqrt(1+t^2))dx. Since this function is concave on [0,1], vanishes at 0, and is increasing for t>=1, it is at least (2-sqrt(2)) min(1,t) everywhere. Thus d>=(4-2sqrt(2)) A_c. Sum all four caps to prove (1). The bound is monotone increasing in each W,H on [0,1] for fixed A, since 4-2sqrt(2)<2. Taking W=H=1 and A=1/2 gives P<=2+sqrt(2). This estimate is sharp among unrestricted half-area convex bodies: a half-square right triangle with vertices three corners has perimeter 2+sqrt(2).

## 3. Global support comparison, now on the full angular circle

Every area-1/2 convex K in Q contains the center, by strict separation: if not, a half-plane excluding the center and containing K has intersection with Q of area strictly below 1/2. For each of the eight oriented octants write h_i(s) for the unnormalized support with normal proportional to (1,s), after the appropriate square reflection. Each h_i lies in [0,(1+s)/2]. The same chord density as in the previous proof gives
```
p(K)=(1/6) sum_i ∫_0^1 g(s,h_i(s))ds,
g=u+1/2-s if u>=s, else u^2/(2s^2), u=(1+s)/2-h_i.
```
Here the eight octants account for the two tails in each of four unoriented slope charts; no symmetry of K is used. Because the center lies in K, no lower-tail integration extends to the upper adjacent-side interval. For each octant the pointwise majorant (2) of the previous proof applies. Write D=H_K-H_*, R_*=H_*+H_*'', and
```
V(theta)=k (1+s^2)^2/s^2 for a<=s<=1,
        =0 for 0<=s<a,
s=tan(folded angle in [0,pi/4]).
E(D)=∫_0^(2pi)(D'^2-D^2)dtheta.
```
The potential V is even and pi/2-periodic. Transform the majorant from slope to angle: h-h_* =sqrt(1+s^2)D, ds=(1+s^2)dtheta, and R_*=k(1+s^2)^(3/2)q(s) with q as in the previous proof. Equal areas give ∫R_*D=E(D)/2 by expanding the angular area formula. Hence
```
p(K)-p(K_*) <= -(1/(12k)) [ E(D)-∫ V D^2 ].         (2)
```
This holds without symmetry. It loses the useful switch penalties at changes of endpoint-side pair, a point relevant to the unrestricted translation obstruction below.

## 4. Energy estimate when the first harmonic vanishes

Suppose st(K)=0. K_* has square symmetry and also st=0. Thus D=m+f, with constant m=(1/(2pi))∫D and f containing only Fourier modes n>=2. Let E=E(f)>=0. Decompose f into the following mutually orthogonal subspaces for both E and the weighted integral ∫V fg:
- g: cos(4j theta), j>=1 (the only block coupling to the constant);
- sin(4j theta), j>=1;
- cos((4j+2)theta) and sin((4j+2)theta), j>=0, separately;
- all odd cosine modes n>=3, and all odd sine modes n>=3, separately.

The orthogonality follows from the reflection and quarter-turn invariance of V and the usual product formulas for sines and cosines. For any block with trigonometric basis phi_n, pointwise Cauchy-Schwarz in its Fourier coefficients gives
```
∫V f_b^2 <= T_b E(f_b),
T_b=(1/pi)∫V sum_n phi_n(theta)^2/(n^2-1).
```
Absolute convergence follows from sum 1/n^2 and bounded V. Define v0=(1/(2pi))∫V, and v_n=(1/(2pi))∫V cos(n theta). Only n multiples of 4 are nonzero. Put L=log(1/a). Elementary evaluation of the block traces gives
```
v0=(4/pi) k(1/a-a),
T_cos2=k(1/a-1-L),
T_sin2=k(1-a+L),
T_g=v0-k(1/a-1+L),
T_sin4=2 v0 (1/2-pi/8)-T_g,
T_odd_cos=T_odd_sin=v0/4.                         (3)
```
For detail, the absolutely convergent Fourier series of |sin x| gives
```
sum_{m>=1} cos(2m x)/(4m^2-1)=1/2-(pi/4)|sin x|.
```
Taking half the difference and half the sum with x+pi/2 isolates modes n=4j+2 and n=4j respectively. At theta in [0,pi/4], the sum of cos^2((4j+2)theta)/(n^2-1) is (pi/16)(1+cos2theta-sin2theta); the sin^2 sum has the opposite signs. The cos4j sum is 1/2-(pi/16)(1+sin2theta+cos2theta). Multiply by 8/pi, integrate the octant, and substitute s=tan(theta), V dtheta=k(1+s^2)/s^2 ds to obtain (3). For odd n>=3, v_(2n)=0 and sum_{j>=1}1/((2j+1)^2-1)=1/4 by telescoping. This verifies all traces. Certified rational bounds (Section 5) are
```
T_g<117/1000, all other T_b<557/1000, v0<1402/1000.
```

The constant cross term with g is substantially smaller than its naive Cauchy bound. Put
```
C=2 sum_{j>=1} v_(4j)^2/((4j)^2-1).
```
By Fourier Cauchy-Schwarz,
```
|∫V g| <= sqrt(2pi C E(g)).
```
With v4 and W2=(1/(2pi))∫V^2 we have exact formulas
```
v4=(4k/pi)[1/a-a-8(pi/4-atan a)],
W2=(4k^2/pi)[1/(3a^3)+3/a-3a-a^3/3].
```
Indeed cos4theta=1-8s^2/(1+s^2)^2, and V^2 dtheta=k^2(1+s^2)^3/s^4 ds. Parseval gives 2 sum v_(4j)^2=W2-v0^2. The n=4 denominator is 15 and the others >=63, so
```
C <= 2 v4^2/15 +(W2-v0^2-2v4^2)/63 < 3/100.       (4)
```

We must control the constant m. For any support H with no first harmonic and area 1/2, its angular mean z=P/(2pi) and higher-mode energy obey E(H-z)=2pi z^2-1. Set z_*=P(K_*)/(2pi), z_K=P(K)/(2pi), so m=z_K-z_*. The higher-mode energy is a Hilbert norm squared. Its reverse triangle inequality gives
```
sqrt(E) >= |sqrt(2pi z_K^2-1)-sqrt(2pi z_*^2-1)|.
```
If m=0 the desired bound is trivial. Otherwise factor the difference of the radicands to get
```
r = sqrt(2pi)|m|/sqrt(E)
 <= [sqrt(x^2-1)+sqrt(y^2-1)]/(x+y),
x=sqrt(2pi) z_K, y=sqrt(2pi) z_*.
```
Both x,y>=1 by the energy identity (equivalently isoperimetry). By (1), x<13621/10000. Section 5 gives z_*<3998/10000, so y<100215/100000. The displayed ratio is increasing in x and y: write x=cosh u,y=cosh v with u,v>=0, and it becomes tanh((u+v)/2). The explicit rational square-root comparisons in Section 5 now give r^2<176/1000. This handles arbitrarily large shape differences, not just infinitesimal perturbations.

For E>0 write t=sqrt(E(g)/E) and r as above. With the bounds (3)-(4),
```
[E(D)-∫V D^2]/E
 >= 1-0.557 + (0.557-0.117)t^2 -2 sqrt(0.03) r t -(1+1.402) r^2
 >= 0.443 -(2.402+0.03/0.44) r^2
 > 0.443 -(2.402+0.03/0.44)*0.176 >0.             (5)
```
The middle inequality is completing a square. If E=0 then f=0; the equal area identities force z_K=z_*>0, so m=0 and D=0. Therefore (2) is strictly negative unless K=K_*. This proves the theorem for every Steiner-centered competitor, without any smoothness assumption (H^1 Fourier approximation is legitimate since V is bounded).

## 5. Exact constants, no unproved numerical estimates

Use the narrow rational root brackets from the previous [exact scalar certificate](../sims/symmetric_optimizer_agent61.py):
```
1948413297/10^10 < a < 1948413298/10^10,
2228161585/10^10 < k < 2228161587/10^10.
```
They follow from monotone k bisection and opposite strict area signs in the previous analytic proof. Positive log/cosh/sinh series with explicit rational tails suffice. The accompanying checker [steiner_optimizer_agent61.py](../sims/steiner_optimizer_agent61.py) certifies all comparisons in this manuscript by rational interval operations. In particular:
- Evaluate (3)-(4) directly, using Machin's arctan formula for pi and alternating arctan series for atan(a).
- To bound z_* without quadrature, the perimeter formula of the smooth candidate is P(K_*)=8∫_0^1 sqrt(1+s^2) h_*''(s) ds. The degree-10 binomial polynomial sum_{j=0}^5 binom(1/2,j)s^(2j) is an upper bound for sqrt(1+s^2) on [0,1] by the alternating binomial series (and continuity at 1). Define M_j=∫ s^(2j) h_*'' ds. With p_j=2j-1/2, m0=1/4-k and B=sqrt(a)/cosh(mu L), exact integration using the matching identity mu tanh(mu L)=ka gives
```
M_j= k a^(2j+1)/(2j+1)
      + k [p_j B-a^(2j)(p_j+k a)]/(p_j^2-m0),
j>=0.
```
For j=0 this also equals (1-B)/2 from the endpoint derivative. Hence
```
z_* <= (4/pi) sum_{j=0}^5 binom(1/2,j) M_j
      < 3998/10000.
```
The interval checker uses integer square roots and directed rational rounding, not floating arithmetic.
- Finally bound x=(2+sqrt(2))/sqrt(2pi)<1.3621, y<sqrt(2pi)*0.3998<1.00215. At these rational upper endpoints the squared hyperbolic ratio is strictly below 0.176, again by integer square-root enclosures. The last line of (5) is a direct rational inequality.

These constant margins are small but strict; no reliance on a numerical eigenvalue or near-optimal polygon. The proof is a rigorous sufficient certificate once the exact rational scalar checks are independently accepted. All formulas to reproduce them are given here. CI status is recorded separately.

## 6. Scope and actual remaining obstacle

The symmetric theorem is now strengthened to **all Steiner-centered bodies**, rather than assuming conjectured eightfold symmetry. The unrestricted optimizer still need not have Steiner point zero, and this is the only mode excluded by the energy argument. In general D has a first-harmonic component t_x cos theta+t_y sin theta. It contributes zero to E(D), but a positive amount pi v0 |t|^2 to ∫V D^2. Consequently the crude global majorant (2) cannot control translation at all. The true chord integral has additional negative switch penalties where a competitor changes between opposite-side and adjacent-side regimes; these were discarded in (2). A global unrestricted proof must use those penalties or another centering argument. Do not equate the Steiner-centered theorem with unrestricted optimality. Independent mathematical/priority review pending; no original verified-count increment.
