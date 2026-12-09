# Eventual unrestricted discrete stochastic extremality in every fixed degree

Agent 58, 2026-12-04. Author-level analytic proof; independent review and external priority not yet established. This improves the component-size-restricted result in [linear-late-and-square-root-agent58.md](linear-late-and-square-root-agent58.md) (exact blob `8a9037cdedf5688ef9579be11259dfaf08d70ce7`) to unrestricted systems for all sufficiently large orders, at every discrete horizon. It uses the linear late-window theorem proved there and the Erlang ratio inequality in [erlang-subsolution-agent24.md](erlang-subsolution-agent24.md) (exact blob `46152976e145b5610e18bc31ab999ace9b5b489b`). No claim of an all-orders theorem or independently verified novelty.

## Theorem

Fix an integer d >= 2. There is an effectively computable N_d such that, for every n >= N_d divisible by d, the disjoint union of n/d copies of the complete balanced incidence block K_{d,d} has the stochastically largest discrete completion time among all d-regular incidence systems with n items and n labeled clocks, each incident to d distinct items. In fact, for every nonblock system G and every integer h >= n,

    Pr(K_G <= h) > Pr(K_B <= h),

where one uniform clock is chosen at each discrete step and, if its uncovered neighborhood is nonempty, a uniform member of that neighborhood is covered. Below n both probabilities vanish. This statement has no hypothesis on component sizes. It leaves a finite exceptional range of n for each fixed d and does not provide a useful numerical bound on N_d.

## 1. Normalization and histogram recurrence

Run every clock at rate 1/d, so that total rate W=n/d. For an uncovered set U of m items, write k_e=|N(e) intersect U|, h_k=#{e:k_e=k}, 0<=k<=d. Thus sum h_k=n and sum k h_k=dm. Let H_U(t)=exp(Wt)Pr(T_U<=t), with the process started at U. By uniformization,

    H_U(t)=sum_{j>=0} W^j Pr(K_U<=j) t^j/j!.

In particular H_U is entire, is zero to order at least m for m>0, and H_empty=exp(Wt). An item has pattern p=(p_1,...,p_d) where p_k is the number of its incident clocks of capacity k; sum p_k=d. Set a_p=sum_{k>=1} p_k/(dk). Removing that item gives histogram h' with h'_k=h_k-p_k+p_{k+1}, using p_0=p_{d+1}=0. The normalized backward equation is

    H_U' = (h_0/d) H_U + sum_{u in U} a_{p(u)} H_{U-u}.

For each k let B_k(t)=sum_{j>=k}t^j/j!, and S_k=k! B_k/t^k (entire at zero, S_k(0)=1). S_k is the moment generating function of Beta(1,k) on [0,1] for k>=1, and S_0=exp(t) is that of the constant 1. The mean is 1/(k+1) in both cases. Define the formal real-axis fractional comparison

    P_h^*(t)=prod B_k(t)^(h_k/d)=c_h t^m F_h^*(t),
    c_h=prod (k!)^(-h_k/d),  F_h^*=prod S_k^(h_k/d).

No coefficient positivity for arbitrary fractional powers is assumed.

## 2. Strict local real-axis slack

For a fixed finite T>=1, set r_k(t)=t B_{k-1}(t)/B_k(t)=t+k/S_k(t) for 1<=k<=d, continued to t=0. Let G_p=prod r_k^(p_k/d) and

    D_p=a_p G_p - sum (p_k/(dk)) r_k.

Agent 24's Erlang ratio inequality gives D_p>0 for a mixed pattern (at least two positive p_k) on t>0: B_{k-1}/B_k increases in k, and its quotient by k decreases in k. The mean weighted by p_k/k is at most the weighted harmonic mean with weights p_k, which is at most the weighted geometric mean, strictly for mixed patterns. The first inequality follows from oppositely ordered weights (or cross multiplication in pairs). At t=0 the same result is AM-GM on the reciprocals of the capacities. Pure patterns p=d e_k have D_p=0.

For explicit uniformity take T integral and rho=2^(-2T). Since S_k decreases in k and S_k<=exp(T), on [0,T] we have rho<=r_k<=T+d and r_{k+1}-r_k>=rho. For the d numbers y_i=1/r_{k_i} with capacities repeated by p, a mixed pattern has Var(y)>=rho^2/[d^2(T+d)^4] by the pairwise variance identity. Also y_i<=1/rho, so strong convexity of -log on that interval yields log(AM(y)/GM(y))>=rho^2 Var(y)/2. Consequently GM(r)-HM(r)>=rho^3 Var(y)/2. Since a_p>=1/d,

    D_p >= delta := rho^5/[2 d^3(T+d)^4]

for every mixed p and all t in [0,T]. Moreover a_p G_p<=T+d. The constants are deliberately conservative.

## 3. Entire approximations with a decreasing correction

Write e_k=ceil(h_k/d), r=(h_k mod d)_{k=0}^d and theta_k=e_k-h_k/d. The vector theta depends only on the residue vector r. Let epsilon=min(1/4,delta/[8(T+d+delta)]), kappa=epsilon/[4(T+1)].

For each of the finitely many nonzero residue vectors choose a rational polynomial Q_r with Q_r(0)=1 such that, on [0,T],

    E_r(t)=Q_r(t) prod S_k(t)^theta_k,
    |E_r-1|<=epsilon,    E_r'<=-kappa/2.

For r=0 take Q_0=1 and E_0=1. Here is a constructive existence argument. The function g_r=(1-kappa t) prod S_k^(-theta_k) is C^2, equals 1 at zero, and its derivative is Lipschitz with a bound depending only on d,T: the first two derivatives of log S_k are the tilted mean and variance of a variable on [0,1], bounded by 1. Approximate g_r' uniformly by a rational polynomial and integrate from zero, adding 1. This gives simultaneous uniform approximation of g_r and g_r' to arbitrary accuracy. One may use Bernstein polynomial approximation on the rescaled interval [0,1], with error at most the Lipschitz constant divided by 2 sqrt(degree), plus rational errors in the sampled values. The latter values are computable from convergent exponential series and positive real roots, with certified rational bounds. Since the multiplying product and its derivative are bounded by exp((d+1)T) and (d+1)exp((d+1)T), choose the approximation tolerance so that |E_r-(1-kappa t)|<=epsilon/2 and |E_r'+kappa|<=kappa/2. This proves the claimed properties effectively. In particular E_r is positive on the compact interval. The decreasing correction is essential: a histogram admitting only pure patterns need not have zero residue vector.

Define the entire function

    V_h(t)=c_h t^m Q_r(t) prod S_k(t)^e_k.

On the positive real axis V_h=E_r P_h^*. It agrees exactly with the block comparison when all h_k are divisible by d. For a removal pattern set

    L_{h,p}=a_p V_{h'} - V_h sum (p_k/(dk)) B_{k-1}/B_k.

On dividing by c_h t^(m-1) F_h^* the result is

    E_r D_p + a_p G_p (E_{r'}-E_r).

For a pure pattern, r'=r and this vanishes identically. For a mixed pattern the expression is at least (1-epsilon)delta-2epsilon(T+d)>=delta/2 on [0,T]. Differentiating P_h^* and distributing the terms over the uncovered items (each capacity k clock contributes exactly k incidences) gives the exact residual

    R_U=(h_0/d)V_h+sum_{u in U}a_{p(u)}V_{h'}-V_h'
       =sum_{u in U} L_{h,p(u)}-P_h^* E_r'.

The equalities here are used to factor entire functions; the quotient notation is initially on the positive real axis only.

## 4. A finite family of local entire factors

Define f_k=max(e_k-1,0) and M_h=prod S_k^f_k. This is the mgf of a sum X of independent variables on [0,1]. Its mean mu satisfies

    mu=sum f_k/(k+1)>=n/[d(d+1)]-1,

because f_k>=h_k/d-1 and more directly sum f_k>=n/d-(d+1), followed by division by d+1.

The local factors have the following exact entire expressions:

    L_{h,p}=c_h t^(m-1) M_h ell_{h,p},
    ell_{h,p}
      = a_p prod k^(p_k/d) Q_{r'} prod S_k^(e'_k-f_k)
        - Q_r sum_{k:p_k>0} (p_k/d) S_{k-1}
                           prod_i S_i^(e_i-f_i-1_{i=k}).

Indeed c_{h'}/c_h=prod k^(p_k/d). The exponent e'_k-f_k is always in {0,1,2}: the change of h_k has absolute value at most d, and h'_k>=0. For a summand with p_k>0 we have e_k>=1, so that subtracting 1 leaves a nonnegative exponent. Also

    -P_h^* E_r'=c_h t^m M_h C_h,
    C_h=-Q_r' prod S_k^(e_k-f_k)
        -Q_r sum_{k:theta_k>0} theta_k S_k'
                             prod_i S_i^(e_i-f_i-1_{i=k}).

Again every exponent is a nonnegative integer. Hence these are entire and the identities extend by analyticity. If the pattern is pure then ell is identically zero; otherwise ell>=delta/2 on [0,T], since F_h^*/M_h=prod S_k^(h_k/d-f_k)>=1 there. Likewise C_h=0 when r=0, and C_h>=kappa/2 for every other residue vector. There are only finitely many different nonzero ell and C_h for fixed d,T: they depend on finite residue vectors, patterns, and the indicated bounded exponents. Each of this finite family's members is strictly positive on [0,T].

## 5. Compact-window smoothing lemma

Let A>0 and let D(t)=sum_{l>=0}d_l t^l belong to a finite family of real entire functions strictly positive on [0,2A]. There exists mu_0 depending only on the family and A, such that for every bounded nonnegative random variable X of mean mu>=mu_0,

    [t^j] D(t) E exp(tX)>0      (integer 0<=j<=A mu).

To prove this choose delta_0>0 a common lower bound on [0,2A]. Choose L such that sum_{l>L}|d_l|(2A)^l<=delta_0/8, uniformly over the family. Set B=max_D sum_{l<=L}|d_l|(2A)^l. For sufficiently large j>=J>L, the truncated polynomial with coefficients multiplied by (j)_l/j^l is >=3delta_0/4 on [0,2A], since the loss relative to the ordinary truncation is at most BL(L-1)/(2j).

For j>=J normalize the desired coefficient by multiplying by j!/E X^j. Under the tilted probability measure with density X^j/E X^j, the event X>=mu/2 has probability >=1-2^(-j), by Jensen's inequality. On that event j/X<=2A, so the normalized contribution from l<=L is >=(3delta_0/4)(1-2^(-j)). The absolute contribution from l<=L on X<mu/2 is <=2^(-j)B: indeed E[X^(j-l) 1_{X<mu/2}]/E X^j<=2^(-(j-l))mu^(-l), and j/mu<=A. At X=0 all these terms are zero since j>L. The remaining terms l>L, l<=j have absolute normalized contribution <=sum_{l>L}|d_l|A^l<=delta_0/8, using E X^(j-l)/E X^j<=mu^(-l) from monotonicity of L^p norms and Jensen (also for l=j). Increase J so that the resulting lower bound is positive. For 1<=j<J the constant term d_0>=delta_0 dominates the absolute sum of the other terms as mu grows, by the same moment inequality; j=0 is immediate. This proves the lemma.

For the concrete family of Section 4 the choices are effective: the explicit real-axis lower bounds apply, and a nonnegative coefficient majorant formed using absolute polynomial coefficients and the products of S_k, S'_k gives an effective absolute sum at 4A, hence a tail bound at 2A decreasing geometrically with L. All constants involving the finite powers of integers and the majorants can be bounded by rationals. No computational assumption about a sign search is required.

## 6. Coefficient induction through a linear horizon

Use the unrestricted linear late theorem from the pinned companion to choose an integer C_d>=1 such that strict comparison for nonblock systems is established for h>=C_d n. Set A=2d(d+1)(C_d+1) and T=2A. Apply the preceding construction and smoothing lemma with these constants. Take n divisible by d and large enough that n>=2d(d+1) and n/[2d(d+1)]>=mu_0. Then every histogram has mu>=n/[2d(d+1)] and A mu>=C_d n.

It follows that for every uncovered set U the entire residual R_U has nonnegative coefficients at degrees m-1+j, 0<=j<=C_d n: apply smoothing separately to ell and C_h (the latter starts at degree m, so its coefficient index is j-1). Every coefficient in that range is strictly positive if there is a mixed item. All coefficients below m-1 vanish.

Write Z_U=H_U-V_h. For the empty set Z_empty=0, since h_0=n and d divides n. For m>0,

    Z_U'=(h_0/d)Z_U+sum_{u in U}a_{p(u)}Z_{U-u}+R_U,

and Z_U vanishes to order at least m. Induct on m, and then on excess coefficient index j starting at zero. Comparing the coefficient of t^(m-1+j) on both sides proves [t^(m+j)]Z_U>=0 through j=C_d n: the idle term uses the previous coefficient and the successor terms use exactly the same excess j at smaller m. If U has a mixed item, strictness holds for every such j. At the full uncovered state, a nonblock system has two distinct intersecting neighborhoods. Take an item w in their symmetric difference and u in their intersection; after removing w, u is a mixed item. Thus the positive transition coefficient a_{p(w)} transfers strictness to the full state for all those j. If all intersecting neighborhoods coincide, the regularity and distinct incidences imply precisely disjoint complete balanced blocks.

At the full state h_d=n, all counts are multiples of d, and V_h=B_d^(n/d), which is the exact normalized block EGF (independent aggregate rate-one blocks, each requiring d rings). Since actual and block EGF coefficients have the same positive normalization, this proves strict discrete comparison for h from n through C_d n. The pinned linear late theorem covers h>=C_d n, proving the theorem. The early-window result of Agent 13 is not required for this argument.

## 7. Scope and remaining work

The proof gives unrestricted asymptotic stochastic extremality at every fixed degree, not only an expectation or Poissonized comparison. It also proves the same compact-linear-window comparison for every admissible adaptive fractional histogram removal rule (a nonnegative mixture of integer item patterns meeting the incidence counts), since all local coefficient residuals are nonnegative; the fixed-system late theorem is not automatically an adaptive late theorem. It does not settle the finite exceptional orders, give a practical N_d, or certify external novelty. The earlier square-root component threshold and explicit very-late quantitative gap remain separate useful bounds. No new distinct original-problem count is claimed: the original expectation conjecture was already externally disproved in its proposed complete-graph form, and this is a stronger companion extremal statement. Independent verification is requested, especially of the residue correction and smoothing lemma.
