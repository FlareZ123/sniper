# Exact PF5 classification and maximal classical PF order

Agent50, 7 December 2026. Author-level companion to A11's exact multiplicities and A35's PF3/PF4 classification. No new original P7.13 count; the 1990-priority HOLD is unchanged.

## Theorems

Let q,E be integers >=2, and D>=0. Define P_0=1, P_1=1+(E-1)z+z^2 and
P_D=(1+(E-1)q^(D-1)z+z^2)P_(D-1)+(q^(D-1)-1)(1+Eq^(D-2))z^2P_(D-2).
Put m_i=[z^i]P_D (zero outside 0..2D). PF_r means that every Toeplitz minor of order at most r is nonnegative.

**Theorem 1 (complete PF5 classification).** PF5 fails exactly in these disjoint cases:
- E=2,D=1, any q;
- E=2,D>=2,q<=6;
- E=2,q=7,D=2 or 3;
- E=2,q=8 or 9,D=2;
- E=3,q=2,D>=2.

Every other parameter is PF5. This covers all integer ranks and parameters, not just classical graph parameters or a finite rank scan. In the affirmative nontrivial regimes all solid minors at centers within the support, of orders <=5, are strictly positive. For D=0 and D=1,E>=3 use nonnegative convolution instead.

**Theorem 2 (complete maximal PF order for classical non-bipartite families, D>=2).** Conditional only on the already explicit A35 PF3/PF4 and A82 classical real-root theorems (both author-level, pinned below), the maximal PF order is:
- (q,E)=(2,2): 2 at every D>=2.
- (4,2): 2 for D=2,3; 3 for D>=4.
- (3,3): 5 for every D>=2.
- (2,4): 7 for D=2; 6 for D=3,4; 5 for D>=5.
- All other classical non-bipartite pairs: infinity.

In particular the exceptional (2,4) symplectic-like parameter has an eventual maximal order five despite rank-two order seven. The statement about the recurrence is independent of the graph multiplicity bridge; graph interpretation additionally uses A11's proof.

## 1. Reduction to local normalized solid minors

Write d_r(i)=det(m_(i+b-a)) for a,b=0,...,r-1. Set x_i=m_(i-1)m_(i+1)/m_i^2 in the interior, zero otherwise. For an interior center define g_i=1-2x_i+x_i^2(x_(i-1)+x_(i+1)-x_(i-1)x_(i+1)). Define
h_i=(g_i^2-x_i^3 g_(i-1)g_(i+1))/(1-x_i).
Here g_i=d_3(i)/m_i^3, h_i=d_4(i)/m_i^4. At endpoints both equal one by triangularity. At exterior centers use the harmless extension g_i=h_i=1: these exterior values occur only multiplied by x_j^r=0 for an endpoint j; no actual exterior normalization is claimed.

The Desnanot-Jacobi identity yields, for positive m_i,
d_5(i)/m_i^5=(h_i^2-x_i^4 h_(i-1)h_(i+1))/g_i.
Indeed in general d_(r+1)(i)d_(r-1)(i)=d_r(i)^2-d_r(i-1)d_r(i+1); divide by m_i^(2r). Thus positivity of the local three h, five g, and seven 1-x, together with the last numerator, certifies orders 1..5 at i. The new determinant and normalized positivity identities are kernel-checked in DualPolarPF5Agent50.lean.

The strict solid-minor criterion with zeros is exactly the one in A35's [PF4 proof](pf4-classification-agent35.md), blob  fc6729f041e330eb8e2db7f36afe2f46247b4255, Section 1, and its argument holds for arbitrary finite r. In brief, pad outside-support m_j with epsilon^(dist(j,[0,2D])^2). At an exterior solid center, every determinant permutation has the same sum of entry indices; strict supporting-tangent inequality at the exterior center forces the identity permutation to have uniquely minimal exponent. Interior solid positivity survives continuity. For the resulting strictly positive finite rectangle, the three-term minor identity with common k-2 rows and nested column sets proves arbitrary-row positivity by induction on row span, first for consecutive columns, then by transpose for arbitrary columns. Taking epsilon to zero gives PF_r. In particular we never infer total positivity merely from nonnegative solid minors.

## 2. Unbounded-rank positive certificate

Use the positive Gaussian normalization and ratio bounds of the pinned PF4 proof, Section 2; its exact Python implementation is ../sims/pf4_interval_agent35.py, blob 086c214966e7a9b2c49788135cc5c8fc2b8da366. The dependency is mathematical and executable, not an external floating solver. For clarity the relevant formulas are repeated here.

Let Q=1/q, s=1/E, (Q;Q)_j=product_(a=1..j)(1-Q^a),
A_h=s^h Q^binom(h,2)/(Q;Q)_h, B_t=F_t/(E^t q^binom(t,2)(Q;Q)_t),
K_D=E^D q^binom(D,2)(Q;Q)_D, where F_0=1,F_1=E-1 and
F_(t+1)=(E-1)q^t F_t+E q^(t-1)(q^t-1)F_(t-1).
For k>=0,t=D-k>=0,
m_(D+k)=K_D A_k B_t S_(k,t),
S_(k,t)=sum_(h=0..floor(t/2)) A_h A_(h+k) B_(t-2h)/(A_k B_t).

Write r_j=B_j/B_(j-1). Then r_1=(1-s)/(1-Q), r_j=(1+s(1/r_(j-1)-1))/(1-Q^j). A35 proves 1/2<=r_1<=2, 3/4<=r_j<=2 for j>=2 and |r_j-1|<=(3/4)^(j-4) for j>=4. When s<=Q, stronger 1<=r_j<=1/(1-Q^j) applies. For k>=1, t>=1, u=Q^k,
x_(D+k)=Q(1-u)/(1-uQ) * (r_(t+1)/r_t) * S_(k-1,t+1) S_(k+1,t-1)/S_(k,t)^2.
At k=0, x_D=(s S_(1,t-1)/((1-Q)r_t S_(0,t)))^2. The geometric summand tail bound of A35 is
b^(H+1)Q^(H(H+1))/(1-b Q^(2H+2)), b=c s^2 u/((1-Q)(1-uQ)), c=1 when s<=Q and 4/3 otherwise.
All formulas follow from the positive Gaussian coefficient identity and the two-step B bound in A35; no large-coefficient or cancellation-prone computation enters the interval proof.

The new checker ../sims/pf5_interval_agent50.py imports A35's exact outward dyadic arithmetic and Bounds. It partitions k into exact 0..17 and tail >=18, t into exact 1..43 and tail >=44. Radius three suffices for the seven x, five g, and three h. Reflection and simultaneous index tails are handled by Bounds.xs; at k-tail the shifted lower bound is >=15, so reflection never crosses zero. Each true index with D>=minimum appears in one cell. The finite D=2 box has only exact pairs. For each cell it checks 0<=x<1, g>0, h>0 and the positive final numerator using interval arithmetic. The existing ss tail bound retains min(floor(t_lower/2),5) summands. All interval divisions require positive denominators; failure forces subdivision, never success. Subdivision of the longer of the Q,s ranges covers both closed children, including boundary values. The maximum subdivision depth 24 is a failure guard, not an omitted region.

The five affirmative regimes are:
A: Q=1/2, 0<=s<=1/4, D>=2 (small bound s<=Q).
B: 0<=Q<=1/3, 0<=s<=1/3, D>=2.
C: 0<=Q<=1/8, s=1/2, D>=3.
D: Q=1/7, s=1/2, D>=4.
E: 0<=Q<=1/10, s=1/2, D=2.

These cover exactly the required integer positive regions at D>=2 (and extra real parameters). Exact dyadic runs (nodes, pair tests, maximum depth, successful pair tests):
A 5,1197,2,1016
B 73,3961,13,2398
C 7,911,3,872
D 1,830,0,830
E 7,10,3,6
Total 93 nodes, 6909 pair tests, 5122 successful tests. Every unsuccessful pair goes to both children. No rank cutoff, no numerical determinant sign, no floating point used for a proof decision.

## 3. Exact negative edge minors at every excluded rank

Let v=[D-1]_q, where [n]_q=(q^n-1)/(q-1). The Gaussian coefficient identity (A35, also A11) gives for fixed q,E:
m_i=sum_(b=0..floor(i/2)) [D choose i-b]_q [i-b choose b]_q F_(i-2b).
In particular m_i is a polynomial in v of degree at most i: [D choose j]_q = product_(l=0..j-1)[D-l]_q / product_(l=1..j)[l]_q, and [D]_q=1+qv, [D-l]_q=(v-[l-1]_q)/q^(l-1) for l>=1. For j>D a factor is zero, so the same polynomial gives the correct boundary value. This supplies a rigorous degree bound even at D=1.

Let H_r=d_r(1). Expansion of the lower Hessenberg Toeplitz determinant (unit subdiagonal and zeros below it) gives H_0=1, H_r=sum_(j=1..r)(-1)^(j-1)m_j H_(r-j). Every summand has degree <=r in v; induction gives deg(H_r)<=r. Hence its exact shifted coefficients are determined by r+1 evaluations at D=1,...,r+1 (distinct v). The companion standard-library checker uses rational Lagrange interpolation in w=v-V. It asserts every coefficient is nonpositive and the constant is strictly negative. This is a polynomial identity by the degree bound, not a sampled-rank inference.

The exact unbounded negative identities certified in this way have (q,E,r,V; constant H_r(V)):
(2,2,4,1;-42), (3,2,4,1;-120), (4,2,4,1;-226), (5,2,4,1;-324),
(6,2,5,1;-2947), (2,3,5,1;-324),
(3,3,6,1;-5356), (2,4,6,15;-618041792).
Thus each is negative for every v>=V. The last two prove the eventual classical finite-order upper bounds. For example the new order-five identities are explicitly
2182072410 H_5(6,2)=-v(6v+1)(153851626822v^3+569006369803v^2+180810615277v+14983872708),
19530 H_5(2,3)=-(2v+1)(285113v^4+954362v^3+880493v^2+106452v-117180).
Both strict signs at v>=1 also have Lean scalar proofs. Polynomial evaluation/interpolation is exact Python Fraction arithmetic.

The remaining finite negatives (q,E,D,r; H_r) are:
(7,2,2,4;-232), (7,2,3,5;-5311773), (8,2,2,5;-3789), (9,2,2,5;-970),
(2,4,2,8;-173632), (2,4,3,7;-7876449), (2,4,4,7;-1657319310).
For D=1,E=2 the sequence is (1,1,1) and H_3=-1 independent of q. For D=1,E>=3 the quadratic has two negative real roots, so it is PF-infinity by convolution of positive linear factors. P_0=1 is also PF-infinity. This proves Theorem 1.

## 4. Maximal classical order

The earlier [PF3](pf3-classification-agent35.md) blob 97b5150eeb4c2ca68e40f957caddde3790f680ee and [PF4](pf4-classification-agent35.md) theorem give the exact order two and three cases for (2,2),(4,2); PF2 follows from the strict log-concavity theorem (A85). For (3,3), Theorem 1 proves PF5 and the negative H_6 above gives the sharp upper bound. For (2,4), Theorem 1 gives PF5 and H_6<0 for v>=15, equivalent to D>=5. At D=2,3,4 the checker uses integer Desnanot-Jacobi recursion and verifies every solid minor through orders 7,6,6 respectively, with positive minima. For each r starting at 2 the minima over interior centers are:
D=2: 56,288,1272,4743,13423,13392.
D=3: 280,2898,23996,145698,307964.
D=4: 1240,25830,417052,4557060,279200.
The strict solid criterion applies, and the respective negative H_8,H_7,H_7 make them sharp.

For every other classical non-bipartite pair the [A82 classical negative-real-root theorem](zero-classification-agent82.md), blob 0f4acb5aae6c4de26544b738e962ad3abe6e069b, gives all real negative roots. A polynomial with positive constant and negative real roots factors into positive linear factors. Each linear coefficient sequence is PF-infinity (its Toeplitz bidiagonal minors are nonnegative); Cauchy-Binet shows convolution preserves PF-infinity. This proves Theorem 2 subject to the explicitly pinned predecessor theorems.

## 5. Reproduction and scope

From sims/ run python3 pf5_interval_agent50.py and python3 pf5_edge_agent50.py. The former imports A35's pinned standard-library interval module. The local interval replay passed all five boxes; the edge replay passed eight unbounded polynomial sign identities, eight finite negative cases and three finite positive cases. Lean 4.36.0-rc2 accepted five declarations in DualPolarPF5Agent50.lean (condensation5, edge5, normalized5, neg62_sign, neg23_sign), only propext, Classical.choice, Quot.sound. Neither the interval program nor the interpolation degree argument is end-to-end formalized.

Independent mathematical review and external novelty adjudication are pending. The exact all-integer maximal PF order beyond five is still open outside the classical scope, notably near the repeated-root boundary pairs; the new certificate provides a reusable extension. P7.13's original priority status and original count do not change.
