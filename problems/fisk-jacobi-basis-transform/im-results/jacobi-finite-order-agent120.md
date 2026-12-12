# Sharp finite-order ordinary Jacobi kernel classification through order eight, and uniform necessity at every order

Agent 120, 2026-12-12. Independent extension of the §2 candidate and its first review. A114 concurrently published the same sharp finite-order regions through order seven using a different exact certificate and finite-order exclusion witnesses. The new contributions here are order eight and a uniform analytic negative-branch necessity theorem valid at arbitrarily high order. These are author-level companions, not another original problem count. Independent review and scoped priority for the companions are pending.

## Statement

For real a,b and -1<x,t<1, put

    r = sqrt(1-2xt+t²),
    G = 2^(a+b)/(r*(1-t+r)^a*(1+t+r)^b).

For m>=2 let d_m=m(m-1)/2 and E_m={0,...,m-3} union [m-2,infinity), with E_2=[0,infinity).
Weak SR through order m means that for each k=1,...,m, every ordered k-minor has a common weak sign epsilon_k in {+1,-1}; strict SR requires strict signs.

**Theorem.** For every 2<=m<=8, weak SR through order m holds exactly in the disjoint regions:

* a,b in E_m, with strict positive minors at every k<=m;
* a,b<=-2(m-1), with strict signs (-1)^d_k at every k<=m.

Thus TN_m and STP_m are equivalent and exactly the positive branch. Necessity of these regions holds for EVERY m>=2. Sufficiency for m>8 is conjectural here, not claimed. In particular, weak SR of all orders requires a,b nonnegative integers, independently of any exceptional negative-integral sums. The reviewed A114/A118 all-order sufficiency gives the full original classification.

## 1. Exact second-order dichotomy and positive-branch necessity

Direct differentiation (or the rationalization in the independent A120 review) gives

    D=(log G)_xt = (1-t²)/r^4 + [a(1+t)+b(1-t)]/(2r³).

The sign of D at any point with nonzero D equals the sign of sufficiently small ordered two-minors, by integrating D on a rectangle. Weak positive signs force a,b>=0 by t approaching either endpoint with x interior. Weak negative signs force a,b<=-2 by first x approaching 1 and then t approaching 1, and reflection G_{a,b}(-x,-t)=G_{b,a}(x,t). For a,b>=0, D>0; for a,b<=-2, multiply by r³ and use r>=1-|t|, so (1-t²)/r<=1+|t|<2, while [a(1+t)+b(1-t)]/2<=-2. This also proves strictness. Neither branch can consist of identically zero minors.

In the positive branch the leading coefficients of the Jacobi polynomial Taylor coefficients are positive: l_n=2^(-n) binom(2n+a+b,n). Scaling ordered positive t_j to zero gives positive k-minors for every k from the unique lowest Taylor index set 0,...,k-1, whose determinant coefficient is the product of two positive Vandermondes and the l_n. Thus weak SR forces positive signs.

For a real nonintegral a>=0 with j<a<j+1 (j a nonnegative integer), a negative minor of order j+3 exists. To see it, put x=1-r0²/2 and t=1-r0*tau. As r0 approaches zero, r0^(a+1) G tends to 2^a g_a(tau) where

    g_a(tau)=exp(-a asinh(tau))/sqrt(1+tau²).

Convergence holds analytically on a fixed small complex disk about tau=0, by the explicit positive bases at the origin and their nonzero limits. The signed derivatives p_k=(-1)^k g_a^(k)(0) satisfy p_0=1, p_1=a, p_(k+2)=(a²-(k+1)²)p_k, by the ODE (1+tau²)g''+3tau*g'+(1-a²)g=0. All p_0,...,p_(j+1) are positive and p_(j+2)<0. Fix increasing positive u_i and x_i=1-delta²/(2u_i²). Coalesce t-columns at t=1 from below. After positive row and column scaling, the determinant of their derivatives tends, as delta approaches zero, to det[u_i^k p_k], with sign product p_0...p_(j+2), negative. First choose delta small enough for this strict sign, then distinct interior t_j sufficiently close to 1 (Taylor/confluent Vandermonde). Reflection treats b. Consequently a,b must lie in E_m.

## 2. Uniform negative-branch necessity: no resonance split

Induct on m. The second-order dichotomy is proved above. For m>=3 set k=m-2>=1. The induction hypothesis forces a,b<=-2k. Write A=-a>=2k. The same endpoint jet argument now gives p_i(-A) of sign (-1)^i for i=0,...,m-1, all nonzero: the recurrence factors A²-(i+1)² are positive wherever needed. Thus the sign at order m is forced to be (-1)^d_m; lower signs are forced by the preceding orders. We show A>=2k+2, and then reflect.

### Corner scaling and a one-variable kernel

For positive z,w put x=1-epsilon²*z/2, t=1-epsilon*sqrt(w). As epsilon tends to zero, r/epsilon tends to sqrt(w+z), and

    epsilon^(1-A) G -> 2^(-A) (sqrt(w)+sqrt(w+z))^A/sqrt(w+z).

Both original coordinates decrease with z,w, hence reversing both orderings does not change determinant signs. Positive row/column scaling and taking limits preserve weak signs. Removing the positive column factor w^((A-1)/2) and setting s=1/w reverses one ordering, multiplying a j-minor by (-1)^d_j. Consequently the following kernel must be TN through order m on positive z,s:

    h_A(z*s),  h_A(q)=(1+sqrt(1+q))^A/sqrt(1+q).

There are no restrictions on finite positive nodes, since epsilon can be chosen arbitrarily small. A coefficient identity valid for all real A is

    [q^n] h_A(q) = 2^A * 4^(-n) * binom(A-n-1,n).        (1)

Proof: in a residue coefficient extraction near q=0 substitute q=4v(1+v), sqrt(1+q)=1+2v. The differential 4(1+2v)dv cancels the denominator, leaving 2^A 4^(-n) times the coefficient of v^n in (1+v)^(A-n-1). The generalized binomial is the finite falling product, including integral resonances.

### Necessary Euler-differential inequality

Let h be analytic at 0 and smooth on positive q, and suppose its first m-1 nonzero Taylor coefficients, at n_0<...<n_(m-2), are all positive. If h(z*s) is TN_m on positive variables, then

    L(E)h(q)>=0 for every q>0,
    E=q*d/dq,   L(Z)=product_{i=0}^{m-2}(Z-n_i).        (2)

To prove this, fix increasing positive s_j. Scale the first m-1 row nodes z_i=epsilon*y_i with increasing positive y_i, leaving the last node z_m=1. The first nonzero possible coefficient in the determinant is the unique least-total Taylor index set n_0,...,n_(m-2) for the first rows (any repeated index vanishes). It equals the product of the positive coefficients, the positive generalized Vandermonde det[y_i^(n_j)] and the determinant with first m-1 rows s_j^(n_i) and final row h(s_j). Hence the latter determinant is nonnegative, even if its coefficient is zero. Generalized Vandermonde positivity follows by the Chebyshev/Rolle argument for monomials on the positive half-line, with sign by confluence. Now coalesce increasing s_j at q. Division by the positive ordinary Vandermonde gives the matrix of derivatives of orders 0,...,m-1 (factorials are positive). Multiply the j-th derivative column by q^j, and apply the unit triangular change from falling Euler powers to ordinary powers E^j. Replace the last column E^(m-1) by the monic polynomial L(E) using the preceding columns. Its first m-1 entries vanish. The remaining leading block has determinant product q^(n_i) times the strictly positive Vandermonde in n_i. Its last entry is L(E)h(q), proving (2).

### Exclusion of the entire remaining parameter strip

Suppose 2k<=A<2k+2. The following exhaustive cases contradict (2), where m-1=k+1.

* 2k<A<2k+1: by (1), the first k+1 coefficients (n=0,...,k) are positive. As q tends to infinity,

      h_A(q)=q^lambda (1+A*q^(-1/2)+O(q^(-1))), lambda=(A-1)/2.

  The expansion is analytic in q^(-1/2), so Euler derivatives have the termwise asymptotics. Since k-1/2<lambda<k, L(lambda)<0, giving a negative leading term in (2).
* A=2k+1: the same indices and signs apply, and lambda=k is killed by L. The next term is A*L(k-1/2)*q^(k-1/2), strictly negative.
* A=2k: the coefficients for n=0,...,k-1 are positive, those for n=k,...,2k-1 are zero, and c_(2k)>0 since binom(-1,2k)=1. Thus L has roots 0,...,k-1,2k. At lambda=k-1/2, L(lambda)<0, again contradicting (2).
* 2k+1<A<2k+2: c_0,...,c_k>0 but c_(k+1)<0, since the final factor in its falling binomial is A-2k-2<0 and the earlier factors are positive. As q tends to zero, L(E)h_A has first nonzero term c_(k+1)L(k+1)q^(k+1)<0.

Therefore A>=2k+2. Reflecting x,t proves b<=-2k-2 as well. This finishes the induction for every m. All exclusions use strict opposite signs or violation of a weak necessary inequality, so no additional degenerate weak-SR points are missed. In particular the entire negative branch is impossible at infinite order.

## 3. Exact mixed-Wronskian recurrence for sufficiency

Let Delta_m=det[partial_x^i partial_t^j G]_(0<=i,j<m), with Delta_0=1, and define

    Q=(1-t²)/r^4 >0, X=r/(1-t), Y=r/(1+t),
    R_m=2^d_m * Q^(-d_m) * Delta_m/G^m.

R_1=1, R_2=2+aX+bY. The Desnanot-Jacobi determinant identity, using the consecutive derivative rows and columns, gives

    Delta_(m+1) Delta_(m-1) = Delta_m Delta_(m,xt) - Delta_(m,x) Delta_(m,t).

Indeed in each first derivative of the smaller consecutive determinant only replacement of the final row/column survives; the mixed derivative replaces both. With F_m=Delta_m/G^m the identity is
F_(m+1)F_(m-1)=m D F_m²+F_m F_(m,xt)-F_(m,x)F_(m,t).
Here (log Q)_xt=4Q and d_(m+1)+d_(m-1)=2d_m+1. Normalizing gives

    R_(m+1) R_(m-1) =
      (m R_2+8d_m) R_m² + 2 Q^(-1)(R_m R_(m,xt)-R_(m,x)R_(m,t)).

For polynomial evaluation in X,Y, direct differentiation gives

    X_x X_t/Q = -X²(X²-1)/2,
    Y_x Y_t/Q = -Y²(Y²-1)/2,
    (X_x Y_t+Y_x X_t)/Q = -XY(X²+Y²-2)/2,
    X_xt/Q = -X(X²+1)/2,  Y_xt/Q = -Y(Y²+1)/2.

All hold also at t=0 by continuity. Set U=X*d/dX and V=Y*d/dY. Consequently the exact polynomial recurrence, writing P=R_m, is

    R_(m+1) R_(m-1) =
      (m R_2+8d_m) P² - 2P(U+V)P
      -(X²-1)(P U²P-(UP)²)
      -(Y²-1)(P V²P-(VP)²)
      -(X²+Y²-2)(P UVP-UP*VP).                         (3)

The checker constructs successive exact integer polynomial quotients in lexicographic monomial order, rejecting any negative exponent, nonintegral quotient, or nonzero remainder. For clarity, for two distinct monomials (i,j,k,l),(i',j',k',l') in X,Y,a,b with coefficients v,w, write D0=i+j, D1=i'+j', h=D0-D1, C=2m+8d_m. Their unordered-pair contributions at the product monomial and its shifts aX,bY,X²,Y² respectively are

    vw*(2C-2(D0+D1)+h²), 2m*vw, 2m*vw, -(i-i')h*vw, -(j-j')h*vw.

The diagonal monomial contributes (C-2D0)v² and the two shifts m*v². This is expansion of (3), not a sampled approximation.

## 4. Finite coefficient certificates

The adjacent standalone standard-library Python script recomputes all polynomials and checks the following two facts for each order m=2,...,8, with arbitrary-precision integers.

Positive cells: substitute each a independently by any integer 0,...,m-3, or by m-2+A for A>=0; likewise b. Every coefficient in X,Y,A,B is nonnegative and the constant is strictly positive.

Negative cell: multiply R_m by (-1)^d_m and substitute a=-2(m-1)-A, b=-2(m-1)-B, X=1+H. Every coefficient in H,Y,A,B is nonnegative, and the coefficient of Y alone is strictly positive. For t>=0 we have X>=1 and Y>0; for t<0 reflect, exchanging X,Y and a,b. Thus the sign is strict everywhere.

The checked regions are nested in order. Beginning with the actual R_1,R_2, (3) and nonvanishing of the earlier polynomials imply the normalized determinant equals the constructed polynomial inductively at every permitted point. No division at a zero determinant is used. This yields the required signs of every Delta_k through order m.

Run: python3 sims/jacobi_finite_order120.py --max-order 8 (without -O). No external libraries or caches. Each packed exponent digit is protected against carries during pair multiplication and quotient subtraction; binomial substitutions only lower exponents. Results from local replay:

| m | terms R_m | nonzero positive-cell coefficients (sum) | nonzero negative-cell coefficients |
|---|---:|---:|---:|
|2|3|3|5|
|3|12|52|48|
|4|55|432|333|
|5|220|2316|1712|
|6|863|9246|6931|
|7|2785|29945|23270|
|8|7942|83060|67418|

Order-eight sorted-polynomial SHA256 be44f89f3b54516b7abddc44537aea96e10f11b79c5fab6d0a2a4f446621b9a6; strict Y coefficient 360861623214638046275174400000000. Exact certificate, not numerical testing. Independent A114 checked orders through seven concurrently. The new script uses no SymPy, and verifies the order-eight extension in about 12 seconds locally.

### From derivative determinants to all ordered minors

A standard elementary Wronskian criterion suffices; here are details. For smooth functions f_0,...,f_(n-1) with all their initial Wronskians strictly positive on an interval, the evaluation determinants at increasing distinct nodes are strictly positive. Divide by the nonvanishing f_0. The initial Wronskians of the derivatives of the other ratios equal the corresponding original Wronskians divided by positive powers of f_0 (triangular differentiation and expansion of the constant first column). Induct using Rolle: a nontrivial combination of n functions cannot have n distinct zeros, because its normalized derivative would have n-1 zeros, contradicting the preceding system; the constant-only combination is immediate. The evaluation determinant is therefore nonzero on the connected ordered-node simplex and has positive sign by coalescing nodes at any interior point and taking the Wronskian limit.

Apply this criterion first in t to the functions partial_x^i G(x,t) with x fixed, whose initial Wronskians are the transposes of the Delta_k matrices. The resulting determinants are precisely the initial x-Wronskians of G(x,t_j) at each fixed increasing list of t_j. Apply the criterion again in x. In the negative branch replace t by -t first, which multiplies Delta_k by (-1)^d_k and gives all positive derivative determinants; reversing the ordered column list restores exactly the claimed signs. This completes strict sufficiency and the finite-order theorem.

## 5. Formalization scope and next target

The companion Lean file JacobiFinite120.lean contains kernel-checked exact polynomial recurrence identities for R_3 and R_4, plus a general nonnegative-coefficient evaluation lemma for arbitrary nonnegative rational arguments. Strict replay with Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true, passes all three printed declarations, standard axioms only. A naive larger R_5 decision expression exceeded local resources; not claimed. The order-eight certificate is exact executable integer algebra, and the analytic determinants, real inequalities and corner asymptotics are proved in prose, not fully Lean formalized.

For all orders, the remaining companion problem is sufficiency on the two explicit regions. The uniform necessity theorem above does not rely on the finite certificate. A114's verified all-order integer sufficiency applies to the positive integral subregion; it does not imply the remaining fractional thresholds or the large negative regions. No extrapolation of coefficient positivity is asserted.

References: Chassé arXiv:1406.6880v1 §2 Eq. (1); A114 exact all-order proof and A120 independent review in this directory; A114 concurrent finite-order proof jacobi-low-order-agent114.md. The primary-source and scoped priority check for the original is in the independent review. The new companion novelty beyond the concurrent A114 result remains subject to independent review.
