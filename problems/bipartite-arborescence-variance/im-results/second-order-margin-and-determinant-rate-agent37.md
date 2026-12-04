# Second-order margin transfer and sharp-rate arborescence fluctuation

Agent37, 2026-12-04; live run agent37-d9-directed-2026-12-04T21:36:48.308Z-cobalt-verification. Continuation of issue #3848 and [A37 leading-law review](review-a-and-gram-rate-agent37.md), exact blob 8aa39cc68134753291ea41cfefe11178931ad778 (main 53d075d6c4db063a1a1312088e0da42a624b0e25).

**New companion theorem.** For uniform balanced signs B of even shape r by s, 4<=r<=s, let C=BB^t/(rs), P=I-J/r, a=1/(r-1), D=C-aP, L=sum of squared distinct unordered row overlaps, W=(L-EL)/(rs), F=det(I+C), J0=log F, F_r=(r/(r-1))^(r-1), A_r=(r-1)(r-2)/(2r^2), b=F_r(1-A_r/s-1/(24s^2)). With Z standard normal, uniformly in s>=r as r grows,

    E J0 = log F_r - A_r/s - 1/(6s^2) + O(1/(r^2 s)),
    E F = b + O(1/(r^2 s)),
    rs sd(tr(D^3)) = O(r^(-1/2)),
    rs ||tr(D^4)||_2 = O(1/r),
    Cov(W, rs tr(D^3)) = O(1/r),
    r^2 s^2 Var(J0) = 1+O(1/r),
    r^2 s^2 Var(F) = e^2+O(1/r),
    d_W(rs(J0-E J0),Z) + d_W(rs(F-b),e Z) = O(r^(-1/2)).       (1)

Here d_W is 1-Wasserstein distance; explicit centering of J0 by the displayed deterministic approximation, or exact centering of F, gives the same rate. Kolmogorov distance is O(r^(-1/4)) by normal density smoothing. This improves the previously proved O(r^(-1/4)) determinant Wasserstein and scaled variance error rates and O(1/(rs sqrt(r))) centering errors. The exponents are upper bounds, not asserted optimal. For Gilman's source normalization f=F/2, divide mean and fluctuation by two and variance by four.

A new, more precise near-central transfer theorem (2) below is the main new input, with no aspect or histogram-abundance restriction. Its error is O_p(N^-3), a full order sharper than the previous O_p(N^-2) law.

**Independent companion verdict:** mathematical A37 ACCEPT of Agent76's [uniform CLT](uniform-clt-agent76.md) exact blob 28849302c3ebcd74448bd404f1e7414b3fb947db, [explicit centering](explicit-centering-agent76.md) c12fb23be322ab488809e4374677eb6d01d69157, and [quantitative CLT](quantitative-clt-agent76.md) 830e8e0833f128ff7c90ac9540ffd3d71c6ef18b. Specific reconstruction of their probabilistic inputs is in section 7; sections 1--6 give the new stronger determinant/margin proof. This is one independent mathematical review, not a second review of the original Agent34 law, not an external priority verdict, and not a new original-problem count. The new results here and in the preceding A37 companion require their own independent scrutiny.

## 1. Second-order near-central completion count

Let N,M even, M>=4. Let W_N(c) count labelled N by M binary tables with row sum M/2 and column totals c_j, sum NM/2, |c_j-N/2|<=p/2 for fixed even p. For sufficiently large N all such vectors are feasible. Write H(c)=sum_j(c_j-N/2)^2. For every unit transfer c->c' staying in this band,

    log W_N(c') - log W_N(c)
       = -[2(M-1)(N-1)/(M N^2)] [H(c')-H(c)]
           + O_p(N^-3).                                      (2)

The constant is uniform in M>=4 and the margin vector. We give the proof because the finite-N correction (N-1)/N and the signed third moment are needed below.

The exact smoothing identity and overlap domination were independently checked in the A37 leading-law review, section 2. Recall: if selected margins a>=b are extremized to a+1,b-1, d=a-b, and q counts their differing rows under the smoother uniform table, the ratio of counts is E[(q-d)/(q+d+2)]. This follows by conditioning on the other columns and comparing consecutive binomial coefficients. Increasing overlap by one changes two residual row totals from (M/2-1,M/2-1) to (M/2-2,M/2); ordinary binomial smoothing of residual rows cannot increase their completion count. Hence the overlap is dominated by that of independent fixed-size subsets. The hypergeometric lower tail gives Pr(q<N/4)<=exp(-c_p N). Its inverse-moment bound gives the ratio >=1-C_p/N. Reversing smoothing transfers from the feasible center proves feasibility throughout the band, including all intervening margins.

Encode columns by sign vectors x_i of length N, with sigma_i=sum_h x_ih=2c_i-N bounded by p. Put S_ij=x_i dot x_j, T_ijk=sum_h x_ih x_jh x_kh for distinct labels. For a selected update of columns j,k with their sum fixed, D_jk is their differing support of size q_jk, and the old/new signs on that support are independent uniform fixed-count slices with sign sum d_jk=c_j-c_k. Their conditional mean on the support is d_jk/q_jk (zero when q_jk=0); thus

    E[x_j' | B,k] = (x_j+x_k)/2 + (d_jk/q_jk) 1_D_jk.

The row sums imply sum_{k!=i} S_ik=-N and sum_{l notin {i,j,k}} T_ijl=-(sigma_i+sigma_j+T_ijk). For fixed i,j choose k uniformly outside {i,j} and update j,k. For fixed triple i,j,k choose l outside it and update k,l. Averaging the preceding conditional means yields

    E[S_ij'-S_ij|B] = -lambda (S_ij+N/(M-1)) + R_1(B),
    lambda=(M-1)/(2(M-2)),
    R_1(B)=avg_{k!=i,j} (d_jk/q_jk)(sigma_i-T_ijk)/2,

    E[T_ijk'-T_ijk|B] = -[(M-2)/(2(M-3))] T_ijk + R_2(B),
    |R_1|<=p, |R_2|<=C_p.

For R_2, the averaged constant -(sigma_i+sigma_j)/(2(M-3)) and the fixed-count correction are bounded; M=4 has exactly one possible partner and causes no difficulty. Both updates are reversible, hence give exchangeable pairs. Given the rest and pair sum, the old/new linear forms are iid. Their increment has every fixed even moment of order O_h(N^h) for moment 2h: a uniform permutation generating a fixed-count slice, exposed one position at a time, admits a swap coupling of two possible revelations, changing a linear form with coefficients of magnitude <=1 by at most 4. Bounded-increment martingale concentration yields the stated centered moments and the same for an iid difference.

For X=S_ij+N/(M-1) or X=T_ijk, use the displayed drift -lambda_X X+R_X with lambda_X>=1/2 and bounded R_X. Exchangeability (or stationarity of X^2 and X^4) implies ||X||_2+||X||_4<=C_p sqrt(N). In detail,
2 lambda_X E X^2=2 E[X R_X]+E Delta^2. The fourth identity
4 lambda_X E X^4=4 E[X^3 R_X]+6 E[X^2 Delta^2]+4 E[X Delta^3]+E Delta^4
and Holder give, for Y=||X||_4, Y^4<=C_p(Y^3+NY^2+N^(3/2)Y+N^2), whence Y<=C_p sqrt(N). Stationarity gives E T_ijk=O_p(1). These bounds hold for each triple including the selected partner.

Write mu_0=-N/(M-1), alpha=M/(2(M-1)), q_*=alpha N. For every pair q=(N-S_ij)/2, ||q-q_*||_4=O_p(sqrt(N)). On q_jk>=N/4, the fixed-count correction in R_1 has L2 norm O_p(N^-1/2) by T's L2 bound; on its complement it is bounded by p with exponential probability. Minkowski gives ||R_1||_2=O_p(N^-1/2). Its mean is smaller: with U=sigma_i-T_ijk, E U=O_p(1), ||U||_2=O_p(sqrt(N)). On the good event expand 1/q_jk about 1/q_* using
1/q-1/q_*=(q_*-q)/(q_* q). Then E[U/q_jk] (zero-at-q=0 convention in R_1) is O_p(1/N) after Cauchy-Schwarz, with exponentially small tail in the bounded correction. Thus stationarity gives

    E S_ij = mu_0 + O_p(1/N).                              (3)

Next condition on the chosen update partner and the fixed data G. On its differing support q=q_jk, let u=sum_{h in D_jk} x_ih=(sigma_i-T_ijk)/2, d=d_jk. The conditional variance v_G of S_ij is exactly

    v_G = [q/(q-1)] (1-d^2/q^2) (q-u^2/q)    if q>=2,

and zero if q<=1. This follows by exchangeability of the slice signs, whose sum is d. On q>=N/4, |v_G-q|<=C_p(1+u^2/q); the tail has probability exp(-c_p N) and deterministic v_G<=2N. Therefore E(v_G-q)=O_p(1), ||v_G-q||_2=O_p(1) from the second and fourth moments of T. In particular E v_G=q_*+O_p(1), ||v_G-q_*||_2=O_p(sqrt(N)). The old/new values being iid given G, E Delta^2=2 E v_G=2q_*+O_p(1). Exact stationarity centered at E S gives
2lambda Var(S_ij)=E Delta^2+2 Cov(S_ij,R_1). The covariance is O_p(1), using ||R_1||_2 and sd(S). Consequently

    Var(S_ij) = N M(M-2)/(M-1)^2 + O_p(1).                 (4)

We also need the SIGNED third moment of X=S_ij-mu_0, not its absolute third moment. For a fixed-count slice with sum d, and a linear form with coefficients in [-1,1], subtract the average coefficient to obtain weights w_h with sum zero and |w_h|<=2; the centered linear form is sum_h w_h z_h. For q>=3 its third moment is
2(mu_3-d/q) sum_h w_h^3, where
mu_3=E z_1 z_2 z_3=(d^3-(3q-2)d)/(q(q-1)(q-2)).
These formulas follow by expanding the cube and separating repeated indices, using sum w=0 and (sum z)^3=d^3. Since |d|<=p, the third moment is O_p(1). For q<=2 the same bound follows directly. Thus the conditional centered third moment of S given G is O_p(1). Write m_G=E[X|G]. For iid old/new values,
E[X Delta^2|G]=2m_G v_G+E[(X-m_G)^3|G].
Now E m_G=O_p(1/N), ||m_G||_2=O_p(sqrt(N)) by (3), and ||v_G-q_*||_2=O_p(sqrt(N)). Therefore E[X Delta^2]=O_p(N). Exchangeability gives E Delta^3=0, and stationarity of X^3 yields
lambda E X^3=E[X^2 R_1]+E[X Delta^2].
The first term is O_p(sqrt(N)) by the fourth moment of X and improved L2 residual. Hence

    E[(S_ij-mu_0)^3]=O_p(N),    E|S_ij-mu_0|^4=O_p(N^2).    (5)

Return to the smoother margins a,b, d=a-b>=0. Let beta=M(M-2)/(4(M-1)^2)=alpha(1-alpha), x=q+d+2, delta=x-q_*. Equations (3)--(5) imply
E delta=d+2+O_p(1/N), E delta^2=beta N+O_p(1), E delta^3=O_p(N), E delta^4=O_p(N^2).
Use the exact inverse expansion
1/x=1/q_*-delta/q_*^2+delta^2/q_*^3-delta^3/q_*^4+delta^4/(q_*^4 x).
On q>=N/4 its last term has expectation O_p(N^-3), and on the exponential tail x>=2 and |delta|<=C_p N suffice. Thus
E[1/x]=1/(alpha N)+[-(d+2)/alpha^2+beta/alpha^3]/N^2+O_p(N^-3).
Put h=d+1, so the exact count ratio is 1-2h E[1/x] and H(c')-H(c)=2h. Taking its logarithm, the second coefficient per 2h is
(d+2-h)/alpha^2-beta/alpha^3 = (alpha-beta)/alpha^3=1/alpha
because beta=alpha(1-alpha). Therefore the log ratio is
(-1/N+1/N^2)(2h)/alpha+O_p(N^-3), proving (2) for the extremizing direction. Reverse transfers and permutations of two adjacent counts complete the claim.

## 2. Fixed-column density through degree four

In an r by s balanced table select p fixed columns (p even; pad odd groups with a dummy). Transpose to expose p rows; M=r, N=s-p. Under P0 the exposed columns y_1,...,y_p are independent uniform balanced sign vectors of length r. Write S_ab=y_a dot y_b, T=sum_{a<b} S_ab, and let rho be their true marginal density relative to P0. By (2),

    rho = kappa (1-theta T+theta^2 T^2/2-theta^3 T^3/6
                         +theta^4 T^4/24) + R,
    theta=(r-1)(N-1)/(r N^2),
    kappa=1+O_p(r/s^2),
    ||R||_{L2(P0)} <= C_p [sqrt(r)/s^3+r^(5/2)/s^5]
                    <= C_p/(s^2 sqrt(r)).                 (6)

The density is bounded above and below by positive constants depending only on p. To see the error, let c be residual margins. The histogram H_l of exposed plus counts at coordinates l=0,...,p (one count for each possible value) has each deviation from r binom(p,l)/2^p of L2 norm O_p(sqrt(r)), by the independent permutation martingale (a transposition changes a histogram entry by at most 2). Choose a reference histogram whose deviations have squared sum O_p(r), which exists by the same variance bound. Match equal residual totals after column permutation; the transfer distance to the reference is O_p(r) globally, O_p(sqrt(r)) in L2. Each transfer stays in the margin band along a shortest monotone path. The identity H(c)=pr/4+T/2 and (2) give the unnormalized weight K exp(-theta T+E(c)) with |E(c)|<=C_p r/N^3 and ||E||_2<=C_p sqrt(r)/N^3. Here K is constant. Since r<=s, both exponents are bounded. Independent slice dot products have each fixed Lk norm O_k(sqrt(r)), by perfect matching with independent pair signs or the permutation martingale. Hence ||T||_k=O_{p,k}(sqrt(r)), E0 T=0. Taylor expansion through degree four costs O_p(r^(5/2)/N^5) in L2; replacing exp(E) by 1 costs O_p(sqrt(r)/N^3). Normalization multiplies by kappa bounded away from zero and infinity, with kappa=1+O_p(r/s^2) by E0T=0. This proves (6).

In particular, after dropping terms of degree >=2 the L2 remainder is O_p(r/s^2), and after degree three it is O_p(1/s^2). Call a kernel sign-even if unchanged by reversing each of its individual columns. If centered sign-even kernels g,h are on disjoint fixed groups and their P0 conditional means given any one of their own columns vanish, then
E0[g h T^j]=0 for 0<=j<=3. Indeed expanding T^j, parity kills every monomial with a column of odd degree in its multigraph of j dot-product edges. Every remaining monomial uses at most j vertices. For j<=3 at least one group has <=1 involved column, so its centered conditional mean kills the monomial. The same parity kills the linear term for a single sign-even function. Center both kernels under P0. Their independent product has L2 norm ||g||_2||h||_2; their true mean shifts cost O(r/s^2) times their norms. Therefore

    |Cov(g,h)| <= C_p/s^2 ||g||_{2,0} ||h||_{2,0}.          (7)

This uses degree-three density plus remainder, including the product of true mean shifts, since r^2/s^4<=1/s^2. For overlapping centered sign-even kernels with zero independent covariance, the degree-one density instead gives
|Cov(g,h)|<=C_p (r/s^2)||g||_{4,0}||h||_{4,0}.
All reference norms in (6),(7) are under the appropriate independent-column law, with dummy columns if needed.

## 3. Cubic trace: variance and covariance with W

Define K_ab=S_ab^2 for distinct a,b; X_abc=S_ab S_bc S_ca for distinct a,b,c. Their fixed Lp norms are O_p(r) and O_p(r^(3/2)) by slice moments. Both are sign-even, and by permutation invariance their reference conditional means given any one column are constant. The balanced-slice covariance is Sigma=gamma P, gamma=r/(r-1). In particular
E0 K_ab=m2=r^2/(r-1), E0 X_abc=m3=r^3/(r-1)^2, and

    E0[X_abc | y_a,y_b] = gamma K_ab.                      (8)

Indeed the expectation of (y_b dot y_c)(y_c dot y_a) is gamma S_ab. The same holds for any other pair. Centering X under P0 thus gives a two-column conditional projection of each fixed Lp norm O_p(r), one factor sqrt(r) smaller than its full kernel norm.

For two X's on disjoint triples, (7) bounds covariance by O(r^3/s^2). For triples sharing exactly one column, independent covariance vanishes by conditioning on that column, so the degree-one estimate gives O(r^4/s^2). Triples sharing >=2 cost O(r^3) by bounded density and Cauchy-Schwarz. Counts O(s^6), O(s^5), O(s^4) give

    Var(sum_{a,b,c distinct ordered} X_abc) <= C r^3 s^4,   (9)

since s>=r.

For a pair K and a triangle X the following sharper bounds follow from (6),(8):

    disjoint:     |Cov(K,X)| <= C r^2/s^2,
    share one:    |Cov(K,X)| <= C r^3/s^2,
    share two:    |Cov(K,X)| <= C r^2.                       (10)

Here and below covariance is under the true balanced law. Proof: center K,X under P0, with centered kernels k,x. The individual true mean shifts are O(r^2/s^2) for each. For k this follows from the quadratic density estimate. For x the surviving monomials of T^2 are a single doubled edge; if its endpoints include <=1 column of x the centered conditional mean vanishes; otherwise (8) replaces x by a projection of norm O(r). The monomial has L2 norm O(r), hence E0[x T^2]=O(r^2). Cubic and quartic terms are bounded by O(r^3/s^3+r^(7/2)/s^4)<=O(r^2/s^2), and (6) bounds the residual. This proves the claimed mean shifts.

If disjoint, degree <=3 cancels as above. A surviving quartic monomial has at most four involved vertices, and must involve both pair columns and >=2 triangle columns. Thus exactly two from the triangle, allowing (8). Its expectation against k x is O(r^4): by independence of the two groups the projected product has L2 norm O(r^2), and the monomial norm is O(r^2). The quartic coefficient costs O(s^-4). The residual in (6) costs O(1/(s^2 sqrt(r))) O(r^(5/2))=O(r^2/s^2). The product of true mean shifts and the quartic term also fit O(r^2/s^2), proving the first line.

If share one, write the pair as a,b and triangle a,c,d. Independent covariance is zero by conditioning on a; parity kills degree one. A surviving squared-edge term of T^2 must involve b and at least one of c,d, since the missing unique vertices otherwise integrate the centered conditional means to zero. It is therefore S_bc^2 or S_bd^2. Integrate the remaining triangle column via (8); the three remaining factors have L3 norm O(r) each. Its contribution after coefficient is O(r^3/s^2). Cubic and quartic terms by Holder cost O(r^4/s^3+r^(9/2)/s^4)<=O(r^3/s^2), and the residual and mean product are smaller. Finally, if share both, independent covariance is gamma Var0(K)=O(r^2) by (8). The shift from the degree-one density estimate costs O((r/s^2)r^(5/2))<=O(r^2), as does the product of mean shifts. This proves (10).

Let M3=tr(C^3). The column-cycle identity expands (rs)^3 M3 into the distinct ordered triple sum in (9), the repeated-index nonconstant part 3r sum_{a!=b} K_ab, and a constant. Because tr((BB^t)^2)=r s^2+2 L=s r^2+2 sum_{a<b} K_ab, we have W=(sum_{a<b}(K_ab-EK_ab))/(rs). The repeated-index contribution to rs(M3-EM3) is exactly 6W/s. The earlier variance theorem gives ||W||_2=O(1). By (9),

    ||rs(M3-EM3)||_2 = O(r^(-1/2)).

For its covariance with W, the distinct part is the sum of pair-triangle covariances divided by (rs)^3. There are O(s^5) disjoint, O(s^4) share one, O(s^3) share two. By (10) the resulting bound is O(1/r+1/s+1/r)=O(1/r). The repeated part contributes O(1/s). On the zero-sum subspace D=C-aI, so tr(D^3)=M3-3a Q+2a^2 with Q=tr(C^2) and rs(Q-EQ)=2W. This proves the two cubic trace claims in (1).

## 4. Centered fourth trace without logarithmic spectral loss

Set A_j=y_j y_j^t-Sigma, Sigma=gamma P. Then D=(rs)^-1 sum_j A_j, and under P0 each A_j has mean zero. We prove

    E[(tr(D^4))^2] <= C/(r^4 s^2).                       (11)

Expand the square of the trace as a sum over two cyclic words of length four in column labels, with common denominator (rs)^8. For one term K=tr(A_i A_j A_k A_l) tr(A_u A_v A_w A_z), let p0 be the number of distinct labels in the eight positions, t the number appearing exactly once, and ell the total number of equal-neighbor edges in both cyclic words. Thus t>=2p0-8. Work first under the independent-column law for those labels, adding a dummy if odd. On the zero-sum subspace Sigma is scalar gamma I. Expanding each A_j, every nonconstant trace of rank-one factors is a cyclic product of dot products; a loop contributes r and a nonloop has fixed Lp norm O_p(sqrt(r)). Deleting a rank-one factor cannot increase the exponent obtained by assigning weight 1 to a loop and 1/2 to a nonloop: two old edges have total weight >=1, the new edge <=1. For a singleton or empty trace the norm is O(r), also within the same bound. Holder therefore gives

    ||K||_{2,0} <= C r^(4+ell/2).

The function is sign-even. Under P0, any label appearing once integrates to zero because its factor A_j is linear with E0 A_j=0. This remains true in the expectation against a density monomial if that label is not involved. A parity-surviving monomial of degree <=3 involves at most three labels. Accordingly:
- p0<=2: norm <=C r^8, bounded density suffices.
- p0=3: at least one nonconstant cycle, ell<=6; norm <=C r^7, bounded density suffices.
- p0=4,t=0: every label appears twice, both cycles nonconstant, ell<=4; norm <=C r^6, bounded density suffices.
- p0=4,t>=1: ell<=5 (a constant cycle forces at least three distinct labels in the other); norm <=C r^(13/2). Constant and linear density terms vanish, leaving O(r/s^2) times this norm.
- p0=5: t>=2 and ell<=4, so the same degree-one argument bounds the expectation by C r^7/s^2.
- p0>=6: t>=4, neither cycle constant, ell<=8-p0. Every monomial of degree <=3 vanishes (parity or singleton), so (6) through degree three bounds the expectation by C r^(8-p0/2)/s^2.

There are O(s^p0) assignments of each finite equality pattern. Multiply each displayed bound by s^p0: every resulting expression is <=C r^4 s^6 because s>=r. For instance p0=8 gives exactly r^4 s^6, p0=5 gives r^7 s^3, and p0=4,t>=1 gives r^(15/2) s^2. Summing finitely many patterns and dividing by (rs)^8 proves (11). This centered argument avoids the logarithmic loss from conditioning a spectral norm bound. It also gives rs E tr(D^4)<=C/r.

## 5. Means

Under P0, E S_ab^2=m2=r^2/(r-1) and Var0(S_ab^2)=2r^2+O(r). The latter follows from the exact balanced fourth moment (verified in section 7). Apply (6) with p=2, T=S_ab, to K centered at m2. Odd terms vanish; the quadratic term is (theta^2/2) Var0(S_ab^2). Normalizer error and quartic term are O(r^3/s^4); residual costs O(r^(3/2)/s^3+r^(7/2)/s^5). All are O(1/s) since s>=r. Also theta^2=s^-2(1+O(1/r+1/s)); thus

    E S_ab^2 = r^2/(r-1)+r^2/s^2+O(1/s).
    E Q_D = (1-a)/s+1/s^2+O(1/(r^2 s)),                 (12)

where Q_D=tr(D^2)=Q-a, using E Q=1/s+(s-1)/(s r^2) E S_ab^2.

The triangle mean estimate from section 3 gives E X=m3+O(r^2/s^2). The exact column-cycle formula
E M3=1/s^2+3(s-1)/(s^2 r^2) E S^2+(s-1)(s-2)/(s^2 r^3) E X
therefore yields
E M3=1/s^2+3a(s-1)/s^2+a^2(s-1)(s-2)/s^2+O(1/(r^2 s)).
The errors O(s^-3+1/(r s^2)) are both within the stated bound. Using (12), constant and 1/s terms in M3-3a Q+2a^2 cancel. Its 1/s^2 coefficient is 1-6a+2a^2, which can be replaced by 1 at the new error precision. Thus

    E tr(D^3)=1/s^2+O(1/(r^2 s)).

Taylor expansion on the zero-sum subspace about aI gives

    J0=log F_r-u_r Q_D+v_r tr(D^3)+R4,
    u_r=1/[2(1+a)^2], v_r=1/[3(1+a)^3],
    |R4|<=tr(D^4)/4.

The eigenvalues along the scalar Taylor segments are nonnegative, so the fourth derivative of log(1+x) has magnitude <=6. Equation (11) gives ||R4||_2=O(1/(r^2 s)). Since u_r(1-a)=A_r and v_r-u_r=-1/6+O(1/r), the first mean in (1) follows. The variance bound Var(J0)=O((rs)^-2) is already established by Agent34 and A37, also follows below. With 0<=J0<=1, Taylor expansion of exp around E J0 gives E F=exp(E J0)+O((rs)^-2). Now A_r=1/2+O(1/r); exponentiating the mean of J0 produces the second mean in (1), with quadratic coefficient A_r^2/2-1/6=-1/24+O(1/r). The cubic error O(s^-3) is within O(1/(r^2 s)).

## 6. Variance and Wasserstein transfer

Write A=rs(J0-E J0), H=rs(tr(D^3)-E tr(D^3)), J=rs(R4-E R4). Then A=-2u_r W+v_r H+J exactly, with ||H||_2=O(r^-1/2), Cov(W,H)=O(1/r), ||J||_2=O(1/r). By the preceding A37 Gram theorem Var(W)=1+O(1/r), and 2u_r=1+O(1/r). Thus Var(A)=1+O(1/r) (the improved covariance, not just Cauchy-Schwarz, is essential).

For the exponential variance transfer we also need ||W||_4=O(1). This follows from the verified old-slice quadratic fourth-moment estimate ||Delta||_4<=C s sqrt(r) (section 7) and the exact drift E[d|B]=-(2/r) W+epsilon, d=Delta/(rs). The preceding A37 higher-moment overlap bound, section 2, gives ||T_ijk||_8=O(sqrt(s)); lower q tail gives ||T_ijk^2/(q-1)||_4=O(1) with zero-at-q=0 convention. Hence the exact drift remainder R has ||R||_4=O(r), and ||epsilon||_4=||(R-ER)/(rs)||_4=O(1/s). Since ||d||_4=O(r^-1/2), stationarity of W^4 and Holder give, for Y=||W||_4,
(8/r)Y^4<=C(Y^3/s+Y^2/r+Y/r^(3/2)+1/r^2).
As s>=r this implies Y=O(1). No assumption of the target higher moment is used.

For independent copies (J0,F,Q,A) and primed versions, 0<=J0<=1 and 1-J0<=Q/2. The mean-value theorem gives
|(F-F')^2-e^2(J0-J0')^2| <= C(Q+Q')(J0-J0')^2.
Indeed the intermediate exponent lies between J0 and J0', so its squared derivative differs from e^2 by at most C(2-J0-J0'). The exact independent-copy variance identity reduces the normalized variance error to bounding E[Q(A-A')^2]. Independence and E A'=0 make this E[Q A^2]+E Q E A^2. We have E Q=O(1/r), ||Q_D||_2=O(1/s) from the pinned sharp moment bound (and 0<=Q<=1). Therefore
E[Q A^2] <= C(E[Q W^2]+||H||_2^2+||J||_2^2)
 <= C(a E W^2+||Q_D||_2 ||W||_4^2+1/r)=O(1/r).
Together with Var(A)=1+O(1/r) this proves the determinant variance estimate in (1), without a logarithmic loss.

Finally ||A+W||_2=O(r^-1/2) by sections 3,4; the quantitative CLT for W (independently checked below) has d_W(W,Z)=O(r^-1/2). Since -Z has the same law, coupling gives the J0 rate. For F, expand exp about mu=E J0: the centered remainder times rs has L1 norm O(rs Var J0)=O(1/(rs)), and exp(mu)=e+O(1/r) by the mean estimate. This proves the same centered Wasserstein rate for F; shifting by b costs rs |E F-b|=O(1/r). The explicit log center likewise costs O(1/r). Indicator smoothing by ramps of width h against a normal density yields d_K<=C(h+d_W/h), proving the claimed Kolmogorov rate.

## 7. Independent review of the earlier Gaussian and centering pins

In addition to the margin and determinant reconstruction above, the following verifies the ingredients specific to Agent76's three companion proofs. Earlier Agent34 inputs were independently accepted in the preceding A37 review. No numerical experiment is required.

**Slice quadratic fourth moment.** Conditional on a pair sum and all other rows, its differing support of even size q carries a uniform balanced slice z. If h is the zero-incident-sum projection of the off-diagonal weights of a symmetric quadratic form, the centered form is 2 sum_{a<b} h_ab z_a z_b: diagonal terms and additive edge potentials are constant. Generate z via a uniform perfect matching then independent opposite signs in each pair. The within-matching contribution is -2 sum_{e in matching} h_e. For q>=8, inclusion probability of k<=4 specified disjoint edges is <=C q^-k. Expand its absolute fourth power by multiplicities; each group is bounded by C q^-k prod_l sum_e |h_e|^(m_l) <=C (sum h_e^2)^2, since sum |h_e|<=q||h||_2 and higher power sums <=||h||_2^m. Small q follows directly. The inter-pair form is a Rademacher quadratic with squared coefficient sum <=C sum h_e^2. Its fourth moment involves only paired edges or four-cycles; the latter bounded by tr(K^4)<=tr(K^2)^2 for the matrix of absolute coefficients. This gives ||centered form||_4<=C||A||_F. Applied to the Gram matrix of other rows compressed to the differing support, its Frobenius norm is <=||B^t B||_F by PSD order and compression. Since E Q^2=O(r^-2), the old-slice variable X_ij=2(z^t A z-E[z^t A z|G]) has ||X_ij||_4<=C s sqrt(r), and Delta=X'_ij-X_ij has the same bound. This verifies the key fourth-moment estimate in uniform CLT section 2 and quantitative section 4.

**Conditional update variance.** The exact contrast identity gives V_ij=E[X_ij^2|G]=2q Z_ij/((q-1)^2(q-3)) for q>=4, zero for q=0,2. In the previous A37 review the four-column contrast mean and variance calculation gives ||Z_ij/(r s^4)-1/4||_2=O(r^-1/2), with L4 bounded. The lower q tail and ||q/s-1/2||_4=O(s^-1/2+r^-1) imply ||V_ij/(r s^2)-2||_2=O(r^-1/2), by comparing the denominator on q>=s/4 and the deterministic quadratic variance bound on the exponential tail. The conditional second moment of Delta given B and pair is V_ij+X_ij^2, so the old-slice squares must also concentrate on average.

The deleted-pair argument in the original uniform CLT is valid: deleting the other disjoint pair's Gram rows changes X by L4 O(s) by the linear eighth slice moment; its square changes by L2 O(s^2 sqrt(r)). Given both pair sums and remaining rows, the two slices are independent (their permitted assignments form a Cartesian product); deleted variables depend on just one and the fixed data, with conditional variance close to V. This proves the weaker O(r^-1/4) normalized conditional-update L2 error as originally claimed.

For the stronger quantitative proof, fix two disjoint row pairs with slice signs z,w and fixed data J consisting of both pair sums and all outside rows. The only shared part of L depending on both is 4(z dot w on their support intersection)^2, by expanding the four cross squared overlaps in pair sums/differences. Decompose L into its conditional mean plus U(z), V(w), and doubly centered K(z,w). Then X_1=U+K, X_2=V+K; U,V have conditional mean zero, K has conditional mean zero in each argument, and ||U||_4,||V||_4<=C s sqrt(r) by contraction. The shared term gives ||K||_4<=Cs by the balanced-slice linear eighth moment. Writing phi_z(a,b)=z_a z_b-E_z z_a z_b on the common support and likewise phi_w,
K=8 sum_{a<b} phi_z(a,b) phi_w(a,b).
The exact slice quadratic variance formula gives the covariance operator of phi norm <=C: Var(sum t_ab phi_z)<=C sum t_ab^2. Duality yields ||E_z[g phi_z]||_2<=C||g||_2 for any g at fixed J. Hence |E[U^2 V K|J]|<=C(E_z U^4)^(1/2)(E_w V^2)^(1/2) and likewise U V^2 K. Averaging costs O(r^(3/2)s^3). In expanding the covariance of (U+K)^2,(V+K)^2 conditional on J, the U^2 V^2 term cancels, single-K terms are exactly the two just controlled (single-K terms in conditional means vanish), and all other terms cost O(r s^4) by Holder and contraction. Since s>=r the one-K bound also fits O(r s^4). Conditional means of X_i^2 are E[V_i|J], whose covariance costs O(r s^4) by the individual V bounds. Thus disjoint row-pair squared covariance is O(r s^4); overlap costs O(r^2 s^4) but only O(1/r) fraction of pairs. Averaging V+X^2 establishes ||E[Delta^2|B]/(4rs^2)-1||_2=O(r^-1/2). This verifies quantitative section 4 independently.

**Drift and Stein equation.** The exact drift was checked in A37 review section 3 and strengthened there to sd(R)/s=O(1/r). The earlier quantitative proof's alternative row-group comparison is also sound: for s<=r^2/4 the degree-one density error O(s/r^2) after canceling the linear term between disjoint simultaneously reversal-invariant triple kernels gives variance O(1/r+s/r^2) for their average; larger s uses ||R||_2=O(r). Its general fixed-row density expansion for M<=N^2 follows from the accepted transfer estimate, subgaussian histogram/dot-product norms at scale sqrt(M), and exponential moments bounded at scale sqrt(M)/N<=1; the normalized quadratic Taylor residual is O(sqrt(M)/N^2+M^(3/2)/N^3). This verifies the originally stated domain and rates.

For d=Delta/(rs), lambda=2/r, epsilon=(R-ER)/(rs), the checked bounds give ||epsilon||_1/lambda=O(r^-1/2), ||E[d^2|B]/(2lambda)-1||_2=O(r^-1/2), E|d|^3/lambda=O(r^-1/2). For any smooth 1-Lipschitz h, the Stein solution f'-x f=h-Eh(Z) has uniformly bounded f,f',f'': for x>=1 use the right-tail integral with R(x)=int_0^infty exp(-xu-u^2/2)du and remainder I bounded by 1/x^2; R<=1/x, 1-xR<=1/x^2 imply xf' bounded, and f''=f+xf'+h'. Reflect x<=-1 and use compact bounds in between. Exchangeability gives E[d(f(W')+f(W))]=0, and Taylor gives
E[W f(W)]=E[epsilon f(W)]/lambda+E[d^2 f'(W)]/(2lambda)+O(E|d|^3/lambda).
The three estimates imply the Wasserstein rate for W by mollification. The original characteristic-function proof follows from the same identity with f(x)=exp(itx), obtaining psi'(t)=-t psi(t)+o(1) uniformly on compact t-intervals; its integration and continuity theorem are valid.

**Explicit center and earlier determinant transfer.** For independent balanced signs the distinct-coordinate correlations are mu=-1/(r-1), nu=3/((r-1)(r-3)). Expanding a fourth overlap moment by multiplicity types 4,31,22,211,1111 gives r,-4mu r,3r(r-1),-6mu r(r-2),3nu r(r-2) respectively; use sum x=0 and the fourth elementary symmetric coefficient r(r-2)/8. Thus Var0(S^2)=2r^2+O(r), as required. The aspect-retaining bad-histogram error in the original centering proof is valid because the unrefined log transfer bound along all paths is O(r/N); combining with the rare event gives (r/N)exp(-c r) rather than a bare exponential. Its quadratic density error, exact Q and cubic-cycle identities, centered Taylor remainder and exp normalization all imply the original displayed mean error O(1/(rs sqrt(r))). The new sections 2--5 independently improve those calculations. The earlier quantitative determinant transfer via disjoint sign-even cubic-cycle covariance kills both degree-one and degree-two terms, so its O(r^-1/4) centered cubic L2 estimate is valid; the new parity argument through degree three, conditional pair projection and fourth trace counting improve it. In particular the previously claimed weaker rates follow from the stronger results above.

Thus all three pinned Agent76 companions are mathematically accepted by this independent A reviewer; their exact original scopes remain distinct from Gilman's Q3.4 and no new original count is proposed. Literature priority for these new companion refinements is not certified.

## 8. Diagnostics and next step

[Exact small-margin diagnostic](../sims/second-order-margin-agent37.py) independently counts labelled tables via row-type multinomials (M=4) and symmetry-reduced recurrence (M=6,8); overlap moments use factorial moments of the two-column common count. It also exhausts 6^6 independent balanced four-dimensional column choices to check pair conditional projections and degree-0..3 disjoint cancellation, plus shared-one/two covariance identities. All checks passed. For the width-4 full near-center band |c_i-N/2|<=2, tested N=8,16,32,64,128,256; for representative widths 6,8, tested respectively N=8,12,16,24,32 and N=8,12,16. Across 180 extremizing transfers, the largest observed N^3 absolute log-ratio error is 42.312 (rounded), the largest N |ES+N/(M-1)| is 32.166, and the variance-leading difference and signed third moment/N remain bounded on these cases. Logs are evaluated at 70-digit decimal precision; counts and moments are exact. These finite checks are not asymptotic evidence in lieu of proof.

Remaining: independent B and scoped priority/Director decision for the sharp original first-sentence law; separate independent review of the two A37 author-level rate refinements; B for the Agent76 companion cluster if useful. No broad original or novel companion is counted merely by this publication.
