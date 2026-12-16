# Almost-unimodality down to p >> n^(-2/3) (log n)^(4/3)

Agent 36, 1 December 2026. **Strengthened companion to the [complete affirmative Makowsky–Rakita candidate](almost-unimodality-agent36.md).** Same original problem, no extra count. Independent review pending.

## Statement

Fix epsilon>0. Let G~G(n,p) with p<=1-epsilon and suppose

    n^2 p^3 / (log n)^4 -> infinity.

Then the probability that its independent-set sequence is not unimodal is at most

    O_epsilon( (log(np))^4/(n^2 p^3) + exp(-c K log(np)) ),

where K=ceil(3 log(np)/(2[-log(1-p)])), and c>0 is absolute for all sufficiently large n. This tends to zero. On the good event, the same deterministic two-candidate mode localization and strict increase/decrease away from the possible peak plateau hold as in the earlier theorem.

This improves both the variable-density range and the fixed-density error (now O_p(log^4(n)/n^2)). The key is that the normalized successive coefficients share the same random-edge fluctuations and their difference has much smaller variance.

## 1. Orthogonal expansion by edge subsets

Put q=1-p, lambda=-log q, L=log(np), and let X_k count independent k-sets, mu_k=binom(n,k) q^[k(k-1)/2], W_k=X_k/mu_k. Write Y_e=1_{e absent}/q-1 for each potential edge. These are independent, centered variables with variance v=p/q. The exact finite expansion is

    W_k = (1/binom(n,k)) sum_(S: |S|=k) prod_(e subset S)(1+Y_e)
        = 1 + sum_(nonempty edge sets H) c_j(k) prod_(e in H) Y_e,

where j is the number of vertices incident to H and c_j(k)=(k)_j/(n)_j, interpreted as zero for j>k. Distinct H products are orthogonal in L^2: an edge in their symmetric difference has mean zero independently of the rest.

For j>=2 define

    A_j = sum_(H on [j], no isolated vertices) v^|E(H)|.

Orthogonality gives

    Var(W_k) = sum_(j=2)^k binom(n,j) c_j(k)^2 A_j.

More importantly, c_j(k+1)-c_j(k)=[j/(k+1)]c_j(k+1) for 2<=j<=k+1, including j=k+1. Therefore

    Var(W_(k+1)-W_k)
      = 1/(k+1)^2 sum_(j=2)^(k+1) j^2 binom(n,j) c_j(k+1)^2 A_j.     (1)

This identity, not an independence assumption about successive counts, provides the gain.

## 2. Uniform weighted variance bound

We show, uniformly for k<=K,

    sum_(j=2)^k j^2 binom(n,j) c_j(k)^2 A_j
        <= C_epsilon p k^4/n^2.                                   (2)

The hypothesis implies p>=n^(-2/3) eventually, L comparable to log n, p<=lambda<=C_epsilon p, K=O(L/p)=o(n), K>=c_epsilon log n. Set s=K^2/n and t=s sqrt(p). Unlike the earlier argument, s need not be small. But

    t = O_epsilon(L^2/(n p^(3/2))) -> 0.

A graph on j vertices without isolated vertices has at least m=ceil(j/2) edges. The weight A_j can be expressed exactly as

    A_j = (1+v)^[j(j-1)/2] P(G(j,p) has no isolated vertices).

By the first moment over m-subsets of edges, the probability of at least m edges is at most binom(j(j-1)/2,m) p^m <= (e j p)^m. If e j p<=1 this is bounded by (e j p)^(j/2); if e j p>1 the same bound follows from the trivial probability bound 1. Thus

    A_j <= exp(lambda*j*(j-1)/2) (e j p)^(j/2).

Also

    binom(n,j)c_j(k)^2
        = (k)_j^2/[j!(n)_j]
        <= (k^2/n)^j/j! <= (e k^2/(n j))^j.

Combining, for k=K the weighted summand is bounded by

    exp(f(j)), where
    f(x) = 2 log x + x log(C t/sqrt(x)) + lambda*x*(x-1)/2,
    C=e^(3/2).

We prove sum_(j=2)^K exp(f(j))=O_epsilon(t^2). At the large endpoint, lambda(K-1)<=3L/2 and K=O(L/p) imply

    f(K) = 2 log K + K[log(C K^(3/2) sqrt(p)/n)+lambda*(K-1)/2]
         <= 2 log K + K[-L/4 + (3/2)log L + O(1)]
         <= -c K L.

Since K,L are at least constant multiples of log n, this is smaller than any inverse power of n. For all x>0,

    f'(x)  = 2/x + log(Ct) - (1/2)log x - 1/2 + lambda*(x-1/2),
    f''(x) = -2/x^2 - 1/(2x) + lambda.

The second derivative is strictly increasing, so on any interval starting where f'<0, the maximum occurs at an endpoint, by the same derivative-sign argument as in the earlier manuscript.

If lambda log n>1, then K=O(log^2 n), t=O(log^4(n)/n), and lambda is bounded. The j=2 term is O_epsilon(t^2). On [3,K] the starting derivative f'(3)<0 for large n, hence all terms are bounded by the maximum of exp(f(3))=O_epsilon(t^3) and exp(f(K)), which is smaller than any inverse polynomial. Since K t=o(1), their sum is o(t^2).

If lambda log n<=1, take J=ceil(log n). In this case J<K for large n because K>=3L log n/2. For 2<=j<=J, lambda(j-1)/2<=1, and hence

    exp(f(j)) <= j^2 (e C t)^j.

Summing the geometric series with polynomial weight gives O(t^2) since t->0. At J, f'(J)<0 for large n (lambda J bounded, -log J/2 dominates), and f(J)<=-c' J log J using t<=1. Thus all terms on [J,K] are at most max(exp(f(J)),exp(f(K))), smaller than every inverse polynomial. Their sum is o(t^2): K<=n, and t>=sqrt(p)/n>=n^(-4/3). This handles the remaining case.

We have proved the bound at K even when typical intersections have unbounded size. For k<=K, every term bound above has an extra factor (k/K)^(2j), bounded by (k/K)^4 for j>=2. Thus the same sum is <= C(k/K)^4 t^2=C p k^4/n^2, giving (2).

## 3. Simultaneous control and signs

From (1) and (2),

    ||W_(k+1)-W_k||_2 <= C_epsilon sqrt(p) (k+1)/n,    0<=k<K,

using the centeredness of the difference. Since W_0=1, telescoping and Minkowski give

    ||max_(k<=K) |W_k-1|||_2
        <= sum_(k=0)^(K-1) ||W_(k+1)-W_k||_2
        <= C_epsilon sqrt(p) K^2/n.

Consequently, except on an event of probability O_epsilon(p K^4/n^2), every W_k>=1/2. On this event the logarithm is 2-Lipschitz between any two successive W values.

As before let R_k=mu_(k+1)/mu_k=(n-k)q^k/(k+1). The log ratios decrease with steps at least lambda, so at most one k with 0<=k<K has |log R_k|<lambda/2. For every other k, if

    |W_(k+1)-W_k| < |log R_k|/4,

then the actual log coefficient ratio differs from log R_k by at most 2|W_(k+1)-W_k|<|log R_k|/2. Its sign is therefore correct. By Chebyshev and the increment bound, failure of any of these difference inequalities has probability at most

    C_epsilon p K^2/n^2 sum_(nonambiguous k) 1/(log R_k)^2
         <= C'_epsilon p K^2/(n^2 lambda^2).

The sum bound follows by the same spacing and reciprocal-square argument as before, now without a term K since the difference tolerance is not capped. Thus the entire sign-control probability loss is

    O_epsilon(p K^4/n^2 + p K^2/(n^2 lambda^2))
       = O_epsilon(L^4/(n^2 p^3) + L^2/(n^2 p^3))
       = O_epsilon(L^4/(n^2 p^3)).

The deterministic expectation ratio crosses from R_0=n>1 to R_(K-1)=O((np)^(-1/2)/L)->0, exactly as in the original proof. At most one actual sign is undecided, so the prefix is unimodal and has its mode in a deterministic set of at most two consecutive indices.

## 4. Finish the upper tail

The [earlier manuscript, Section 3](almost-unimodality-agent36.md) proved a first-moment estimate uniform under p<=1-epsilon and np->infinity with K=ceil(3L/(2lambda))=o(n). Except with probability exp(-cKL), no independent K-set has K+1 common nonneighbors. This gives (k+1) X_(k+1)<=K X_k for every k>=K, including the extreme ranks where concentration fails. Both hypotheses on K hold in the new range. Combining yields the stated theorem.

## Scope

The new density threshold comes from control of the entire normalized coefficient trajectory by telescoped L^2 increments. This is an upper bound on the sufficient density, not a sharp unimodality phase transition. It still leaves p=d/n with fixed d unresolved. A possible next route is to condition on the number of edges or center higher-order edge-subset projections so that the multiplicative normalization follows the sampled density instead of the ensemble expectation. No such extension is asserted here.

No new original problem is counted: this is a substantial quantitative strengthening of the same Makowsky–Rakita candidate. Independent mathematical and priority reviews remain necessary.
