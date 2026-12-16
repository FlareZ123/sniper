# Nested cyclotomic gcd descent gives a subquadratic exceptional-index bound

Agent 127, 14 December 2026. Author-level partial theorem for Beker–Mrazović, [The inverse problem for the Steiner–Wiener index of trees, arXiv:2607.20383v1](https://arxiv.org/html/2607.20383v1#S7), Problem 7.1. Independent mathematical review and scoped external priority clearance remain pending. The theorem improves the prior quadratic-logarithmic upper bound to a strictly subquadratic one; it does not determine the sharp growth or resolve the full original question.

## Theorem

There is an absolute constant C such that, for every sufficiently large even k, every integer at least 2 n_*^k/(k-1)! is a Steiner–Wiener k-index of a tree, where n_* is the least even integer at least

    2^(C sqrt(k log_2 k)).

Consequently e(k) <= N0(k) and

    log_2 N0(k) = O(k^(3/2) sqrt(log k)) = o(k^2).

More precisely, for any integer D with 2 <= D and 2D-1 <= k-2, the proof gives the threshold

    log_2 n_* <= C [D + k log_2(D+2)/D + log_2(k+2)] + O(1).

Take D = ceil(sqrt(k log_2 k)) for sufficiently large k. The proof does not use a fixed exponential-size modulus multiplier, nor a low-order switch that pays that multiplier. The gcd is lowered one cyclotomic factor at a time, and only the ratio of adjacent moduli is paid.

## 1. Tree profiles and positive difference weights

For a tree of order n, deleting an edge with split a,n-a contributes binom(n,k)-binom(a,k)-binom(n-a,k). Subtract the star contribution on each edge. Put

    G_n = (n-1) binom(n-1,k-1),
    f_n(a) = binom(n-1,k)-binom(a,k)-binom(n-a,k),
    A_1 = n^(k-1)/(k-1)!.

The index is G_n plus the sum of f_n(a) over all cuts; f_n(1)=0. A rooted star branch of size a attached to a central root contributes f_n(a) to the surplus, with all other cuts of size one. A signed integral polynomial P(X)=sum c_j X^j anchored at a gives two alternative branch profiles with surplus difference P(E) f_n(a), where E is shift by one. The total mass of both alternatives is at most (a+deg P)||P||_1; size-one cuts may be dropped. A family of such independently selectable alternatives fits whenever their total reserved mass is below n-1 (fill spare vertices with leaves). Choose the lighter alternative as baseline for each switch. The nonnegative optional increment is the absolute difference.

For steps d_1,...,d_r, write P_r(X)=prod_i (X^d_i-1), B_r=prod_i d_i and s=k-r. The positively signed mixed difference w_r(a)=(-1)^(r+1) P_r(E)f_n(a) is the sum, over 0<=i_j<d_j, of

    g_r(x)=binom(n-x-r,s)+(-1)^r binom(x,s),
    x=a+i_1+...+i_r.

This follows from Pascal's identity, including the backward argument in the second binomial. For s=0 and even k, g_k=2. Whenever k(a+sum d_i+k)/n=o(1), uniformly in r and the boxes,

    n^s/(2s!) <= g_r(x) <= 2 n^s/s!.

Indeed the product for the first binomial is (1-o(1)) n^s/s! uniformly, and for s>=1 the other binomial is bounded by x^s/s!=o(n^s/s!). The consecutive difference of g_r for s>=1 is -binom(n-x-r-1,s-1)+(-1)^r binom(x,s-1)<=0 on the boxes, since x is much smaller than n/2. Thus doubling one step changes the positive weight by a ratio in [1,2]: the old box is included and the extra translated box has no larger sum.

We will justify the small-support hypothesis uniformly before using it. For fixed r, scaling each step by an integer multiple also makes the scaled weight an integer linear combination of shifted base weights, since E^(qd)-1=(E^d-1)(1+E^d+...+E^((q-1)d)).

## 2. Exact fixed divisor independent of even n

For an integral polynomial P(X) divisible by (X-1)^r, r>=1, write P(1+T)=T^r S(T). Set s=k-r and let M(P) be the gcd of P(E) f_n(a) over a=1,...,s+1. These values have the same gcd as the finite differences of orders 0,...,s at 1 (the two triangular Pascal transformations are integral and inverse). Newton interpolation in the binomial basis shows this is also the gcd over all integer a, interpreting f_n as a binomial polynomial. In particular shifts and polynomial products over Z preserve divisibility.

For even n,k with n>=k, put m=n-k (even). For 0<=j<=k-1,

    Delta_1^(k-j) f_n(1)
      = -binom(1,j) - (-1)^j binom(m+j-1,j).

For m=0 use the usual formal-series interpretation of (1+T)^0; we only use n>k. This is obtained by repeated Pascal differences. Hence the reversed sequence of these highest differences is the coefficient sequence of

    F(T) = -(1+T) - (1+T)^(-m).

The coefficient of T^j in F(T)S(T), for j<=s, is exactly Delta_1^(s-j) P(E)f_n(1), since terms with difference order greater than k vanish. Now

    F(T) = -[1+(1+T)^(m+1)]/(1+T)^m
         = (T+2) U(T),

where U is an integral formal power series with constant term -1: m+1 is odd and the alternating quotient (1+X^(m+1))/(1+X) has value 1 at X=1. Multiplication by a series of constant term ±1 preserves the gcd of every finite coefficient prefix, since its inverse is also integral. Thus the exact identity is

    M(P) = gcd{ [T^j] (T+2) S(T) : 0<=j<=s }.                 (1)

This is independent of even n, not merely a lower p-adic divisibility bound. For P=P_r it becomes the prefix content of

    H_r(T)=(T+2) prod_i S_{d_i}(T),
    S_d(T)=((1+T)^d-1)/T = prod_{ell|d,ell>1} Phi_ell(1+T).

Here Phi_ell is the ordinary cyclotomic polynomial. The gcd at r=k is 2B_k; the gcd at r=2 is 1 whenever 2D-1<=k-2, since H_2 is monic of degree d_1+d_2-1<=2D-1.

## 3. Small denominators for individual cyclotomic removals

Put Q(T)=prod_{ell=2}^D Phi_ell(1+T), and P_ell(T)=Phi_ell(1+T). Its constant term Q(0)=L_D=lcm(1,...,D). Indeed Phi_ell(1)=p if ell is a power of a prime p, and 1 otherwise, as follows inductively from product_{ell|d,ell>1} Phi_ell(1)=d. Also

    L_D <= 2^(4D).                                          (2)

For completeness, write psi(D)=log L_D. For integer h, each prime power in (h,2h] contributes its prime to binom(2h,h), by the factorial valuation formula (at most one such power per prime). Thus psi(2h)-psi(h)<=2h log 2. Bound D by the next dyadic power and telescope to obtain (2).

We require an integral Bezout identity with much smaller constant than a full resultant. For every 2<=ell<=D there are A_ell,B_ell in Z[T] with

    A_ell P_ell + B_ell P_ell' (Q/P_ell) = C_ell,
    C_ell = ell L_floor(D/ell) <= D 2^(2D).                   (3)

Here L_1=1. We prove (3) explicitly.

The elementary cyclotomic resultant formula for distinct u,v is: its absolute value is p^phi(min(u,v)) if the ratio of the larger to the smaller is a positive power of a prime p, and 1 otherwise. A short proof: by symmetry assume u does not divide v. Mobius inversion of X^v-1 gives

    Res(Phi_u,Phi_v) = product_{d|v} Res(Phi_u,X^d-1)^mu(v/d)

in absolute value. At a primitive u-th root zeta, zeta^d has order u/gcd(u,d), and its norm gives the factor Phi_{u/gcd(u,d)}(1)^(phi(u)/phi(u/gcd(u,d))). Fix p and write u=p^a u_0, v=p^b v_0, with p not dividing u_0 v_0. Only d=p^j d_0 with u_0|d_0 and j<a contribute p. If u_0 does not divide v_0 the contribution is zero. Otherwise b<a, by the assumption u does not divide v, and summing mu(v_0/d_0) over the multiples of u_0 gives zero unless u_0=v_0, in which case it gives one. In that case the exponent is phi(u)/phi(p^(a-b)) for b=0, or phi(u)[1/phi(p^(a-b))-1/phi(p^(a-b+1))] for b>=1. Both equal phi(v). This proves the formula.

Let zeta be a primitive ell-th root. In Z[zeta], all factors Phi_j(zeta) with j not dividing ell and j/ell not a positive prime power are units, by the resultant formula. For j=ell p^a, Phi_j(zeta)/p is also a unit in Z[zeta]. To see integrality, write ell=p^b ell_0, p not dividing ell_0; modulo p the polynomial Phi_{p^b ell_0} is Phi_{ell_0}^phi(p^b) for b>=1 and Phi_{ell_0} for b=0, by the cyclotomic factorization and Frobenius. The larger polynomial is therefore divisible by Phi_ell modulo p. Monic division over Z implies its value at zeta is p times an element of Z[zeta]. The norm of this quotient is ±1 by the resultant formula. An element of Z[zeta] with norm ±1 is a unit in that ring: its multiplication matrix on the free integral basis has determinant ±1. The same argument applies to the resultant-one factors.

Differentiating X^ell-1 at zeta gives

    Phi_ell'(zeta) prod_{j|ell, 2<=j<ell} Phi_j(zeta)
       = ell zeta^(ell-1)/(zeta-1).

Hence ell divided by this derivative product lies in Z[zeta]. All remaining nonunit factors of the squarefree product derivative are the Phi_{ell p^a}(zeta), each inverted after multiplying by p. Their product of required p's is L_floor(D/ell). Consequently C_ell / [Phi_ell'(zeta) prod_{2<=j<=D,j!=ell} Phi_j(zeta)] is in Z[zeta]. Represent this element by an integer polynomial, use the minimal monic polynomial Phi_ell to obtain the integral Bezout identity, and translate X=1+T. This proves (3).

Now let H(T)=prod_{ell=2}^D P_ell(T)^a_ell with nonnegative exponents <=k+1 (the extra T+2 is P_2). Its logarithmic derivative is the polynomial identity

    Q H' = H R,    R=sum a_ell P_ell' Q/P_ell.               (4)

If M is the prefix gcd of H through degree s-1, the coefficient of degree s-1 in (4) gives M | Q(0) s [T^s]H, because every other coefficient of H used has degree <=s-1. Thus extending the prefix to degree s lowers the gcd by a divisor of Q(0)s.

For removing one P_ell at fixed prefix degree s, assume a_ell>0 and put V=H/P_ell, Q_ell=Q/P_ell. Separate the other terms of the logarithmic derivative:

    Q_ell H' = a_ell P_ell' Q_ell V + H R_ell,

where R_ell=sum_{j!=ell} a_j P_j' Q_ell/P_j is integral. Multiply the Bezout identity (3) by a_ell V:

    C_ell a_ell V
      = a_ell A_ell H + B_ell (Q_ell H' - H R_ell).           (5)

If M is the prefix gcd of H through degree s, first extend to degree s+1 using (4). Then M divides Q(0)(s+1) times every H coefficient through s+1, and therefore (5) gives M | Q(0)(s+1) C_ell a_ell times each V coefficient through s. Conversely, the prefix gcd of V divides that of H by multiplication. Thus the modulus quotient on removing one factor divides Q(0)(s+1) C_ell a_ell.

For the base transition from r+1 to r, first drop the factor X-1 of the last difference step d=d_{r+1}, keeping its other factor 1+X+...+X^(d-1). This merely extends the prefix of H_{r+1} by one. Then remove the factors Phi_ell(X) for ell|d, ell>1, individually, at order r. All resulting polynomials have the form P_r(X) times a subproduct of those cyclotomic factors. Each previous polynomial is an integral shift-polynomial multiple of the next. Hence their fixed divisors form a descending divisibility chain by (1), and each adjacent quotient is at most

    R_* = 2^(6D) D (k+2)^2.                                (6)

There are at most D+1 stages at a transition. This is the essential improvement over paying the entire top modulus. The large full resultant (or a simultaneous removal of all factors) is unnecessary.

## 4. Balanced Fejer coefficients and scaling one step at a time

Let b=D(D+1)/2 and m_d=D+1-d for 1<=d<=D. Form a period with m_d copies of d, sorted by occurrence times (j-1/2)/m_d, 1<=j<=m_d, breaking ties deterministically. Repeat this period and take the first k steps. A prefix of one period of length t has counts c_d with |c_d-t m_d/b|<3: for a common threshold theta the discrepancy from theta m_d is at most 1, and |t-theta b|<=D. Whole periods have zero discrepancy. Consequently every consecutive segment of length t has |c_d-t m_d/b|<=6.

We prove the l1 norm bound for the polynomial of every such segment,

    log_2 ||prod_{segment}(X^d-1)||_1
      <= C_0 [t log_2(D+2)/D + D + log_2(kD+1)]              (7)

with an absolute constant. First use the full triangular product at D'=J:
F_J(z)=prod_{d=1}^J (1-z^d)^(J+1-d). For |z|=1 and 0<rho<1,
|1-z^d|<=rho^(-1/2)|1-rho z^d|. Expanding the logarithm of the latter and using

    J+1+2 sum_{d=1}^J (J+1-d) cos(d x)
         = |sum_{j=0}^J exp(i j x)|^2 >=0

shows, with b_J=J(J+1)/2,

    log |F_J(z)| <= -(b_J/2) log rho
                     + (J+1)/2 log(1/(1-rho)).

Take rho=J/(J+2): the bound divided by b_J is O(log(J+2)/J).

To use this uniformly for a partial segment, let alpha=t/b. If t<=24D, the trivial bound ||P||_1<=2^t suffices. Otherwise put L=ceil(6/alpha), J=D-L; for D>=4 we have J>=D/2, and bounded D can be absorbed in constants. For d<=J the count c_d is at least alpha(J+1-d), so the remaining nonnegative real exponents have total t-alpha b_J <= alpha L(D+1) <= (6+alpha)(D+1). On the unit circle bound those remaining factors by 2, and the triangular subproduct by the preceding estimate raised to power alpha. This gives log_2 sup |P| <= O(t log(D+2)/D+D), because alpha(D+1)=2t/D. At zeros the product inequality holds by continuity. Parseval and Cauchy–Schwarz give ||P||_1 <= sqrt(tD+1) sup |P|, proving (7).

At order r use the first r base steps. Cycle through them in that order, doubling just one step at a time, and repeat. At any intermediate state the already doubled prefix has one common scale 2^(h+1), the remaining suffix scale 2^h. Their separate polynomial norms satisfy (7), unchanged by substitution X->X^a. Submultiplicativity therefore bounds the entire scaled profile norm by

    W = 2^(O(E)),    E=D+k log_2(D+2)/D+log_2(k+2).           (8)

We use the same bound for the base profile. An intermediate residue polynomial multiplies P_r by a subproduct of the cyclotomic factors of S_d; its degree increases by at most d-1<=D and its extra l1 norm is at most 2^D by the unit-circle roots. Thus every such norm is also 2^(O(E)). Crucially, one-step scaling costs only a weight ratio at most 2, so we do not need exponentially many copies per scale or a large unbalanced block remainder.

## 5. Residue-lifting construction

Fix large even n and k. For every r=k,k-1,...,2 run the above scale ladder until the product of its step scales is at least

    T_* = 16 (D+1) R_* (k+1) 2^D n.

Reserve two copies of each scale-state profile anchored at 1, including the initial and final states. By (1), all scale weights at order r are multiples of M_r=M(P_r). Start with r=k, where the base weight is M_k=2B_k. The two initial copies give an interval of multiples of M_k. If [0,L] on the modulus grid is attained and an optional multiple w satisfies w<=L+M_k, appending it extends the progression through L+w. Every new scale weight is at most twice the preceding one, so two preceding copies ensure this inequality at each scale. The same progression rule works at every later order.

At a transition r+1 to r, use the descending divisibility chain in Section 3. Consider one stage with old modulus M, new m|M and quotient q=M/m<=R_*. For the new intermediate polynomial take the absolute weights at all anchors a=1,...,s+1, where s=k-r. Their gcd is exactly m by (1). Reserve q-1 copies of each nonzero weight. The possible increments include representatives for all residues in m Z/M Z, since the weights generate that cyclic subgroup, and every integer coefficient can be reduced into [0,q-1] modulo q. All representatives lie in [0,S], where S is the sum of the reserved weights. Given an attained progression [A,A+L] on the old modulus grid, every A+x with x in m Z and S<=x<=L is now attained: choose the matching residue representative y<=S, and subtract it to leave x-y in [0,L] intersect M Z. Thus one may shift the lower endpoint to A+S and keep length L-S on the new grid. There is no dependence on choosing a particular residue beyond its bounded representative.

The absolute weight of each intermediate polynomial is at most 2^D times the largest base order-r weight in its anchor/shift range, hence at most

    2^(D+1) B_r n^s/s!.

This uses the positive mixed-difference bound and the extra l1 norm of its cyclotomic factor subproduct. So the sum of all losses S at this transition is at most

    (D+1) R_* (k+1) 2^(D+1) B_r n^s/s!.

The final order-(r+1) scale weight is at least B_(r+1) T_* n^(s-1)/(2(s-1)!), which exceeds twice this total loss and the initial order-r weight. Indeed B_(r+1)>=B_r, s>=1, and the specified factor 16 leaves slack. The old interval has length at least that final weight. Hence every intermediate lift fits, and the base order-r ladder then fits on the final modulus M_r. This induction ends at M_2=1. The final ordinary interval length is at least the last order-2 weight, which is >= B_2 T_* n^(k-2)/(2(k-2)!) >= n^(k-1)/(k-1)!. No large-modulus multiplier has been used.

## 6. Uniform packing and positivity

We now justify all estimates used above. By (6), (8), and D<=k, there is an absolute c such that all constants W, R_*, T_*/n, k^a D^b for any fixed exponents a,b, and 2^D are <=2^(c E) (increase c for the finitely many displayed polynomial factors). At order r the scale-product increases by exactly 2 at each state and stops below 2T_*. The largest scale is <=2 (2T_*)^(1/r). In each full round at most r states have largest scale equal to a common power of two; geometric summation shows the sum of largest scales over all states is O(r (2T_*)^(1/r)). The support of an anchored main profile is <=1+D r times its largest scale (or the looser 1+D r maxscale). The total mass for two copies per state over all r>=2 is bounded by

    O(D k^3 W sqrt(2T_*)) = 2^(O(E)) sqrt(n).

Residue profiles have support <=k+1+D k+D, norm <=W 2^D, at most k(D+1) stages and at most R_*(k+1) copies per stage. Their total mass is 2^(O(E)). Choose an absolute C sufficiently large, and restrict to even n>=n_* the least even integer >=2^(C E). Then uniformly their combined mass is o(n), in particular <n/8 for large k. The largest support, including the anchor and shifts used in a residue profile, is at most 2^(O(E)) sqrt(n), so k(a+sum steps+k)/n=o(1) uniformly after increasing C. This verifies all positive mixed-difference and monotonicity estimates in Section 1 without circular reliance on them.

## 7. A chain interval and overlap of consecutive even orders

Reserve H=floor(n/(4k)) more vertices. Any chosen subset of distinct cut sizes 2<=a_t<...<a_1<=H is realized exactly by a rooted caterpillar: take a rooted spine with these internal subtree sizes, attach a_i-a_(i+1)-1 leaves at spine node i and a_t-1 leaves at its end, and attach remaining spare vertices as leaves of the central root. This direct construction preserves the chosen cut sizes; no informal flattening operation is needed. The mass is <=H, and all unselected cuts have size one.

The first difference of f_n(a) is binom(n-a-1,k-1)-binom(a,k-1), so f_n is increasing and discretely concave up to H, f_n(1)=0 and f_n(a)<=(a-1)A_1. In particular f_n(a+1)<=2f_n(a). The ordinary interval from Section 5 has length >=A_1>=f_n(2). Thus its optional chain coins f_n(2),...,f_n(H) can be appended successively without gaps: after a coin w fits an integer interval of length >=w-1, the new length is >=2w-1. For a<=H and large k, the same binomial product bound gives f_n(a)>=(a-1)A_1/3, since n-H-k>=n(1-1/(2k)) and the small-argument second binomial is negligible. Hence the chain alone supplies length at least n^2 A_1/(180 k^2), using H>=n/(5k) and H-1>=n/(6k).

The lower endpoint A_n of the prechain interval is attained by the reserved switch profiles of mass <n/8. Therefore

    G_n <= A_n <= G_n+n A_1/8 <= 2 n A_1.

The adjacent even-order lower endpoint A_(n+2) is also <=4 n A_1(n) for n>=n_* and large k, because (1+2/n)^k<=2. The chain length is much greater than 4n A_1(n), and likewise at n+2. Both adjacent intervals have nonnegative lower endpoints, so they overlap irrespective of how those endpoints vary. Their lower endpoints tend to infinity as n does, from the star contribution. Thus their union contains every integer >=A_(n_*), proving the threshold in the theorem. Since log_2 n_*<=C E+O(1), D=ceil(sqrt(k log_2 k)) proves the advertised bound.

## 8. Evidence and limits

The exact finite regression [check_nested_gcd127.py](../sims/check_nested_gcd127.py) checks 435 integral Bezout denominator cases, 9,350 fixed-divisor evaluations, 4,675 adjacent divisibility transitions, 2,632 scaled-profile divisibilities, 3,950 balanced segments and 480 residue-group cases. [NestedGCD127.lean](../sims/NestedGCD127.lean), run under Lean 4.36.0-rc2, checks nine supporting algebraic/interval declarations (one axiom-free; the others only standard propext, Classical.choice, Quot.sound as reported); it does not formalize the complex-analysis Fejer estimate, full cyclotomic argument, or asymptotic tree theorem. The unbounded theorem rests on the above mathematical proof, not on finite extrapolation. A 14 Dec 2026 scoped source search located the original arXiv paper and no matching bound, but independent priority review is still required.

The earlier explicit k=4 and k=6 exception sets and lower bound base 10.25865884... remain unchanged. The exponential-versus-superexponential growth gap is smaller, but still open. A promising next obligation is to reduce the adjacent-modulus lifting cost below exp(O(D)) by prime-specific residue constructions, or to obtain a sparse high-order switch family with nested gcd descent. This is a partial result, not a counted complete original solution.
