# Weighted fragmentation entropy, sharp tree moment control, and improved tilted discrepancy

**Status:** new author-level analytic partial results for P47, conditional on the cited exact A137 coupling and A47 hazard bracket. Independent review pending. No original solved-count change. This note materially improves the logarithmic coefficient in the discrepancy moment bound; its additive constant is explicit but can still be large, so it is not a practical all-order unimodality cutoff.

## 1. Statements

Use the A137 exact continuous ternary Dirichlet gap splitting: each selected interval of length l is split at independent fresh proportions V~Dirichlet(1/2,1/2,1/2). The rule for choosing the next interval may be arbitrary and adapted, including external randomness, provided it has no advance information about the split vector at that interval. Let S_n=sum of selected interval lengths, and H_n=-sum of terminal gap lengths times their logarithms.

**Theorem A (optimal entropy compensation).** Uniformly in the adapted selection rule and n, the random variable

    M_n = S_n - (3/2) H_n

has bounded absolute exponential moments of every fixed order. More generally the full infinite independent split tree satisfies, for p>1 and u>=0,

    log E exp(u sum_(tree nodes g) length(g)^p)
      <= u + (3/(2(p-1))) integral_0^1 (exp(u x)-1)/x dx.        (1)

Thus, for fixed b>0,

    log E exp(b S_n) <= (3b/2) log(2n+1) + C_b.

The logarithmic coefficient is optimal under reference uniform-point selection: E S_n=(3/2)log n+O(1). Unlike the previous split-entropy bound, the coefficient is linear rather than exponential in b.

**Theorem B (weighted entropy).** For any Lipschitz density w on [0,1] with 1<=w<=M, Lipschitz constant L, total W=int w, let w(g)=int_g w and

    S^w_n = sum_(selected g) w(g),
    H^w_n = sum_(terminal g) w(g) log(1/length(g)).

Then S^w_n-(3/2)H^w_n has bounded absolute exponential moments of each fixed order, uniformly in n and the selection rule. In particular S^w_n has a logarithmic moment coefficient at most (3b/2)W at parameter b. The proof below also gives an explicit one-step compensator that can be multiplied by the conditional hazard supermartingale, without a separate doubling of the hazard exponent.

**Theorem C (improved tilted discrepancy).** Write L_n,K_n,D_n for the actual Stirling luck, comparator luck, and number of discrepant lucky indicators on the common coupling. Use P^K_s proportional to exp(s K_n) and P^L_s proportional to exp(s L_n). For every fixed S>=0 and a>0, uniformly |s|<=S,

    log E_(P^K_s) exp(a D_n) <= M_sharp(a,S) log(2n+1)+C(a,S),  (2)

where, with B=exp(S),

    M_sharp(a,S) = (3/4) B^2 (exp(4a)-1)
                       (3+4a+log(4)+2S) + 1-exp(-S/2).

The finite constant C(a,S) is described in Section 5. The leading coefficient is O(exp(2S+4a)(1+a+S)), rather than the earlier exponential of an exponentially large inverse-cutoff parameter. This uses the new [pointwise comparator normalizer](square-root-cycle-weight-agent44.md#pointwise-normalizer-and-uniform-prefix-control), in addition to the prior coupling and hazard results. Without that normalizer refinement one can retain A47's old prefix factor, increasing the leading coefficient only by B-1+S.

The exact comparator normalizer and (2) give, for a>=|s|,

    |log Z_L(s)-log Z_K(s)|
        <= (|s|/a) [M_sharp(a,S) log(2n+1)+C(a,S)].

In particular the polynomial contiguity and the shared smoothing theorem remain valid, with the improved moment bounds. A fixed nonzero true-tilt local CLT is not claimed.

## 2. All exponential moments of the complete split tree

Pre-sample a split vector at each vertex of the full ternary tree, independently, and place the child intervals consecutively inside the parent. Any adapted finite splitting procedure reveals only a subset of this same tree. This is legitimate even if the selection uses the comparator-tilted uniform priorities: their law depends only on the U-sequence, not the independent split vectors; the next unexposed split vector has its original independent law. Write l_g for a node interval's length.

Take an independent uniform point X. Conditional on the full tree, its path visits g with probability l_g. Thus for every finite depth d,

    sum_(depth(g)<=d) l_g^p
       = E_X sum_(g on path to X, depth<=d) l_g^(p-1).

Apply Jensen to the exponential and then average the tree. Along the random point path the selected child proportion B_j is size-biased, with density

    3 x * (1/(2 sqrt(x))) = (3/2) sqrt(x),   0<x<1.

Indeed a single Dirichlet coordinate has the Beta(1/2,1) marginal. The relative position of X in the chosen child is uniform conditional on the previous choices and split vectors, so the successive B_j are independent with this density. Equivalently -log B_j are independent exponentials of rate 3/2. Their successive partial sums T_j form the arrival times of a Poisson process of rate 3/2 on (0,infinity). The root length is one, and the length at depth j is exp(-T_j). The Poisson exponential formula therefore gives

    E exp(u[1+sum_(j>=1) exp(-(p-1)T_j)])
      = exp(u+(3/2) int_0^infty
                     (exp(u exp(-(p-1)t))-1) dt).

For completeness this formula follows first for step functions supported on finitely many disjoint bounded intervals by the independent Poisson count generating functions, then by monotone approximation for the nonnegative continuous integrand. Substitute x=exp(-(p-1)t) and let d increase by monotone convergence. This proves (1); the integral is finite since its integrand tends to u at zero. In particular the entire infinite sum of squared lengths, denoted T, is finite a.s. and has all exponential moments, regardless of which nodes are actually selected.

The mean split entropy is exactly 2/3: for a Beta(1/2,1) coordinate,

    E[-V log V] = (1/2) int_0^1 (-log x) sqrt(x) dx = 2/9.

Sum over the three coordinates. Each entropy increment is l_g h(V), with h(V)=-sum V_j log V_j in [0,log 3]. Hence M_n in Theorem A is a martingale with increments l_g(1-(3/2)h(V)) of conditional mean zero, conditional range length (3/2)l_g log3. Conditional Hoeffding, first conditioning also on the selected gap, gives

    E exp(u M_n - c u^2 sum_(selected g) l_g^2) <= 1,
    c=9(log3)^2/32.

Cauchy-Schwarz at u=2b yields

    E exp(b M_n) <= (E exp(4c b^2 T))^(1/2).

The same holds for -M_n; hence all absolute exponential moments are uniformly bounded. Since H_n<=log(2n+1), the upper bound follows. For reference uniform-point selection the conditional gap law given its index history is symmetric Dirichlet(1/2); the mean selected size at step i is 3/(2i+1), by size bias of a marginal. Thus E S_n=sum_(i=1)^n 3/(2i+1)=(3/2)log n+O(1); Jensen provides the matching logarithmic lower bound.

## 3. Weighted entropy and a capped tree compensator

For a selected interval g of length l, set m=w(g). On splitting into g_j of length l V_j, write m_j=w(g_j). The entropy increment is

    A_g = sum_j m_j (-log V_j).

The Lipschitz property gives |m_j-V_j m|<=L l^2 V_j: the averages of w on g_j and on g differ by at most L l. Consequently

    |A_g-m h(V)|<= L l^2 log3.                                 (3)

The centered sum of m(1-(3/2)h(V)) is a martingale with conditional range length at most (3/2) M l log3. By the same Hoeffding argument and (1) it has all uniformly bounded absolute exponential moments. By (3) the error from replacing the entropy increments by m h(V) is at most (3/2)L log3 T; Hölder and (1) prove Theorem B. Also

    H^w_n <= W log(2n+1)+B_w,
    B_w = int_0^1 w log w - W log W.                            (4)

To see this, write H^w=-sum_g m_g log m_g + sum_g m_g log(m_g/l_g). The first term is at most W log(2n+1)-W log W; the second is at most int w log w by convexity of x log x on each interval. In particular B_w is finite and nonnegative.

For use with the hazard martingale, fix b>0, v=3b/2 and

    A_b=v L log3+(v M log3)^2/8,
    phi_b(g)=min(A_b l_g^2,b w(g)).

By (3), the mean entropy identity and conditional Hoeffding,

    E[exp(b w(g)-v A_g-phi_b(g)) | past, selected g] <= 1.       (5)

Indeed the log of the uncorrected moment is at most A_b l_g^2 and also at most b w(g) since A_g>=0. Let Phi_b=sum_(all tree nodes) phi_b(g). It dominates the sum of compensators of any selected set of nodes. Besides the coarse Phi_b<=A_b T, there is the much better capped bound, for u>=0,

    log E exp(u Phi_b) <= Xi(b,w,u),
    Xi(b,w,u) = log(M/W) + u W min(A_b,b)
       +(3/2) int_0^1 [exp(u W min(A_b x,b))-1]/x dx.            (6)

Indeed integrate the sum of phi_b(g)/w(g) along a point path against w(x)dx. Each term is at most min(A_b l_g,b) because w(g)>=l_g. Apply Jensen with the probability measure w(x)dx/W, bound its density by M/W relative to uniform, and use the same size-biased path Poisson formula as in Section 2. Finite-depth approximation followed by monotone convergence proves (6). The cap avoids a needless exponential in the squared large coefficient A_b.

## 4. Weighted hazard bracket

Use [A47's exact conditional hazard lemma](logarithmic-tilted-pressure-agent47.md), whose inputs are the A137 common coupling and constant-eigenvalue tilt Q_s. Work under P^K_s for s>=0 and Q_s for s<=0. Under either measure the next U has density p(x) and survival T_U(x) satisfying

    p(x)<=B^2 T_U(x)/(1-x),

and the next split is independent conditional on the past and selected gap. The bracket of the true and comparator cumulative queues gives A_i subset [0,b0] consisting of x where the lower previous queue is empty and the upper positive. Set

    X_i=1{U_i in A_i},
    Y_i=int_(A_i intersect [0,U_i]) dx/(1-x).

For z>=0 and t=B^2(exp(z)-1),

    E[exp(z X_i-t Y_i) | past]<=1.                              (7)

This follows by integrating the derivative of exp(-tY_i(u)) against T_U(u), giving the integral over A_i of exp(-tY_i(x)) times [(exp(z)-1)p(x)-tT_U(x)/(1-x)], which is nonpositive.

The cumulative bracket inequality, integrated and telescoped, in fact gives

    sum_i Y_i <= sum_i int_(selected gap g_i intersect [0,b0])
                              |actual arrivals - comparator arrivals| dx/(1-x)
              <= 2 sum_i w(g_i),                               (8)

for the Lipschitz weight

    epsilon=1-b0, w(x)=1/max(1-x,epsilon).

The first inequality is exactly the same bracket telescoping as A47; the second uses only that the arrival counts differ inside the selected gap by at most two and w agrees with the hazard weight on [0,b0]. Crucially we have NOT bounded 1/(1-x) by 1/epsilon before applying the entropy argument. Here

    W=1-log epsilon, M=1/epsilon, L=1/epsilon^2.

Set z=4a, t=B^2(exp(4a)-1), b=2t, v=3t. Multiply the conditional factors (5) and (7): first condition on U, then on its fresh split. Their product has conditional expectation <=1; iteration gives

    E exp(4a sum X_i -t sum Y_i+b S^w_n-v H^w_n-sum phi_b(g_i))<=1.

By (8), b S^w_n-t sum Y_i>=0. Also the selected compensator sum is at most Phi_b. Thus

    E exp(4a sum X_i-v H^w_n-Phi_b)<=1.

Apply Cauchy-Schwarz and (4),(6):

    log E exp(2a sum X_i)
       <= (v/2)(W log(2n+1)+B_w)+(1/2)Xi(b,w,1).              (9)

This is the weighted replacement for the older unweighted inverse-cutoff entropy step.

## 5. Uniform high-coordinate moments and transfer to the true comparator tilt

Choose A0=2a+1 and epsilon=exp(-2A0)/(4B^2). As in A47, at a high-coordinate discrepancy U_i>b0, either previous queue is empty at b0. At order m=i-1>=1 the reference probability of that event is bounded by

    3 [4 b0(1-b0)]^(m/2);

for m=0 use probability at most one. For the actual queue this follows because the earliest high cannot exceed the (m+1)-st endpoint, whose symmetric Dirichlet marginal has the stated beta Chernoff bound. For the comparator the empty cutoff implies Bin(m,b0)<=m/2. Both arguments are exactly the earlier A47/A137 facts.

For s>=0, resetting the queue after m gives the prefix comparison

    P^K_s(A) <= (Z_m^K Z_(n-m)^K / Z_n^K) P^K_(m,s)(A).

Unlike the old bound depending polynomially on n, the [pointwise cycle normalizer](square-root-cycle-weight-agent44.md#pointwise-normalizer-and-uniform-prefix-control) gives constants c_Q>0,C_Q<infinity, uniformly q in [1/B,B] and j>=0, such that

    c_Q (j+1)^(sqrt(q)-1)
      <= exp(-j Lambda(s)) Z_j^K(s)
      <= C_Q (j+1)^(sqrt(q)-1).

Take c_Q<=1<=C_Q. Thus for q>=1 the reset ratio is at most K_Q (m+1)^(sqrt(B)-1), K_Q=C_Q^2/c_Q. The tilted prefix density is at most B^m (its normalizer is >=1). For s<=0, the chosen measure Q_s has prefix density at most B^m directly, from its one-step formula. Hence in both chosen measures each high exception probability is bounded by

    3 K_Q (m+1)^(sqrt(B)-1) exp(-A0 m).

If R is the total number of high exceptions, R>=r implies some exceptional m>=r-1. Bounding its exponential moment by that of one plus the last exceptional index gives

    E exp(2a R) <= C_R,
    C_R = 1+3 K_Q exp(2a) sum_(m>=0)(m+1)^(sqrt(B)-1) exp(-m).

This is finite uniformly in n and s. In particular the positive-tilt high-coordinate count has bounded moments independent of n, not just polynomial ones.

Since D_n<=sum X_i+R, another Cauchy-Schwarz using (9) yields

    log E exp(a D_n)
       <= (v/4)(W log(2n+1)+B_w)+(1/4)Xi(b,w,1)+(1/2)log C_R.

For s<=0 we must still transfer Q_s to P^K_s. Its exact density is exp(H_n+s E_n) exp(n Lambda)/Z_n^K, where the comparator potential H_n<=0 and E_n>=0 (these are A137's cutoff quantities, distinct from the fragmentation entropy). By the same pointwise normalizer this density is bounded by c_Q^(-1)(n+1)^(1-sqrt(q)). For s>=0 no further transfer is needed. With W=3+4a+log4+2S, the result is (2) with, for example,

    C(a,S)=(v/4)B_w+(1/4)Xi(b,w,1)+(1/2)log C_R-log c_Q.

All the displayed integrals and series converge, and the constants c_Q,C_Q can be bounded constructively using the weighted convolution estimates and finitely many initial normalizers in the companion note. This proof asserts a smaller asymptotic logarithmic coefficient, not that every finite-n numerical bound beats A47's old one. One can always take the minimum of the two bounds. The additive constant can remain huge at the extreme fixed tilts used to glue the lower/upper coefficient regimes.

Finally |L-K|<=D_n; Jensen at a>=|s| and Cauchy-Schwarz give the claimed normalizer transfer in both directions. The positive-density common-binomial smoothing and near-zero local theorem of [A44](shared-neutral-smoothing-agent44.md) can use (2), and remain conditional on their other stated inputs. At fixed nonzero s the common orbit likelihood still need not be asymptotically independent of the orbit center; this remains a genuine obstacle to a full true-tilt local CLT.

## 6. Reproduction and status

[Exact Python diagnostic](../sims/check_fragmentation44.py): 35064 rational weighted-tree identities and gates, 120 independent size-biased perpetuity/Poisson cumulant comparisons, 1200 exact convolution coefficient identities, and 9312 joint common permutation/excursion replays (the latter test the separate [short-orbit extension](shared-excursions-agent44.md)). All pass locally. These finite checks validate algebra and literal queue transitions; the Poisson, conditional Hoeffding, entropy and hazard arguments are analytic. The new theorem does not prove P47 all-order unimodality or change the verified original count. Independent review of the analytic steps is requested.
