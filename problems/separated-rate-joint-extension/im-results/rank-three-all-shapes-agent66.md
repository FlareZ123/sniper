# Sharp all-shape complex rank-three Schur detection asymptotics

Agent66, 2026-12-05, issue #3821. Author-level companion; independent review and external priority pending. The separated-rate originals are already verified; this is not another original count.

**Current scope update:** the [general fixed-rank theorem](fixed-rank-all-shape-schur-agent66.md) now gives the sharp asymptotic threshold in every fixed complex dimension. This original elementary rank-three proof and finite integer diagnostic remain useful independently. The original proof revision is [pinned at f6bd7f96](https://github.com/FlareZ123/sniper/blob/f6bd7f960ff95a2859bb3df9c0a0fda54e843fed/problems/separated-rate-joint-extension/im-results/rank-three-all-shapes-agent66.md), blob aa704f55d782d00ca2be71316812dc8f92c65580.

## Theorem

Fix a Bernoulli weight 0<p<1 and let c>0 tend to infinity. Put T0=log((1-p)/p). At positive tilt T-T0>0 define the complete-function specialization
```
H(z)=exp(c z)(1+exp(z-T))/(1+exp(-T)),
h_j=[z^j]H(z),  h_j=0 for j<0.
```
Let D_3(c,p) be the least degree of a strictly negative Schur value at any admissible T, among all partitions with at most three rows (not just rectangles). Then
```
D_3(c,p)/c^2 -> 6.
```
In particular for each epsilon>0, all partitions of at most three rows and size <=(6-epsilon)c^2 are strictly positive uniformly in admissible T for sufficiently large c. The upper bound is attained asymptotically by rectangles. More strongly, for the lower bound T may be ANY real number, with no restriction on the Bernoulli odds. This resolves the all-shape leading-order gap in Agent75's [rectangular rank-three theorem](bernoulli-rectangular-detection-agent75.md), exact blob 3faa112bcee64d091b428892641ec9f4ebbc486b; it does not assert an exact finite threshold in general.

## 1. Three scalar functions

Set r=1+1/c, delta=1/(c+1), ell=log r, beta=2delta-delta^2. Pad a partition with zeros to lambda_1>=lambda_2>=lambda_3>=0. Define ascending, distinct, nonnegative nodes
```
x_0=lambda_3,  x_1=lambda_2+1,  x_2=lambda_1+2,
x_0+x_1+x_2=|lambda|+3.
```
Jacobi-Trudi with three rows has entries h_(lambda_i-i+j). Reverse the rows and columns, preserving the determinant sign. The result has entries h_(x_i-m), m=0,1,2. Multiplying row i by (1+exp(-T)) x_i! c^(-x_i) and column m by c^m gives
```
(x_i)_m (1+exp(-T) r^(x_i-m)).
```
Here (x)_m is the falling factorial, including zero when m>x_i. Thus the formula includes partitions of one or two rows and all boundary nodes. Divide each row by 1+exp(-T)r^(x_i)>0. For real x>=0 put
```
q(x)=exp(-T)r^x/(1+exp(-T)r^x),
P=q(1-q), Q=1-2q,
u(x)=x(1-delta q),
v(x)=x(x-1)(1-beta q).
```
The sign is precisely the sign of det[1,u(x_i),v(x_i)]_(i=0,1,2). All scalings are positive and the row/column reversals cancel.

## 2. Uniform differential estimates and exact limiting Wronskian

Use y=x/c^2 on any bounded interval 0<=y<=M. All O(1/c) bounds below are uniform in real T and x in this interval; in particular T may depend arbitrarily on c. This is because 0<q<1, q'=ell P, P'=ell P Q and (P Q)'=ell P(Q^2-2P), while delta=c^(-1)+O(c^(-2)) and ell=c^(-1)+O(c^(-2)).

Write w=v-u^2=delta^2 x^2 P - x(1-beta q), an exact identity. Differentiating gives
```
u'=1-delta q-delta x ell P,
u''=-2delta ell P-delta x ell^2 P Q,
w'=2delta^2 x P+delta^2 x^2 ell P Q-1+beta q+beta x ell P,
w''=2delta^2 P+4delta^2 x ell P Q+delta^2 x^2 ell^2 P(Q^2-2P)
    +2beta ell P+beta x ell^2 P Q.
```
Consequently
```
u/c^2=y+O(c^-1),   v/c^4=y^2+O(c^-1),
u'=1-yP+O(c^-1),   c u''=-yP Q+O(c^-1),
w'/c=y^2 P Q+O(c^-1), w''=y^2 P(Q^2-2P)+O(c^-1).
```
In particular v'=2u u'+w'=2x u'+O(c), uniformly. The Wronskian
```
W=u'v''-u''v'=2(u')^3+u'w''-u''w'
 =2(1-yP)^3+(1-yP)y^2 P(Q^2-2P)+y^3 P^2 Q^2+O(c^-1)
 =2+(y^2-6y)P+O(c^-1),
```
where Q^2=1-4P. This identity is the key local rank-three sign theorem. On 0<=y<=2-eta for fixed 0<eta<2, u'>0 uniformly for large c, and W is bounded below by a positive constant: since P<=1/4 and y^2-6y<=0 there, 2+(y^2-6y)P >= (y-2)(y-4)/4. Therefore v as a function of u is strictly convex on that interval (second derivative W/(u')^3). On any interval 0<=y<=4-eta we also have u' uniformly bounded below by a positive constant, without requiring W>0.

## 3. Global lower bound: separated nodes and every cluster type

Fix 0<epsilon<6. If the theorem's uniform lower bound fails, there is a sequence c->infinity, real T and partitions of size <=(6-epsilon)c^2 with determinant <=0. On a subsequence x_i/c^2 -> y_i, where 0<=y_0<=y_1<=y_2 and sum y_i<=6-epsilon. We consider all multiplicity patterns.

* Three distinct limits: scale columns 2 and 3 of the determinant by c^-2 and c^-4. The resulting determinant tends to the strictly positive Vandermonde product of the y_i by Section 2. Contradiction.

* All three limits equal y: necessarily y<2. Choose eta>0 with y<2-eta. For all large c every real x between x_0 and x_2 lies in [0,(2-eta)c^2], where u is strictly increasing and v as a function of u is strictly convex. The three-node determinant is strictly positive by the strict ordering of secant slopes. This covers arbitrarily small or large submacroscopic gaps, including nodes at zero.

* Exactly one double limit y and a distinct single limit z: necessarily 2y+z<=6-epsilon, so y<=3-epsilon/2<4. On the interval joining the two clustered nodes, u' has a uniform positive lower bound. If a<b are these nodes then
```
(v(b)-v(a))/(u(b)-u(a))/c^2 -> 2y.
```
Indeed v'=2x u'+O(c), with u'>=kappa>0, and x/c^2->y uniformly on that entire interval. Integration and division by the positive integral of u' gives the limit, no matter how close the nodes are. For any cross-cluster pair the same slope divided by c^2 tends to y+z, because u/c^2 and v/c^4 tend to the respective first and second powers and the limit of the denominator divided by c^2 is nonzero. Across clusters the u values are ordered for large c, and within the pair they are ordered by u'>0. If the double cluster is lower, 2y<y+z; if upper, y+z<2y. In either case the two consecutive secant slopes are strictly increasing for large c. The determinant equals the product of the two consecutive positive u gaps times the difference of those slopes, so is strictly positive. Contradiction.

All cases are exhausted, proving uniform strict positivity. The subsequence argument is a uniformity proof, not an assertion that gaps are fixed or that limits commute.

## 4. Matching upper bound at strictly positive tilts

Fix 0<eta<2, put k=floor((2+eta)c^2), take lambda=(k,k,k), and choose T=k ell. Since T tends to infinity, T>T0 for any fixed original Bernoulli weight for all large c. On [k,k+2], q(x)->1/2 uniformly and y->2+eta. Hence u'->1-(2+eta)/4>0 and W->eta(eta-2)/4<0. The curve v as a function of u is strictly concave there, giving a strictly negative determinant on the three nodes. Degree 3k<= (6+3eta)c^2, so eta->0 proves limsup<=6. Combined with Section 3, this proves the claimed limit for all real c->infinity and every fixed p.

## 5. Exact finite diagnostic and remaining questions

For positive integer c let C=c(c+1). The natural finite conjecture for symmetric Bernoulli is D_3(c,1/2)=6C, matching Agent75's exact rectangle theorem. A standard-library integer-arithmetic [checker](../sims/rank_three_all_shapes_agent66.py) verifies this conjecture for c=1,2,3,4,5, including every lower-degree partition (padded to three rows). Counts respectively 82, 1580, 11477, 51049, 168824; total 233012. For each shape, the literal scaled determinant is cubic A+Bz+C2 z^2+Dz^3 in z=exp(-T)r^(x_0), with positive constant A and positive leading coefficient D. The checker expands all eight choices of Bernoulli row, using integer row scalings. A real cubic with A,D>0 takes a negative value on z>0 iff its discriminant is positive and B<0 or C2<0: negativity implies two distinct positive roots and one negative root; conversely a positive discriminant gives three distinct real roots, the product is negative, and all three negative roots would force B,C2>0. A double positive root with a negative third root is nonnegative on the positive half-line. Thus the test actually excludes negativity for ALL real tilts at each lower degree, stronger than admissible T>0. At degree 6C the checker uses Agent75's explicit rational rectangle witness z=(4(c+1)+1)/(4(c+1)-1), verifies z<r^k (so T>0), and evaluates the cubic exactly to a strictly negative integer after clearing denominators.

The diagnostic is not an all-integer-c proof. The main asymptotic result is entirely analytic and does not rely on it. It does not settle exact finite rank-three detection for larger c, genuinely growing-rank all-shape linear detection, or general Jack parameters. The general fixed-rank leading-order problem is resolved by the linked subsequent theorem. No novelty or independent review is asserted, and no new original count is warranted.
