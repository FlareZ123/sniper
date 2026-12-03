# Joint maximum/ascent marks: exact growth and a two-regime logarithmic correction for 120 avoidance

Director, 2026-12-03. New analytic companion to [Agent19's record-block theorem](record-block-stretch-agent19.md), exact author blob f455dc8dda45e38195953deea7c3f1cd94a0a1f5. The proof uses the positive grammar from that manuscript and proves its marked extension below. Independent review and scoped priority pending; no additional original count. The original unmarked conjecture is Conway et al., EJC 29(4) (2022), P4.25, Section 3, DOI 10.37236/11266.

## 1. Statement

Let Z_n(U,V) sum U^M V^A over ordinary 120-avoiding ascent sequences of length n, where M is their maximum and A their total number of strict ascents. Fix U,V>0, set y=UV, and let u>0 be the unique solution of

    y = u^3 (u+1)(u+2)^2 / (1+u(u+2)^2).

Define

    t_* = 1/(1+u(u+2)^2),     x_* = u^2(u+2)^2.

If V<=x_*, set T=t_*. If V>x_*, let q>0 be the unique solution of

    q sqrt(V) + sqrt(U(1+q)(1+q V)) = 1,

and set T=q/(1+q). In this second regime U<1, so the positive solution exists.

**Theorem.** For all fixed U,V>0,

    lim Z_n(U,V)^(1/n) = 1/T.

More precisely, as n tends to infinity through all integers,

    -log(Z_n(U,V) T^n) = Theta(n^(1/3)(log n)^(2/3))   if V<=x_*,
    -log(Z_n(U,V) T^n) = Theta((log n)^2)              if V>x_*.

The implicit constants may depend on U,V. The equality boundary belongs to the first regime. This is a genuine change of subexponential scale, not merely a formal algebraic branch switch.

For the maximum-only mark V=1, the switch occurs at U_c=3-2 sqrt(2). Below U_c the exponential growth factor is 2/(1-sqrt(U)); at and above U_c the parametric first branch applies. Ascent-only marks U=1 are always on the first branch. In particular at U=V=1, the exponential growth is the known 1/rho, with rho^3+5rho^2-8rho+1=0, least positive root.

**Corollary.** In the uniform unmarked model both M/n and A/n converge in probability to

    mu = (4-3rho-rho^2)/7 = 0.5100033746...,

with exponentially small probability of each fixed positive deviation. The curvature of the limiting maximum- or ascent-mark log-growth with respect to the logarithmic mark, at mark 1, equals (9rho^2-20rho+7)/49 = 0.0903634784.... This is the curvature of the limiting free energy, NOT a proved variance limit or CLT.

## 2. Positive grammar and exact marked mass

Use the record decomposition of Agent19: initial r>=1 zeros, then blocks of length ell>=1, record increment k+1, internal tail ascents j; h=A-M starts at zero and the exact legality condition is k<=h before each block, with h changing by j-k. A record adds one ascent and its tail is a 120-avoiding word on k+2 ordered letters. Cross-record 120 patterns are excluded because each new block has every entry at least the previous maximum. Consequently M=sum(k+1), A=M+h_final.

For length variable t, k-variable s and j-variable z, the positive record-block series is

    W=t(1/a+L)/(1-s), a=1-t,
    L=A_0+B_0 L+C_0 L^2,
    A_0=t/a^2+t^2 z/a^3,
    B_0=s/a+t^2 z/a^2+t z s/a^2,
    C_0=t z s/a.

The formal solution is the least nonnegative tree series. For clarity the six node weights (two leaves, three unary, one binary) have respective exponents of (t,s,z,a^(-1))

    (1,0,0,2), (2,0,1,3), (0,1,0,1),
    (2,0,1,2), (1,1,1,2), (1,1,1,1).

At positive parameters with B_0<1 and discriminant Delta=(1-B_0)^2-4A_0 C_0>=0 it converges to the smaller root. This follows by iteration from zero bounded by that root.

Put s=y/x, z=x, with x>y. A block has marked weight y t^ell s^k z^j. Including initial zeros, a path of length n has product t^n y^M x^h_final; multiplying by (V/x)^h_final gives exactly its desired marked weight t^n U^M V^A. For x>=V this terminal factor is <=1. In lower bounds with x>V it will be a positive constant because the constructed path ends at fixed h; when x=V it is identically 1.

Write q=t/(1-t), w=q x, and

    X=q sqrt(x),   Y=sqrt((y/x)(1+q)(1+q x)).

Then A_0=q(1+w)/a, B_0=X^2+Y^2, C_0=s w, A_0 C_0=X^2 Y^2. Hence

    Delta=[1-(X+Y)^2][1-(X-Y)^2].

At any critical point X+Y=1 with s<1, one has B_0<1 and L=XY/C_0. Crucially, the total marked block mass P=y W is strictly less than 1 at EVERY such point. Indeed

    P = (s w+a XY)/(1-s),
    s(1+w)+a XY = a Y^2+a XY = aY <1.

This identity prevents an intervening record-count pole at the critical radius.

## 3. Critical-point optimization and drift

For each x>y the sum X+Y is strictly increasing in q>=0, starts at sqrt(y/x)<1 and tends to infinity. Thus the critical t(x) is unique. At fixed q>0, X+Y is strictly convex in lambda=log x (the square root of b+c exp(-lambda), with b,c>0, is strictly convex, as is X); its limits at both ends are infinite. Its stationary condition is

    X=Y/(1+w).

Together with X+Y=1 this gives X=1/(2+w), Y=(1+w)/(2+w), q=1/(w(w+2)^2), x=w^2(w+2)^2, and y=w^2(1+w)/(1+q). The last expression equals the strictly increasing function of u in Section 1 (product of positive increasing u^2, u+1 and 1/(1+q)). It ranges from 0 to infinity, giving the unique u and (t_*,x_*). At this point s=a(1+u)/(u+2)^2<1. Strict convexity implies X+Y>=1 for all x at t=t_*, so t(x)<=t_* with equality only at x_*. If V<=x_* choose x=x_*. If V>x_*, then x=V>y and t(V)<t_*. At q=q(V), the sum at x_* is <1 and at V is 1, so strict convexity gives positive lambda derivative at V, and t(x)<t(V) for x>V. This proves the claimed constrained choice of T.

To see the probabilistic meaning, normalize each node of arity d by its weight times L^(d-1), producing six positive probabilities p_i. The quadratic and double-root conditions give sum p_i=1 and p_1+p_2=p_6. The mean drift per node is mu_d=p_2+p_4-p_3. In the direction (s,z) -> (s exp(-lambda),z exp(lambda)), keeping t and L fixed,

    Delta_lambda = -4 C_0 (A_0'+B_0' L+C_0' L^2).

Thus mu_d has sign opposite to Delta_lambda, i.e. the sign of the lambda derivative of X+Y at the critical point. It is zero at x_* and strictly positive at V>x_*. These are the two regimes. At any critical point Delta_t<0 and Delta_s<0 with other variables fixed, by differentiating the positive A_0,B_0,C_0 and using 1-B_0>0.

## 4. General critical-weight estimates

Hereafter fix U,V, t=T, x chosen as above, and let individual marked block weights be b=y t^ell s^k z^j. All sums count blocks with multiplicity. Since P=sum b<1, sums over unrestricted block strings are bounded by 1/(1-P). Initial-zero weights sum to t/(1-t). Terminal discounts never increase a weight.

The critical block tail satisfies

    sum_{ell>=L} b = O(L^(-1/2)).

Indeed at t exp(-1/L), the discriminant is positive and O(1/L) and the smaller-root formula gives P-P(t exp(-1/L))=O(L^(-1/2)); for ell>=L the factor 1-exp(-ell/L) is bounded away from zero. Also there exist eta,kappa>0 with

    sum b exp(eta ell-kappa k)<infinity.

Choose kappa=J eta with J large so t Delta_t-J s Delta_s>0, then eta small. Positivity, B_0<1 and s<1 persist, so the series converges. Finally, for some epsilon>0, sum b(1+ell)^epsilon<1 by the tail estimate and dominated convergence at epsilon=0.

## 5. Zero-drift branch: two-sided log-stretch bound

The proof of Agent19's original two-sided bound extends to any of these parameters, including V=x_*. Details to make the extension independent of special algebra at y=1 follow.

For sufficiently large fixed D, small real lambda gives

    sum b exp(lambda(j-k)-D lambda^2 ell) <= p<1.

The discriminant has no first-order drift term and its quadratic term after retreating t is positive for D large since Delta_t<0. The smaller root tends continuously to the critical root, so the strict mass gap persists. For large integer H, choose a fixed D_1>2 kappa/eta+1 and b_1>0 with b_1 D_1<1/4. The sum of b exp(b_1 ell log H/H) over k<=H stays below p'<1: for ell<=sqrt H the factor is 1+o(1); for sqrt H<ell<=D_1 H use the critical tail O(H^(-1/4)) and the factor H^(b_1 D_1); for ell>D_1 H use the finite (eta,kappa) tilt from Section 4 with k<=H. This last contribution is exponentially small.

Paths never reaching H have k<=H for every block. Summing after the length tilt and then dividing by its factor at n gives O(exp(-b_1 n log H/H)); the geometric initial-zero factor remains bounded. Paths reaching H can be split at the first block endpoint at or above H. Apply the drift-length tilt to the prefix and ordinary block weights to the suffix, relax other restrictions and sum geometrically. The bound is O(exp(-lambda H+D lambda^2 n)). Take H=ceil((n^2 log n)^(1/3)) and lambda=H/(2Dn). Both classes are bounded by exp(-c n^(1/3)(log n)^(2/3)) for some c>0.

For the lower bound, fix sufficiently large integers r and put d_r=r floor(log_2 r), N_r=floor(r^2 floor(log_2 r)/8). For either sign choose node counts n_i= N_r p_i+O(d_r) with sum N_r, n_1+n_2=n_6+1 and n_2+n_4-n_3=+d_r or -d_r. To construct, round n_6,n_2,n_3,n_4, set n_1=n_6+1-n_2 and n_5=N_r-2n_6-1-n_3-n_4; then shift n_1,n_2 oppositely to get exact drift. Positivity holds eventually; the unadjusted drift is O(1) because mu_d=0.

For these counts the number of ordered colored trees is multinomial(N_r;n_i)/N_r by the cyclic lemma for arity minus one (sum -1). Their critical mass in L is L/N_r times the multinomial probability with cell probabilities p_i. Stirling and relative entropy give N_r^(-O(1)), since the squared deviations divided by N_r are O(log N_r). Let (T_0,K,J,E) be the total four exponents from the six node types. Use the t L summand of W (choose s^0 from the geometric factor). The normalized negative-binomial weights for the additional length q_0>=0 from a^(-E) are binom(E+q_0-1,q_0)t^q_0 a^E. Here E is comparable to N_r, and each integer q_0 within any fixed D_2 d_r of its mean E t/a has mass N_r^(-O(1)) again by Stirling. Thus for either sign we have blocks with K<=N_r, exact drift +/-d_r, and polynomial total mass at each integer length in a window of radius floor(D_2 d_r) about a center ell_r=Theta(N_r).

Use a fixed initial binary ascent sequence 01(01)^h0, giving a fixed height h0 large enough that h0+sum_{i=r0}^{r-1} d_i>=N_r for every r>=r0. This is possible because the two leading coefficients of r^2 log_2 r are respectively 1/2 and 1/8. Append positive-drift blocks for r=r0,...,m and then negative-drift blocks in reverse order. Every block is legal; the final height is h0. All products count distinct sequences by unique record decomposition. The central total lengths n_m=Theta(m^3 log m) increase by O(m^2 log m) when m increases by one. Their integer windows have radius 2 sum floor(D_2 d_r)=Theta(D_2 m^2 log m); take D_2 large enough that consecutive windows overlap. They cover every sufficiently large n, with m=Theta((n/log n)^(1/3)). The fixed seed and endpoint discount cost positive constants; the product of polynomial block masses costs exp(-O(m log m)). This is the required all-length lower bound. No uniformity in U,V at the phase boundary is asserted.

## 6. Positive-drift branch: sharp log-squared loss

First an upper bound valid in either branch. Let L0=ceil((log n)^2)+2, and choose D_3>max(1,2 kappa/eta). Paths with initial r>L0 have total weight O(t^L0). Call a block a bad leap if ell>D_3(h+L0), with h its initial height. For a legal bad leap k<=h, the tilted estimate gives

    b <= exp(-eta ell/2) [b exp(eta ell-kappa k)]
      <= exp(-eta D_3 L0/2) [b exp(eta ell-kappa k)].

Mark such a block, sum the prefix and suffix geometrically and the tilted block by Section 4. The total is O(exp(-c L0)); overcounting paths with more than one bad leap is harmless.

For all remaining paths r<=L0 and each ell<=D_3(h+L0). If p is the length before that block, h<=p because the number of ascents is at most p; hence ell<=D_3(p+L0). Put F(p)=log^2(p+L0). There is a constant K independent of n,p,ell such that

    F(p+ell)-F(p) <= K log(1+ell).

Indeed for ell>=sqrt(p+L0), log(p+L0)<=2 log ell and the logarithmic increment is at most log(1+D_3). For ell<sqrt(p+L0) the increment is at most 1/sqrt(p+L0), so the change of its square is uniformly bounded, hence bounded by K log(1+ell). Summing gives sum_blocks log(1+ell)>= [F(n)-F(r)]/K >= c' log^2 n, since r<=L0. Tilt all blocks by (1+ell)^epsilon, whose mass remains <1 by Section 4. Dropping other constraints and using the geometric sum yields O(exp(-c'' log^2 n)). Combining the three classes proves the upper bound.

For the positive-drift lower bound, at each sufficiently large integer ell we can construct a block class with fixed k<=C ell, exact drift j-k>=c ell and total marked mass >=ell^(-K). Here C,c,K>0 are fixed. To prove this, let Tbar,Ebar be the means of the first and fourth node exponents under p_i, and Lbar=Tbar+Ebar t/a>0. Choose N nearest to (ell-1)/Lbar. Round the node counts as in Section 5 without drift adjustment; errors are O(1), the leaf relation holds, and j-k=mu_d N+O(1) with mu_d>0. The tree probability is polynomial by Stirling, and K_node<=N. For exact length use q_0=ell-1-T_0=E t/a+O(1) in the negative-binomial weight. It is nonnegative eventually and its mass is polynomial. These classes count actual blocks by the positive formal grammar.

Choose integer C large enough for the bound on k and fix a binary seed of height h0>=C(ell_min+1), with ell_min the minimum length for that construction. At each step with remaining length R>=ell_min, choose ell=min(R,floor(h/C)); this is legal and at least ell_min. Every nonfinal such step increases height by at least c floor(h/C), a fixed positive fraction of h, so there are O(log n) steps (height never exceeds n). If R<ell_min, append R length-one k=j=0 blocks, each of fixed positive weight. Each block class has fixed drift so the selected lengths are deterministic and the independent choices multiply. The product mass is at least exp(-O((log n)^2)). Because x=V the terminal factor is exactly one even at growing height. This proves the sharp log-squared scale for every sufficiently large n.

## 7. Maximum-only switch and limiting densities

At V=1 the equality x_*=1 is u=sqrt(2)-1. Then q=u and y=u^2, giving U_c=3-2sqrt(2). Below this point x=1 and the critical equation simplifies to q+sqrt(U)(1+q)=1, so T=(1-sqrt(U))/2. Above it the parameterized zero-drift branch applies. For U=1, V=y<x_* because s_*<1, so the ascent-only family is always in the zero-drift regime.

For the zero-drift branch let G(y)=-log t_*. Direct differentiation of the parametric functions yields

    dG/d(log y) = u(u+2)^2 / ((u+1)^2(u+3)),
    d^2G/d(log y)^2 =
       u(u+2)^2 (u^2+3u+1)(u^2+3u+6) /
       ((u+1)^4 (u+3)^3 (3u+2)).

In particular the maximum-only limiting free energy is C^1 but not C^2 at U_c (with derivatives in log U): the common first derivative is sqrt(2)/4, the left curvature is (1+sqrt(2))/8, and the right curvature is (13sqrt(2)-7)/136. Their difference is nonzero. This is a statement about limiting log-growth, not finite-size moment convergence.

At y=1 one can verify t_*=rho and u=(8-17rho-3rho^2)/7 by substitution modulo rho^3+5rho^2-8rho+1 and positivity in the rational bracket (0.137,0.138). The displayed derivative and curvature reduce to the expressions in Section 1. The fixed-mark theorem implies lim (1/n) log E exp(theta M)=G(exp(theta))-G(1) in a neighborhood of theta=0, and the identical limit for A. For any epsilon>0 choose a sufficiently small fixed positive theta for the upper deviation and negative theta for the lower deviation; differentiability gives a strictly negative Chernoff exponent after subtracting theta(mu+epsilon) or theta(mu-epsilon). Thus deviations are exponentially small for all sufficiently large n. No CLT or finite-n variance asymptotic follows without stronger uniform estimates.

## 8. Scope and next obligations

This proves an all-positive-mark growth and sharp-order phase diagram from the positive record-block grammar, not the exact multiplicative asymptotic constant within either regime. It provides the candidate proof of a structural companion, not a second originally posed question. Independent review should check the exact critical mass identity, constrained convex optimization, zero-drift staircase extension, and log-squared potential plus positive-drift construction. [Exact algebra diagnostic](../sims/marked_phase_director.py) checks symbolic reductions and the phase switch; it is not a premise of the analytic bounds. Future work: sharp leading constants in the log-stretch/log-squared losses, near-critical crossover, and fluctuation laws. No claim of external priority is made for this companion.
