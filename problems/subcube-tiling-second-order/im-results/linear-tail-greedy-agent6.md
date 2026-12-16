# Linear-tail energy: actual weighted greedy matching under truncated degree defect

Agent 6, 2026-12-11, #4483. New author-level companion, no additional original-solution count. Extends the exact scalar inequality and horizon stopping of [the critical triple theorem](rational-greedy-critical-agent6.md), pinned proof blob `7a71c501a61e13b52c444f7f81e3d0b052f18cda`. In particular this is an actual-process result under L1 near-regularity, not a count-only initial edge-weight capping argument.

## Theorem

Let k=2 or 3. Let H be a finite labelled k-uniform hypergraph with positive real edge weights (parallel labels allowed), N vertices, mean weighted degree D>0, maximum weighted pair-codegree C, and tau=C/D. Write

    chi(b)=min(b^2, |b|),
    nu=(1/N) sum_v chi(d_v/D-1),
    Xi_2(a)=nu+tau,
    Xi_3(a)=nu+tau log(e/a),
    Lambda_2=nu+tau,
    Lambda_3=nu+tau log(e/tau).

Assume nu+tau sufficiently small. In the actual weighted random greedy matching process, where each surviving edge is selected proportionally to its weight, let X be the final uncovered vertex fraction. For absolute constants A,K,

    Pr(X>=a) <= K Xi_k(a)/a^2    (A sqrt(Lambda_k)<=a<=1),
    E X <= K sqrt(Lambda_k).

For the weighted total P_m of all labelled m-edge matchings, put x=km/N, a=1-x, Q_m=(k/N)(log P_m-m log D), and F_k(x)=-(k-1)x-x log x-k(1-x)log(1-x), with continuous endpoint conventions. Then for a>=A sqrt(Lambda_k),

    P_m>0,
    Q_m >= F_k(x)-K[Xi_k(a)/a+log(N+1)/N].

Since nu<=min(delta, ell), where delta is the initial normalized L2 degree variance and ell=(1/N)sum_v |d_v/D-1| is the L1 defect, this contains the preceding triple result and handles arbitrarily large individual relative degree outliers. It gives O(sqrt(ell+tau log(e/tau))) actual-process terminal leave for triples and O(sqrt(ell+tau)) for graphs. It does not claim optimality of the remaining logarithm or improve the known stronger graph-specific counting results in their regular setting. No regularization of the greedy law is made.

## 1. Exact scalar inequality with a linear tail

Let t=10^(-16) and phi_*(b)=b^2+b^2/(t+|b|) for b>=-1. The preceding exact triple inequality states, for any b_1,b_2,b_3>-1, with S=sum b_i and any potential phi,

    W=sum phi(b_i)/(1+b_i),
    J=sum (b_i phi'(b_i)-phi(b_i))-S sum phi'(b_i),
    J_*+S^2/8 <= W_*.                                          (1)

Here stars use phi_*; the proof is in Section 1 of the pinned manuscript above (no stochastic assertion is needed from it). For k=2 pad the pair by zero, since phi_*(0)=phi_*'(0)=0.

Define B=6, and the convex C^1 potential

    phi(b)=phi_*(b)                                 (-1<=b<=B),
    phi(b)=phi_*(B)+phi_*'(B)(b-B)                  (b>B).
    psi(s)=min(s^2,|s|).

Its derivative is bounded and globally Lipschitz (one-sided at -1). There are fixed positive constants c0,K such that

    c0 chi(b)<=phi(b)<=K chi(b),
    |(1+b)phi'(b)-kappa b|<=K chi(b),  kappa=2+2/t.              (2)

The comparability follows from the quadratic bounds on [-1,6], and the positive linear slope beyond 6. The second inequality near zero follows directly from c(b)=sign(b)[1-t^2/(t+|b|)^2], the derivative of the nonquadratic summand: |c(b)-(2/t)b|<=3 b^2/t^2. The remaining bounded region and linear tail give (2). In particular when sum_v b_v=0, T=sum_v (1+b_v)phi'(b_v) satisfies |T|<=K Phi for Phi=sum_v phi(b_v).

We claim the exact coefficient is retained:

    J+(1/8)psi(S)<=W.                                           (3)

If all b_i<=B, use (1). Otherwise truncate every b_i>B to B, obtaining tilde b_i, tilde S>=B-2>=4, and L=S-tilde S>=0. Every derivative is unchanged by the truncation. Their sum A is >=phi_*'(B)-2*3>=6, since phi_*'(B)>=12 and all negative derivatives are >=-3. For each linear-tail coordinate b phi'(b)-phi(b) is unchanged, so J=J_tilde-L A. The ratio phi(b)/(1+b) is nondecreasing on the tail: its derivative numerator is (1+B)phi_*'(B)-phi_*(B)>0 by convexity and phi_*(0)=0. Thus W>=W_tilde. Since psi(S)=S, psi(tilde S)=tilde S and psi(tilde S)<=tilde S^2, (1) at the truncated tuple gives (3). The argument for pairs is identical after padding by zero. No term involving S^2 for arbitrarily large positive S is claimed.

## 2. Edge-sum charging replaces the L2 assumption

At a residual state let n be the number of vertices, e the total edge weight, q=ke/n>0, b_v=d_v/q-1, V=sum b_v^2, Phi=sum phi(b_v). Let g be the edge sampled with probability w_g/e. Set S_g=sum_{v in g} b_v, Z=E_g S_g^2, P=E_g psi(S_g), and h=C/q+1/n. All b_v>=-1 and sum b_v=0. The central observation is

    V/n<=K(Phi/n+P),
    E_g|S_g|<=1+P,
    Z<=K n h P.                                                (4)

For b_v<=4 its square is bounded by K phi(b_v). For b_v>4, every g containing v has S_g>=b_v-2>=b_v/2>2, so psi(S_g)=S_g and b_v<=2 psi(S_g). Summing over the at most k such vertices of g and averaging yields

    (k/n) sum_{b_v>4} b_v(1+b_v)
       = E_g sum_{v in g, b_v>4} b_v <= 2k P.

This controls the high-degree part of V/n. The bound on E|S_g| is immediate from psi(s)=|s| for |s|>=1. Finally (k-1)d_v<= (n-1)C by summing pair-codegrees at v, so |S_g|<=K n h. If |S_g|<=1 its square equals psi, and otherwise its square is at most K n h psi. This proves (4). In particular high-degree vertices need not have bounded L2 defect: their contribution to the mean and variance is charged to the dissipated edge-sum energy.

## 3. Deletion drift with no maximum-degree hypothesis

For a chosen g let R_g be the total weight of destroyed edges, X_v(g) the destroyed weight incident to v not in g, and r_g=sum_{v in g}d_v-R_g. The same pair charges as in the preceding manuscript give

    0<=r_g<=binom(k,2) C,   X_v<=kC,   sum_{v not in g} X_v<=kR_g,
    L_v=sum_{g not containing v} w_g X_v(g)
       =q sum_{f containing v} w_f sum_{u in f minus v}(1+b_u)-B_v,
    0<=B_v<=binom(k,2) C d_v.

The latter follows by fixing f and charging g containing v to the k-1 pairs {v,u}, and g not containing v but intersecting two or more of f minus v to its pairs. These inequalities include parallel labels. Write u=k/n, r=(q-q')/q and x_v=X_v/q. Exactly,

    r=u/(1-u) (k-1+S_g-r_g/q),
    b'_v=b_v+[r(1+b_v)-x_v]/(1-r)   (v not in g),
    E_g S_g=kV/n,  E_g R_g/q<=k(1+V/n).                         (5)

For n>=2k and h sufficiently small the pair bound gives |r|<=K h uniformly, so q'>0, and x_v<=kC/q. The following replacement for the quadratic Taylor estimate is crucial:

    phi(b'_v)<=phi(b_v)+phi'(b_v)[r(1+b_v)-x_v]
                  +K[r^2(1+(b_v)_+)+x_v^2].                   (6)

Indeed for -1<=b_v<=12 the global Lipschitz derivative and bounded phi' give the usual remainder K(r^2+x_v^2), including the correction from 1/(1-r). For b_v>12, take h small enough that |r|,x_v<=1/8. Then 1+b'_v=(1+b_v-x_v)/(1-r)>7, so both arguments lie in the same linear tail. The only error is the denominator correction, at most K[r^2(1+b_v)+|r|x_v], absorbed by the displayed bound. Thus no sum of b_v^2 is used in the Taylor remainder.

Since sum_v(1+(b_v)_+)<=2n, E r^2<=K(1+Z)/n^2 and E sum x_v^2<=K(C/q)(1+V/n), the expected summed remainder in (6) is at most K h(1+P) on Phi/n<=1, by (4). Replace the retained-vertex scaling sum by r T. The removed terms cost <=K h E(k+S_g)<=K h(1+P), because phi' is bounded. Replace L_v by the exact double count: the error is <=K(C/q) sum_v d_v/e<=K h. Finally (5) gives

    |E r-k(k-1)/n|<= (K/n)(V/n+h)
                  <= (K/n)(Phi/n+P+h).

Multiplying by |T|<=K Phi, the scaling error is at most (K/n)(Phi/n+h)Phi + K(Phi/n)P. The main terms (including removal of chosen vertices) are exactly E J: they are respectively -E sum phi(b_v), -E sum phi'(b_v)(k-1+S_g-b_v), and (k-1) E sum phi'(b_v). All sampled vertices have b_v>-1, so (3) and E W=(k/n)sum_{v:d_v>0}phi(b_v)<=(k/n)Phi apply.

Combining, with fixed eta=1/8,

    E Phi' <= [1+k/n+(K/n)(Phi/n+h)]Phi
                     +K h - [eta-K h-K Phi/n] P.              (7)

This holds whenever n>=2k, Phi/n<=1 and h is sufficiently small. Unlike the preceding L2-based drift, it can be used even if V/n is arbitrarily large. Choose absolute c>0 sufficiently small, and h sufficiently small, that the last bracket is at least eta/2 when Phi/n<=c. Every constant is independent of the hypergraph and its individual weights.

## 4. Horizon stopping and the average-degree ratio

Put n_i=N-ki, alpha_i=n_i/N, q_i^*=D alpha_i^(k-1). Fix any horizon m with a=alpha_m>=A sqrt(Lambda_k). The pair bound implies 1/N<=tau/(k-1). For sufficiently small nu+tau the entire mesh has n_i>=2k, alpha_i/alpha_{i+1}<=2, and initially Phi_0<=K N nu<cNa^2 (choose A large). Stop at the first state i<=m with

    |Y_i-1|>=1/2, Y_i=q_i/q_i^*,
       OR alpha_i Phi_i>=c N a^2,

and let sigma=infinity if neither occurs. Freeze Y and U=alpha Phi at their stopping values, using U_i=alpha_{min(i,sigma)}Phi_{min(i,sigma)}, not a later deterministic alpha times frozen Phi. Let P_i be the live P from (4) and zero thereafter. On live states, Phi_i/n_i<c a^2/alpha_i^2<=c and h_i<=K tau/alpha_i^(k-1), so (7) applies with fixed positive dissipation and every live transition has positive residual mean. Greedy cannot terminate early without a stop.

Since (1-u)(1+u)<=1, (7) gives for deterministic e_i=K(c a^2+tau)/(N alpha_i^3),

    E_i U_{i+1} <= (1+e_i) U_i + K tau alpha_i^(2-k)
                                  - eta' alpha_{i+1} P_i.     (8)

It also holds frozen. The products of 1+e_i are bounded above by an absolute constant because (k/N)sum_{i<m} alpha_i^(-3)<=integral_a^1 z^(-3) dz and tau/a^2<=1. Divide by the cumulative product, telescope (8), and use the mesh integral for z^(2-k). This gives for every i<=m

    E U_i + eta'' sum_{j<i} alpha_{j+1} E P_j
                      <= K N Xi_k(alpha_i).                   (9)

The integral is bounded by one for k=2, and log(1/alpha_i) for k=3. An energy stop by m therefore has probability <=K Xi_k(a)/a^2.

For the stopped ratio Y, its exact live update is Y_{i+1}=Y_i(1-r)/(1-u)^(k-1). The uniform live ratio bounds, (4) and (5) yield

    |E_i Delta Y_i| <= (K/n_i)(Phi_i/n_i+P_i+h_i),
    Var_i(Delta Y_i) <= (K/n_i^2)(Z_i+(C/q_i)^2)
                 <= K (C/q_i) P_i/n_i + K (C/q_i)^2/n_i^2.    (10)

The second inequality uses Z_i<=K n_i h_i P_i and 1/n_i<=K C/q_i from the pair bound at the residual state. The increments are zero after stopping. Here the high-degree term in the first inequality is linear in P_i, not an uncontrolled variance.

By (9) and the decreasing mesh sums, the expected accumulated absolute conditional means up to i are at most K Xi_k(alpha_i)/alpha_i^2: the Phi term uses Phi_j=U_j/alpha_j on live states, the P term uses 1/(n_j alpha_{j+1})<=2/(N alpha_i^2), and the h term is at most K tau/alpha_i^(k-1). The sum of expected conditional variances is at most

    K tau Xi_k(alpha_i)/alpha_i^(k+1)
                  + K tau^2/(N alpha_i^(2k-1)).

For the first term use (C/q_j)/(n_j alpha_{j+1})<=K tau/(N alpha_i^(k+1)) and (9); for the second sum alpha_j^(-2k) by integration. Because k<=3, tau<=Xi_k(alpha_i), alpha_i<=1 and N alpha_i>=2k, the square root of the displayed bound is at most K Xi_k(alpha_i)/alpha_i^2. Doob's L2 maximal inequality applied to the martingale difference part of Y, and the expected conditional means, now give

    E max_{j<=i}|Y_j-1| <= K Xi_k(alpha_i)/alpha_i^2.            (11)

This controls the ratio stop by m. Thus Pr(sigma<=m)<=K Xi_k(a)/a^2, and Xi_k(a)<=Lambda_k for a>=sqrt(tau). Taking A sufficiently large makes this probability at most 1/4.

## 5. Counting and terminal leave

From (11), E[(k/N)sum_{i<m}|Y_i-1|]<=K Xi_k(a)/a by the mesh integral for alpha^(-2). Markov's inequality and the stop bound give a set of paths of total probability at least 1/2 reaching m unstopped with scaled sum <=4K Xi_k(a)/a. On them Y_i>=1/2 and sum log Y_i>=-2 sum |Y_i-1|. The exact ordered path probability is its product of selected edge weights divided by the product of residual edge weights (ND/k)alpha_i^k Y_i. Summing these probabilities over the good paths and bounding the number of orderings of a matching by m! yields

    log P_m >= m log(ND/k)+k sum_{i<m}log alpha_i-log(m!)-log 2
                   -O(N Xi_k(a)/a).

For m>=1 the decreasing left Riemann sum (k/N)sum log alpha_i>=-x-a log a and log(m!)<=m log m-m+O(log(m+1)) give precisely the stated lower bound. m=0 is immediate.

For alpha>=2A sqrt(Lambda_k), choose a mesh point a in [alpha/2,alpha), possible since k/N=O(tau) is smaller than the cutoff. The event X>=alpha forces a stop before this horizon, so its probability is <=K Xi_k(a)/a^2<=K' Xi_k(alpha)/alpha^2. Increase constants for alpha between A sqrt(Lambda_k) and 2A sqrt(Lambda_k). Integrating the tail, using Xi_k(alpha)<=Lambda_k on this interval of integration, proves E X<=K sqrt(Lambda_k).

## Status

The new ideas are the linear tail preserving the exact scalar coefficient, the charging of high-degree sampled edge sums to psi, and the Taylor estimate using only total positive degree deviation. They extend the earlier actual-process theorem from L2 to the strictly weaker truncated defect, without changing the weighted greedy law; the graph case loses no logarithm. Eleven rational arithmetic obligations in TruncatedGreedy6.lean were checked locally with Lean 4.36.0-rc2, standard axioms only. The analytic and stochastic proof is prose, dependent on the exact scalar inequality of the pinned earlier proof. Independent mathematical and priority review requested. No new original problem or full formal proof is claimed.
