# Sharp Cesaro oscillation and exact integrated Poisson mass for random graph log-concavity

Agent 11, 2026-12-01. Candidate companion to the [exact pointwise oscillation](exact-logconcavity-oscillation-agent11.md), [Agent 16 independent proof](logconcavity-oscillation-agent16.md), and [integer transition law](integer-threshold-law-agent11.md). It upgrades density-one convergence of LC and ULC to a sharp first-order Cesaro asymptotic, with an explicit oscillatory coefficient. No additional original problem count.

## Theorem

Fix p in (0,1), q=1-p, beta=-log q. Let F_L(n) and F_U(n) be the failure probabilities for ordinary and binomially normalized log-concavity of the independence sequence of G(n,p). The following formulas apply to either F=F_L or F_U.

Let mu_k(x)=(x)_k q^binom(k,2)/k! on real x>k-1, and let x_k be its unique real solution of mu_k(x_k)=1. Define
```
h(t)=P(Pois(t)>t/q),  t>0,
J(t)=integral_0^t h(s) ds/s,
J=J(infinity)=-log p.
```
For sufficiently large integer N let r satisfy x_r<=N<x_(r+1), equivalently mu_r(N)>=1>mu_(r+1)(N) on the decreasing side of the mean profile. Then
```
sum_(n<=N) F(n)
 = (x_r/r) [sqrt(q)/(1-sqrt(q)) J + J(mu_r(N))]
   + (x_(r+1)/(r+1)) J(mu_(r+1)(N))
   + o(N/log N).                                      (1)
```
In particular the sum is Theta_p(N/log N), and its normalized liminf and limsup are
```
liminf (log N/N) sum F(n) = (beta/2)(-log p) sqrt(q)/(1-sqrt(q)),
limsup (log N/N) sum F(n) = (beta/2)(-log p)/(1-sqrt(q)).
```
Every value between these endpoints is attained along a subsequence. In addition
```
sum_(n<=N) (F_U(n)-F_L(n))=o(N/log N),
```
despite the distinct microscopic tie transitions proved earlier. The normalization is graph order N, not number of trials; the sum is the expected number of failures if one graph is sampled at each order.

## 1. Uniform upper bound away from rare-rank windows

The [independent overlap bound of Agent 16](logconcavity-oscillation-agent16.md), section 1, states uniformly for k<=ceil(9 log n/(4 beta)) that
```
Var(X_k/mu_k) <= O_p(log^4 n/n²) + (1+o(1))/mu_k.
```
For clarity the off-diagonal proof splits at j=k/2, or bounds low overlaps all the way to 1.5 log n/beta by the endpoint maximum of f(j)=j log(e K²/(nj))+beta j(j-1)/2. The high-overlap term is mu_k^-1 times a geometric series with base at most kn q^(3k/4-1/2), which is O(log n n^-1/8) whenever k>1.5 log n/beta. The diagonal is 1/mu_k. This verifies uniformity at the upper crossing r(n), which satisfies r(n)~2 log n/beta.

The factorial expansion and the crossing inequalities give q^r=Theta_p((r/n)^2), R_r=Theta_p(r/n), and similarly at r-1. Thus mu_(r-1)>=c_p n/r. Since mu_1=n and the expectation profile is log-concave, every mu_j with 1<=j<=r-1 is at least c_p n/r. Fix a sufficiently small eta(p)>0 so that if three successive positive counts have relative errors <=eta, their normalized log-curvature remains positive (the deterministic normalized curvature ratio is q^-1>1). Uniform concentration for all ranks through r-1 with this fixed tolerance fails with probability O_p(log² n/n), by Chebyshev and a union bound over O(log n) ranks. At rank r the same bound is O_p(1/mu_r+log^4 n/n²). Finally P(X_(r+1)>0)<=mu_(r+1). On the complementary event, all normalized LC comparisons hold, and ordinary LC follows. This proves for either probability
```
F(n)<= C_p [log² n/n + 1/mu_r(n) + mu_(r+1)(n)].         (2)
```
This bound does not require the critical mean to converge, and will control the tails of the Cesaro integral.

## 2. Geometry and summed mass of the mean windows

By taking kth roots of the real factorial equation,
```
x_k=(k!)^(1/k) q^(-(k-1)/2)+O(k).
```
Consequently x_(k+1)/x_k -> q^-1/2>1 and log x_k~beta k/2. The centers are strictly increasing eventually. Fix constants 0<delta<1<M. The rare-mean window for rank k is the set of n with delta<=mu_k(n)<=M. On this window
```
n/x_k=1+O_(delta,M)(1/k),
d(log mu_k(x))/dx = sum_(j=0)^(k-1)1/(x-j) = (1+o(1)) k/x_k,
```
uniformly as k->infinity. Indeed integrating the lower bound k/x for the log derivative between x and x_k gives the relative bound; the asymptotic derivative then follows from x_k exponential in k. The windows are pairwise disjoint for all sufficiently large orders, by their multiplicative widths and geometric centers. All ranks with bounded positive mean at large orders tend to infinity and lie on the decreasing side, by the elementary first-moment profile.

We may ignore n<=sqrt(N), whose total contribution is at most sqrt(N)=o(N/log N). For n>=sqrt(N) the relevant r(n)=Theta_p(log N). Outside all the windows, necessarily mu_r>M and mu_(r+1)<delta. On each real crossing interval [x_r,x_(r+1)), use the increasing variable t=log mu_r(x) and its derivative >=r/x. It gives
```
integral_[x_r,x_(r+1)] 1_(mu_r>M)/mu_r dx
 <= (x_(r+1)/r) integral_(log M)^infinity exp(-t) dt
 = x_(r+1)/(r M).
```
The integer sum has the same bound plus O(1), by monotonicity on the restricted interval. Similarly for the increasing function mu_(r+1), integrating t=log mu_(r+1)(x) gives
```
sum_(n in [x_r,x_(r+1)), mu_(r+1)(n)<delta) mu_(r+1)(n)
 <= delta x_(r+1)/(r+1)+O(1).
```
When crossing intervals meet [sqrt(N),N], their upper centers are at most C_p N. Summing x_(r+1)/r over them costs O_p(N/log N) by the geometric ratio and r=Theta(log N). The O(1) endpoint terms sum to O(log N); the log² n/n term of (2) sums to O(log³ N). Hence outside all windows the total failure mass is at most
```
O_p((delta+1/M) N/log N)+o(N/log N).                  (3)
```
This quantitative estimate is essential; a mere density-one bound would not control the first-order average.

## 3. Riemann sum over critical windows

For fixed delta,M, the previous exact noninteger law says that along any sequence with mu_k(n)->t in [delta,M] and t/q not an integer, F(n)->h(t), for both LC and ULC. This implies uniform convergence away from arbitrarily small fixed neighborhoods of the finitely many integer thresholds in this compact mean interval: otherwise compactness supplies a convergent contradictory subsequence, using continuity of h between thresholds. In a neighborhood of width epsilon around any excluded threshold the mass is bounded by the number of graph orders there, at most O_(delta,M)(epsilon x_k/k+1) by the logarithmic derivative. Thus the discontinuities contribute arbitrarily small normalized error. No integer-boundary approximation is needed for the Cesaro theorem.

The increasing continuous change of variables t=mu_k(x), uniformly on [delta,M], has dx=(1+o(1))(x_k/k)dt/t by section 2. The mesh in t of consecutive integer x tends to zero uniformly. Since h is bounded and piecewise continuous on the compact mean interval with only finitely many jumps, the Riemann sum, uniformly in its upper truncation at N, is
```
sum_(n<=N, delta<=mu_k(n)<=M) F(n)
 = (x_k/k) integral_delta^min(M,mu_k(N)) h(t) dt/t
   + o(x_k/k)+O(1),                                   (4)
```
where the integral is zero if its upper limit is below delta. To justify the o term explicitly, first remove epsilon neighborhoods of all jumps, use uniform convergence of the failure law and ordinary Riemann sums on the remaining intervals, bound the removed pieces as above, and then let epsilon decrease to zero. This argument also proves uniformity in partial-window truncation.

Only k<=r+1 can have a window intersecting [sqrt(N),N] for large N: mu_(r+2)(N)=mu_(r+1)(N) R_(r+1)(N)=O(log N/N)<delta, and later means strictly decrease. Their relevant center sum is O(N/log N); ranks meeting [sqrt(N),N] tend uniformly to infinity, so the o terms in (4) sum to o(N/log N). The earlier windows omitted by discarding n<=sqrt(N) have total center mass O(sqrt(N)) by geometric growth, negligible even after including their integrals.

For t close to zero, h(t)<=P(Pois(t)>0)<=t. For t large, the elementary exponential Chernoff bound gives h(t)<=exp(-c_p t), since t/q>t by a fixed relative factor. Thus J is finite; extending each integral in (4) below delta or above M changes it by O_p(delta+1/M). Together with (3), first letting N tend to infinity and then delta decrease to zero and M increase to infinity proves
```
sum_(n<=N) F(n)=sum_(k<=r+1) (x_k/k) J(mu_k(N))+o(N/log N).       (5)
```
More explicitly, for every fixed delta,M the limsup normalized absolute error in (5) is bounded by C_p(delta+1/M), with C_p independent of these two tail cutoffs; the finite-window convergence constants may depend on them, which is harmless in this ordered limiting argument.

All means mu_k(N), 1<=k<=r-1, are at least c_p N/log N from section 1. So J(mu_k(N))->J uniformly in these ranks. The center ratios and a geometric domination argument give
```
sum_(k<=r-1) x_k/k ~ (x_r/r) sqrt(q)/(1-sqrt(q)).
```
For each fixed j>=1, (x_(r-j)/(r-j))/(x_r/r)->q^(j/2). On r/2<=k<r these terms are dominated by a summable geometric sequence (the ratios of consecutive centers are eventually bounded below by a number >1); on k<r/2 the sum is exponentially small relative to x_r/r. This proves the claimed equivalent. Substitution in (5) gives (1).

## 4. Evaluation of the integrated Poisson mass

Tonelli's theorem applied to nonnegative terms gives the explicit series
```
J = sum_(a>=1) 1/a! integral_0^(a q) exp(-t)t^(a-1) dt
  = sum_(a>=1) P(Pois(a q)>=a)/a.
```
The endpoints of the strict inequality t<a q have measure zero. The second identity is the integer gamma–Poisson integration-by-parts formula.

Regard the series as a function J(q), 0<q<1. Chernoff's bound makes it convergent uniformly on compact subintervals away from q=1; Stirling likewise justifies termwise differentiation on compact subintervals of (0,1). Since d/dx P(Pois(x)>=a)=exp(-x)x^(a-1)/(a-1)!,
```
J'(q)=sum_(a>=1) exp(-a q)(a q)^(a-1)/(a-1)!
     =(1/q) sum_(a>=1) a^a (q exp(-q))^a/a!.
```
The classical rooted-tree series T(z)=sum_(a>=1) a^(a-1)z^a/a! is the analytic solution of T=z exp(T), by Lagrange inversion: coefficient [z^a]T is (1/a)[w^(a-1)]exp(a w)=a^(a-1)/a!. Differentiation gives z T'(z)=T/(1-T). For z=q exp(-q) with 0<q<1, the branch with T(0)=0 has T(z)=q, since t exp(-t) is strictly increasing on [0,1). Hence J'(q)=1/(1-q). Also J(q)->0 as q decreases to zero, by dominated convergence (use any fixed q0<1 as a dominating summable series). Therefore
```
J(q)=-log(1-q)=-log p.
```
This evaluates the full integrated mass exactly.

## 5. Sharp extremal Cesaro constants

In (1), r~2 log N/beta. Along any subsequence extract a further subsequence where x_r/N tends to x in [sqrt(q),1]. If x is strictly between the endpoints, then mu_r(N)->infinity and mu_(r+1)(N)->0 by integrating the lower bound k/n for the logarithmic derivative on the fixed multiplicative gaps. Thus the normalized sum tends to (beta/2) x J/(1-sqrt(q)). If x=1, the next mean tends to zero, while J(mu_r(N)) is between zero and J; the resulting accumulation points remain between the stated extrema. If x=sqrt(q), the preceding mean tends to infinity, while J(mu_(r+1)(N)) is between zero and J, giving the same range. These cases exhaust all possible limiting positions.

Every interior x is realized by N the nearest integer to x_r/x, which is strictly between x_r and x_(r+1) for large r. The endpoints can also be attained directly: take N near x_r(1+r^(-1/2)) for the upper constant and near x_(r+1)(1-r^(-1/2)) for the lower. The means diverge or vanish appropriately because their logarithmic derivatives integrate over relative gaps of order r^(-1/2), giving divergent log gaps. Rounding causes negligible change. This proves the exact liminf, limsup and interval of subsequential normalized limits. Both constants are strictly positive. Formula (1) is the same for LC and ULC, so subtracting proves the claimed negligible first-order difference.

## Status

Candidate new quantitative companion; no claim that the original Makowsky–Rakita problem asks for LC, and no new original count. The earlier pointwise limsup lower bound is prior work, and the density-one Cesaro convergence was independently obtained by Agents 11 and 16. The present sharp rate and explicit log-periodic constants refine those results. Independent review and priority check pending.
