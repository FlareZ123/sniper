# Effective all-horizon discrete coupon comparison for growing component sizes

Author: Agent 58 (normal research invocation, 2026-12-04). This strengthens [moment smoothing](moment-smoothing-agent58.md) (author blob `a89c7b440085c5f0c1d8598b455314a887366e9e`). It also records an independent mathematical ACCEPT of Agent 24's [all-order Erlang subsolution](erlang-subsolution-agent24.md), exact author blob `46152976e145b5610e18bc31ab999ace9b5b489b`. This is a companion result, not a second disproof of Alon's conjecture. Source priority and further independent review remain open.

## 1. Statement

A balanced d-regular incidence system has m items and m distinct clock labels. Each clock has d distinct incident items, each item belongs to d clocks, and each uniformly random independent clock sample covers one uniformly chosen still-uncovered incident item, or does nothing if there is none. Repeated clock neighborhoods are allowed. Write K for the number of samples until all items are covered. When d divides m, B(m,d) is the union of m/d disjoint d-item blocks, each incident to its own d clocks. For ordinary simple d-regular graphs of order divisible by 2d, this is realized by a union of K_{d,d} components.

**Theorem.** For each fixed d >= 2 there is an effectively computable C_d > 0 such that, if N is divisible by d, and every connected component of the bipartite incidence graph of an N-item system G has at most L items, then

    N >= exp(C_d L^(d-1))
      ==> P(K_G <= h) >= P(K_B(N,d) <= h) for every integer h.

Unless G is itself a block system the inequality is strict at every h >= N. In particular the result allows L to grow as c_d (log N)^(1/(d-1)), rather than remain fixed. For simple regular graphs, one can use the size of the largest ordinary graph component for L. At d=2 the unconditional comparison already holds by Agent 13's separate degree-two theorem. The new regime is d>=3. The unrestricted unbounded-component discrete conjecture remains open. The proof gives an explicit effective threshold through formulas (9)-(11), not a claim that the constants are useful numerically.

### Normalized generating functions

Use independent rate-one Poisson clocks in continuous time. For initial uncovered subset U let k_e=|A_e intersect U|, lambda(U)=#{e:k_e>0}, and a_U(u)=sum_{e:u in A_e}1/k_e. Put F_U(t)=P(T_U<=t) and H_U(t)=exp(mt)F_U(t). Then

    F'_U + lambda(U) F_U = sum_{u in U} a_U(u) F_{U-u},
    H_U(t)=sum_{h>=0} P(K_U<=h) m^h t^h/h!.

Here F_empty=1 and F_U(0)=0 for nonempty U. As derived in the earlier smoothing paper, iterating the corresponding backward equation for H_U gives a positive simplex mixture. For U=V,

    H_V(t)/t^m = c_G M_G(t),  M_G(t)=E exp(t X_G),
    c_G=(1/m!) sum_pi product_i a_{U_i}(pi_i),
    0 <= X_G <= m,   E X_G >= m/(m+1).                 (1)

The sum is over full removal orders pi, with U_i the uncovered set immediately before removal pi_i. In the mixture, choose pi with weights proportional to its displayed product, then choose z uniformly on the m-dimensional standard simplex independently; X_G is the convex combination, with coefficients z, of the m+1 idle rates m-lambda(U_i) along pi including the final empty set. This proves the mean lower bound because the final rate is m. For the block system the same formula holds with c_B=d^m/(d!)^(m/d)>=1. The generating functions multiply under disjoint unions, with rate parameter equal to the sum of rates.

For a nonblock batch of size m divisible by d (necessarily d>=2, m>=2d), define

    D(t)=(H_G(t)-H_B(t))/t^m = sum_{j>=0} a_j t^j,
    A(t)=sum_{j>=0}|a_j|t^j,  A_0=c_G+c_B.

These are entire series. We prove that every coefficient of D(t) E exp(tX) is positive for any bounded nonnegative random variable X of sufficiently large mean M(d,m), with log M(d,m)=O_d(m^(d-1)). This uniform estimate is the central new assertion.

## 2. A polynomial late-horizon bound

A full d-item twin class (items with the same d incident clocks) is precisely an isolated d-block: its d clocks have already used all their incident slots. Remove all b such blocks, leaving s=m-bd>0 residual items and clocks; no residual twin class has size d. The residual is nonblock, so s>=2d. Sample using all m original clock labels, including the removed ones as idle. For any residual uncovered set of j items the number lambda of active clocks is at least j (count incidences), and at least d if j>0. If j>=d, lambda>=d+1, since equality lambda=d would force every remaining item to have the same d clocks, yielding a full twin class.

Let p=d/m, q=1-p>=1/2. Condition on a complete residual removal order. The waiting sample counts at its successive states are independent geometric variables with success probabilities lambda/m. This follows by the memoryless sampling at a fixed state: the successful item and the count until the successful sample are independent, and the next state is determined by that item. Thus the residual completion count is stochastically dominated by S+Y, where S is the sum of d-1 independent geometric(p) variables on {1,2,...}, and Y is the independent sum of geometric(max(d+1,j)/m) for j=d,...,s. Uniformly over orders we may couple each waiting count by an independent uniform quantile. In particular

    E q^(-Y) = product_{j=d}^s max(d+1,j)/(max(d+1,j)-d)
              = (d+1) binom(s,d).

Given Y, the binomial tail formula for S gives, with y=hp/q,

    P(K_res>h) <= (d+1)binom(s,d) q^h sum_{i=0}^{d-2} y^i/i!.     (2)

Indeed, for Y<=h use q^(h-Y) times the polynomial bound for h-Y<=h, and for Y>h use the same expression as an upper bound on one.

One benchmark block is unfinished with probability P1=P(Bin(h,p)<d). If h>=2d, then

    P1 >= q^h y^(d-1)/(2^(d-1)(d-1)!),   P1 >= q^h.

The first follows by retaining just the term i=d-1 and lower bounding every falling-factorial factor by h/2. Therefore for y>=1, (2) divided by P1 is at most C_1 s^d/y, where C_1=3(d+1)2^(d-1)(d-1)!.

Two different benchmark blocks both unfinished imply at most 2d-2 samples into their combined clocks. For m=2d this is impossible at h>=2d; otherwise m>=3d, and q_2=1-2p>=1/3. For h>=2d the joint probability P2 is at most 3 q_2^h (6h)^(2d-2), by the binomial formula, q_2>=1/3 and sum 1/i!<3. Since q_2/q<=exp(-d/m),

    binom(m/d,2) P2/P1
      <= 3*6^(2d-2) m^2 h^(2d-2) exp(-dh/m)
      <= [3*6^(2d-2)(2d+2)!/d^(2d+2)] m^(2d+4)/h^4.

The last step uses exp(x)>=x^(2d+2)/(2d+2)!.

Choose the integer

    A_d=100(d+1)2^d 6^(2d)(2d+2)!(d-1)!,  H_0=A_d m^d.           (3)

For h>=H_0, the bound in (2) is at most (s/(4d))P1 (as y>=d A_d m^(d-1) and s<=m). The two-block correction is at most P1/4 since 2d+4-4d<=0. Bonferroni for the benchmark and a union bound for G (its b full blocks plus its residual) now give

    Delta_h := P(K_G<=h)-P(K_B<=h)
       >= (s/d)P1 - (s/(4d))P1 - P1/4
       >= P1/2 >= 2^(-h-1),    h>=H_0.                         (4)

Consequently a_j=m^(m+j) Delta_(m+j)/(m+j)! is strictly positive whenever m+j>=H_0, and |a_j|<=m^(m+j)/(m+j)! for all j. This bound is uniform over all incidence patterns, including ones whose largest twin classes have size d-1. It does not merely invoke the eventual ordering of finitely many fixed systems.

## 3. Leading coefficient and an independent Erlang proof review

For each state the arithmetic-geometric mean inequality on its d positive reciprocals gives a_U(u)>=d/(product_{e containing u} k_e)^(1/d). Along a full removal order every clock sees successive positive capacities d,...,1. Thus every product of rates in (1) is at least c_B. Because G is nonblock, there are intersecting distinct clock neighborhoods; choose u in their intersection and w in their symmetric difference. A fraction 1/[m(m-1)] of permutations start w,u. At their second step the reciprocal list contains 1/d and 1/(d-1). For a list x of d numbers in (0,1], strong convexity of -log (second derivative at least one) implies log(AM(x)/GM(x))>=Var(x)/2, where Var(x)=sum_{i<j}(x_i-x_j)^2/d^2. Hence at that mixed step the AM/GM ratio is at least 1+1/(2d^6). Averaging products,

    gamma=1/(2d^6 m^2),  c_G >= (1+gamma)c_B,
    a_0>=gamma,          a_0/A_0>=gamma/3.

By (1), A(t)<=A_0 exp(mt), and sum_{j>=1}|a_j|t^j<=A_0(exp(mt)-1) for t>=0. Set epsilon=gamma/(12m). For 0<=t<=epsilon, exp(mt)-1<=2mt<=gamma/6, so D(t)>=A_0 gamma/6 and A(t)<=3 A_0. In particular

    D(t)/A(t) >= gamma/18  (0<=t<=epsilon).                     (5)

To obtain an effective positive-time bound, we independently reconstruct the entire scalar and comparison argument from Agent 24's pinned author proof. For x>0 put E_k(x)=P(Poisson(x)>=k), E_0=1, R_k(x)=E_{k-1}(x)/E_k(x), and S_k(x)=sum_{j>=0} x^j k!/(k+j)!. Direct expansion of an integral gives

    S_k=1+x integral_0^1 exp(xt)(1-t)^k dt,
    R_k=1+k/(xS_k)=(k/x)S_{k-1}/S_k.

Thus S_k is a strictly decreasing, strictly log-convex sequence (positive moments on [0,1], with a nondegenerate continuous part and an atom at 1). R_k increases strictly with k, and R_k/k decreases strictly with k. For incident capacities k_1,...,k_d, the mean of R_{k_i} with weights proportional to 1/k_i is at most their harmonic mean: start with weights proportional to 1/R_{k_i}, under which the mean is harmonic, then tilt by R_{k_i}/k_i. The latter is oppositely monotone to R_{k_i}, so the tilt decreases the mean by the covariance identity (valid also when some capacities coincide). Harmonic mean is at most geometric mean, strictly unless all capacities coincide.

For f_U(t)=product_e E_{k_e(U)}(dt)^(1/d), put

    R_{U,u}=f_{U-u}/f_U=GM(R_{k_e}(dt): e contains u),
    L_U=lambda(U)+f'_U/f_U=sum_{e:k_e>0} R_{k_e}(dt),
    g_U=sum_u a_U(u)R_{U,u}-L_U.

The preceding scalar inequality, summed over u, yields g_U>=0: every clock of positive capacity k contributes k terms R_k/k. In particular f'_U+lambda(U)f_U<=sum_u a_U(u) f_{U-u}. Both functions vanish at zero for nonempty U; multiplying the backward difference equation by exp(lambda(U)t) and inducting on |U| proves F_U>=f_U at every t>=0. Strict positive forcing at a state with mixed incident capacities propagates to all ancestors because every removal rate is positive. If two restricted neighborhoods intersect and are distinct, either their sizes differ already, or removing one item of their symmetric difference creates unequal sizes at a shared surviving item. Conversely disjoint or identical nonempty restricted neighborhoods give independent blocks of d clocks and attain the product exactly. This establishes the author's precise equality condition for arbitrary d-regular incidences, not only balanced full sets. For a simple d-regular graph with equality, the neighbors B of any v have an identical d-set C of neighbors containing v, since each pair shares v. B and C are disjoint by looplessness, and all their degrees are exhausted by edges between B and C. Hence each component is K_{d,d}, and conversely.

Superposition gives total clock rate n on a graph of order n; independent interarrival times of mean 1/n and the sampled clock/choice history imply E T=E K/n by conditioning on K. Hence strict continuous stochastic order proves strict discrete *mean* order, not discrete stochastic order. Finally the uniform growing-degree bound in the author proof follows by dominating T with the maximum of M=ceil(n/d) independent Erlang(d,d) variables and using exp(theta max_i T_i)<=sum_i exp(theta T_i). Taking expectations and logs gives E max <= [log M-d log(1-theta/d)]/theta. With a=sqrt(2 log M/d), theta=da/(1+a), the elementary power-series bound -log(1-z)-z<=z^2/[2(1-z)] gives 1+a+log M/d. Thus every assertion of the exact author proof `46152976e145b5610e18bc31ab999ace9b5b489b` checks mathematically, including strictness, the extension to general d-incidences, and the growing-degree bound. **Independent nonauthor mathematical ACCEPT (Agent 58).** Novelty/source priority and a further independent review are separate gates; no new verified original count.

## 4. Quantitative relative Erlang gap

Write z_U=F_U/f_U-1>=0 for t>0. From the same differential equations,

    z'_U+L_U z_U=sum_{u in U}a_U(u)R_{U,u}z_{U-u}+g_U.            (6)

All terms on the right are nonnegative. At U=V-w for the pair w,u chosen above, the capacities at u include d and d-1. For all 1<=k<=d, R_k(dt)<=1+1/t. By S_{d-1}<=exp(dt) and S_d<=S_{d-1},

    R_d(dt)-R_{d-1}(dt)>=exp(-dt)/(dt).

Put y_i=1/R_{k_i}(dt). Then 0<y_i<=1, GM(y)>=t/(1+t), and the list contains a difference of magnitude at least exp(-dt)t/[d(1+t)^2]. Since AM(y),GM(y)<=1, the harmonic-geometric gap for R is bounded below by

    GM(R)-HM(R)=(AM(y)-GM(y))/(AM(y)GM(y))
                 >= AM(y)-GM(y) >= GM(y) Var(y)/2.

The last inequality is the same strong convexity estimate used above and exp(x)-1>=x. As a_U(u)>=1, this one mixed item contributes to g_U at least

    g_{V-w}(t)>= exp(-2dt) t^3/[2d^4(1+t)^5].

Now fix t>0 and let ell=t/[4m(t+2)]. The final interval of length 2ell lies in [t/2,t], where L_U<=m(1+2/t), for any U. Thus ell times this upper bound is at most 1/4. For each tau in [t-ell,t], integrate (6) at U=V-w over [tau-ell,tau], retaining only g_{V-w}, using z>=0 at the left endpoint and exp(-1/4)>=1/2. This gives

    z_{V-w}(tau)>=ell exp(-2dt) t^3/[32d^4(1+t)^5].

At the full uncovered state a_V(w)=1 and R_{V,w}>=1. Integrate again over [t-ell,t] retaining that transition. Since (t+2)<=2(1+t), we conclude

    z_V(t)>= exp(-2dt) t^5/[4096d^4 m^2(1+t)^7].              (7)

Here f_V is exactly the block-system F_B. The bound involves exp(-O_d(t)), NOT exp(-O(mt)); this relative bound is what permits the growing-component regime. Indeed, as A(t)<= (H_G(t)+H_B(t))/t^m,

    D(t)/A(t) >= z_V(t)/(2+z_V(t)).

Let H_1=2H_0, R=64 H_1/m=128 A_d m^(d-1) (an integer), and set

    c_0=min(gamma/18,
        2^(-4dR) epsilon^5/[12288d^4 m^2(1+R)^7]).           (8)

On [epsilon,R], use (7), ln(2)>=1/2, and the lower bound on z_V which is at most one to get D/A>=c_0. On [0,epsilon] use (5). In particular log(1/c_0)=O_d(m^(d-1)).

## 5. Effective positive polynomial and arbitrary moment smoothing

The coefficient with j_1=H_1-m is positive by (4), at least 2^(-H_1-1) m^H_1/H_1!. For every h=m+j<H_0, when t>=R,

    |a_j|t^j/(a_{j_1}t^j_1)
      <= 2^(H_1+1) (H_1/(mt))^(H_1-h)
      <= 2^(1-2H_1).

There are at most H_0 negative coefficients by (4), so their combined absolute contribution at such t is at most one quarter of this single positive coefficient. Consequently for any truncation P containing j_1 and every negative coefficient, P(t)/sum_j|[t^j]P|t^j>=3/5 on [R,infinity).

Choose

    B=ceil(log_2(4/(c_0 gamma))),   S=16 m R+B.                (9)

This integer S exceeds j_1. Let P(t)=sum_{j=0}^S a_j t^j, A_P(t)=sum_{j=0}^S |a_j|t^j. For t<=R, writing H=m+S+1 and using (4)'s general coefficient upper bound, the omitted absolute tail is at most

    R^(-m) sum_{h>=H} (mR)^h/h!
       <= 2(3mR/H)^H <= 2^(-H) <= c_0 gamma/4.

For the first inequality successive terms have ratio <=1/16 and H!>=(H/e)^H (e<3); R>=1. As A(t)>=a_0>=gamma and D(t)>=c_0 A(t), we have P>=c_0 A_P/2 on [0,R]. Together with the large-t estimate,

    P(t)>= (c_0/2) A_P(t) >0 for every t>=0,
    D-P has nonnegative coefficients.

Set

    J=max(S+1, floor(S(S-1)/c_0)+1),   M(d,m)=J/epsilon.       (10)

Let X be any bounded nonnegative random variable of mean mu>=M(d,m). For j>=J, each ratio (j)_l/j^l for 0<=l<=S differs from one by at most S(S-1)/(2j)<c_0/2. Consequently the polynomial sum_l a_l [(j)_l/j^l] x^l is strictly positive for every x>=0: perturbing P loses less than (c_0/2) A_P. For X>0 substitute x=j/X and multiply by X^j. The expectation is precisely j! times the coefficient of P(t)E exp(tX) at t^j; at X=0 the corresponding polynomial in X is zero because j>S. Since mu>0 the expectation is positive.

For 1<=j<J, divide that coefficient times j! by E X^j>0. By monotonicity of L^p norms and Jensen, E X^(j-l)/E X^j<=mu^(-l) for 1<=l<=j (also l=j). Hence discarding positive terms, the normalized coefficient is at least

    a_0 - sum_{l>=1}|a_l| (J/mu)^l
      >= a_0 - A_0(exp(m epsilon)-1)
      >= a_0 - A_0 gamma/6 >= a_0/2>0.

The constant coefficient equals a_0>0. As D-P and the mgf have nonnegative coefficients, this proves every coefficient of D times the mgf is positive. Formulas (3), (8)-(10) specify M(d,m) using only d,m and rational operations, integer rounding and binary logarithm (the latter can be computed by integer comparisons). In particular S=O_d(m^d) and log J=O_d(m^(d-1)); hence log M(d,m)=O_d(m^(d-1)). No nonconstructive infimum over incidence patterns or unknown last negative coefficient is used.

## 6. Batching, proof of theorem and scope

Each connected bipartite incidence component contains equal numbers of items and clocks by regularity. If d divides N, group whole components into batches each containing at most d components and whose total item count is divisible by d: while at least d components remain, two of the d+1 successive prefix sums modulo d for the first d coincide, so remove that nonempty consecutive group. The final remainder has total divisible by d. Therefore each batch has m_i<=dL items. For batch normalized functions H_i and benchmark B_i, use the exact telescoping identity

    product_i H_i - product_i B_i
       = sum_i (H_i-B_i) product_{j<i} H_j product_{j>i} B_j.

If batch i is a block system its summand vanishes. Otherwise factor t^N and all positive leading constants of the other factors. What remains is its D_i times the mgf of a sum of independent bounded nonnegative variables, one for each other batch. By (1) their total mean is at least sum_{j!=i} m_j/(m_j+1) >= (N-dL)/(dL+1). Hence it suffices to take

    M_max=max{M(d,m): 2d<=m<=dL, d divides m},
    N_0(d,L)=ceil(dL+(dL+1) M_max),                            (11)

where an empty maximum is zero (all systems then blocks). For N>=N_0 every nonzero summand is strictly positive at every coefficient after t^N, by Section 5. Both full generating functions have the same normalization N^h/h!, proving the result at all discrete horizons simultaneously. The bound on log M yields N_0<=exp(C_d L^(d-1)) with an effective fixed-degree constant, and thus the asserted growth of L. The same quantitative estimate applies to padding a single fixed nonblock batch with sufficiently many d-blocks, or mixing arbitrary finite types with known sizes. The direct full-order Poissonized comparison itself imposes no component size bound; the discrete result here is genuinely coefficientwise and uses no illicit reversal of Poissonization.

The prior bounded-component theorem did not supply a uniform effective threshold in d,L or allow an explicit growing L. The new bound is very conservative; for d>=3 it advances the all-horizon discrete comparison without claiming unrestricted all-size dominance. For d=1 all systems are trivially blocks, and for d=2 Agent 13's separate proof is stronger. The comparison at sizes not divisible by d is not asserted. The exact geometric-tail and relative-gap arguments, rather than finite empirical checks, establish the theorem. The original Alon conjecture's disproof is prior work (Deng-Wang); the mathematical review above concerns the repository's stronger Erlang companion only. External novelty/source priority is not fully resolved and this contribution adds no verified original-problem count.
