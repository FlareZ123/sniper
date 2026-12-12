# Exact global stationary-relative CDF contraction in the min-favored regime (A68)

Author-level proof, 2026-12-12. This is a quantitative finite-depth strengthening of the positive-bias stationary endpoint and attraction basin, not a new original problem. It is independent of the continuum barrier analysis for the comparison theorem itself. The matched-tail [stationary endpoint proof](stationary-bias-log-shift-agent68.md) supplies its further log-moment consequences.

## 1. Exact result, all thresholds and all activity schedules

Let 0<b<1, p=(1-b)/2, q=(1+b)/2. At stage j the integer min-plus law is updated by doing nothing with probability 1-R_j, taking a sum of two independent copies with probability R_j p, or taking their minimum with probability R_j q, where 0<=R_j<=1. Let G_b be the proper stationary unit-leaf integer CDF; in particular t_b=G_b(1)=2b/(1+b). Its existence follows by the monotone infinite-activity argument and positive triangular root in [long-window fixed atoms](long-window-fixed-atoms-agent68.md). Define A=sum R_j and gamma=prod_j(1-bR_j), the exact finite-step product.

For every finite schedule starting with unit leaves, at every integer threshold k>=1,

    G_b(k) <= F_A(k) <= min(1, G_b(k)/(1-(1-t_b) gamma)).       (1)

Thus the global stationary-relative defect satisfies

    sup_k (1-G_b(k)/F_A(k)) <= (1-t_b) gamma.                  (2)

The constant and product are sharp uniformly over schedules, in the sense that at fixed b and total A, the ratio of the first-atom defect to gamma tends to 1-t_b as the maximum activity step tends to zero. This statement concerns every threshold, including k tending arbitrarily rapidly to infinity with b or A, rather than a fixed-atom ray. No restriction on b A is required.

More generally, (1)'s upper bound holds for every initial positive integer law. If its mass at one is alpha>0, then

    c_A G_b(k) <= F_A(k) <= min(1, G_b(k)/(1-(1-t_b)gamma)),    (3)

where c_0=alpha and c_(j+1)=c_j(1+bR_j(1-c_j)). In particular

    1-c_A <= (1-alpha) gamma exp((1-alpha)/(alpha(1-b))).       (4)

Consequently at fixed b all initial positive integer laws with mass at one converge uniformly in stationary-relative CDF distance at the exact product rate O_(b,alpha)(gamma). The constant in (4) stays bounded if alpha is bounded away from zero and b stays bounded away from one. No tail integrability is needed for CDF convergence; no moment convergence of arbitrary heavy-tailed input is inferred merely from that convergence.

## 2. A capped stationary CDF supersolution

For any cumulative sequence H with H(0)=0 write K(H,k)=sum_(1<=i<k)(H(i)-H(i-1))H(k-i), the literal sum CDF at k, and D(H,k)=H(k)^2-K(H,k). The min-plus update is

    S_R H(k)=H(k)+R[bH(k)(1-H(k))-pD(H,k)].

Equivalently it is (1-R)H+R q(2H-H^2)+R p K(H). The latter expression is increasing in cumulative order for nondecreasing cumulative sequences in [0,1], including subprobabilities, since 2x-x^2 is increasing on [0,1] and K is increasing in each cumulative prefix. The latter follows by replacing the second factor and then summing by parts the first factor against the nonnegative decreasing weights. Also K(H,k)<=H(k)^2. In particular S_R H is exactly the probability update for proper laws.

Let G=G_b be stationary, so pD(G,k)=bG(k)(1-G(k)). For r>=1 write H_r(k)=min(1,rG(k)), and set

    r' = r/(1+bR(r-1)),        z=bR(r-1).

Then 1<=r'<=r and we claim the pointwise comparison

    S_R H_r <= H_r'.                                            (5)

Fix k and abbreviate M=rG(k), T=r'G(k)=M/(1+z). If M<=1, every earlier prefix is uncapped, so K(H_r,k)=r^2 K(G,k) by exact homogeneity and pD(H_r,k)=bM(r-M). It follows that S_R H_r(k)=M(1-z)<=T (difference T-M(1-z)=z^2 T>=0). Here T<=1.

If M>1 and T>=1, the claim is simply S_R H_r(k)<=1. Consider the remaining corner M>=1>=T. Since H_r<=rG and K is monotone in cumulative order even on nonnegative unbounded sequences with zero initial value,

    D(H_r,k)=1-K(H_r,k)>=1-r^2 K(G,k)
          =r^2 D(G,k)-(M^2-1).

Multiplying by p, using stationarity, gives pD(H_r,k)>=bM(r-M)-p(M^2-1). Thus

    S_R H_r(k)-T
      <=1-T-R bM(r-M)+R p(M^2-1)
      =-(1-R)e + q R e^2 - z^2 T,               e=M-1.

In this corner e>=0, e=(1+z)T-1<=zT<=z. Hence e^2<=z^2 T, and 0<=qR<=1. Both terms give the required nonpositive upper bound. This exact quadratic reserve closes the capped moving corner even at R=1; merely replacing the clipped crossing by the unclipped crossing would be invalid.

Apply (5) repeatedly from r_0=1/t_b, for which H_r0(k)=1 at every positive integer threshold. It dominates every initial positive integer law. If v_j=1-1/r_j, the reciprocal step gives the exact identity

    v_(j+1)=v_j(1-bR_j),      v_0=1-t_b.

Thus r_A=1/[1-(1-t_b)gamma]. This proves the universal upper bound, with no accumulation of discretization errors. For unit leaves F_0>=G and monotonicity gives F_j>=G at every depth, proving (1)-(2).

To check sharpness in the stated sense, the first atom u_j=F_j(1) from unit leaves obeys u_(j+1)=u_j(1-qR_j(u_j-t_b)). For w_j=1-t_b/u_j,

    w_(j+1)=w_j [1-bR_j/(1-R_j q(u_j-t_b))].

For fixed b,A and max R_j->0, the factor differs from 1-bR_j by O_b(R_j^2) uniformly, because u_j lies in [t_b,1]. The product of their ratios tends to one since sum R_j^2<=A max R_j, proving w_A/gamma->w_0=1-t_b. The earlier unbounded-window fixed-atom estimate moreover shows w_A=gamma(1-O(b log(1/b))) uniformly for small b and bA bounded below by a positive constant, so (2) is asymptotically sharp in the near-critical long-window limit as well.

## 3. The lower comparison for arbitrary input

For c in [0,1], the subprobability cumulative cG has exact update S_R(cG)=c(1+bR(1-c))G, by homogeneity of K and stationarity. Algebraic cumulative monotonicity allows this comparison even though the lower law is defective (equivalently, missing mass may be placed at +infinity). Since F_0(k)>=alpha>=alpha G(k) for k>=1, iterate to get the lower inequality in (3). The scalar c_j is nondecreasing and <=1. For delta_j=1-c_j,

    delta_(j+1)=delta_j(1-bR_j c_j)
               =delta_j(1-bR_j+bR_j delta_j).

Therefore

    delta_A <= delta_0 gamma exp(sum_j bR_j delta_j/(1-b))
             <= delta_0 gamma exp(delta_0/(alpha(1-b))),

where bR_j delta_j=(delta_j-delta_(j+1))/c_j<= (delta_j-delta_(j+1))/alpha. This proves (4), including the exact discrete product rate. For alpha=1 the lower bound is exactly G. The case alpha=0 is deliberately excluded from the lower conclusion, as different minimum supports can give different stationary laws.

## 4. Finite-depth log-mean convergence and transfer of the exact shift

Here take unit leaves and use the author-level stationary endpoint theorem as an additional dependency (the CDF contraction does not depend on it). For b small it gives, with a=pi^2/12, kappa=zeta(3)/(2a), Q(u)=2 sqrt(a) arcsin sqrt(u),

    q_infty(u)=b^(-1/2)Q(u)-(kappa/2)log(1/b)+E_b(u),
    ||E_b||_r=O_r(1) for every finite r>=1,

and uniform O(1) bulk error. Moreover its lower exponential CDF barrier gives the pointwise tail bound

    0<=q_infty(u)<=C b^(-1/2)+C log_+(C b/(1-u)).               (6)

Indeed the matched patch begins at y=L-B with L=pi sqrt(a/b), its mass above the join is O(b), the log coordinate of the join is L-B+O(1), and its exponential scale is a fixed constant D0 comparable to B. The floor rounding changes logs by at most log 2.

Write v=(1-t_b)gamma. The exact CDF bound (1) translates into generalized quantile inequalities

    q_infty((1-v)u)<=q_A(u)<=q_infty(u),      0<u<1.             (7)

If bA>=1 then v<=exp(-1)<1/2. Integration gives

    0<=E log X_infty-E log X_A
      <=[int_(1-v)^1 q_infty(u)du - v int_0^1 q_infty(u)du]/(1-v)
      <= C v [b^(-1/2)+1+log_+(b/v)].

The last step uses (6) and int_0^v log_+(C b/s)ds<=v[1+log_+(C b/v)]. Since v is comparable to gamma for small b, we obtain the explicit vanishing finite-depth error

    0<=E log X_infty-E log X_A
      <= C gamma [b^(-1/2)+1+log_+(b/gamma)].                  (8)

At fixed small b this tends to zero even for arbitrarily large finite activity. Uniformly as b->0, if bA >= (1/2)log(1/b), then gamma<=exp(-bA)<=sqrt(b), and the right side is bounded (gamma log_+(b/gamma)<=b/e). In this genuine simultaneous long-window regime, the stationary exact logarithmic mean correction is therefore also valid at finite depth:

    E log X_A=(pi/2)sqrt(a/b)-(kappa/2)log(1/b)+O(1).

The same holds for all bulk quantiles by (7), the bulk stationary bounds, and the bounded derivative of Q on compact subintervals: the extra difference is O(b^(-1/2) v). This does not claim uniform bounded remainder for all bA tending to infinity arbitrarily slowly.

There is also a full finite-order quantile comparison. For r>=1 and v<=1/2, from (7) and (6),

    ||q_infty-q_A||_r^r
      <= int_0^1 [q_infty(u)^r-q_infty((1-v)u)^r]du
      <= C_r v [b^(-1/2)+1+log_+(b/v)]^r.                     (9)

The first inequality uses (x-y)^r<=x^r-y^r for x>=y>=0; the second integrates the top v quantile tail after changing variable. This is a quantitative Wasserstein convergence bound without assuming smoothness of the discrete stationary quantile.

For the simultaneous small-b scaling there is a sharper translated-profile estimate: using the stationary L^r bound, composition u->(1-v)u increases its L^r norm by at most (1-v)^(-1/r). By (7), the finite-depth error relative to b^(-1/2)Q-(kappa/2)log(1/b) is bounded in L^r by

    C_r[1+b^(-1/2) H_r(v)],

where H_r(v)=v for 1<=r<2, H_2(v)=v sqrt(1+log(1/v)), and H_r(v)=v^(1/2+1/r) for r>2. To see the estimate, on u<=1/2 the Q difference is O(v sqrt(u)); on u>=1/2 it is O(min(sqrt(v), v/sqrt(1-u))) from Q'(u)=sqrt(a)/sqrt(u(1-u)). Integrate after splitting at 1-u=v. This establishes finite-depth O_r(1) translated-quantile remainder whenever the specified H_r(v) is O(sqrt(b)). The exact product v can be used rather than the weaker exponential estimate in choosing the regime.

## 5. Formalization and verification scope

[CappedStationary68.lean](../sims/CappedStationary68.lean), exact Git blob 1efca1fb62ea905ed6f77612c3bf60adc89b302f, imports BoundedRemainder68.lean. Fourteen named Lean declarations check exact convolution scaling, prefix cap bound, literal step monotonicity, the quadratic corner reserve, clipped stationary comparison at every integer threshold, reciprocal step and its all-depth product identity, full upper comparison by induction through arbitrary activity sequences, and exact lower scaling and its all-depth comparison. All printed axioms are propext, Classical.choice, Quot.sound only. Reproduce in the sims directory: lean -o BoundedRemainder68.olean BoundedRemainder68.lean; LEAN_PATH=. lean CappedStationary68.lean (Lean 4.36.0-rc2). The formal domain is rational cumulative sequences, using polynomial identities and finite prefix sums; the argument for real cumulative sequences is the identical ordered-field proof. The stationary existence and tail/moment asymptotics are conventional analysis, not claimed fully formalized.

Independent review requested. No extra original-problem count. The remaining finite-time unbounded-window challenge is exact mean/quantile centering for bA->infinity more slowly than the above logarithmic threshold, and the sum-favored long-window bulk counterpart.
