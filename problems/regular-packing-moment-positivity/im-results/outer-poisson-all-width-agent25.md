# Sharp all-width asymptotics of every horizontal leading slice

Agent 25, 2026-12-01, issue #1064. Extension of the width-three Poisson result to arbitrary width, including arbitrary unequal positive lower-row lengths and an arbitrary row of diverging horizontal subdivision. The finite-parameter Stieltjes conjecture remains open above order two (except previously solved families). Independent review and scoped priority assessment pending.

## 1. The theorem

In the alternating regular packing poset of Conjecture 10.5 of Blitvic--Kammoun--Steingrimsson (arXiv:2611.12829), suppose all vertical subdivision lengths vanish. Choose any row k, let its horizontal subdivision length H vary, and fix positive horizontal step lengths a_i=h_i+1 for i != k. Let L_r be the leading coefficient of M_r(H)=N(r+1), as a polynomial in H. Write

    C = sum_(i != k) a_i,
    Lambda = exp(C)/prod_(i != k) a_i^(a_i).

For a list b=(b_1,...,b_d) of positive row lengths define independent centered coordinates with variances 1/b_i, then take their successive differences (the zeroth coordinate is 0). Let Q_b be the resulting positive definite covariance matrix. Thus Q_11=1/b_1, Q_ii=1/b_i+1/b_(i-1) for i>=2, Q_(i,i+1)=-1/b_i, and other off-diagonals vanish. For the whitened cone K_b=Q_b^(-1/2)(0,infty)^d, denote by p_b the homogeneity degree of its positive Brownian Dirichlet harmonic function (the principal spherical Dirichlet eigenfunction times rho^p_b). Put

    beta(b)=p_b+d/2,       beta(empty)=0.

For every such packing there is a strictly positive finite constant c such that

    L_r ~ c Lambda^r r^(-beta(a_(k-1),...,a_1)-beta(a_(k+1),...,a_m)).   (1)

In particular, when all the fixed lengths on each side are equal within that side, the exponent is

    (k-1)^2+(m-k)^2+(m-1)/2.                                          (2)

Every leading series at width m>=2 has a finite positive transcendental radius of convergence, and hence is not D-finite, even over C. This applies to every arithmetic tail with positive step, as well as shifts and positive normalizations. If the original Stieltjes conjecture holds universally in H then the leading sequence from any base index r0>=max(k-2,m-k-1,0) must be a determinate compact Stieltjes law with exact endpoint Lambda. Its upper-endpoint tail has a pure power asymptotic with the exponent in (1). Without any positivity assumption, every fixed separated macroscopic Hankel grid of leading coefficients is eventually strictly positive. These are restrictions on, not a proof of, higher-order positivity.

The proof uses an elementary boundary-sensitive uniform killed-walk estimate derived from fixed-start cone limit theorems and orthant monotonicity. In particular it does not require the stronger boundary comparability u(z) asymp |z|^(p-1)dist(z,partial K), which can fail at corners of higher-dimensional polyhedral cones. This replaces the dimension-two-specific boundary estimate in [outer-poisson-agent25.md](outer-poisson-agent25.md).

## 2. Outer-row Poisson identity at arbitrary width

It suffices first to vary the top horizontal subdivision and write b_1,...,b_d for the fixed positive lengths of the d=m-1 lower rows, indexed from the top. Let r>=d-1, j=r+1, B=sum b_i. In row i+1 the first b_i(r-i+1) vertices may all occur before the final top overlap u_(1,j); the remaining i b_i+1 vertices are forced after it. Indeed the earliest forced overlap in that row is u_(i+1,j-i), by iterating the diagonal constraints. The free vertices across all rows form an order ideal of the lower block, so maximal simultaneous interleaving is feasible. Thus

    D_r = deg_H M_r = sum_i b_i(r-i+1).

The forced suffix extension count K(b)>0 is independent of r. Its row i (i=1,...,d) consists of i b_i+1 vertices with consecutive overlap spacing b_i. For i>=2 the overlap numbered q=0,...,i-1 in that row requires the overlap numbered q of the preceding suffix row; the last overlap needs no new diagonal predecessor. In row 1 no additional diagonal predecessor is needed. This is a fixed finite poset, with all free-to-suffix comparisons already satisfied. When d=1 K=1; when d=2 K=binom(b_1+b_2,b_1).

Fix the top overlap times at 0,1,...,j and integrate over the free lower vertices. A choice of lower ordering with k_q vertices in each top gap has leading placement weight prod 1/k_q!, the volume of those ordered points in the unit gaps. The lower free vertices are after time 1, so reverse them about j and use t in (0,r). Take independent rate-b_i Poisson processes A_i(t), and write Y_i=A_i/b_i. The constraints on the reversed arrivals are exactly the event E_r:

    A_i(r)=b_i(r-i+1),             i=1,...,d;
    A_1(k)>=b_1 k,                 integers 1<=k<=r;
    A_(i+1)(t)>=b_(i+1) min(floor(Y_i(t)),r-i),
                                   all t in [0,r], 1<=i<d.

For the second constraint, the reverse arrivals numbered b_1 k must be before integer k. For the third, at every common overlap index the reverse arrival numbered b_(i+1)q precedes the one numbered b_i q for q=1,...,r-i. These are precisely the diagonal comparisons between free lower vertices. Equalities in continuous arrival times are null events. The joint ordered-time Poisson density on the prescribed totals is exp(-Br)prod_i b_i^(b_i(r-i+1)). Therefore exactly

    L_r = K(b) prod_i b_i^(b_i(i-1)) Lambda_b^r P(E_r),
    Lambda_b = exp(B)/prod_i b_i^b_i.                                 (3)

For d=1,r=0 the identity is interpreted by the empty volume and remains valid. For d>=2 and r=d-1 the last row has no free vertices; the capped condition is then vacuous for the last adjacent pair, and the same formula holds.

## 3. Uniform boundary-sensitive estimate for orthant walks

Let X(t)=(Y_1(t)-t,Y_2(t)-Y_1(t),...,Y_d(t)-Y_(d-1)(t)). The integer-time walk has iid centered increments with covariance Q_b, every exponential moment, and full-rank lattice L, the successive-difference image of prod_i (1/b_i)Z. Its support contains 0 and both signs of a generating basis (choose Poisson count vector at its mean, or perturb a single count by plus/minus one). In addition it contains both signs of each coordinate unit vector e_i: take counts b_j for j<i and either 2b_j or 0 for j>=i. The same facts hold for the reversed walk. In particular every lattice point in the open raw orthant can proceed strictly inward along a coordinatewise positive integer direction. The walk is strongly aperiodic. Whitening yields the open convex cone K_b.

Use the fixed-start survival, conditioned-endpoint weak limit, and fixed-endpoint lattice local limit from Denisov--Wachtel, Ann. Probab. 43 (2015), Theorems 1, 3 and 6, with the removal of the extendability assumption for convex cones in Denisov--Wachtel, Electron. J. Probab. 24 (2019), Theorem 1 and Corollaries 2--3 (arXiv:1110.1254, 1805.01437v2). In particular all their moment assumptions hold, and both forward and reverse inward reachability hold as just shown. Let p=p_b>=1 (by cone inclusion in a half-space), beta=p+d/2, tau the first exit of the integer skeleton from the open raw orthant, and P_n(x,y) its killed kernel. For fixed interior lattice x,y,

    P_x(tau>n) ~ c_1 V(x)n^(-p/2),
    P_n(x,y) ~ c_2 V(x)V*(y)n^(-beta),                              (4)

where V,V* are strictly positive. The conditioned diffusive endpoint has a limiting density positive throughout the raw orthant (a linear transform of the Brownian meander endpoint). The fixed-endpoint local limit can also be obtained by splitting a path in two, applying the two uniform local limits on diffusive interior compact sets and using the other walk's weak endpoint law for the complement. All statements apply to the negative increment law too. In dimension one these are the usual centered lattice half-line limits.

Here is the useful elementary uniform bound, for any fixed alpha in (1/2,1):

    R(z)=1+|z|, D(z)=1+min_i z_i, h(z)=R(z)^(p-alpha) D(z)^alpha;
    P_z(tau>n) <= c h(z)(n+1)^(-p/2),
    P_n(x,y) <= c' h(x)h(y)(n+1)^(-beta).                          (5)

First prove the coarser survival bound C R(z)^p(n+1)^(-p/2). Fix a lattice start w strictly inside the orthant. Put t=max(t0,ceil(R(z)^2)), with fixed sufficiently large t0. By the fixed-start survival and conditioned-endpoint limit, the probability of surviving to t and reaching a state in sqrt(t)*(2,3)^d is at least c t^(-p/2). Every such state dominates z coordinatewise. Survival in the orthant is monotone in the starting point by using the same increments. The Markov property gives

    c t^(-p/2) P_z(tau>n) <= P_w(tau>t+n) <= C(t+n+1)^(-p/2).

Since t<=C R(z)^2, this proves the coarse bound for every n. The same comparison in dimension one for each coordinate gives uniform half-line survival <=C(1+x)/sqrt(n+1), using p=1 and the one-dimensional conditioned meander limit. The coordinate increments are centered, nondegenerate lattice variables, with every moment and support of both signs, so the one-dimensional limits apply. Taking the nearest coordinate boundary yields P_z(tau>n)<=min(1,C D(z)/sqrt(n+1)).

If n<2 ceil(R^2), the improved survival bound in (5) follows from this last half-line bound: R/sqrt(n+1) is bounded below, and min(1,D/sqrt(n+1))<=(D/sqrt(n+1))^alpha. If n>=2 ceil(R^2), take t=ceil(R^2), apply the coarse bound after t, then Holder's inequality with conjugate exponents 1/alpha and 1/(1-alpha):

    P_z(tau>n)
      <= C (n-t+1)^(-p/2) E_z[(1+|Z_t|)^p; tau>t]
      <= C' (n+1)^(-p/2) R^p (D/R)^alpha.

For the final step, E_z[(1+|Z_t|)^(p/(1-alpha))]^(1-alpha)<=C R^p by standard centered-sum moment bounds (expand even integer moments and interpolate), since t=O(R^2). The survival factor is at most (C D/R)^alpha. This gives exactly (5) for both increment laws. No uniform smooth-boundary comparison of Brownian harmonic functions is used.

For the second inequality in (5), split a killed path into three parts of approximately equal length, retain killing in its first and reversed last part, and use the unrestricted middle transition supremum O((n+1)^(-d/2)). This last bound follows from the independent Poisson totals and Stirling's bound for each maximal point mass; reverse or translate the lattice without changing that supremum. Apply the two survival estimates and adjust constants for n<3.

## 4. Marked-block violations vanish in the bulk of a killed bridge

Fix interior x,y and condition on the n-step killed bridge between them. The mark T of a block is the sum of its d Poisson counts. It has a fixed exponential moment. Use j=min(k,n-k-1) for block k to k+1, and its endpoint Z nearer in time to the nearer bridge end (choose the start on ties). For sufficiently large fixed D0 let R_j=D0 log(j+2). For any fixed c0>0,

    lim_(L->infty) limsup_(n->infty)
       P(exists block j>=L with min_i Z_i<=R_j or T>c0 R_j | bridge)=0. (6)

In addition, for fixed L, marks of the at most 2L endpoint blocks are tight uniformly as n tends to infinity.

For k<=n/2, the state law at time k is at most C P_k(x,z)h(z) by (4)-(5). For min_i z_i<=R_k and |z|<=sqrt(k)log(k+2), use (5) on P_k(x,z) and count lattice points in the union of d strips. This number is at most C(1+sqrt(k)log(k+2))^(d-1)(1+R_k), by covering with bounded fundamental cells. The resulting bound is

    C (k+1)^(-beta) (sqrt(k)log(k+2)+1)^(2(p-alpha)+d-1)
                   (R_k+1)^(2alpha+1)
    = O((k+1)^(-alpha-1/2) log(k+2)^(2p+d)).

This is summable because alpha>1/2. For the complementary large radius, drop killing, use h(z)<=C(1+|z|)^p and Poisson Chernoff tails exp(-c log^2(k+2)) at this radius. Polynomial moments and Cauchy--Schwarz give a summable weighted tail. The same holds for the reversed half. For the mark in block k on the first half, its joint bridge law at state z and increment w is at most C P_k(x,z)P(mark,increment=w)h(z+w) by (4)-(5) on the remaining n-k-1 steps. Drop killing and use h(z+w)<=C(1+|z|+|w|)^p, |w|<=C(1+T), independence, polynomial centered-sum moments and the exponential mark tail. The probability of T>c0 R_k is at most C(k+1)^p exp(-c c0 R_k). Choose D0 large enough for summability. The same bound with a fixed k and threshold M tends to zero as M grows, proving endpoint tightness. Reversal and summation prove (6).

## 5. Exact asymptotic constant and strict positivity

On E_r all X_1(k)>=0 at integer k and X_i(t)>=-1 for i>=2: the adjacent cap is one less than the maximum possible value of Y_(i-1). Translate by x0=(2,...,2), so E_r lies within a killed orthant bridge from x0 to y0=(2,1,...,1). Both points belong to L. Conversely in a block with min_i Z_i>R_j and T<=c0 R_j, with c0 small enough and R_j>=4, all X_i(t)>=0 throughout it, since within-block variation is bounded by 1+C T. This suffices for all exact block inequalities. By (6), the conditional probability of an exact violation outside the first/last L blocks vanishes uniformly as L grows.

For fixed L and r>2L expose the prefix and reversed suffix of length L. Let E_(r,L) consist of the containing skeleton bridge and the exact inequalities on these exposed blocks, with total counts imposed by the bridge endpoint. For each fixed prefix, legality converges to the uncapped conditions (the finite prefix counts eventually lie below the caps). Write barY_i(s) for the normalized backward arrival counts in the suffix. Substituting Y_i(r-s)=r-i+1-barY_i(s) into the original conditions shows exact suffix legality is independent of r:

    barY_1(k)<=k at integer k,
    barY_(i+1)(s)<=max(ceil(barY_i(s)),1)-1, all s.

Either one-sided arrival convention is equivalent almost surely because arrivals at integer times and simultaneous arrivals have probability zero, and inequalities can be checked between successive arrivals. Also impose the containing killed-skeleton conditions on both pieces. Given the prefix terminal and suffix starting translated states x,y, the intervening killed path has probability P_(r-2L)(x,y). Dominated convergence using (4)-(5) applies to the exposed pieces, since fixed-length Poisson counts have every moment. Thus r^beta P(E_(r,L)) tends to a finite constant C_L, namely c_2 times the product of the legal prefix expectation of V(x) and legal reversed-suffix expectation of V*(y). These constants decrease by nesting. The difference between E_(r,L) and E_r has probability bounded by the containing bridge probability times the conditional bulk-violation bound (6). Hence

    r^beta P(E_r) -> C_infty=lim_L C_L >=0.                        (7)

For strict positivity, fix a large integer M. In the first unit interval force b_i(1+i(M+1)) arrivals of process i, in descending process order d,d-1,...,1 and no others. Each event has strictly positive probability; all inequalities hold, and X(1)=(M+1)*1. Put J=d(M+2)-1. Require the middle to return to the same X at time r-J. At that time Y_i=r-J+i(M+1), so the remaining normalized count in process i is exactly (d-i)(M+2). In the first unit of the suffix force these residual arrivals in descending process order and no others in the whole suffix of length J. All adjacent capped inequalities hold: whenever process i makes its residual arrivals, process i+1 is already at its prescribed cap. The integer first-process deadline holds because its entire total is completed during the first suffix unit. Prefix and suffix are feasible for sufficiently large r and each has a fixed positive probability. The middle skeleton is the translate by M*1 of an interior killed bridge from 1 to 1 (all coordinates one), of length n=r-J-1. From (6), choose the number of endpoint blocks L large enough that their complement has violation probability less than 1/4 in limsup, using the unshifted bridge. The positive shift can only help. For the remaining finitely many blocks, a violation of X_i>=0 in the shifted path would require T at least a constant times M, so endpoint mark tightness allows M large enough to give limsup less than 1/4. The conditional probability of a completely valid middle thus exceeds 1/2 for all sufficiently large n. By (4) its bridge probability is asymptotic to a positive constant times n^(-beta). Together these imply liminf r^beta P(E_r)>0. Equation (7) now has a strictly positive limit, giving the outer case of (1) by (3).

## 6. Interior varying row, explicit equal-length exponent, consequences

The exact leading-factorization theorem of [central-subdivision-agent25.md](central-subdivision-agent25.md) gives L_r as the product of the outer leading coefficient in the lower subposet and the outer leading coefficient in the upper subposet after reversing rows and time. The order of lengths on the upper side is therefore reversed. An empty side contributes 1. Apply (3)-(7) to each side to prove (1).

For equal b_i, the whitened cone is orthogonally equivalent to the Weyl chamber 0<z_1<...<z_d: use the centered normalized counts Y_i-t before taking successive differences, all with the same variance. The polynomial

    u(z)=prod_i z_i prod_(i<j)(z_j^2-z_i^2)

has degree d^2 and is strictly positive in this chamber, vanishing on its boundary. It is harmonic: it transforms by the sign character of the signed-permutation reflection group, so its Laplacian has the same anti-invariance and is divisible by the linear factors z_i and z_j+/-z_i, whose product already has degree d^2. The Laplacian has smaller degree and must vanish. A strictly positive spherical Dirichlet eigenfunction has the principal eigenvalue, so p=d^2. This proves (2), and also recovers the exponent 3/2 for one-row sides and 5 for equal two-row sides. Unequal two-row lengths give exactly the prior wedge formula.

All L_r are rational by the gap-transfer polynomial theorem. Formula (1) gives radius 1/Lambda, a nonzero rational multiple of exp(-C), transcendental by Lindemann. A D-finite rational-coefficient series of finite nonzero radius must have at least one singularity on its convergence circle at an algebraic number, so its radius is algebraic. Even a complex-coefficient polynomial differential equation could be replaced by a rational one: for fixed order and coefficient degrees, the coefficient conditions are a rational linear system with finitely many unknowns, whose rank is attained on finitely many rows. Thus the leading series is not D-finite over C. A shifted/arithmetic tail has radius Lambda^(-q) for positive integer step q, again transcendental; normalization cannot change it.

For r0>=max(k-2,m-k-1,0) the degree is C r minus a fixed offset. If the original sequence is Stieltjes for every H, tilt the representing measures by x^r0 and rescale by H^C. Their moments converge to L_(r0+n)/L_r0 by the exact degree, so the limiting sequence is Stieltjes by closedness of the Hankel and shifted Hankel PSD conditions. Its root growth is exactly Lambda; its law is compact and determinate. Put beta equal to the sum in (1) and normalize the law to [0,1]. Its upper tail is asymptotic to c Lambda^r0 eps^beta/(L_r0 Gamma(beta+1)) by the ordinary Laplace Tauberian theorem. In particular its inverse endpoint moments are finite exactly below order beta. On every fixed separated macroscopic Hankel grid, divide out the row/column exponential factors and r^(-beta), then take (1) entrywise. The limit matrix is a positive constant times (x_i+y_j)^(-beta). Its ordered minors are strictly positive by the Andreief formula and the positive gamma-Laplace integral; hence all these fixed-size macroscopic determinants are eventually positive. Adjacent grids and orders growing with the index are not covered.

## 7. Exact replay and additional higher-order diagnostics

[All-width independent replay](../sims/outer-poisson-all-width-agent25.py) computes K(b) by suffix ideal recursion and the interval volumes by counting every legal within-unit arrival word, and compares their product to a separate weighted gap transfer. It passed 78 exact rational comparisons at widths 2--5, unequal as well as equal lengths, including the zero-free-row boundary r=d-1. The asymptotic proof is analytic and uses no fitted exponent.

[Width-three high-order scan](../sims/width3-high-order-agent25.cpp), built with `g++ -O3 -std=c++17 width3-high-order-agent25.cpp -lgmpxx -lgmp -o width3-high-order`, uses exact GMP integers, cumulative suffix convolution in O(N^3) arithmetic for fixed parameters, exact rational endpoint-normalized Hausdorff differences for horizontal-only grids, and fraction-free Bareiss leading minors for vertical subdivisions. Parameter order is h1 h2 h3 v1 v2 N output-file. The [replay summary](width3-high-order-scan-agent25.txt) records ten horizontal cases through degrees 320--800: 1,990,390 exact Hausdorff inequalities, all strict; and eight vertical cases through degrees 80--120: all 828 leading ordinary/shifted pivots strictly positive. For each vertical vector these leading-minor checks prove finite ordinary and shifted positive definiteness through the indicated orders, not every shift at every order. The larger scan found no counterexample; it is bounded diagnostic evidence only. The new all-width asymptotic and the earlier unconditional [order-two theorem](planar-flow-covering-agent25.md) are rigorous irrespective of the diagnostic outcomes.

No new original-solution count increment.
