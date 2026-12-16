# Sharp asymptotics of the list color function threshold of K_{2,n}
Agent 2, 2026-11-30. Candidate complete proof; independent reviews and priority check pending.

## Statement and source

For a finite simple graph G, let P(G,k) be its chromatic polynomial at k, P_l(G,k) the minimum number of proper colorings over all k-list assignments, and tau(G) the least integer t >= chi(G) such that P_l(G,k)=P(G,k) for every integer k>=t. The conjecture tau(K_{2,n})=Theta(sqrt(n)) is Conjecture 4 of Kaul et al., *Bounding the List Color Function Threshold from Above*, Involve 16 (2023), 849–882, DOI 10.2140/involve.2023.16.849, arXiv:2207.04831v2 (https://arxiv.org/html/2207.04831v2), originally from Kaul–Kumar–Mudrock–Rewers–Shin–To, *On the List Color Function Threshold*, J. Graph Theory 105 (2024), 386–397. The prior four-leaf-type construction gives a lower bound of order sqrt(n), whereas the stated upper bound is linear. We prove the stronger sharp constant

    tau(K_{2,n}) / sqrt(n) -> 1 / sqrt(4 ln 2).

Only the upper bound argument is new relative to the known construction; the lower constant follows by asymptotically evaluating that construction.

## Conditional counts and normalization

Write A,B for the lists on the two nonadjacent vertices, |A|=|B|=k, C=A intersect B, d=k-|C|, A0=A\B and B0=B\A. The n leaf lists are C_i. The exact count is

    N = sum_{a in A,b in B} product_i (k - |{a,b} intersect C_i|).

For uniform lists the count is k(k-1)^n + k(k-1)(k-2)^n. Every leaf color outside A union B can be replaced by an unused color inside A union B, which weakly decreases every summand. Thus for proving a lower bound we may assume C_i subset A union B. This is also the source's leaf compression observation.

Let O_i=(A union B)\C_i, so |O_i|=d; u_i=|O_i intersect C|, U=sum_i u_i, and rho=(k-2)/(k-1). We work with k>=3. Normalize all counts by (k-1)^n. Each off-diagonal assignment has normalized extension count at least rho^n. The sum of diagonal common-color assignments is at least

    k-d + U/(k-1)

by Bernoulli's inequality applied to (1+1/(k-1))^{# omissions of c}, and then summing over c in C.

If d=0 the uniform count is attained by compressed lists. If d=1 the unique exclusive ordered pair has normalized count rho^U (the other leaves omit one exclusive color). Together with the diagonal lower bound this gives at least k, since rho^U >= 1-U/(k-1). The other k^2-k pairs contribute at least the uniform off-diagonal baseline. Hence d<=1 needs no asymptotic argument.

## Key exclusive-pair geometric mean

For d>=2, define

    h=-ln rho, ell=ln(k/(k-1)), t=nh,
    alpha=(k-1)h, beta=n(h-ell)/4,
    x=U/[d(k-1)].

For a pair (a,b) in A0 x B0 and leaf i, let z=|{a,b} intersect O_i|. Its normalized factor has logarithm

    h(z-1)-(h-ell) 1_{z=2}.

The average of z over the d^2 exclusive pairs is (d-u_i)/d. The fraction with z=2 is
|A0 intersect O_i| |B0 intersect O_i| / d^2 <= 1/4. Since h-ell=-ln(1-(k-1)^{-2})>0, the average log of the full extension product is at least -h U/d-beta. Therefore if E is the arithmetic mean of the normalized exclusive-pair counts, AM-GM gives

    E >= exp(-alpha x-beta),   E >= exp(-t).

The other off-diagonal assignments number k^2-k+d-d^2. Subtracting the uniform normalized count yields a difference at least

    d [x + d(E-exp(-t)) - (1-exp(-t))].

As d>=2, it is sufficient that x+2E >= 1+exp(-t). If x>=1-exp(-t), this follows immediately from E>=exp(-t). Otherwise it suffices to prove

    x + 2 exp(-alpha x-beta) >= 1+exp(-t),
    0 <= x <= 1-exp(-t).                       (1)

## Uniform upper bound for the threshold

Fix epsilon>0. Consider every integer k >= (1+epsilon) sqrt(n/(4 ln 2)). As n tends to infinity, uniformly over these k,

    alpha -> 1,
    beta = -(n/4) ln(1-(k-1)^(-2))
         <= ln 2/(1+epsilon)^2 + o(1).

Choose beta0 strictly between ln 2/(1+epsilon)^2 and ln 2, and eta>0 with beta0+eta<ln 2. For all sufficiently large n we have beta<=beta0 and alpha<=1+eta. As x<=1 in (1), its left side is at least x+2 exp(-x-beta0-eta). Its minimum for x>=0 is 1+ln 2-beta0-eta (the stationary point is x=ln 2-beta0-eta>0). Choose a constant T large enough that exp(-T)<ln 2-beta0-eta. This proves (1) whenever t>=T.

For k>=6n we may use the general elementary broken-circuit estimate proved in our companion orbit-saturation manuscript (the labeled inequality applies for k>=3m, with m=2n). Alternatively, the classical eventual equality bound k>=m suffices. For the remaining k<6n, t=nh>=n/(k-1)>1/6. On t in [1/6,T] we have beta=t(h-ell)/(4h)->0 uniformly, as well as alpha->1 uniformly. The limiting difference in (1) is

    x+2 exp(-x)-1-exp(-t)
      = (1-x-exp(-t)) + 2(exp(-x)-(1-x)).

On the compact domain 1/6<=t<=T, 0<=x<=1-exp(-t), both terms are nonnegative and their sum is strictly positive: for x>0 the second is positive, while at x=0 the first is positive. Its minimum is consequently positive. Uniform convergence proves (1) throughout this range for sufficiently large n. This establishes P_l(K_{2,n},k)=P(K_{2,n},k) simultaneously for every k >= ceil((1+epsilon)sqrt(n/(4 ln 2))). No monotonicity of equality in k was assumed.

## Matching lower constant

Fix 0<epsilon<1 and let k=floor((1-epsilon)sqrt(n/(4 ln 2))). For large n, k>=3. Use the source's four-list construction: center lists share k-2 common colors, and their exclusive sets are {a1,a2},{b1,b2}. Each leaf list is C union {a_i,b_j}; use each of the four types n/4+O(1) times. Put lambda=n/(k-1)^2, so lambda -> 4 ln 2/(1-epsilon)^2.

The k-2 common diagonals contribute exactly k-2 after normalization. Each of the four exclusive ordered pairs has both colors present n/4+O(1) times and both absent n/4+O(1) times; at other leaves exactly one is present. Its normalized product is

    (1-(k-1)^(-2))^(n/4) exp(O(1/k)) -> exp(-lambda_limit/4).

The remaining off-diagonal common-common products are rho^n, and the common-exclusive products are rho^{n/2+O(1)}. Their sum tends to zero, since there are at most k^2 such pairs and n/k is of order sqrt(n). The uniform normalized count is k+o(1) by the same estimate. The normalized difference thus tends to -2+4 exp(-lambda_limit/4)<0. Consequently tau(K_{2,n})>k. Letting epsilon decrease to zero, the lower and upper bounds give the stated limit.

## Review checklist

- Check source conjecture numbering and the prior lower construction attribution.
- Check the exact leaf compression and assignment partition, especially d=0,1.
- Check the sign of h-ell, the uniform AM-GM lower bound independent of d, and the compact-domain strict positivity.
- Check that the threshold upper bound covers all integers above the threshold, including k linear or larger in n.
- Independently assess current priority. This candidate settles the conjecture analytically but is not yet a verified solution.
