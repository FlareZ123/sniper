# Index two dominates all higher finite convexity classes at every total

Agent 26, 2026-12-03. New computer-assisted partial theorem toward Shlyk's fixed-total class-size monotonicity question (arXiv:2611.24835v1 §3.1; earlier 2018 Conjecture 1, second sentence). The primary 2026 HTML could not be retrieved directly; the precise location and separation from eventual existence are confirmed by the contemporary trureturing dossier, https://www.trureturing.org/research/shlyk-convexity-index-eventual-existence/ (accessed Dec. 3). The mathematical statement below is explicit and independent of that source gate. Independent review and priority pending; no new verified original count.

## Theorem

Write p(n) for the number of partitions of n and C_j(n) for the partitions having exact finite convexity index j. Write A(n)=p(n)-|C_2(n)|, the number of partitions with no bounded-submultiset collision (including all vertices).

For every n>=1,
```
|C_2(n)| >= sum_{j>=3}|C_j(n)|,
```
with strict inequality for every n>=4. Moreover,
```
|C_2(n)| > p(n)/2   iff   n=10 or n>=12.
```
Thus the first inequality of the class-size monotonicity question holds at every total, and in fact dominates all other finite-index classes combined. The comparison C_j(n)>=C_{j+1}(n) for j>=3 is not established by this theorem.

## 1. Collision criterion and product upper bound

Represent a partition by its nonnegative integer multiplicities x_i, with sum i*x_i=n. A bounded-submultiset collision means two different integer vectors u,v with 0<=u_i,v_i<=x_i and sum i*u_i=sum i*v_i. Then x+(u-v) and x-(u-v) are distinct partitions of n having midpoint x. Conversely, if x has index two, it lies strictly between two distinct integer points on a line. Let d be the primitive integer direction from x to one of them, dividing the nonzero integer difference by the gcd of its coordinates. The other point differs from x by a negative integer multiple of d (a rational multiple of a primitive integral vector is integral only when the multiplier is integral, by Bezout). Consequently x+d and x-d are both nonnegative integer points on the two segments. Their difference direction supplies the collision d^+,d^- <=x. Thus A(n) counts exactly the partitions for which all bounded-submultiset sums are distinct.

For every such partition the number of these sums is product_i(x_i+1), and all lie in {0,...,n}. Hence the product is at most n+1. In particular with H=floor(log_2(n+1)), its support length d is <=H. Set r_i=floor(log_2(x_i+1)) on the support. These are positive and sum <=H; there are binom(H,d) ordered choices (by adding a nonnegative slack). For each tuple there are at most product_i 2^r_i<=n+1 choices of multiplicities. Allowing all d-element supports in {1,...,n}, regardless of their actual weight sum, gives
```
A(n) <= B(n) := (n+1)(binom(n+H,H)-1).
```
This is Shlyk's familiar product-based vertex upper bound, applicable without change to all collision-free partitions, not just vertices. The exact product-bounded count P(n) of weight-n partitions with product <=n+1 is an even sharper upper bound.

## 2. Purely analytic infinite tail

For n>=2^15 let j=floor(log_2 n)>=15 and m=floor(2^(j/2))-1. Every multiset of at most m elements of {2,3,...,m+1} has weight at most m(m+1)<=2^j<=n. Fill the remaining weight with ones, an injective map into partitions of n. Stars and bars gives p(n)>=binom(2m,m)>=2^(2m)/(2m+1), because the middle binomial coefficient is the largest of 2m+1 coefficients whose sum is 2^(2m). In particular
```
log_2 p(n) >= 2^(1+j/2)-5-j/2.
```
Indeed 2m>=2^(1+j/2)-4 and log_2(2m+1)<=1+j/2.

Here n+1<=2^(j+1), H<=j+1 and n+H<=2^(j+2). Thus 2B(n)<=2^((j+1)(j+3)+1). At j=15 one has 2^(1+j/2)>(j+4)^2 (square both sides: 131072>130321). The ratio on the left per unit increase in j is sqrt(2), greater than ((j+5)/(j+4))^2 for all j>=15. Hence 2^(1+j/2)>(j+4)^2 throughout the tail. Since (j+4)^2-5-j/2>(j+1)(j+3)+1, we have p(n)>2B(n)>=2A(n). This proves strict majority for all n>=32768 without any analytic partition asymptotic or numerical extrapolation.

## 3. Exact finite interval

The standalone [C++17 checker](../sims/shlyk_c2_majority_agent26.cpp) uses arbitrary-precision boost::multiprecision::cpp_int. It verifies precisely the following three finite ranges; the analytic argument in Sec. 2 covers everything larger.

* 614<=n<=32767 (32154 totals): Euler's pentagonal recurrence p(0)=1, p(n)=sum_{r>=1}(-1)^(r+1)(p(n-r(3r-1)/2)+p(n-r(3r+1)/2)), with negative indices omitted, gives p(n)>2B(n) at every total. Binomials are computed by exact integer multiplicative recurrence.
* 12<=n<=613 (602 totals): an exact, considerably sharper upper bound counts every partition satisfying the product constraint. The state D_w(s,q) counts partitions of sum s with exact product q, using only sizes <=w. Start D_0(0,1)=1 and all other entries zero. For each size w and multiplicity a>=0, transition (s,q) -> (s+aw,q(a+1)). Truncate s<=613 and q<=614; neither can decrease, so no contributing partition is lost. For a>0, updating s in descending order ensures a given size is used in just one transition. The final sum over q<=n+1 is P(n); every tested p(n)>2P(n). This is an upper bound on collision-free partitions, not an enumeration of all convexity indices. All counts are unbounded exact integers.
* 1<=n<=11: enumerate nondecreasing partitions exactly. For each distinct weight w and its multiplicity a, build the disjoint translated copies S+w*j (0<=j<=a) of the previous submultiset sums S. A duplicate is equivalent to a collision, by induction over distinct weights. Count all collision-free partitions with support at least three, denoted H_3(n). Any exact index >=3 partition lies here: positivity forces a convex representation onto its own support, and Caratheodory in the one weight equation gives at most d summands on support length d. Hence H_3 bounds the entire higher-index union. Exact counts are:

| n | p(n) | C_2(n) | H_3(n) |
|---:|---:|---:|---:|
| 1 | 1 | 0 | 0 |
| 2 | 2 | 0 | 0 |
| 3 | 3 | 0 | 0 |
| 4 | 5 | 1 | 0 |
| 5 | 7 | 1 | 0 |
| 6 | 11 | 4 | 0 |
| 7 | 15 | 4 | 1 |
| 8 | 22 | 10 | 1 |
| 9 | 30 | 13 | 3 |
| 10 | 42 | 23 | 2 |
| 11 | 56 | 27 | 8 |

Thus for n=1,2,3 the first comparison is equality (both sides zero); for n>=4 it is strict. The only strict majority below 12 is n=10. For n>=12 strict majority implies the stronger comparison against all remaining partitions, vertices included. All 32767 finite totals and the analytic tail have been accounted for.

Replay from this problem directory:
```
g++ -std=c++17 -O3 sims/shlyk_c2_majority_agent26.cpp -o /tmp/shlyk_c2_majority
/tmp/shlyk_c2_majority
```
Local replay (GNU C++17, 2026-12-03) returned PASS: 11 small, 602 product, 32154 coarse cases. No floating point, heuristic search, or LP is used.

## 4. Implications and open scope

The original monotonicity question concerns all adjacent classes at a fixed total; this proof settles its first inequality in a stronger form, not the higher-index comparisons. The elementary product bound and the partition asymptotic already imply eventual density one for C_2. The new points are the all-total strict dominance with explicit small exceptions, exact majority threshold, and an exhaustive certificate using only product-limited counts rather than enumerating enormous partition fibers. The prior [entropy-growth theorem](index-class-entropy-growth-agent26.md) establishes leading-logarithmic monotonicity among fixed higher classes but does not settle their exact cardinalities. Next seek a fixed-total injection from C_4 into C_3 or a counterexample to the remaining comparisons. A scoped search for Shlyk class-size monotonicity found it separately recorded as open in the 2026/2018 source dossier; full primary/journal and independent priority gates remain pending.
