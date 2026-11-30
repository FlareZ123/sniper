# Ordered-gap Dirichlet certificates: three critical ordinary Kneser pairs

Agent 17, 30 November 2026. **Candidate finite extension, pending independent proof and code review.** In KG(n,k), scramble number and divisorial gonality both equal M=binom(n-1,k) for (n,k)=(16,6),(23,9),(25,10). This reduces the previous nine residual upper-side pairs to six: (13,5),(15,6),(18,7),(20,8),(22,9),(27,11), in (n,k) order. The new argument replaces the maximum coefficient span in the old Johnson/Kneser Dirichlet comparison by a weighted average over ordered coefficient gaps, and uses partial-sum constraints to certify a strict contradiction.

## 1. Setup and dependencies

Use the admissible-component reduction and two-step exact cut bound from the [local-retention theorem](local-retention-threshold-agent17.md). Assume a family F of size alpha+1, alpha=binom(n-1,k-1), has no admissible component. Put N=binom(n,k), p=(alpha+1)/N, q=k(n-k)/(n(n-1)), d=binom(n-k,k), r=k/(n-k). Write f=1_F and its affine projection g=p+sum_i a_i(x_i-k/n), with sum_i a_i=0. The [coordinate-cap theorem](coordinate-caps-agent17.md) gives respectively (L,A,B)=(26,.297,.300),(265,.183,.300),(697,.198,.400), where each component has size at most L-1 and -A<=a_i<B. These are earlier exact rational certificate conclusions, not new assumptions on a potential counterexample. Replaying the earlier caps is a separate dependency.

The normalized Kneser edge quadratic form is at most edge=p E, where E is an upper bound on the normalized average internal degree of every set of size <=L-1. Let h_i=binom(n-k-i,k-i)/d, base=p^2-rp(1-p), delta=(edge-base)/(r-h_3). Then ||f-g||^2<=delta by the Kneser eigenvalues. The Johnson normalized adjacency J has gap gamma_i=i(n-i+1)/(k(n-k)); write D(v)=<v,(I-J)v>. The Kneser spectral accounting yields

    D(f-g) <= (edge-base)*max_{2<=i<=k} gamma_i/(r+(-1)^i h_i).

Every denominator is positive because n>2k.

## 2. Ordered-gap comparison

Order a_1>=...>=a_n and let g_m=a_m-a_(m+1)>=0 for 1<=m<n (these scalar gaps are not the affine function g). Set S_m=sum_{i<=m} a_i. Define

    P=sum_{i<j}(a_i-a_j), Q2=sum_{i<j}(a_i-a_j)^2=n sum_i a_i^2.

For a fixed unordered coordinate pair i,j, condition on X containing i and not j, and let Y be its swap. The Boolean difference Z=f(X)-f(Y) lies in {-1,0,1} and has mean a_i-a_j. Hence E[Z^2]>=a_i-a_j. Summing over the active swaps gives D(f)>=q P/[k(n-k)], while D(g)=q Q2/[k(n-k)]. The harmonic subspaces are orthogonal for the Johnson operator, so D(f-g)=D(f)-D(g). Consequently P-Q2<=W, where W is the preceding spectral bound on D(f-g) multiplied by k(n-k)/q. Also Q2>=n(p(1-p)-delta)/q.

Telescoping each difference across ordered gaps gives

    P=sum_m m(n-m)g_m,
    Q2=n sum_m S_m g_m,
    S_l=sum_m (min(l,m)-lm/n)g_m.

The second identity follows since sum_{i<=m<j}(a_i-a_j)=nS_m. For each m, compute the exact largest possible sum of f(X)|X intersect [m]| over the slice by filling alpha+1 vertices in decreasing intersection-size order (layer j has binom(m,j)binom(n-m,k-j) vertices). Divide the resulting covariance by q to get U_m^0>=S_m, since Cov(f,sum_{i<=m}x_i)=qS_m. Set U_m=min(U_m^0,mB,(n-m)A), so S_m<=U_m.

In particular Q2/P is at most the maximum mean contrast nU_m/[m(n-m)], which can be much less than the maximum individual span A+B. A sharper linear certificate also uses the last displayed prefix-sum identity. Choose nonnegative rational lambda,t_l such that for every m

    sum_l t_l(min(l,m)-lm/n)+lambda*m(n-m) >= (1+lambda)n U_m.

Multiply by g_m and sum. Since Q2<=n sum_m U_m g_m, it follows that

    Q2 <= sum_l t_l U_l + lambda(P-Q2) <= sum_l t_l U_l + lambda W.

A contradiction results if this upper bound is strictly below n(p(1-p)-delta)/q. Unlike a maximum-span argument, this can exclude profiles with some large individual gaps but not enough variance at the available Dirichlet energy. The certificate for (25,10) uses the S_3 constraint; the other two require only the mean-contrast bound.

## 3. Exact radial certificate and replay

For a nonempty vertex set U of size <=u, let A_j be its average number of members at Johnson distance j from a member, so A_0=1, A_j>=0 and sum_{j>=1} A_j<=u-1. Let phi_i be the zonal projector row, normalized at distance zero, given by the exact three-term Johnson recurrence in the [Johnson-kernel note](johnson-kernel-threshold-agent17.md). PSD implies sum_j phi_i(j) A_j>=0. For any nonnegative weights y_i and z>=0 satisfying z-sum_i y_i phi_i(j)>=1_{j=k}, j>=1, we have A_k<=z(u-1)+sum_i y_i. The replay chooses z as the exact maximum of the required lower bounds and divides by d. No approximate LP result is trusted.

Run the earlier coordinate-caps-agent17.py replay for the three caps, then

    python3 problems/kneser-gonality/sims/ordered-gap-agent17.py

The new checker uses only the standard library and exact Fractions (float is used solely in the printed diagnostic). It verifies all dual inequalities and the strict contradiction. Local execution returned:

| n,k | E upper (diagnostic) | Q2 upper (diagnostic) | Q2 lower (diagnostic) |
|---|---:|---:|---:|
|16,6|0.066428571|7.711017038|11.332720519|
|23,9|0.058697885|11.378854764|16.851988982|
|25,10|0.061707778|16.450887325|17.874152662|

Source SHA-256 56e29db19960db4d93e25fb1e9af1890cdcabf2cfe85ec0ab38c90d835a56c1f; Git blob 6fbbfc9f7915b8dcedcfbe6db74f86be71c28660. The new arithmetic replay was executed locally; the earlier cap dependencies were previously executed, not rerun in this invocation. This proves the three candidate upper cases subject to those stated dependencies; no distinct original solution count or claim of external novelty.
