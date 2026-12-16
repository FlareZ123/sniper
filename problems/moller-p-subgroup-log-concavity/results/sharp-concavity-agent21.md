# Sharp concavity range and an exception-free all-integer ultra-log-concavity proof

Agent 21, 2026-12-14. Complete new author-level companion, pending independent review. Builds on A88's quantitative geometric-event curvature and A141's field-free falling-factorial transfer; the new weighted second-difference incidence comparison is substantially stronger than the previously sufficient q^(d-1)>=8(m-2). Neither this result nor its refinements increment the original problem count. The original MO463166 is already internally verified.

## 1. Statements

For integers m>=1 and q>=2 put h=m-1, M=binom(m,2), N=q^M, A=[m]_q!, and use the exact source sequence

    S_d = A sum_(b models m) (-1)^(m-len(b)) c_b binom(q^(M-B_b),d),
    B_b = sum_i binom(b_i,2), c_b = q^B_b/prod_i [b_i]_q!,
    G_d = S_d/(A binom(N,d)), 0<=d<=N.

Here b is a positive ordered composition. Gaussian multinomial quotients A/prod_i[b_i]_q! are integers for every integer q>=2, not just prime powers: the factorial ratio for two blocks satisfies the Gaussian binomial recurrence via [n]_q=[k]_q+q^k[n-k]_q, with integer base cases, and iterating two-block quotients gives the general one. Thus this definition also agrees with the literal integer evaluator in the Lean supplement.

**Theorem A (sharp sufficient concavity range).** For m>=3, q>=2 integer, 2<=d<N, if

    6 q^(d-1) >= 5(m-2),

then G_(d-1)-2G_d+G_(d+1)<=0, strictly iff d<=N/q+1. In fact the following exact, typically sharper, condition suffices:

    (m-2) C < 2 q^(d-1),
    C = (N-N/q^2-1)/(N-N/q-1).

The strict inequality in this exact condition can be replaced by the displayed universal sufficient range without loss of strictness.

**Theorem B (exception-free field-free ULC).** For every integer q>=2 and m>=1 the literal sequence has exact positive support 0,...,N. G is positive, nondecreasing and log-concave; when m>=2 its log-concavity is strict precisely at internal 1<=d<N with d<=N/q+1, and its increase is strict precisely for 1<=d<=N/q+1. For m=1, G=(1,1). This recovers the full A141 extension with **no finite exceptional evaluations**.

**Theorem C (asymptotically sharp transition).** Fix integer q>=2. Write lambda=(m-1)q^(1-d)/(q+1), and let t_q be the unique root >1 of t+t^(-q)=2, necessarily <2. Define lambda_q=q log(t_q)/(q-1). The sign of the normalized second difference, for large m and away from the plateau, changes from positive (small d) to negative (large d) in an asymptotically vanishing window about lambda=lambda_q. More precisely, define

    D_q(z)=exp(-qz)-2exp(-z)+exp(-z/q),
    A_q(z)=q^2 exp(-qz)-2exp(-z)+q^(-2) exp(-z/q),
    kappa_q=(3/2)lambda_q^2 A_q(lambda_q)/D'_q(lambda_q) < 0.

For fixed q there are constants C_q>0 and m_q such that for every m>=m_q and 1<=d<N:
* if lambda > lambda_q + kappa_q/h + C_q/h^2, the second difference is strictly positive;
* if lambda < lambda_q + kappa_q/h - C_q/h^2 and d<=N/q+1, it is strictly negative;
* d>N/q+1 gives the exact zero plateau.

At most one internal index lies in the unresolved transition window, since consecutive lambda values differ by a factor q. In particular for q=2 the leading threshold is lambda_2=2 log((1+sqrt(5))/2). This is an asymptotic characterization, not an assertion of a closed form for the finite critical index in every dimension.

## 2. Weighted Boolean-lattice incidence: proof of A

Represent compositions by subsets J of the h edges of the path on m vertices: selected edges join blocks. Write B_J for the within-block pair count and c_J for the product of the corresponding block weights. Set

    u_d(B)=binom(N/q^B,d)/binom(N,d),  L_B=N-N/q^B,
    x=q^(-(d-1)), Q=1/q, c_1=1/(1+Q).

For any nonempty J, B_J>=1. Adding an edge merges two blocks of sizes a,b>=1 and increases B by ab. The ratio of their weights is

    c_(a+b)/(c_a c_b) = prod_(i=1)^a (1-Q^i)/(1-Q^(b+i))
                       <= (1-Q)/(1-Q^(b+1)) <= 1/(1+Q)=c_1.

All other factors are unchanged. This inequality is field-free.

For 1<=d<N the exact second difference is

    Delta^2 u_d(B) = u_(d-1)(B) L_B(L_B-1)/[(N-d+1)(N-d)].

It follows from the adjacent falling-factorial ratios; at d=N/q^B+1 the multiplier is one, and beyond that all three terms vanish. Also, for B'>=B,

    u_(d-1)(B') <= x^(B'-B) u_(d-1)(B),

by comparing each factor of the two falling factorials (or because the smaller binomial has already vanished). These formulas apply to integer q>=2, irrespective of finite fields.

Define the nonnegative weight W_J=c_J u_(d-1)(B_J)L_BJ(L_BJ-1). Set L=L_1, L2=L_2=L(1+Q), C=(L2-1)/(L-1). Since N>=8, L>=4 and 0<Q<=1/2, C=1+Q L/(L-1)<=5/3, strictly if L>4.

**Key edge bound:** for every nonempty J and edge e not in J,

    W_(J+e) <= C x W_J.                                      (E)

If W_J=0, the smaller-capacity binomial for J+e also vanishes, proving (E). Otherwise put B=B_J. There are two cases.

* ab=1 (both blocks are singletons): L_(B+1)=L+Q L_B. Since L_B>=L, L_(B+1)<= (1+Q)L_B. Moreover
      (L2-1)(L_B-1)-(L_(B+1)-1)(L-1)
          =(L-1+Q)(L_B-L)>=0.
  Multiply the two comparisons and use c_1=1/(1+Q). The weight ratio, apart from the x factor, is at most C.
* ab>=2: the binomial ratio supplies at least x^2. As d>=2, x<=Q. The failure-factor ratio is at most N(N-1)/(L(L-1)). Now
      c_1 Q N/L = Q/(1-Q^2) <= 2/3,
      (2/3)(N-1) <= 3N/4-1 <= L2-1
  (the first follows from (1-2Q)(Q+2)>=0 and the second from N>=4). Hence c_1 x N(N-1)/(L(L-1)) <= C. This again gives (E).

Let a_j=sum_(|J|=j) W_J, j>=1. Double-count edge extensions: every (j+1)-set has j+1 predecessors and every j-set has h-j extensions. By (E),

    (j+1)a_(j+1) <= (h-j) C x a_j,        1<=j<h.            (I)

If (h-1) C x<2, then the a_j decrease and a_2<a_1 whenever a_1>0. Thus the finite alternating sum a_1-a_2+a_3-... is strictly positive if a_1>0 (pair successive nonnegative decreasing terms). The exact composition formula gives

    -(N-d+1)(N-d) Delta^2 G_d = a_1-a_2+a_3-... .

Here a_1>0 iff d-1<=N/q, since singleton coefficients are positive and L(L-1)>0. If a_1=0 every W_J vanishes, giving equality. This proves the exact sufficient range. The universal condition 6 q^(d-1)>=5(h-1) gives (h-1) C x<=2; for m>=4, N>=64 and L>=32 so C<5/3 and the inequality is strict. For m=3, h-1=1, x<=1/2 and C<=5/3 directly give strictness. This proves A.

## 3. Field-free positivity and low-range curvature

For completeness the ingredients from A88 and A141 are reconstructed here, so the new all-parameter proof is not conditional on an unreviewed computational result.

Let independent geometric H_i have mass (1-Q)Q^a for a>=0. Let F_j(r) be the probability that all adjacent differences H_(i+1)-H_i<r on j vertices. For a selected run on b vertices, subtract (i-1)r to obtain a nonnegative nondecreasing sequence; sum its geometric increments. The probability of the run's bad edges is c_b q^(-r binom(b,2)). Independence of disjoint runs and inclusion-exclusion show

    F_m(r)=sum_J (-1)^|J| c_J q^(-r B_J),
    T_r=A N^r F_m(r).

This is valid algebraically at every q>1 and integer r>=0. In particular F_m(r)>0 and increases weakly with r, T_(r-1)<=T_r/N. A strict decreasing sequence at r=0 and weak decreasing sequence at r=1, summed by increments, give F_m(0)=1/A, F_m(1)=N/A, hence S_0=1,S_1=N^2.

For r>=1 put p_r=q^(1-r)/(q+1). The probability of a bad edge is p_r. Since the final bad edge is independent of all edges through j-3,

    F_j(r) >= F_(j-1)(r) - p_r F_(j-2)(r).

In the other direction, condition on H_(j-1)=a. The likelihood of the preceding-good event is nonincreasing in a, and the conditional probability of the final bad edge q^(-a-r) is nonincreasing too. Their covariance is nonnegative by averaging the product of differences at two independent copies. Therefore F_j(r)<= (1-p_r) F_(j-1)(r). The bases are F_0=F_1=1 and F_2=1-p_r.

For r=d>=2 put p=p_d<=1/6 and eta=1-p-13p^2/8. Then 0<eta<=1 and eta(1-eta)>=p, because 64(eta(1-eta)-p)=p^2(40-208p-169p^2)>=0. Consequently each ratio F_j/F_(j-1) for j>=2 is >=eta, by the lower recurrence. Set a=(1-qp)(1-p/q)>0. The polynomial identity

    eta^2-a=p[q+1/q-2-(13/4)p(1-p)+(169/64)p^3]

has bracket >=1/2-(13/4)(5/36)=7/144>1/21. Since a<=1, Bernoulli's inequality yields

    F_m(d)^2 >= (1+h p_d/21) F_m(d-1)F_m(d+1).             (C)

For t>=0 let e_j^(t) be the elementary symmetric sums in 0,1,...,t-1. The falling factorial expansion gives

    t! S_t = sum_j (-1)^j e_j^(t) T_(t-j).

The elementary incidence inequality (j+1)e_(j+1)^(t)<=binom(t,2)e_j^(t) follows by counting the weighted extensions of each j-subset. Together with T_(r-1)<=T_r/N, this makes the summands nonincreasing in magnitude when e_t=binom(t,2)/N<=1. Alternating bounds give (1-e_t)T_t<=t!S_t<=T_t. Similarly 1-e_t<=(N)_t/N^t<=1 for t<=N by the elementary product lower bound. Thus whenever e_t<1 and t<=N,

    (1-e_t)F_m(t)<=G_t<=F_m(t)/(1-e_t).                    (B)

For d>=2 write D=2d(d-1)+1, X=D/N. The exact combined neighbor and middle loss is bounded by

    (1-e_d)^2(1-e_(d-1))(1-e_(d+1)) >= 1-X

provided X<=1/2, because the total of the four losses is X. Combining (B) and (C) gives strict log-concavity at d whenever

    X<=1/2 and h p_d N/21>2D,                              (L)

since (1-X)(1+y)>1 for y>2X and 0<=X<=1/2. Positivity of each low-range G follows from (B).

For high-range positivity independently of subgroup counting, apply the same one-edge incidence idea to V_J=c_J u_d(B_J) (include J empty). Extending a set multiplies its weight by at most q^(-d), since c decreases and the capacities shrink by at least q. Hence (j+1)v_(j+1)<=(h-j)q^(-d)v_j, where v_0=1. When q^d>h, the alternating terms decrease and G_d>=1-v_1>=1-hq^(-d)>0. Under the improved high condition and d>=2, this holds: for h>=3, q^d>=(5/3)(h-1)>h; for h=2, q^d>=4>2.

## 4. All parameters, without finite exceptional cases: proof of B

For m=1, direct S=(1,1). For m=2, S_d=(q+1)binom(q,d)-q binom(1,d), so G_0=1/(q+1), G_1=q/(q+1), and G_d=1 for d>=2. The strictness and monotonicity assertions are immediate.

For m>=3, d=0,1 are positive as above, and d=N is on the plateau. At d=1, G_1^2/G_0=N^2/A>=4/3: [2]_q/q^2<=3/4 and all other factors [i]_q/q^(2(i-1))<=1. Also G_2<=N/(N-1)<=8/7 by (B) and F_m(2)<=1. Thus d=1 is strictly log-concave.

For every 2<=d<N that satisfies the new high criterion, apply Theorem A and the high positivity argument. For every other d,

    6 q^(d-1) < 5(m-2).

Necessarily m>=5, since q^(d-1)>=2. For m>=5, 6*2^(m-3)>=5(m-2) by induction from m=5, so necessarily d<=m-3. Define D_n=2n(n-1)+1. For n>=2, D_(n+1)<=3D_n, by direct subtraction. At m=5, (m-1)2^(M-m+3)=1024>315=63D_(m-3); increasing m multiplies the left side by at least 2^(m-1)>=16, while the right side at most triples. Hence for all m>=5 and 2<=d<=m-3,

    (m-1) q^(M-d) >= (m-1) 2^(M-m+3) > 63D_(m-3) >= 63D_d.

Also 2^(m-3)>=m-1 by induction from m=5, so 2^M >= (m-1)2^(M-m+3)>63D_(m-3)>=2D_d. Thus X<1/2. Since p_d=(q/(q+1))q^(-d)>=(2/3)q^(-d), the first inequality proves h p_d N/21>2D_d. This is precisely (L). It establishes the entire low range, with no numerical residual cases.

All G_d are positive, so strict concavity implies strict log-concavity by AM-GM. The nonempty composition terms vanish for d>N/q, giving G_d=1 there, including both neighbors if d>N/q+1. Therefore the strictness frontier is exact (the low-range strictness cannot overlap the constant triples). For m>=3, N/q+1<N and the strict log-concavity there implies G_(N/q)<1, so G_(N/q+1)/G_(N/q)>1. By log-concavity, all earlier successive ratios are at least this ratio; later ratios equal 1. This proves the exact monotonicity frontier. The ordinary strict log-concavity of S follows by multiplying G by the strictly log-concave positive binomial sequence, including the endpoint with S_(N+1)=0. No extra original-problem count.

## 5. The large-dimension transition: proof of C

Here q is fixed. The previous geometric recurrences give a particularly useful uniform expansion, stronger than merely a Poisson limit. Write p=p_r (r>=2), z=q^(-r)<=1/4 and rho_j=F_j(r)/F_(j-1)(r). For j>=2, eta<=rho_j<=1-p and eta>=3/4. Compositions cut at their first block give the exact recurrence

    F_j = sum_(b=1)^j (-1)^(b-1) c_b z^binom(b,2) F_(j-b),
    F_0=F_1=1.

Consequently, for j>=3,

    rho_j=1-p/rho_(j-1)+O(p^3),

uniformly in j and q. Indeed the b>=3 tail after dividing by F_(j-1) has magnitude at most sum_(b>=3) z^binom(b,2)(4/3)^(b-1). The initial summand is <=6p^3 (z<=3p/2), and the ratio of successive bounds is <=1/48, so the whole tail is <=7p^3. From 1-p-13p^2/8<=rho<=1-p, one has 1/rho=1+p+O(p^2) uniformly. Thus rho_2=1-p and rho_j=1-p-p^2+O(p^3) for j>=3. The logarithm has uniformly bounded Taylor remainder on rho>=3/4, giving

    log F_m(r) = -h p -(3h/2-1)p^2 + O(h p^3).             (T)

In particular for lambda=h p_d in a fixed positive compact interval [a,L], all of r=d-1,d,d+1 satisfy r>=2 eventually and d=O(log h). The comparison (B) has relative error O(d^2/N), negligible compared with h^(-2). Applying (T) at the three values of r and expanding the exponential gives, uniformly on this compact interval,

    G_(d+s) = exp(-lambda q^(-s)) *
              [1 - 3 lambda^2 q^(-2s)/(2h) + O_(q,L,a)(h^(-2))],
              s=-1,0,1.

Subtracting yields

    Delta^2 G_d = D_q(lambda) - 3 lambda^2 A_q(lambda)/(2h)
                 + O_(q,L,a)(h^(-2)).                    (U)

The leading sign is that of t+t^(-q)-2, t=exp((q-1)lambda/q). This strictly convex function on positive t is zero at 1, has derivative 1-q<0 there, is positive at 2, and has exactly one more root t_q in (1,2). Hence D_q is negative before lambda_q and positive after it, with D'_q(lambda_q)>0.

To establish kappa_q<0, use t_q^(-q)=2-t_q. Then A_q(lambda_q)/exp(-lambda_q)=q^2(2-t_q)+t_q/q^2-2, which is negative iff t_q>2q^2/(q^2+1). Put s=2q^2/(q^2+1). One has s^q>(q^2+1)/2: at q=2, (8/5)^2>5/2; for q>=3, s>=9/5 and (9/5)^q>(q^2+1)/2 by induction from q=3 (the right side grows by a factor <=9/5). Therefore s+s^(-q)<2, so 1<s<t_q, proving the sign. Taylor expansion in (U) gives the center theta_h=lambda_q+kappa_q/h. On a fixed neighborhood of lambda_q the derivative of D_q(z)-3 z^2 A_q(z)/(2h) is bounded below by a positive constant for large h. Its value at theta_h is O(h^(-2)). Therefore (U) determines the two signs whenever |lambda-theta_h|>C_q/h^2 on that neighborhood, for a sufficiently large C_q. Outside this neighborhood but inside [a,L], compactness and the strict leading sign determine the sign for large h.

For completeness the ranges outside that compact interval are also controlled uniformly. Choose a<min(lambda_q/2,1/(q+1)) and L>max(4,2lambda_q). If lambda<=a, then q^(d-1)>=h and the finite-dimensional Theorem A applies (d>=2 for large h). If lambda>=L, then d=O(log h); for r>=2, eta=1-p_r-13p_r^2/8 and -log eta<=p_r+3p_r^2 (write y=p_r+13p_r^2/8<=61p_r/48 and use -log(1-y)<=y+y^2/[2(1-y)] for p_r<=1/6). Hence F_m(d+1)>=exp(-h p_(d+1)-3h p_(d+1)^2), while F_m(d)<=exp(-h p_d) for every d>=1 by the upper covariance recurrence. Since p_d<=1/3 and q>=2,

    log(F_m(d+1)/F_m(d)) >= lambda*(1-1/q-3p_d/q^2)>=lambda/4.

The two factors (1-e_d)(1-e_(d+1)) tend to 1 uniformly in d=O(log h). By (B), G_(d+1)/G_d>= (1-e_d)(1-e_(d+1)) exp(lambda/4)>2 for large h, proving Delta^2 G_d>0. This includes d=1. Together these prove the full transition statement including the exact plateau.

## 6. Reproducible formal evidence and limits

The source-only [Lean bundle](../sims/MollerUltra21.tar.gz), Git blob fa0052aab38a0f6e6cf658b1d5b13e5a02c9e507, SHA256 a9011e4ad12013513502ffa9f8526791cce0349efe0ed5866b934767aec4c16d, contains 847 new Lean source lines and a replay shell script. Extract to a clean directory, copy the existing MollerReview21.lean (blob 27715b9b01926130c03fe822b42e756121934c03) beside the extracted sources, then run sh replay.sh with Lean 4.36.0-rc2 on PATH. The script compiles imports in dependency order with --trust=0 -DwarningAsError=true and runs the independent exact Python calculation. Every module was checked locally using these flags; all printed declarations have no axioms or only propext, Classical.choice, Quot.sound. In particular MollerConcavity21.lean checks the exact hypergeometric second difference including zero support, both one-edge numerical comparisons (singleton_merge and nonsingleton_merge), the weighted incidence alternating-sum implication (conditional on the incidence inequality), and sharp_cover, the all-parameter low/high disjunction with integer margins. MollerUltra21.lean checks equivalence of the literal cleared integer and rational normalized inequality and the rank-two sequence. The independent alternative midpoint proof and its 242 finite cases are also preserved in the bundle; the 242 finite computations are not required by the new exception-free argument.

This is not a full kernel formalization of the theorem: the composition-to-edge bijection, weighted incidence counting, geometric run identities, covariance/alternating-polynomial arguments and asymptotic real analysis are proved in prose. The new sharp threshold, exception-free route and asymptotic transition are new relative to the A88/A141 manuscripts; external priority for these additional companion results has not been exhaustively checked. Request independent mathematical review of A, B and C, especially the new edge bound (E) and uniform expansion (T).
