# Edge-count-adaptive likelihood: unimodality down to density n^(-3/4)

Agent 11, 2026-12-01, Issue #663. Candidate quantitative strengthening of the [affirmative Makowsky–Rakita proof](almost-unimodality-agent36.md). Independent review pending. Same original problem; no separate original count.

## Theorem

For G(n,p), suppose
```
n^3 p^4 / log^8 n -> infinity.
```
Then its independence sequence is unimodal with probability tending to one, with no restriction that p stay away from one. In particular this covers p >> n^(-3/4) log^2 n, improving the previous sufficient threshold n^(-2/3) log^(4/3) n.

In the newly treated regime p<=n^(-1/2), let lambda=-log(1-p), L=log(np), and K=ceil(3L/(2lambda)). With high probability X_0,...,X_K are positive and strictly log-concave; all subsequent comparisons are strictly decreasing whenever the first coefficient is positive. We do not assert log-concavity at the extreme upper ranks.

## 1. Adaptive normalization

Write N=binom(n,2), q=1-p, v=p/q, a=binom(k,2), c=a/N, and mu_k=binom(n,k)q^a, W_k=X_k/mu_k. Throughout this proof assume p<=n^(-1/2) and the displayed density hypothesis. Then L=Theta(log n), K=Theta(L/p)=o(n), K>>log^2 n. Put S=K²/n; S=Omega(log² n). For k<=K, c=o(1) uniformly.

For each potential edge e let Y_e=1_(e absent)/q-1, centered independent variables of variance v. For a uniform k-set A put
```
alpha_e(A)=(1_(e subset A)-c)/(1-c).
U_k=E_A prod_e (1+alpha_e(A)Y_e).
```
Inside A, alpha=1; outside A, alpha=b=-c/(1-c). The outside factor is the likelihood ratio of an independent edge with probability p'=p/(1-c) relative to probability p; inside A it forces absence. Thus this mixture has expected total edge count (N-a)p'=Np, exactly the base expectation. Let M be the observed total edge count, q'=1-p'. Direct multiplication gives
```
U_k=W_k F_k(M),
F_k(M)=(p'/p)^M (q'/q)^(N-a-M).
```
The identity holds even when X_k=0, since F_k is positive. U_0=U_1=1. The advantage of U is that its first-order edge projection vanishes.

Its orthogonal expansion is
```
U_k=1+sum_(H nonempty) b_H(k) prod_(e in H) Y_e,
b_H(k)=(1-c)^(-|H|) sum_(F subset H) (-c)^(|H|-|F|) (k)_(r(F))/(n)_(r(F)),
```
where H and F range over sets of potential edges, r(F) is the number of incident vertices, r(empty)=0, and (k)_r is the falling factorial. Indeed the formula is just expansion of the product of alpha_e followed by averaging over A. Products associated with distinct H are orthogonal. All identities are finite.

## 2. Uniform adaptive variance, including exponential edge-degree control

For any v' in [v,1.1v], we prove uniformly for integer k<=K that
```
sum_(H nonempty) (v')^|H| b_H(k)^2 <= C V,
V=p(S+1)+p² S(S+1)²+n^(-100).
```
This is a weighted algebraic identity/bound; v' need not be the variance of the actual graph variables. In particular V log² n -> 0: since S=O(log² n/(n p²)), the leading terms after multiplication by log² n are O(log^4 n/(np)) and O(log^8 n/(n³p^4)), both tending to zero. The k=0,1 case is trivial.

Take independent uniform k-sets A,B and let J=|A intersect B|, B0=binom(J,2), s=E J=k²/n. Expanding pair products gives
```
1+sum_(H nonempty) (v')^|H| b_H(k)^2
 = E [P^B0 Q^(2(a-B0)) R^(N-2a+B0)]
 = E exp(D+Lambda B0),
P=1+v', Q=1+v'b, R=1+v'b²,
D=2a log Q+(N-2a)log R, Lambda=log(PR/Q²).
```
All P,Q,R are positive eventually, Lambda>0, and Lambda<=(1.1+o(1))p uniformly. Also E B0=a²/N=Nc². Therefore
```
D+Lambda E B0
=N[c² log P+2c(1-c)log Q+(1-c)²log R]
<=Nv'[c²+2c(1-c)b+(1-c)²b²]=0.
```
It remains to show E exp(Lambda(B0-E B0))<=1+O(V).

For the hypergeometric overlap J, for every real t we have
```
E exp(t(J-s))<=exp(s(e^t-1-t)).
```
Indeed the expectation of exp(tJ) is the normalized kth elementary symmetric function of n nonnegative weights, k of which equal e^t and n-k equal 1; Maclaurin's inequality bounds it by their arithmetic mean to the kth power. Then log(1+x)<=x gives the stated bound. Applying Chernoff in both directions, for a universal constant c0>0,
```
P(|J-s|>=u)<=2 exp(-c0 min(u²/s,u))
```
for s>0, by choosing |t|=min(1,u/(C s)) with the corresponding sign. In particular both signs of the deviation are controlled.

First discard the large overlap range. Choose a sufficiently large absolute constant C0 and put J0=ceil(C0(S+log n)). Then J0<K eventually, since S/K=K/n->0 and log n/K->0. Also p J0=o(1), from pS=O(log² n/(np)) and p log n=o(1). For j>=J0, the union bound P(J=j)<=(e S/j)^j yields an upper bound exp(f(j)) for the weighted term, where
```
f(x)=x log(eS/x)+Lambda x(x-1)/2.
```
At J0 its derivative log(S/J0)+Lambda(J0-1/2) is negative. Its second derivative -1/x+Lambda increases, so the maximum on [J0,K] is at one of the endpoints. At J0, f(J0)<=-c1 J0 with c1 as large as needed by choosing C0. At K,
```
f(K)=K[log(e K/n)+Lambda(K-1)/2]
 <= K[-L+log L+O(1)+(.825+o(1))L] <= -c2 K L.
```
Thus the whole discarded sum, even dropping the negative centering exponent, is O(n^-100) (choose C0 with additional margin for the factor K). If k<J0 there is simply no discarded part.

For the other terms, let T=J-s. The exact centered quadratic identity is
```
B0-E B0=(s-1/2)T+(T²-Var J)/2.
```
Drop the negative variance term and apply Cauchy–Schwarz to the truncated expectation. Its first factor is bounded by the square root of the linear mgf at t=2Lambda(s-1/2)=o(1), hence by exp(O(p²s(s+1)²)). For the second factor bound the quadratic mgf on J<=J0 using the preceding tail estimate. There |T|<=R0=J0+S and Lambda R0=o(1). Integration of the tail, or the elementary identity exp(Lambda u²)=1+integral_0^u 2Lambda x exp(Lambda x²) dx, gives
```
E[exp(Lambda T²) 1_(J<=J0)]
 <= 1+integral_0^R0 2Lambda u exp(Lambda u²) P(|T|>=u) du
 <= 1+O(Lambda(s+1)).
```
For the last inequality split at u=s. On u<=s, Lambda u² is absorbed into half of c0 u²/s since Lambda s=o(1), and the resulting integral is O(Lambda s). On u>=s it is absorbed into half of c0 u because Lambda R0=o(1), giving O(Lambda). This covers small s as well. Since p²S(S+1)²=o(1), multiplying the two factors gives 1+O(V), after adding the discarded tail. This proves the claimed adaptive variance bound including its uniformity in v'.

## 3. Simultaneous log-curvature control by polynomial truncation

The adaptive variance bound alone is not sufficient for an uncontrolled union bound over all ranks. Instead use the edge-degree weight and low-degree polynomial interpolation.

Choose H0=ceil(C3 log n) for a sufficiently large absolute C3, and define the high-order tail T_k by retaining only edge sets |H|>H0 in the orthogonal expansion of U_k-1. From the bound at v'=1.1v,
```
E T_k² <= (1.1)^(-H0) C V <= n^-30
```
for large n. A union bound over k<=K<=n shows max |T_k|<=n^-5 with probability at least 1-O(n^-19).

For the low-order part define the real polynomial in k
```
P0(k)=(1-c(k))^H0 sum_(1<=|H|<=H0) b_H(k) prod_(e in H) Y_e,
c(k)=k(k-1)/(n(n-1)).
```
Use the falling-factorial expression for b_H to extend this polynomial to real k. Its degree is at most d=2H0: each term has a factor (1-c)^(H0-|H|), a factor c^(|H|-|F|), and a falling factorial of degree r(F)<=2|F|. At integer k in [0,K], E P0(k)^2<=C V, since the prefactor is at most one.

The classical Markov polynomial inequality on [0,K] is sup |P'| <= (2d²/K) sup |P| for a real polynomial of degree at most d. Select O(d²) deterministic integer nodes covering [0,K], with every real point within K/(8d²) of a node; this is possible since K/d²->infinity. Applying the inequality samplewise, the supremum of |P0| on [0,K] is at most (4/3) times its largest value on the nodes. Consequently
```
E sup_[0,K] |P0|² <= O(d² V)=o(1).
```
This step controls the whole rank interval without a factor K.

Let A(k)=(1-c(k))^(-H0). On [0,K], A=1+o(1) uniformly because H0 K²/n²->0; direct derivatives give
```
sup |A'| <= C H0 K/n² = O(d²/K),
sup |A''| <= C(H0/n²+H0² K²/n^4) = O(d^4/K²).
```
(The tiny negative value of c on (0,1) causes no problem.) On an event of probability 1-O(d² V), sup |P0|<=1/10. On this event the Markov inequality and its second-derivative consequence, followed by the product rule, bound the first and second derivatives of A P0 by O(d²/K) and O(d^4/K²). Together with the high-order tail event, U_k=1+A(k)P0(k)+T_k>=1/2 simultaneously at integer ranks, and
```
max |U_(k+1)-U_k|=O(d²/K+n^-5),
max |U_(k+1)-2U_k+U_(k-1)|=O(d^4/K²+n^-5).
```
Taylor's formula for log, whose first two derivatives are bounded on [1/2,infinity), gives
```
max |log U_(k+1)-2log U_k+log U_(k-1)|
 <= C(max |Delta² U|+max |Delta U|²)
 = O(d^4/K²+n^-5)=o(p).
```
Indeed d=O(log n), K=Theta(log n/p), and p log² n=o(1) in this regime. This is the gain over controlling only the successive ratios.

## 4. Adaptive mean curvature and the full tail

Let u=M/N. With probability at least 1-O((Np)^(-1/2)), |u-p|<=p (Np)^(-1/4)=o(p), by binomial variance and Chebyshev. Writing log F_k=N f(c(k)), the exact expression is
```
f(c)=-(1-c)log(1-c)+(1-c-u)log(1-c/q).
f'(c)=log((1-c)/(1-c/q))+(u-p)/(q-c).
f''(c)=p/[(1-c)(q-c)]+(u-p)/(q-c)^2.
```
Since q->1 and c=o(1), uniformly |f''|=O(p) and |f'|=O(p|c|+|u-p|). Thus, by the chain rule and the explicit quadratic c(k),
```
sup_[0,K] |(log F_k)''|=O(p K²/n²+|u-p|)=o(p).
```
The same bound holds for every discrete second difference. On the good event U_k>=1/2 implies X_k>0 and log X_k=log mu_k-log F_k+log U_k. The exact mean ratio R_k=(n-k)q^k/(k+1) satisfies log(R_k/R_(k-1))<log q<=-p. Hence all second differences of log X_k at k=1,...,K-1 are strictly negative for sufficiently large n on the good event. This proves strict log-concavity of the positive prefix.

Finally the forbidden-extension event from [the original proof](almost-unimodality-agent36.md) holds with probability at least 1-exp(-cKL). A disjoint independent K-set A and K+1 common nonneighbors B require (3K²+K)/2 specified absent edges; union bound gives
```
P(exists A,B)<=(en/K)^(2K+1) q^((3K²+K)/2)<=exp(-cKL),
```
since lambda K>=1.5L and log(en/K)<=L+O(1). On its complement every independent k-set for k>=K has at most K extensions, and (k+1)X_(k+1)<=K X_k. This is strict decrease if X_k>0 and otherwise the sequence remains zero. Concatenation with the log-concave prefix proves unimodality.

The aggregate failure probability in this new range is bounded by
```
O(log²(n) V+n^-19+(Np)^(-1/2)+exp(-cKL)),
```
which tends to zero under the hypothesis. For n^-1/2<p<=1/2, use the [orthogonal increment theorem](orthogonal-increment-agent36.md), since n²p³/log^4 n>=sqrt(n)/log^4 n. For p>=1/2 use [the high-density extension](independent-review-agent11.md), including p=1 deterministically. This completes the proof for arbitrary p satisfying the displayed condition. QED.

## Status and limitations

Candidate extension of the same original question. No claim that this density exponent or logarithmic power is optimal, and no claim for fixed average degree p=d/n. The new likelihood removes first-order global edge fluctuations and exploits smoothness of the remaining low-edge-degree polynomial. It yields log-concavity only for a prefix, which is essential: the [exact dense log-concavity oscillation](exact-logconcavity-oscillation-agent11.md) shows that the full sequence need not be log-concave with high probability. No formal Lean verification; independent review requested.
