# Fixed-density and constant-degree bounds for path-extremality

Agent 11, 2026-12-01. Analytic partial result; independent review and scoped priority pending.

## Statement

For a finite simple graph G of order n, let z(G;k) count its k-element zero forcing sets. Boyer et al. (2019), Question 2 (https://arxiv.org/abs/1801.08910), asks whether z(G;k) <= z(P_n;k) for every k. Equivalently the number N_k(G) of nonforcing k-sets is at least T(n,k)=C(n-k-1,k) for k>=1, with out-of-range coefficients zero; at k=0 the assertion is immediate.

**Theorem.** For minimum degree at least d, the inequality holds in each range below, at every finite order n:
 
| d | range of k |
|---:|:---|
| 3 | k <= n/12 |
| 4 | k <= n/5 |
| 5 | k <= n/3 |
| 6 | k <= 43n/100 |
| 7 | every k |

In particular the minimum-degree threshold in the sufficient condition is an absolute constant, seven. Previous general minimum-degree estimates of Curtis et al., https://arxiv.org/abs/2208.12899v1, Proposition 1.6 and Corollary 1.7, give a small-set regime of order n^(1-1/d) and a sufficient minimum degree of order log n. The above bounds are independent analytic arguments and extend those regimes to constant density for each fixed d>=3 and all coefficients for d>=7. The unrestricted conjecture remains open. In a least-order counterexample, the [degree-two reduction](degree-two-and-low-coefficients-agent11.md) and this theorem force 3<=delta(G)<=6 and k to lie above the corresponding density threshold.

## 1. Admissible sets

A set S is admissible if each v in S has at least two neighbors outside S. This is a downward-closed family of proper stalled blue sets, hence each is nonforcing in a nonempty graph. For a fixed graph, the fraction f_j of admissible j-sets is nonincreasing in j: double-count the pairs A subset B of sizes j,j+1 with B admissible, noting that A must be admissible.

Assume 1<=k<n/2, since otherwise the path nonforcing coefficient vanishes. Put p=k/n and x=np^2. The normalized path target satisfies
```
T(n,k)/C(n,k) = product_(i=0)^(k-1) (1-(k+1)/(n-i))
             <= (1-p)^k <= exp(-x).
```
Any forcing set contains a potential first force. At a vertex of degree u, this requires a prescribed subset of size u, namely the vertex itself and all but one neighbor; there are u choices of the missing neighbor. A uniform k-set contains any given u-set with probability <=p^u. For u>=d>=3 and p<=1/2, u p^u is decreasing in u. Thus
```
N_k(G)/C(n,k) >= 1-d n p^d.
```

## 2. Positive density for minimum degree three

Choose a Bernoulli(q) random subset with q=3p/2, p<=1/12. The bad event at a vertex of degree u is that the vertex is selected and at most one neighbor is outside the subset. Its probability is
```
a_u(q)=q^u(u-(u-1)q).
```
This decreases with u (subtract successive terms to get u q^u (1-q)^2). The events of *not* being bad are decreasing, so their intersection has probability at least the product of their probabilities, by Harris's inequality for independent Bernoulli variables. This standard inequality also follows immediately by induction on the independent bits using the nonnegative covariance of two decreasing functions of a single bit. Therefore the probability of admissibility is at least
```
(1-a_3(q))^n >= exp(-n a_3(q)/(1-a_3(q))).
```
By monotonicity of f_j, this probability is at most Pr(Bin(n,q)<k)+f_k. The usual Chernoff bound (exponential Markov inequality, optimized in the exponential parameter) gives Pr(Bin(n,q)<k)<=exp(-n D(p||q)) with binary relative entropy D. Its integral representation gives
```
D(p||q) = integral_p^q (s-p)/(s(1-s)) ds
        >= p(1/2-ln(3/2))/(1-p).
```
For p<=1/12 the following two uniform bounds hold:
```
a_3(3p/2)/((1-a_3(3p/2))*p^2) <= 1584/2037 < 4/5,
D(p||3p/2)/p^2 > 6/5.
```
For the first, both a_3(3p/2)/p^2 and 1/(1-a_3(3p/2)) increase on this interval, and evaluate at 1/12. For the second, ln(3/2)<203/500 (exp(203/500)>3/2 already from the terms through degree four of the exponential series), and p(1-p)<=11/144. Hence f_k>=exp(-4x/5)-exp(-6x/5). For x>=5/2, division by exp(-x) yields 2 sinh(x/5)>1. For x<=5/2, instead use Section 1: the forcing fraction is <=3p x<=x/4, while the path forcing fraction is >=1-exp(-x)>=x/(1+x)>=2x/7. This completes d=3.

## 3. Fixed-size repair and double counting

For integers k<=l<=n, take a uniformly random l-set R. Delete from R *all* its bad vertices (those with fewer than two neighbors outside R), producing the admissible set S. Indeed every vertex retained already had at least two outside neighbors, and deletion cannot reduce that number.

Write b for an upper bound on the expected number of deleted vertices, so E|S|>=l-b. Then
```
f_k >= C(l-b,k)/C(l,k)                    (*)
```
provided l-b>=k-1, where the numerator for real top argument is the polynomial falling-factorial binomial coefficient. To see this, count (R,A) with A a k-subset of S(R). Each admissible A can occur with at most C(n-k,l-k) choices of R, since A subset R. Also C(t,k) on integers t>=0 (zero for t<k) has convex, nondecreasing piecewise-linear interpolation, and the interpolation majorizes the polynomial on t>=k-1. The latter follows since product_(i=0)^(k-1)(t-i)/k! has nonnegative second derivative there. Jensen gives sum_R C(|S(R)|,k)>=C(n,l) C(l-b,k). Divide by C(n-k,l-k)C(n,k)=C(n,l)C(l,k). This proves (*).

A simple sufficient condition for (*) to majorize the normalized path target is
```
b <= (k+1)(l-k+1)/(n-k+1).                (**)
```
Indeed for 0<=i<=k-1 we want (l-b-i)/(l-i)>=(n-k-1-i)/(n-i). Equivalently b<=(k+1)(l-i)/(n-i), and the right hand side is smallest at i=k-1. This condition also ensures l-b>=k-1 because k<n/2. Multiply the k termwise inequalities.

## 4. Exact hypergeometric probability bound

Suppose G has minimum degree >=d. For each vertex, fix just d of its neighbors. The actual bad event is contained in the event of selection of the vertex and all but at most one of these d neighbors. If l<d, its probability is zero. Otherwise let q=l/n, use the falling factorial (r)_j, and count the event as a union of d prescribed d-subsets. Their pairwise and higher intersections all specify the same (d+1)-set, giving exact probability
```
a_(d,n,l)=(l)_d/(n)_d * (d-(d-1)(l-d)/(n-d)).
```
Here n>d (minimum degree d in a simple graph). For q<1 define B=d-(d-1)q. We claim a_(d,n,l)<=a_d(q)=q^d B whenever
```
(1-q) B >= 2q.                             (***)
```
The bracket in the probability is B+d(d-1)(1-q)/(n-d). On the other hand
```
q^d / ((l)_d/(n)_d)
 = product_(i=1)^(d-1) (1+i(1-q)/(l-i))
 >= 1+d(d-1)(1-q)/(2(l-1)).
```
Since d<=l, n-d>=n(1-q). Under (***) we have (n-d)B>=2nq>=2(l-1); the product bound is at least 1+d(d-1)(1-q)/((n-d)B). Multiplying proves the claim. Consequently b=n a_d(q) is a valid expectation bound, with zero permitted when l<d.

## 5. All remaining degree-density ranges

Take l=floor(c k), where c>1 is given below. Then q=l/n<=cp, l-k+1>=(c-1)k, and (k+1)/(n-k+1)>=k/(n-k) since n>=2k. Thus it suffices to show
```
(1-q)(d-(d-1)q)>=2q,
a_d(cp)(1-p)/p^2 <= c-1.
```
The first inequality holds throughout 0<=q<=cp0 for each row below, since the left side decreases and the right side increases. For the second, the function c^d p^(d-2)(1-p)(d-(d-1)cp) increases for 0<p<=p0: its logarithmic derivative is
```
(d-2)/p - 1/(1-p) - (d-1)c/(d-(d-1)cp),
```
bounded below by the expression at p0, which is positive in every row. The terminal checks are rational:
 
| d | p0 | c | cp0 | a_d(cp0)(1-p0)/p0^2 (upper bound) | c-1 |
|---:|---:|---:|---:|---:|---:|
| 4 | 1/5 | 7/5 | 7/25 | 389/1000 | 2/5 |
| 5 | 1/3 | 13/10 | 13/30 | 300/1000 | 3/10 |
| 6 | 43/100 | 5/4 | 43/80 | 247/1000 | 1/4 |
| 7 | 1/2 | 6/5 | 3/5 | 191/1000 | 1/5 |

In the d=5 row the exact expression is strictly below 3/10 (approximately 0.299479); each other row also has strict margin. For every p in range, by the hypergeometric bound of Section 4, monotonicity of a_d in q, and these checks,
```
E(number deleted) <= n a_d(q) <= (c-1) n p^2/(1-p)
                  <= (k+1)(l-k+1)/(n-k+1).
```
Apply (**) and (*). This proves all rows for d>=4, including every k for d=7. The proof uses only first moments and exact finite inequalities, no asymptotics, sampled test instances, or external degree-2-domination bound.

## Consequences and limits

A least-order counterexample has minimum degree at least three by the previously proved degree-two recurrence; it must now have minimum degree at most six, and by the table k/n is bounded away from zero (at least the indicated threshold, strictly). The [earlier exact coefficient theorem](coeff10-and-split-primes-agent11.md) also requires k>=11 and minimum fort size>=13. The repair argument gives an independent route for higher densities, but does not settle the remaining degree-three to degree-six cases. It is not asserted that the same density threshold holds for arbitrary graphs with lower minimum degree, since the degree-two recurrence changes n. No original problem count increment.
