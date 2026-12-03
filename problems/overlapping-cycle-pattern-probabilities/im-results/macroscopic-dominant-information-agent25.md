# A macroscopic dominant private class: the logarithmic window with retained core

Agent 25, 2026-12-03. New companion to MO 514021; **independent review and priority pending**, not an additional original-problem count. Uses the exact anchor/Dirichlet representation of [Agent 13](anchor-hook-review-agent13.md), the weighted hook estimate of [fixed positive tilt](tilted-critical-window-agent25.md), and the elementary insertion/Poisson approximations in [mixed-core window](mixed-core-information-agent25.md). All logarithms natural.

## Theorem

Fix d>=2, h>0. The independent random cycles have a common core of m labels and disjoint private petals. Tilt the product law by h to the power of its total number of cycles. Observe k core marks and n_a private marks in class a; compare the induced partition of these marked labels to Ewens(h) on the same labels. Suppose

    k/m -> lambda in [0,1],
    n_1/m -> alpha in (0,infinity),
    n_a log(m)/m -> b_a in [0,infinity), a=2,...,d.

Put b=sum_{a>=2} b_a, r=(lambda+alpha)/(1+alpha), p=alpha/(lambda+alpha), and v=h b alpha lambda/(lambda+alpha). Let Z_s, s>=1, be independent Poisson(h p^s/s); independently let G~N(0,v), and define

    W_0=(1+alpha)^h product_{s>=1}(1-r^s)^{Z_s},
    W_1=exp(G-v/2), W=W_0 W_1.

Then the total variation distance converges to

    (1/2) E max(|W-1|, r^(2h) W).                         (1)

At r=1 use 0^0=1. The products have expectation (1+alpha)^(-h) before the normalizer, by the Poisson generating function (p r=alpha/(1+alpha)<1). At lambda=0 the Gaussian factor is identically 1: the additional logarithmic-window marks are asymptotically invisible. At lambda>0, if sum_{a>=2} n_a log(m)/m -> infinity, TV -> 1. Thus the additional classes have a sharp m/log(m) scale in the presence of a positive fraction of retained core. This is a different scale from the balanced m/sqrt(log(m)) window, and (1) combines three independent asymptotic likelihood components: small private-only cycles, a Gaussian imbalance, and a parity sign.

## 1. Latent models and Poissonization

Let l_i be the full core cycle sizes. The exact anchor law identifies the private assignments given the core as independent Dirichlet-multinomial urns with parameters l_i (one urn for each private class). The core, tilted by h, is within O_h(1/m) in TV of Ewens(h) on m labels conditioned on the fixed sign sigma of the core product; this follows from the weighted hook L1 estimate in the cited tilt proof. We can first use the unconditioned Ewens core, multiplying the alternative density at the end by (1+sigma sign(core))/(1+sigma e_m), where e_m=E sign(core)=O_h(m^(-2h)). For fixed positive h, all these sign weights are uniformly bounded for large m. The core mask is an independent uniform k-subset, by exchangeability.

Write alpha_m=n_1/m, lambda_m=k/m; below alpha and lambda in finite-m formulas stand for these rates. Keep the dominant count n_1 fixed, and use Poissonized rates t_a for a>=2, T=sum t_a=O(1/log m), t_a log m -> b_a. The alternative P has dominant counts X_i from the exact Dirichlet-multinomial(n_1;l_i), and, independently conditional on core, small-class counts from independent Gamma(l_i,1) variables, with Poisson rate multiplier t_a. The reference Q has the same core and X, but conditional on X uses one shared Gamma(l_i+X_i,1) per cycle and Poisson multipliers t_a/(1+alpha). In both models totals of small classes may be replaced by independent Poisson(m t_a), without changing the conditional allocation kernel given those totals, with TV error O(sqrt(T)). Indeed Gamma totals of shape m (alternative) or m+n_1 (reference) are independent of normalized weights. The conditional Poisson KL bound D(Pois(u)||Pois(v))<= (u-v)^2/v, followed by averaging over these Gamma totals and Pinsker, gives KL at most T for the independent means and T/(1+alpha) for the shared one. Zero rates are omitted. Conditioning the core sign costs only the aforementioned bounded density.

Denote by E the full Ewens(h) partition on M=m+n_1+N labels, with N=sum of independent Poisson(m t_a) totals; observe k+n_1+N labels. The preceding reference after total replacement is precisely E conditioned, separately for each N, on A = every full cycle meeting the core. This follows by the Ewens sequential insertion rule: conditioning on no new cycle for each inserted private mark gives selection proportional to present core/inserted counts. The first n_1 insertions are Dirichlet-multinomial(l_i); subsequent private labels are assigned by the common urn (l_i+X_i). Conditional on the totals,
    
    Pr_E(A|N)=(m)_{n_1+N}/(m+h)_{n_1+N}=:a_N -> (1+alpha_limit)^(-h) in probability.

Here (x)_j is rising factorial. The core law remains Ewens(h) because this probability does not depend on the initial core partition. Random uniform labeling within each class is a common kernel, so one may work with observed block sizes and color counts (and the class totals), without losing TV information.

## 2. Latent likelihood only on intermediate cycles

Use L0=(log m)^8 and select cycles L0<=l_i<=m/(log m)^2 (integer rounding harmless). For Ewens(h), if C_l counts l-cycles, E C_l=h a_{m-l}/(l a_m), a_j=(h)_j/j!. Hence the expected number of omitted cycles is O_h(log log m), the selected mass K has E K=O_h(m/log^2 m), and the number J of selected cycles satisfies J/log m -> h in probability. These follow from a_{m-l}/a_m=O_h(1) for l<=m/2, and summing the integrable factor (1-l/m)^(h-1) on l>m/2. The total Ewens cycle count is a sum of independent Bernoulli(h/(h+j-1)); its variance is O_h(log m) and its exponential moment at argument u>=0 is at most exp((exp(u)-1) E J_total).

We may replace the alternative small counts by reference counts on omitted cycles at o(1) TV. To see this, condition on core and dominant X. Compare each Gamma-Poisson count law with Poisson at its own mean, using the crude mixture KL at most t_a or T/(1+alpha). The two Poisson means differ by t_a(X-alpha l)/(1+alpha); their KL in the alternative-to-reference direction is at most C T (X-alpha l)^2/l, since the reference mean is at least l t_a/(1+alpha). The exact beta-binomial variance is

    E[(X-alpha l)^2|l]=alpha l(1-l/m)(m+n_1)/(m+1)<=C l.

Sum the conditional KL bounds over the omitted cycles and average; Pinsker and the triangle inequality give O(sqrt(T log log m))=o(1).

On selected cycles we may replace both laws by independent Poisson variables of means l t_a (alternative) and (l+X)t_a/(1+alpha) (reference). Here a sharper bound is useful. For integer L>=1 and 0<=t<=1,
    
    D(NB(L,t)||Pois(Lt)) <= C(t^2+t^(3/2)/sqrt(L)+t/L),       (2)

where NB(L,t) is a Poisson with Gamma(L,1) mixing and multiplier t. Proof: for Y~NB(L,t) the log density ratio is sum_{j<Y} log(1+j/L) -(L+Y)log(1+t)+Lt. The left Riemann sum is bounded by the integral of the concave log plus its endpoint correction, namely L f(Y/L)-(1/2)log(1+Y/L), f(z)=(1+z)log(1+z)-z. Taylor at t, f''(t)=1/(1+t), |f'''|<=1, and E Y=Lt, Var Y=Lt(1+t), give the upper bound (t-log(1+t))/2+C(L E|Y/L-t|^3+t/L). The log term uses its quadratic Taylor lower bound (second derivative >=-1). The third centered moment in absolute value is <= C((Lt)^(3/2)+Lt), from independent geometric summands (or the fourth and second moment bounds and Cauchy-Schwarz). This proves (2). For the reference multivariate NB, conditional on total the allocation is multinomial with the same probabilities as independent Poisson; its KL is therefore the univariate bound for the total. Summing (2) over O(log m) selected cycles tends to zero, since L>=L0 and T=O(1/log m). Denote the resulting models by P' and Q'. All approximations are in joint TV including core, X, mask and counts, and remain valid under the bounded sign weight. Omitted counts are identical in P',Q'.

For moment calculations under Q', the selected X_i may be replaced jointly by independent NB(l_i,alpha), at o(1) TV conditional on core in probability, hence also unconditionally. Indeed condition on independent Gamma(l_i,1) variables G_i, with total G~Gamma(m,1). The selected multinomial total has Bin(n_1,P_K), P_K=sum_selected G_i/G, which is within o(1) TV of Pois(n_1 P_K) as P_K=o_P(1), uniformly in n_1 (the elementary binomial-Poisson lemma of mixed-core window). Conditional allocation given selected total is unchanged. For the resulting independent Poisson means n_1 G_i/G, comparison with alpha G_i has averaged conditional KL

    (n_1 K/m) E[log(m/G)-1+G/m] = O(K/m),

using independence of normalized Gamma variables and their total, and -log z-1+z<=(z-1)^2/z with Gamma first/inverse moments. Integrating gives the claimed NB law. This approximation preserves the independent mask and the conditional small-count kernels. For the elementary binomial-Poisson lemma one can use the classical bound TV(Bin(n,p),Pois(np))<=min(np^2,p); alternatively, for p->0 and np->infinity, the ratio of the two masses at |j-np|<=A sqrt(np) tends uniformly to 1 by the product formula for (n)_j falling and Taylor expansion of its logarithm at j=np; Chebyshev and A->infinity give TV->0, while bounded np follows from the elementary Poisson coupling.

On a selected cycle let Y=sum small counts,

    epsilon=(X-alpha l)/((1+alpha)l), mu=l T(1+epsilon),
    u=-epsilon(Y-mu).

Then the exact conditional log likelihood of P' relative to Q' is ell=-Y log(1+epsilon)+l T epsilon. Under the independent NB replacement, E epsilon=0, E epsilon^2=alpha/((1+alpha)l), and E|epsilon|^q<=C_q l^(-q/2) for fixed even q (geometric summands and centered moment expansion). Conditional on X, Y~Pois(mu). Uniformly over selected cycles,

    E u=0, E u^2=T alpha/(1+alpha)+O(T/sqrt(l)),
    E u^4=O(T^2+T/l), E|u|^3=O(T^(3/2)+T/sqrt(l)),
    E[l T epsilon^2]=T alpha/(1+alpha), Var(l T epsilon^2)=O(T^2).

These follow from Poisson centered moments, the preceding NB bounds, and mu=lT(1+epsilon). With probability 1-o(1) all selected |epsilon|<=1/2, by the second moment and J=O_P(log m). Taylor gives

    ell=u-l T epsilon^2/2
        +O(epsilon^2|Y-mu|+|epsilon|^3(Y+lT)).

The expected sum of the error on this event is O(log m*(sqrt(T)+T)/sqrt(L0))=o(1). The variance of the sum of the quadratic means is O(log m*T^2)=o(1). Conditional independent-cycle Lyapunov CLT (and Chebyshev for zero limiting variance) yields log L=sum ell -> N(-v_full/2,v_full), v_full=h b alpha_limit/(1+alpha_limit). The NB approximation transfers convergence in law to Q'. The exact nonnegative likelihood L has mean 1; its limiting lognormal also has mean 1, so L is uniformly integrable. This last assertion follows by convergence of E min(L,A_cut) for every fixed cutoff A_cut and subtraction from E L=1.

## 3. Bounded approximation and insertion projection

For any l>=L0 define

    f_l=1+clip_{[-1/4,1/4]}(u)-E_{Pois(mu)} clip_{[-1/4,1/4]}(u),

with the conditional expectation evaluated at the actual l,X; for l<L0 set f_l=1. Every factor lies in [1/2,3/2]. The conditional mean given l,X of u is zero; the centering change is bounded by C E_{Pois(mu)}|u|^3. On selected cycles, the probability of clipping anywhere and the expected sum of centering changes tend to zero by the third moments above. Also sum u^2 - sum l T epsilon^2 ->0 by conditional second/fourth moments and the independent-cycle approximation. Thus log F-log L ->0 in probability for F=product_selected f_l. Consequently the bounded density min(F,A_cut) approximates L in L1 in the iterated limit m->infinity, A_cut->infinity.

A factor f_l uses only the observed block's core count j, dominant count X, small count Y, and full core size l=j+U, where U is the hidden core count attached to that block. Replace the selected product by F_mid over the observed block range I given by

    log^10 m <= s=j+X+Y <= m/log^4 m.

The log difference tends to zero in Q' probability. Here S=lambda+alpha+T is bounded above and below by positive constants, E[s|l]=l S and Var(s|l)<=C l (hypergeometric mask, beta-binomial X, then conditional Poisson or NB Y). Cycles l<L0 already have f_l=1. For l>m/log^2 m, the probability that any enters I is o(1) by Chebyshev and the Ewens count bound. For selected l>=log^12 m the probability of missing the lower endpoint anywhere is o(1) by Chebyshev; the lower remaining band has O(log log m) expected cycles and E|log f_l|<=C sqrt(T) under the independent NB approximation. For l<=m/log^6 m, the probability of exceeding the upper endpoint is O(log^-2 m) by Markov, so Cauchy-Schwarz and E(log f_l)^2<=C T give a sum O(log m sqrt(T)/log m)=o(1). The upper remaining band again costs O(log log m sqrt(T))=o(1). Use the independent NB approximation on selected cycles, under which the same mean/variance estimates hold. This establishes the assertion and permits min(F_mid,A_cut) instead of min(F,A_cut).

The bounded cutoff now lets us transfer Q' back to the augmented full E with the conditional weight 1_A/a_N, including the bounded sign factor. In L1 replace 1/a_N by (1+alpha_limit)^h: conditional on N the weight has mean 1, so the error is E|1-(1+alpha_limit)^h a_N|=o(1). The parity normalization 1+sigma e_m tends to 1.

Fix a finite integer B, and impose A_B only for observed pure-private blocks of size s<=B, requiring U>0 on each. A_B differs from A only when a full pure-private cycle of size >B exists. Its probability is bounded by

    sum_{s>B} (h/s) (a_{M-s}/a_M) ((n_1+N)^{down s}/M^{down s}),

where falling factorials are used. Since (n_1+N)/M -> alpha_limit/(1+alpha_limit)<1, the tail tends to zero in the iterated limit by a geometric bound for s<=M/2 and an exponentially small bound times a polynomial for s>M/2. Counts outside any high-probability bounded-ratio event cost o(1). On A the sign(core) is (-1)^(m-J_obs-J_new), where J_obs is the number of observed blocks and J_new counts hidden-only cycles: deleting all private labels retains exactly one core cycle per full cycle. Replace A by A_B in this expression only after using equality on A and bounding the error by the preceding tail and cutoff.

Conditional on the observed Ewens partition of R=k+n_1+N marks, the H=m-k hidden core labels have Dirichlet-multinomial allocation to observed blocks (weights s_i) and a new-cycle aggregate (weight h); the aggregate partition is independent Ewens(h) given its size. Select I together with all blocks of size <=B, total observed size K. By the Ewens cycle estimates, K=o_P(m) (E K<=C(m/log^4 m+B) when R is comparable to m). Let U be the total hidden allocation to the selected blocks. Then E[U|obs]=H K/(R+h), so U=o_P(m). After fixing their allocations, conditional parity expectation of J_new is

    E[(-1)^J_new | obs, selected allocations]
       =(R-K-h)_{H-U}/(R-K+h)_{H-U}
       -> r^(2h)

in probability, since R/m -> lambda_limit+alpha_limit>0 and (R-K)/(R-K+H-U)->r. This is the Ewens insertion PGF at -1; gamma ratios or the product logarithm give the limit, including H=0. Boundedness gives L1 convergence.

The selected hidden counts may jointly be replaced by independent NB(s_i,beta), beta=(1-lambda)/S. Conditional on obs, use independent Gamma(s_i,1) and a Gamma(h,1) for the new aggregate, with total G~Gamma(A0,1), A0=R+h. The selected multinomial count can be replaced by independent Poisson of means H G_i/G by the binomial-Poisson lemma (selected mass tends to zero). If H>0 compare to means beta G_i. Set L1=H/beta=m S. The averaged conditional Poisson KL is

    (H K/A0) E[log(L1/G)-1+G/L1]
    <= (H K/A0)(A0/L1-2+L1/(A0-1)) = O_P(K/m),

since R=mS+O_P(sqrt(m T)) and L1 is comparable to m. H=0 is exact. Integration over the independent Gamma variables proves the NB replacement. This conditional TV error is bounded and tends to zero in probability, so it remains negligible in expectation for all bounded cutoff weights. Given obs, small-block A_B now has expectation

    V_B=product_{pure-private s<=B} (1-(1+beta)^(-s)),

independent of the middle hidden counts. Thus the observed reference density for the cutoff alternative is, up to L1 errors vanishing as m->infinity, then B,A_cut->infinity,

    (1+alpha_limit)^h V_B (1+r^(2h) e_obs)
           E_U[min(product_{I} f_l,A_cut)|obs],           (3)

where e_obs=sigma(-1)^(m-J_obs) and U_i are the independent NB hidden allocations. The sign error uses the conditional parity formula above before replacing the hidden allocation; this does not assert independence of parity at finite m.

## 4. Color replacement and observable information

Conditional on N and the Ewens observed block sizes, observed colors are a uniform assignment without replacement with the given counts. On the selected K=o_P(m) labels compare to independent categorical colors of actual proportions p^(N). The chain KL is bounded by sum_{i<K} (d+1)i/(R-i)^2: the next conditional proportions differ from initial proportions by centered hypergeometric errors and D(p'||p)<=sum (p'-p)^2/p (ignore zero probabilities). This tends to zero. Replace p^(N) by deterministic p=(lambda,alpha,t_2,...,t_d)/S: Poisson variances and R~mS give sum (p^(N)-p)^2/p=O_P(1/m), including arbitrarily small nonzero t_a, since E[(N_a-m t_a)^2]/(m t_a)=1. Thus conditional KL on K labels is O_P(K/m)=o_P(1). All comparisons so far are used with bounded densities; for TV we apply them to the bounded Lipschitz functional (1-density)_+. Under independent colors, a second-moment bound below permits removing the cutoff. The size distribution and J_obs have not changed. Aggregate small colors into one, of probability T/S.

For an observed middle block of size s let j,X,Y count core, dominant and small labels and let

    y0=j-s lambda/S, y1=X-s alpha/S, y=Y-s T/S,
    U~NB(s,beta), V=U-beta s, Delta=y0+V,
    l=j+U=s/S+Delta,
    A1=y1-alpha Delta, B1=Delta+y1.

The exact score u=-epsilon(Y-mu) on l>=L0 uses epsilon=A1/((1+alpha)l) and Y-mu=y-T B1/(1+alpha). Replace 1/l by S/s to obtain the polynomial score

    u_tilde=-S/((1+alpha)s) A1 (y-T B1/(1+alpha)).

We give moment details to ensure this approximation does not accumulate a hidden deterministic drift. Multinomial centered moments of y0,y1 and centered geometric-sum moments of V give E|Delta|^q,E|A1|^q,E|B1|^q<=C_q s^(q/2) for fixed even q, since beta is bounded. For the rare color y, the moment bound is C_q((sT)^(q/2)+sT), by expanding centered independent Bernoulli sums (all terms with singleton factors vanish). On |Delta|<=s/(2S), l>=s/(2S)>L0 and |1/l-S/s|<=C|Delta|/s^2. Holder using sufficiently high even moments gives L2 and L1 error O(s^(-1/2)) in the polynomial approximation (it suffices here to use the weaker bound y moments O(s^(q/2))). The exceptional probability is O_q(s^(-q/2)); using bounded f and high polynomial moments makes its contribution O(s^(-1/2)) or smaller. Cauchy-Schwarz gives, for q=2,3,4,

    E|u_tilde|^q <= C_q(T^(q/2)+sqrt(T) s^((1-q)/2));

the same holds for the exact u restricted to the good event, since the denominator is comparable to s. Thus clipping incurs L1 O(T^(3/2)+s^(-1/2)) and L2 O(T+s^(-1/2)). Its conditional recentering at fixed l,X is at most C |epsilon|^3 ((lT(1+epsilon))^(3/2)+lT(1+epsilon)), using the Poisson centered third absolute moment. On the good event X<=s, l comparable to s, hence mu<=C sT, and E|epsilon|^q<=C_q s^(-q/2) on this event. This bounds the recentering in L1 and L2 by O(T^(3/2)+T/sqrt(s)); on the exceptional event use the bounded recentering and f. In particular

    ||f_l-1-u_tilde||_2 <= C(T+s^(-1/2)),
    |E(f_l-1-u_tilde)| <= C(T^(3/2)+s^(-1/2)),
    E|f_l-1|^q <= C(T^(q/2)+s^(-1/2)), q=2,3,4.           (4)

Conditional integration of u_tilde over U is explicit:

    E_U u_tilde =
    -S/((1+alpha)s) (y1-alpha y0)y
    + S T/((1+alpha)^2 s)
        [(y1-alpha y0)(y0+y1)-alpha s beta(1+beta)].

The mean is **exactly zero**, since

    Cov(y1-alpha y0,y)/s=-alpha(1-lambda)T/S^2,
    Cov(y1-alpha y0,y0+y1)/s=alpha(1-lambda)T/S^2,
    beta(1+beta)=(1-lambda)(1+alpha+T)/S^2.

Substitution cancels the two terms. Let the leading observable centered score be

    w_s=-S/(1+alpha) [(y1-alpha y0)y/s+alpha(1-lambda)T/S^2].

The difference E_U u_tilde-w_s is centered and has L2 norm O(T) by the moment bounds. Therefore g_s=E_U f_l has mu_s=E g_s=1+O(T^(3/2)+s^(-1/2)), and

    ||g_s-1-w_s||_2<=C(T+s^(-1/2)).

Also E f_l^2<=1+C(T+s^(-1/2)) by (4) and exact mean cancellation. Given block sizes under independent colors and hidden counts, the factors are independent. Using the Ewens exponential count bound and s>=log^10 m, E(product_I f_l)^2 is uniformly bounded (R~mS, and Poisson tails outside R<=C m are harmless by the Bernoulli exponential bound conditional on R). Thus replacing the conditional clipped product in (3) by product_I g_s costs at most C/A_cut in L1 in the independent color model. This is why the preceding TV comparisons need not control any unbounded likelihoods.

For the variance of w_s, let A_c=1_{dominant}-alpha 1_{core} minus its single-color mean and B_c=1_{small}-p_small. Multinomial sampling gives

    Var(w_s)=(S/(1+alpha))^2 [
       (1-1/s)(Var(A_c)Var(B_c)+Cov(A_c,B_c)^2)
       + Var(A_c B_c)/s].

This follows by expanding the two sums of centered iid color values. Since

    Var(A_c)=(1+alpha)^2 alpha lambda/(lambda+alpha)^2+O(T),
    Var(B_c)=T/S (1-T/S),
    Cov(A_c,B_c)=-alpha(1-lambda)T/S^2,
    Var(A_c B_c)=O(T),

we get Var(w_s)=alpha lambda T/(lambda+alpha)+O(T^2+T/s), uniformly in lambda in [0,1] and alpha in a compact subset of (0,infinity). Third/fourth moments of w_s obey (4). The number of middle blocks divided by log m tends to h (expected excluded block count O(log log m)). Conditional on sizes, summing centered differences g_s-1-w_s has variance O(log m*(T+log^-5 m)^2)=o(1), and the sum of their means is O(log m*(T^(3/2)+log^-5 m))=o(1). The sum of centered score squares tends in probability to v, using the fourth moments, and conditional Lyapunov gives sum w_s -> N(0,v), with convergence of conditional characteristic functions in probability to a deterministic limit. Taylor of log g_s (bounded away from zero) has total third-order error o_P(1) from (4). Consequently product_I g_s -> W_1=exp(N(0,v)-v/2). The convergence is stable with respect to the sizes and small-block colors because, in the independent color model, middle colors are independent of small-block colors given the sizes. At v=0 use the variance bound directly.

## 5. Joint law and return to fixed counts

For each fixed B, Ewens small block counts converge to independent Pois(h/s), s<=B, independently of the fair parity sign e_obs. One direct proof uses joint factorial moments and signed factorial moments: after removing specified disjoint cycles of total length q, the Ewens coefficient ratio a_{R-q}/a_R tends to 1 and the remaining signed cycle generating coefficient, divided by a_{R-q}, is O_h((R-q)^(-2h)). Thus every signed finite factorial moment tends to zero; ordinary factorial moments give the independent Poisson vector (or use its generating function in a neighborhood of 1). The independent colors retain pure-private blocks with probability (1-p_core)^s -> p^s, giving Z_s with means h p^s/s. The conditional Gaussian convergence in Section 4 makes the middle likelihood independent of this finite vector and sign in the limit. Also (1+beta)^(-1)->r. Thus for fixed B the uncut density in (3) tends in distribution to

    (1+alpha_limit)^h product_{s<=B}(1-r^s)^{Z_s}
               (1+r^(2h) e) W_1,

with e an independent fair sign. For two probability laws TV=E_reference(1-density)_+. This functional is bounded and 1-Lipschitz on nonnegative densities; all previous cutoff and L1 approximations apply. Let m->infinity, then A_cut->infinity and B->infinity, using the uniform cutoff bounds and the geometric private-only tail estimate (for each fixed cutoff choose B sufficiently large). The products converge a.s. and in L1 to W_0/(1+alpha_limit)^h, since they are nonincreasing bounded by 1. The limiting nonnegative density has expectation 1 by the product Poisson and lognormal identities. Averaging the absolute deviation over e gives (1), by (|x+y|+|x-y|)/2=max(|x|,|y|). This proves the Poissonized statement.

To restore fixed small-class totals, choose independent Poisson means (n_a-n_a^(2/3)-m^(1/4))_+ and n_a+n_a^(2/3)+m^(1/4); the vectors bracket the fixed counts componentwise with probability 1-o(1). These means have the same limits on the m/log m scale. TV is nondecreasing under adding marks (restriction is a common probability kernel); the Poissonized joint TV with totals included equals the average of conditional fixed-size TVs up to the O(sqrt(T)) total replacement error already bounded. Squeezing proves (1), even for zero b_a. If lambda>0 and the sum of small intensities diverges, restrict those classes to a total of floor(B m/log m) marks for any fixed B, choosing a convergent vector of relative class counts along each subsequence. The formula depends only on the sum B, so the liminf TV is bounded below by the right side of (1) with v=h B alpha_limit lambda_limit/(lambda_limit+alpha_limit). As B->infinity, W_1->0 in probability and W_0 is bounded, giving TV->1 by the bounded positive-part functional. This proves the supercritical claim.

## Diagnostics and limitations

Run from the dossier root: python sims/macroscopic_dominant_information_agent25.py. Local PASS: 5,480 exact rational identities, comprising 1,600 projection-centering, 1,600 observable-information and 2,280 beta-binomial count-variance checks. The checker enumerates multinomial color counts for s through 11, tests endpoint lambdas 0 and 1, various positive alpha and zero/small positive rates, and independently evaluates the single-color variance and leading coefficient. These are diagnostics, not substitutes for the analytic limit argument.

Open next regimes include submacroscopic but divergent dominant private intensity and vanishing core fraction at a larger secondary scale; growing d and varying tilt remain outside this theorem. No external novelty claim or independent ACCEPT is asserted.
