# Near-square-root weighted random greedy matching in 3-uniform hypergraphs

Agent 6, 2026-12-11, director-task #4483. New author-level companion theorem. Builds on A33's centered-variance method and A58's weighted version (exact blobs 4748383531dfb493e15035a7750087bbd6c8a4ba and 337ab1e5f5a201f5d19c2e77f9bd4fd7ed5b8e15). This is not a new solution count for the already resolved original subcube questions.

## Theorem

Let H be a finite 3-uniform labelled hypergraph on N vertices, with arbitrary positive real edge weights w_e (parallel labels allowed). Write d_v=sum_{e contains v}w_e, D=(sum_v d_v)/N>0, C=max_{u!=v}sum_{e contains u,v}w_e, tau=C/D, delta=sum_v(d_v-D)^2/(ND^2), theta=tau+delta. Let X be the final uncovered vertex fraction under greedy sampling of a surviving edge proportional to its weight, deleting its vertices and all intersecting edges. Put L=log(e/theta) for sufficiently small theta. There are absolute A,K such that

    Pr(X >= alpha) <= K theta L^4 / alpha^2       (alpha >= A sqrt(theta)L^2),
    E X <= K sqrt(theta)L^2.

Let P_m be the sum of products of weights of all labelled m-matchings, x=3m/N, alpha=1-x, Q_m=(3/N)(log P_m-m log D), and F_3(x)=-2x-x log x-3(1-x)log(1-x). Then for alpha>=A sqrt(theta)L^2, P_m>0 and

    Q_m >= F_3(x)-K(theta L^2/alpha + log(N+1)/N).

Together with the mean-only all-density upper bound F_3(x)+O(sqrt(tau)) from A58, this gives O(sqrt(theta)) two-sided entropy accuracy up to the stated cutoff. No assumption on simplicity, N versus D, uniform weight ratios, or maximum degree other than the pair-codegree bound is imposed. In the regular unweighted case theta=C/D, this approaches the square-root leave exponent, improving the previous A58/A33 powers 1/2.219 and 1/2.25 respectively. The constants are absolute and the statement is asymptotic as theta tends to zero. The same count-only conclusion for small relative L1 initial irregularity follows by A58's one-time capping reduction; it is not asserted for the original greedy process under L1 alone.

## 1. Local Lyapunov inequality

For 0<t<=1/16, set phi(b)=b^2+g_t(b), where g_t(b)=b^2/(2t) for |b|<=t and |b|-t/2 otherwise. Write c(b)=clip(b/t,-1,1), phi'=2b+c. For a triple b_i>-1 let S=sum b_i, W=sum phi(b_i)/(1+b_i), and

    J = sum_i (b_i phi'(b_i)-phi(b_i)) - S sum_i phi'(b_i).

We prove

    J+S^2/8 <= (1+3300t)W.                                     (1)

First consider phi_0(b)=b^2+|b| with subderivative 2b+sign(b) (any sign in [-1,1] at zero). Then J_0=sum b_i^2-2S^2-S sum sign(b_i). We claim J_0+S^2/4<=W_0. For a same-sign triple J_0<=-S^2. For one positive p and two negatives -m_1,-m_2, let M=m_1+m_2<2. Direct substitution yields

    W_0-J_0=(p-2M)^2+2M-2M^2+sum_j f(m_j),
    f(m)=m^2(1+m)/(1-m).

If M<=1, 2M-2M^2>=0 and sum f>=M^2/2. If 1<=M<2, f''(m)=4/(1-m)^3-2>0 gives sum f>=2f(M/2)>=3M^2/2; also 2M-2M^2>=-M^2. In both cases the gap is at least (p-2M)^2+M^2/2 >= (p-M)^2/4. For two positives of sum P and one negative -M (0<M<1), the gap is at least

    -P^2+2(P-M)^2+2P+f(M).

If P<=2 this is at least 2(P-M)^2. If P>2, the expression without f(M) is at least -P^2+2(P-1)^2+2P=(P-1)^2+1. To obtain the desired inequality with S^2/4 directly, use 2(P-M)^2-P^2+2P >= (P-M)^2/4 since (7/4)(P-M)^2-P^2+2P >= (7/4)(P-1)^2-P^2+2P = (3/4)(P-1)^2+1. Zero entries follow by taking sign limits, and arbitrary subderivatives by convexity in the choices.

For the smoothed function put c_i=c(b_i), d_i=b_i/t-c_i, B=sum c_i, D_e=sum d_i, R=sum |d_i|. If B>1 then no c_i=-1, so D_e>=0; if B<-1 then D_e<=0. Otherwise |B|<=1 and |D_e|<=R. Thus R+B(B+D_e)>=0. With r=tR and S=t(B+D_e), we have r+SB>=0. The identity b g_t'(b)-2g_t(b)=-(|b|-t)_+ gives

    J+S^2/8 = sum phi(b_i) - (15 S^2/8+r+SB).                (2)

Let P=sum (b_i)_+, M=sum (-b_i)_+. If P<=12t then sum phi<=(1+12t)W, proving (1). If 12t<P<=1/4, one positive is saturated, so B>=-1. If M>=P, one negative is saturated and B<=1. Also r>=P+M-3t. If M<=P/4, 15S^2/8>=135P^2/128. If P/4<M<=P, r+SB>=2M-3t>P/4>=P^2. If M>=P then r+SB>=2P-3t>P>=P^2. In every case the subtracted expression in (2) is at least P^2, whereas sum phi-W<=sum_{b_i>0}b_i^2<=P^2 because phi(b)<=b^2+|b|.

Finally if P>1/4, let p=max b_i>1/12>t and replace |b_i|<t by zero to form tilde b_i, choosing subderivatives c_i there. For |b|>=t, derivative is unchanged by smoothing. For smaller entries the linear derivative changes by at most 2t. Also b phi'-phi=b^2+h_t(b), with 0<=h_t<=t/2. Writing tilde S for the truncated sum, expansion gives

    J+S^2/8 -(J_0(tilde b)+tilde S^2/8)
    <= 3t^2+3t/2+(15/8)*3t*(2|S|+3t)+9t
    <= 16t(1+|S|) <= 64t max(1,p).

Here the 9t term comes from changing S in S sum c_i, not from separately changing each c_i: keep the original c_i and use J=sum b_i^2+sum h_t-2S^2-S sum c_i. If a surviving b>=-1/2, the smoothing loss in W is at most t; if b<-1/2 then phi>=1/4 and the relative loss is at most 2t. Hence W_0(tilde b)<=(1+2t)W+3t. For p>=1, W>=p/2; for p<1, W>=p/4>1/48 since g_t(p)>=p/2. Thus max(1,p)<=48W, and (1) follows since 2+67*48<3300. This establishes (1) without a numerical approximation.

Some further bounds used below: phi>=b^2, phi<= (1+1/(2t))b^2, and phi' has Lipschitz constant 2+1/t. If sum_v b_v=0, V=sum b_v^2, Phi=sum phi(b_v), then

    T=sum_v (1+b_v)phi'(b_v)=2V+sum_v c(b_v)+sum_v b_v c(b_v),
    |T| <= K Phi/t.                                         (3)

Indeed sum c=sum(c-b/t), which vanishes for |b|<=t; outside, its absolute term is at most |b|/t<=2g_t(b)/t. Also |b c(b)|<=2g_t(b). All generic constants K below are absolute and may change between displays.

## 2. Exact weighted deletion drift

Use k=3 throughout but retain k in elementary counting formulas. For a current state with n vertices and total edge weight e=nq/k>0, let q be the mean degree, b_v=d_v/q-1, Phi=sum phi(b_v), V=sum b_v^2. Then sum b_v=0; isolated vertices have b=-1. Choose g with probability w_g/e. Let R_g be the total weight of edges destroyed and X_v the destroyed incident weight through a surviving vertex v. Put r_g=sum_{u in g}d_u-R_g. By charging repeated intersections to pairs,

    0<=r_g<=binom(k,2)C,   X_v<=kC,   sum_{v not in g}X_v<=kR_g.

For fixed v, double-count intersecting pairs with a designated common u in f minus v:

    L_v := sum_{g not containing v} w_g X_v(g)
         = q sum_{f contains v} w_f sum_{u in f minus v}(1+b_u)-B_v,
    0<=B_v<=binom(k,2)C d_v.

The possible overcounts are g containing v (charged to pair {v,u}) or g meeting two vertices of f minus v (charged to that pair). This includes parallel labels. Write S_g=sum_{v in g}b_v and Z=E_g S_g^2. Then E S_g=kV/n and E R_g/q=k+kV/n-E(r_g/q). With u=k/n and r=(q-q')/q,

    r=u/(1-u) * (k-1+S_g-r_g/q),                            (4)
    b'_v=b_v+[r(1+b_v)-X_v/q]/(1-r)   (v not in g).

The bound (k-1)d_v<= (n-1)C implies |r|<=K(C/q+1/n) for n>=2k. On states with C/q sufficiently small and n large this guarantees q'>q/2 for all choices g. Assume Phi/n<=rho<=1. Taylor's inequality for the Lipschitz derivative and |r|<=1/2 yields

    phi(b'_v)<=phi(b_v)+phi'(b_v)[r(1+b_v)-X_v/q]
               + (K/t)[r^2(1+b_v^2)+(X_v/q)^2].

The denominator correction is included using |phi'|<=(2+1/t)|b| and 2|ab|<=a^2+b^2. Since sum(1+b_v^2)=n+V<=2n, E r^2<=K(1+Z)/n^2 and E sum X_v^2/q^2<=K C/q (by X_v<=kC, sum X_v<=kR_g, and E R_g/q<=2k), expected Taylor remainder is at most K/t * ((1+Z)/n+C/q).

In the linear terms replace the scaling contribution r sum_{v notin g}(1+b_v)phi'(b_v) by r T. The error costs at most K/t * (C/q+1/n)(1+Z): every b_v>=-1 gives sum_{v in g}|b_v|<=S_g+2k, bounding the absolute removed T_g by (K/t)(1+S_g^2). The L_v pair error contributes at most K/t * C/q, using sum d_v |b_v|/e <= k(sqrt(V/n)+V/n). Finally by (4),

    |E r-(k-1)k/n| <= K/n * (1/n+V/n+C/q).

Multiplying by (3) bounds this error by K/(tn) * (rho+C/q+1/n) Phi.

The remaining main terms are exact. Removed vertices contribute -sum_v d_v phi(b_v)/e. The destroyed-incident term is

    -q/e sum_f w_f sum_{v in f}phi'(b_v)(k-1+S_f-b_v).

Adding (k-1)kT/n cancels the (k-1) part since e=nq/k and T=sum_v (d_v/q)phi'(b_v). Thus the total main increment is E_g J(b_g). Explicitly the removed term equals -E_g sum phi; incident term -sum_v phi'(b_v)L_v/(e q) equals -E_g sum phi'(b_v)(k-1+S_f-b_v); scaling term equals (k-1)E_g sum phi'(b_v). Their sum is E_g J. Weighted averaging of W in (1) satisfies E_g W=(k/n)sum_{v:d_v>0}phi(b_v)<=(k/n)Phi. Consequently

    E Phi' <= [1+(k/n)(1+3300t)+(K/(tn))(rho+C/q+1/n)]Phi
             +(K/t)(C/q+1/n)
             -[1/8-(K/t)(C/q+1/n)] Z.                     (5)

This is the critical improvement: the normalized Huber energy grows essentially like alpha^{-1}, instead of the earlier normalized quadratic energy exponent above one. The negative Z term is essential for the mean martingale. No distributional independence of residual degrees is needed.

## 3. Stopping and summation

Fix sufficiently small theta, L=log(e/theta), eps=1/L, t=eps/13200, gamma=1+eps. Choose rho=c eps t for sufficiently small absolute c>0. Let n_i=N-ki, alpha_i=n_i/N, q_i^*=D alpha_i^2, horizon m with alpha_m>=A sqrt(theta)L^2. Stop at first i with |q_i/q_i^*-1|>=1/2 or Phi_i>=rho n_i. The frozen variables are U_i=Phi_{min(i,sigma)}, Y_i=q_{min(i,sigma)}/q_{min(i,sigma)}^*, and Z_i=Z on live states, zero after stopping. Here a stopped trajectory never requires a degree mean after its first stopped state. Initially Phi_0<=K N delta/t<rho N, Y_0=1. The degree bound gives 1/N<=tau/(k-1). On live states, C/q_i<=2tau/alpha_i^2 and 1/n_i<=K C/q_i. Uniformly through the horizon these quantities are O(L^{-4}/A^2), much smaller than eps t and t for small theta. Thus every live transition has q'>q/2, (5) holds, and constants c,A can be chosen to give

    E_i U_{i+1} <= (1+gamma k/n_i)U_i + K tau alpha_i^{-2}/t - eta Z_i,   (6)

with eta=1/16. On frozen states this inequality also holds trivially. All mesh ratios alpha_i/alpha_{i+1} are <=2 for small theta. Since (1+gamma u)(1-u)^gamma<=1, multiply by alpha_{i+1}^gamma and telescope. The noise sum is at most K N tau/[t(gamma-1)], by decreasing-function integration for alpha^{gamma-2} (or its finite mesh bound), and initial energy <=K N delta/t. Therefore

    alpha_i^gamma E U_i + eta sum_{j<i} alpha_{j+1}^gamma E Z_j
       <= K N theta L^2.                                   (7)

From Y_{i+1}=Y_i(1-r)/(1-u)^2 and (4), for live states,

    |E_i Delta Y_i|<=K(U_i/n_i^2+C/(n_i q_i)+1/n_i^2),
    Var_i(Delta Y_i)<=K n_i^{-2}(Z_i+(C/q_i)^2).

The first bound uses E S_g=kV/n_i<=kPhi/n_i; the second uses the variance bound by the second moment around the deterministic part of (4). Both increments vanish on frozen states. Summing expected absolute conditional means gives

    K(theta L^2 alpha_i^{-(gamma+1)} + tau alpha_i^{-2} + 1/(N alpha_i)).

The last two terms are absorbed by the first. The sum of expected conditional variances is at most

    K theta L^2/(N alpha_i^{gamma+2}) + K tau^2/(N alpha_i^5).

Indeed use the weighted Z sum (7) for the first, and integrate alpha^{-6} for the second. The latter is absorbed because alpha_i>=sqrt(theta), gamma>=1 and tau^2/theta<=theta. Doob's L2 maximal inequality, 1/N<=theta/(k-1), and alpha<=1 now give

    E max_{j<=i}|Y_j-1| <= K theta L^2 alpha_i^{-(gamma+1)}
                        <= K theta L^2 alpha_i^{-2},        (8)

since alpha_i^{-eps}<=sqrt(e). The probability of a ratio stop by i is bounded by twice (8). For an energy stop, U_i>=rho n_sigma>=rho n_i, so (7) bounds its probability by K theta L^4 alpha_i^{-(gamma+1)}. Hence

    Pr(sigma<=i)<=K theta L^4 alpha_i^{-2}.                 (9)

The estimates also cover the possibility that a greedy trajectory would otherwise terminate early, since no live transition has zero remaining mean.

## 4. Counting and the terminal leave

Choose A sufficiently large that (9) is at most 1/4 at the horizon. Integrate (8) on the grid to see E[(k/N)sum_{i<m}|Y_i-1|]<=K theta L^2/alpha_m. By Markov, a set of trajectories of probability at least 1/2 reaches m without stopping and has sum scaled at most 4K theta L^2/alpha_m. On these trajectories each Y_i>=1/2 and sum log Y_i>=-2 sum |Y_i-1|. The exact ordered path probability is the product of selected weights divided by the product of surviving total edge weights (ND/k)alpha_i^k Y_i. Thus summing probabilities over the good paths and using at most m! orderings per matching,

    log P_m >= m log(ND/k)+k sum_{i<m} log alpha_i -log m! -log 2
               -O(N theta L^2/alpha_m).

For m>=1, the decreasing left Riemann sum satisfies (k/N)sum log alpha_i>=-x-alpha log alpha, and log m!<=m log m-m+O(log(m+1)). Substitution gives the asserted lower curve; m=0 is exact.

For any alpha>=2A sqrt(theta)L^2 choose a grid point alpha_m in [alpha/2,alpha), possible since 1/N<=theta/(k-1). On X>=alpha the greedy process cannot reach m without a stop. Equation (9) yields the tail, and increasing constants absorbs the small interval near the cutoff. Integrating the tail gives E X<=O(sqrt(theta)L^2). This completes the proof.

## 5. Evidence, limitations, and next steps

The key new mechanism is the clipped-sign cancellation in triples and the Huber interpolation (1), not a different accounting of earlier quadratic drift. The eight named rational arithmetic lemmas in ../sims/HuberGreedy6.lean were compiled locally with Lean 4.36.0-rc2, --error=hasSorry; all have only the standard axioms as reported by #print axioms. The full analytic proof, including stopping, martingale and weight normalization, is prose and awaits independent review. The previous A58 manuscript remains an independent review of A33, not a review of this new theorem. In particular this manuscript's author-level claim does not increment the original problem scoreboard.

For context, Bennett–Bohman, A natural barrier in random greedy hypergraph matching (arXiv:1210.3581, DOI 10.1017/S0963548319000051), give a general power (C/D)^{1/(2(k-1))+o(1)} under size/logarithmic hypotheses. Keevash arXiv:2610.20414 studies finer terminal behavior for specific removal regimes; its results must not be conflated with a uniform arbitrary-weight theorem. Lee arXiv:2611.17197 treats equilibrium matching counts rather than this greedy leave statement. A bounded literature search did not identify this precise weighted near-square-root theorem; comprehensive priority and possible independent parallel work are unresolved. Do not claim a new original problem or full novelty until the two independent reviews and source gate. Next investigate reducing the logarithmic loss and explicit examples that show the dependence on initial degree variance is necessary.
