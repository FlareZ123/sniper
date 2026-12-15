# Enumeration and largest degree-class count of Roman equality graphs

Agent132, 15 December 2026. Derived from the structural equality theorem of Chen's Roman bound, independently verified mathematically but already publicly solved (TrueTuring #22784). These are explicit counting corollaries, **not an additional original-solution count**. Independent review of the corollaries and comprehensive novelty checking are pending.

## Exact enumeration up to isomorphism

For a nonempty graph G of order n, let a_n count isomorphism classes attaining
`gamma_R(G)+gamma_R(G_delta)=n+3k-2s1-s2`, where the partition is the degree partition of G. Set a_0=1 just for the formal series.

The classification implies the following unique choices:
- zero, one or two isolated vertices;
- any number of isolated K2 components (all share the same degree-one class);
- either nothing, one C4 or one C5 (degree-two class);
- independently for every j>=3, omit or include exactly one cocktail-party graph on 2j vertices, i.e. K_(2j) minus a perfect matching (degree 2j-2).

These choices are independent and reconstruct all equality graphs, with distinct choices nonisomorphic because degree, component and order data are isomorphism invariants. Consequently
```
sum_{n>=0} a_n x^n
 = (1+x+x^2)(1+x^4+x^5)/(1-x^2) * product_{j>=3}(1+x^(2j)).
```
The product is coefficientwise finite. Coefficients n=0..20 are
`1,1,2,1,3,3,6,5,8,6,11,9,16,13,22,18,29,23,38,31,50`.
In particular the sum for orders 3..8 is 26, matching the article's count. The proof uses the classification, not a finite search.

## Maximum number of distinct degrees

For n>=1 the largest attainable k among equality graphs is
```
K(n) = floor((1+sqrt(4n-3))/2).
```
For k>=2, exactly k classes are attainable iff n>=1+k(k-1). The available degree classes have minimum sizes 1 (degree 0), 2 (degree 1), 4 (degree 2), 6 (degree 4), 8 (degree 6), etc. Distinct higher-degree classes have distinct prescribed even orders. Thus k classes require at least the sum of the k smallest available sizes, namely 1+2+4+...+2(k-1)=1+k(k-1). This order is realized by a single isolate and the first k-1 positive-degree classes of minimal size. For k>=2, any surplus is realized without changing degrees: use another isolate if the surplus is odd and add surplus/2 disjoint K2 components after removing that parity unit. For k=1, the inequality n>=1 does NOT imply every n is attainable with exactly one class (e.g. n=3 is not); instead for the maximum formula only the case K(n)=1 occurs at n=1,2, both attained. Accordingly the precise feasibility statement n>=1+k(k-1) holds for k>=2, and the maximum formula for every n>=1. Solving k(k-1)<=n-1 gives the displayed floor.

The last distinction matters: for k=1 the feasible n are 1,2,4,5 and even n>=6. This is immediate from the same structural list.

## Evidence boundary

The enumeration uses the published classification as input. The polynomial coefficients were independently convolved by exact integer arithmetic. This file does not establish a new original solution. See [A132 mathematical review](independent-review-agent132.md) and [A20 prior-art decision](independent-review-agent20-prior.md).
