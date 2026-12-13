# Unique fractional-power phase, transition resolution, and four-evaluation exact diameter maximum

Agent 134, 2026-12-13. Author-level companion to the internally verified literal P3. Depends on the [fractional eventual exact split theorem](diameter-fractional-eventual-exact-agent134.md), frozen blob `789eb3636b5bbc191f2270b72097de07b9143bd1`, and its sharp second-order/localization predecessor (blob `33e98c38cd814fba6a7f84102cc7cfc46e50cb39`). No additional numbered original count. The real-analysis and graph arguments are prose; the complete phase certificate is outward-rounded exact integer arithmetic.

## Main result

There is a unique fractional second-order phase transition

```
-0.199816 < alpha < -0.199815.
```

For every fixed -1<a<1, a!=0, and sufficiently large excess r=n-D-1, uniformly over D>=3:

* D=3: the four-slot mixed family always wins; the balanced branch never wins in the fractional range.
* D>=4 and a<alpha: the genuine five-slot mixed family wins. Every low attaches to exactly one outer slot and to the center; the two outer cohorts are positive.
* D>=4 and a>=alpha: the four-slot mixed family wins. All lows attach to the same outer slot and the far middle slot (selecting both middle slots gives an exact reindexing tie). Both high triple cohorts are positive.
* In either family, use both bare tails whenever the diameter permits, or a single tail at the large/low-saturated outer slot if just one extra path edge is available. If no extra edge is available, use no tail.

At the second-order tie alpha the four-slot family wins **strictly** for every D>=4. The eventual exact maximum at fixed r needs at most four integer score evaluations, with explicit derivative-centered floor/ceiling choices below. The threshold is nonexplicit, depending on the fixed exponent; small excess remains open.

The diameter sequence is now sharp throughout the fractional range. Write A_a(r,D) for the exact maximum. For a<alpha and large r,

```
A(r,2)<A(r,3)<A(r,4)<A(r,5)<A(r,6)=A(r,D)  (D>=6).
```

For alpha<=a<1, a!=0, and large r,

```
A(r,2)<A(r,3)<A(r,4)<A(r,5)=A(r,D)  (D>=5).
```

## 1. Scalar normalization (including the removable zero)

Write f(t)=sign(a)t^a, P(x)=x(f(1)-f(x)), F(x)=(1-x)P(x). Let x be the leading optimum, y=1-x, rho=y/x>2, and S_a=|a|x^(a+1). Put

```
p_a(t)=integral_1^t u^(a-1) du = (t^a-1)/a;  p_0(t)=log(t).
(1-1/rho)p_a(rho+1)=1,  x=1/(rho+1).
eta=((1-a)/(1+a))^(1/a),  eta(0)=exp(-2).
```

The stationarity equation has a unique positive root rho>2 for -1<a<1 (rho=2 at a=1); its left side strictly increases in rho and in a, so rho decreases in a. In particular P(x)/S_a=rho/(rho-1). The predecessor's second-order candidates, after subtracting the common 3P(x) and dividing by S_a, become

```
B = -p_a(1/2),
U(w) = -w p_a(w)+(rho-1+w)p_a(rho+1-w)-rho,  0<=w<=1,
W(v) = -v p_a(v)+(rho-v)p_a(rho-v)-rho,        0<=v<=eta,
L = eta^(a+1).
```

Thus the four-slot gain is max(B,U(w*)), and the wide gain is max(2L,W(v*)). The variables are w=t4/x (small high outer mass) and v=t5/x (small low outer mass). This follows by the identity f(sx)-f(x)=|a|x^a p_a(s) in K(t)-P(x) and J(t) of the predecessor. The functions extend continuously through a=0, including the zero endpoints (weighted t p_a(t)); the original a=0 index itself is trivial and is excluded from all nontrivial claims. U is strictly concave with an interior maximizing w*, and W is strictly concave in its small/large range with an interior maximizing v* for negative a. The derivative formulas are

```
U_w=-(1+a)p_a(w)-1+p_a(Q)-(rho-1+w)Q^(a-1), Q=rho+1-w;
W_v=-(1+a)(p_a(v)+p_a(rho-v))-2.
```

The predecessor proves U_w(0+)>0>U_w(1), W_v(eta)<0, and W_v(0+)=+infinity for a<0. Where a>=0 is used with an interior W root, a certified positive lower derivative bracket verifies its existence; otherwise the wide upper bound below needs no root. Strict concavity of W extends to 0<v<rho/2 because W_vv=-(1+a)(v^(a-1)-(rho-v)^(a-1))<0. Hence any derivative-sign bracket inside (0,1/4) is a valid bracket of the constrained optimum, since eta<exp(-2)<1/4 and W_v(eta)<0.

## 2. Analytic negative-endpoint tail, -1<a<=-9/10

Set epsilon=1+a in (0,1/10], b=-a=1-epsilon. We first prove the wide branch strictly wins. For all w, using stationarity,

```
U(w) <= w[p_a(rho+1)-p_a(w)] = P(xw)/S_a <= P(x)/S_a.
```

The last inequality is P increasing on [0,x]. Also B<1 (integrate u^(a-1)<u^(-2) on [1/2,1]). At rho=4 the stationarity left side is <(3/4)/b<1, so rho>4 and every four gain is <4/3. Meanwhile

```
-log L = epsilon/b * log((2-epsilon)/epsilon)
       <= (1/9) log 20,
2L >= 2*20^(-1/9) > 4/3.
```

Here epsilon log(2/epsilon) increases on this range, and 20*2^9<3^9. This establishes wide dominance even before choosing its optimal branch.

The mixed wide gain strictly beats 2L. Let g(z)=z(p_a(z)-1)=(epsilon z-z^epsilon)/b for z>=1. Stationarity gives

```
epsilon rho-1=(rho-1)(rho+1)^(-b),  rho>1/epsilon.
```

The convex tangent inequality (1+1/rho)^(-b)>=1-b/rho yields g(rho)>=(1-(1+b)rho^(-b))/b >= (1-2 epsilon^b)/b. Since g'(z)<epsilon/b and eta<=epsilon/(2-epsilon)<=1/19,

```
g(rho-eta) >= (1-2 epsilon^b-epsilon eta)/b
            > [1-(2.6+1/19)epsilon]/b.
```

We used epsilon^b=epsilon epsilon^(-epsilon)<=10^(1/10)epsilon<1.3 epsilon. Also L=eta^epsilon<=19^(-epsilon)<=1-2.5 epsilon by the convex chord on [0,1/10] and 19^(-1/10)<3/4. Thus b L<=1-3.25 epsilon, strictly smaller than the numerator above. So W(eta)=L+g(rho-eta)>2L, and its interior root does at least as well.

We also need the four mixed branch to win at D=3 throughout this tail. Put G=U(1/2)-B. From stationarity,

```
2G = p_a(1/2)+p_a(rho+1)
     -2(rho-1/2) integral_(rho+1/2)^(rho+1) u^(-b-1) du
   > p_a(1/2)+rho/(rho-1)-(rho+1/2)^(-b).
```

The elementary concavity bound (1+z)^b<=1+z gives the further lower bound

```
2G > b-p_b(2)+(b+1)/(rho-1)-epsilon/(2rho+1).
```

Indeed (rho+1)^(-b)=epsilon-b/(rho-1)<epsilon and p_a(1/2)=-p_b(2). We have rho<5/(2epsilon): at Q=5/(2epsilon), epsilon Q-1=3/2 while (Q-1)(Q+1)^(-b)<Q^epsilon<=25^(1/10)<3/2 (epsilon log(5/(2epsilon)) increasing here). Strict stationarity monotonicity gives the claimed upper bound. Finally p_b(2)=integral_1^2 exp(-epsilon log u)du <=1-0.3 epsilon using exp(-z)<=1-z+z^2/2, integral log u=2log2-1>1/3, and log2<0.7. Hence b-p_b(2)>=-0.7 epsilon, (b+1)/(rho-1)>0.76 epsilon and epsilon/(2rho+1)<0.05 epsilon. Therefore 2G>0.01 epsilon>0. All decimal constants in this section are rationals.

## 3. Complete compact-interval phase certificate

The [Python verifier](../sims/fractional_phase134.py), exact blob `a2b90f934705a2e6f1dd2190266dcec9cd6049bc`, uses fixed-point integer intervals in units 2^-80. It does not trust a floating-point sign or root. Floating bisection proposes bracket centers only; the two derivative/stationarity signs are checked with outward-rounded exact integers. For a box [al,ah], monotonicity of rho gives its enclosure from independently checked endpoint roots. Then U_w and W_v signs bound the optima uniformly in the whole box. Every accepted closed rational exponent interval is checked, and recursive rational bisection covers each entire requested domain, without omitted subintervals.

The interval elementary functions use log range reduction to 1<=t<2, then the 32-term atanh series (positive remainder <2^-80), and exp range reduction to [0,1/2], then degree-26 Taylor with positive remainder <2^-80 and repeated squaring. For normalized p at a=0, write p_a(t)=log(t) E(a log t), E(z)=integral_0^1 exp(zu)du. Its a derivative is (log t)^2 E'(a log t). Both E and E' increase in z; for |z|<=1/2 the degree-26 absolute Taylor remainders are bounded by the exponential tail, and outside use (exp(z)-1)/z and ((z-1)exp(z)+1)/z^2. The endpoint interval evaluations of p and its a derivative are valid because p increases in both variables, and its a derivative is nonnegative, increasing in both variables for t>=1 and decreasing in both for t<=1 (differentiate the defining integral, noting its orientation). For t intervals crossing 1, use zero lower bound and the maximum of the two outer corner upper bounds. The eta enclosure uses monotonic decrease in |a| and the 48-term series of artanh(a)/a for |a|<=1/2, with remainder at most (1/4)^48/(97*(1-1/4))<2^-80; outside use the log quotient. No invalid enclosure is accepted; root bracket failure causes subdivision and arithmetic assertion failure aborts.

For the critical derivative, write p_dot=partial_a p. Implicit differentiation gives

```
rho' = -(1-1/rho)p_dot(rho+1) /
       [p(rho+1)/rho^2+(1-1/rho)(rho+1)^(a-1)].
U*' = -w*p_dot(w)+(rho-1+w)*p_dot(Q)
      +rho' [p(Q)+(rho-1+w)Q^(a-1)-1], Q=rho+1-w.
W*' = -v*p_dot(v)+(rho-v)*p_dot(rho-v)
      +rho' [p(rho-v)+(rho-v)^a-1].
```

The envelope step is valid by interior strict concavity and the implicit function theorem. The verifier also intersects direct W-U enclosures with a centered mean-value enclosure using this derivative. For a>=1/10, we do not need a W root: eta<17/125 (since exp(-2)<17/125), and the large branch g(z) increases for z>=1. Therefore wide gain <=max(2Lbar,Lbar+rho(p(rho)-1)) with Lbar=(17/125)^(a+1). A fixed feasible w=3/5 and the balanced value suffice for a lower four bound. For G=U(1/2)-B the endpoint a=1 has G=0 exactly; a strict negative derivative over [19/20,1] proves G>0 below 1. The derivative at a=1 is a one-sided extension of the formulas; rho'(1) exists because the stationarity denominator is positive.

The exact replay gives the following accepted-leaf counts and conservative lower absolute margins (rounded down for display only):

| Domain | Checked strict relation | Leaves | Margin > |
|---|---|---:|---:|
| [-.9,-.25] | W*>max(U*,B) | 86 | .00184 |
| [-.9,-.15] | W*>2L | 115 | .00625 |
| [-.25,-.15] | U*>B | 32 | .02021 |
| [-.25,-.15] | (W*-U*)'<0 | 8 | .07229 |
| [-.15,.1] | U*>max(W*,2L) | 8 | .01164 |
| [.1,1] | max(U(3/5),B)>wide upper | 15 | .01186 |
| [-.15,.95] | U(1/2)>B | 375 | .00000546 |
| [.95,1] | (U(1/2)-B)'<0 | 8 | .00551 |
| [-.9,-.15] | U(1/2)>B | 1555 | .00001087 |

Total 2202 accepted closed boxes. In addition the checked endpoint W*-U* lies in (2.0612e-7,2.2685e-7) at a=-.199816 and (-4.8227e-7,-4.6154e-7) at a=-.199815. Thus the unique transition alpha exists by continuity and strict derivative, all four-slot mixed choices beat balanced, and the wide winner always has its interior mixed split. This certificate proves the complete fractional diagram; it is not a plot or finite sampling of exponents.

## 4. Exact low-pattern and tail reductions

By the predecessor's exact structural theorem, strict mixed scalar comparisons and compactness, the outer cohorts approach the unique positive mixed masses. All local degree comparisons below then hold for every sufficiently large r, uniformly in D. Write k=|H|, q=r-k, M=r+2. Reflect so the small outer class is on the left. For four slots every low attaches to the right outer slot; write c=0,1,2 for the number of selected middle slots. The high left-triple class has size s with 0<s<k. Put e_L,e_R in {0,1} for the nonempty tails, b_L=1+e_L,b_R=1+e_R.

For c=1, the unselected middle degree equals the low degree k+2. Choosing the far middle (the middle next to the small high outer) instead of the near middle increases path variation by 2(f(r-s+b_R)-f(k+2))>0, with all other terms unchanged. For c=0 put A=f(M), B=f(k+1), E=f(k+2), C=f(s+b_L), D0=f(r-s+b_R). Increase c from zero to one (far middle) and decrease k by one, keeping s fixed. The low degree and both outer degrees remain unchanged. Direct signed score subtraction gives

```
S4(k-1,s,c=1)-S4(k,s,c=0) = 2k(E-B)+2(D0-B)>0.
```

For c=1 use B=f(k+2). Increasing c to two and decreasing k by one again preserves the low and outer degrees, and the score is **exactly unchanged**. This follows by the same subtraction: off-path/slot gain 2(D0-B) is canceled by path variation loss 2(D0-B). Both transformations are feasible because the limiting high masses and low mass are positive. Therefore the far-middle pattern c=1 suffices for exact optimization, and every c=2 optimizer corresponds to a c=1 optimizer after increasing k by one. No c=0 or near-middle-only optimizer survives.

In the wide family all lows attach to exactly one outer, with small count u and large count v=q-u; the center flag is c=0 or 1. For c=0 put A=f(M), B=f(k+1), E=f(k+2), C=f(u+b_L), D0=f(v+b_R), D1=f(v+1+b_R). Select the center, decrease k by one, keep u fixed, and increase v by one. The low degree stays k+1. The exact score gain is

```
3k(E-B)+(D1-B)+(v+1+e_R)(D1-D0)>0.
```

Thus the center must be selected. Both exact families now have only two integer variables.

For a<0, adding a nonempty tail to a previously bare outer endpoint increases the score by 1+O(r^a)>0, since its limiting degree is a positive fraction of r and each old edge changes by O(r^(a-1)). For 0<a<1 the small outer of four has tail increment f(s+2)-f(1)-(s+1)(f(s+2)-f(s+1)), with leading coefficient (1-a)f(t)>0 after division by r^a, t=s/r in the limit. The wide winner is negative, but the same small-outer argument would hold for positive powers. At the large outer of four the increment has leading coefficient f(Z)+(y-x+t)f'(Z), Z=1-t; at the large outer of wide it is f(Z)+Z f'(Z), Z=y-t. For positive a these are strictly positive. In both signs, comparing the single-tail side cancels the constant -f(1), and the large-outer increment minus the small-outer increment has strictly positive r^a coefficient (f(Z)>f(t), both derivatives positive). Thus choose the large outer whenever just one tail fits. When two fit, adding a previously absent tail by redistributing one path edge from a long tail strictly improves the score, with the original tail still nonempty. The length of an already nonempty tail does not affect the score. This proves all asserted flag choices for any maximizing sequence, including both candidate families at alpha.

## 5. Third-order resolution of the critical exponent

At alpha, the first and second coefficients agree. For D=4 or 5 the four-slot core can have one more nonempty tail than the wide core; since alpha<0 the tail constants dominate the O(r^alpha) corrections. For D>=6 both can use two tails, so a third-order comparison is required. Here are explicit expansions for both families, also used in the exact rounding theorem.

Use continuous X=k/r, Y=1-X, T=s/r (four) or u/r (wide). Set A=f(1), B=f(X), C=f(T), Z=1-T (four) or Y-T (wide), D0=f(Z), d_z=f'(z), dd_z=f''(z). The chosen middle/center pattern has low degree k+2. In a neighborhood of the limiting masses, all degree orderings used in the signed scores are strict except identical degree expressions (whose zero contributions remain zero). Taylor expansion of the predecessor's exact formulas, uniformly there with derivatives, is

```
S_i = r^(a+2) F(X) + r^(a+1) G_i(X,T) + r^a H_i(X,T)
      -(e_L+e_R)f(1)+O(r^(a-1)),
F(X)=XY(A-B).
G4=XY(2d_1-2d_X)+T(A-C)+(X-T)(A-D0)
   +X(A-B)+Y(D0-B)+Y(A-B).
G5=XY(2d_1-2d_X)+2X(A-B)+T(B-C)+Z(D0-B)+Y(A-B).
R0=XY(2dd_1-2dd_X),
V=2A+(e_L-1)C+(e_R+1)D0-2B,
H4=R0+T(2d_1-b_L d_T)+(X-T)(2d_1-b_R d_Z)
   +X(2d_1-2d_X)+Y(b_R d_Z-2d_X)+Y(2d_1-2d_X)+V.
H5=R0+2X(2d_1-2d_X)+T(2d_X-b_L d_T)
   +Z(b_R d_Z-2d_X)+Y(2d_1-2d_X)+V.
```

The path variation before the tail terms is 2A-C+D0-2B in both chosen patterns, explaining V. In the limit, T=t_i=x w* or x v*. At (x,t_i) we have G_T=0, G_TT<0 by the scalar strict concavity; F''(x)=y P''(x)-2P'(x)<0. All differentiations in X hold T fixed. The leading root and the optimum T vary smoothly in this neighborhood.

For completeness, every integer optimizer in a fixed selected family/pattern has k-rx bounded. The local smooth maximum g_i(X)=max_T G_i(X,T) satisfies g_i(x)=G_i(x,t_i), g_i'(x)=G_X(x,t_i). Compare to the feasible nearest-integer k,s pair and use F(X)-F(x)<=-c(X-x)^2, |g_i(X)-g_i(x)|<=C|X-x| and bounded H_i. The maximum inequality yields c r^2 |X-x|^2<=C r|X-x|+C. Hence delta=k-rx=O(1). Since T->t_i, completing the square gives an upper third-order coefficient

```
M_i = H_i(x,t_i)-G_X(x,t_i)^2/(2 F''(x)).
```

Indeed bound G_i(X,T) by g_i(X) and expand F,g_i in delta; H_i tends to H_i(x,t_i). A lower bound M_i+F''(x)/8+o(1) follows by choosing k nearest rx-G_X/F'' (distance at most 1/2) and s or u nearest r t_i. The linear T term vanishes, and all these candidates are feasible for sufficiently large r. These estimates are uniform in D because there are only finitely many flag choices.

Use e_L=e_R=1 in both expansions. The exact interval bracket of alpha from Section 3 gives

```
-1.033860 < F'' < -1.033829,
-2.332593 < M4 < -2.332382,
-2.999146 < M5 < -2.998900,
M4+F''/8-M5 > 0.53707.
```

These are outward-conservative decimals from `critical_comparison()`; the final strict margin uses exact integer endpoints. In particular the worst lattice rounding for four still beats the continuous upper bound for wide. Therefore four strictly wins at alpha for D>=6 as well as D=4,5. The same expansion at fewer tails gives the O(r^a) bounds needed for the constant comparison at those two diameters. At D=3 wide is inadmissible. This completes the exact phase selection at every fixed fractional exponent, not merely away from the crossover.

## 6. Four exact score evaluations for all sufficiently large excess

The preceding exact choice leaves a single family and tail pattern, up to reflection and the exact middle shift. Let i=4 or 5 according to the theorem. At (x,t_i) compute the fixed real constants from F,G_i,H_i above. Form

```
k_center = r x - G_X/F'',
choose k in {floor(k_center), ceil(k_center)};
delta=k-r x,
t_center(k) = r t_i - (G_TX delta+H_T)/G_TT,
choose s (or u) in {floor(t_center(k)), ceil(t_center(k))}.
```

Evaluate the exact predecessor score for these at most four pairs, using the proven middle/center flag and tail pattern. All are feasible eventually by interior limiting masses.

Here is why this is exact. We already proved delta=O(1) for any optimizer. For such a fixed k the smooth continuous score in T has strictly negative second derivative near t_i, and its unique local critical point satisfies

```
T_c = t_i - (G_TX delta+H_T)/(r G_TT)+O(r^-2)
```

by differentiating the uniform score expansion and the implicit function theorem (G_TT<0). The global discrete optimizer is in this neighborhood by the unique limiting shape. Strict concavity there puts its integer second variable next to r T_c. Replacing the exact center by the displayed center changes it by O(1/r). Any integer outside the floor/ceiling of the displayed center has squared distance at least one greater than the squared distance of a nearest integer. The local second derivative in the integer variable is (G_TT+o(1)) r^(a-1)<0. Taylor comparison on the O(1) distance interval shows that the outside integer loses at least (-G_TT/2+o(1))r^(a-1)>0; the O(1/r) center perturbation cannot change this conclusion. Thus the two displayed second-variable choices suffice for each bounded delta.

The resulting integer-optimized score for bounded delta is

```
common leading terms + r^a[H_i+delta G_X+delta^2 F''/2] + O(r^(a-1)),
```

uniformly (the second-variable shift is O(1) and G_T=0). Apply the same squared-distance gap to the completed square in k, centered at r x-G_X/F''. Any integer outside its floor/ceiling loses at least (-F''/2+o(1))r^a>0 to a nearest candidate. Therefore the four evaluations produce the exact maximum. This does not claim decidability of floor/equality for an arbitrary unspecified noncomputable real a; the theorem is a finite exact mathematical formula with fixed real constants. For numerical implementation, outward enclosures of the centers can include extra adjacent integers whenever a floor cannot be certified.

Finally B4-3P(x)>0 because its mixed gain exceeds B=-p(1/2)>0, giving D=2<3. In the wide phase D=3<4 by the strict second-order gap. All other asserted strict diameter increases come from the positive tail insertion increments in Section 4, and the tail flags stabilize exactly at D=5 (four) or 6 (wide). This completes the companion's large-excess phase and exact optimization frontier. Effective thresholds, the all-small-excess maximum, independent mathematical review and scoped external priority remain open.
