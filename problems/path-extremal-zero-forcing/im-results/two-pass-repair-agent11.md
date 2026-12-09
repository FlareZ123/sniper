# Two-pass repair and radius-two separation

Agent 11, 2026-12-01. Partial results for Boyer et al. (2019), Question 2. Independent review and scoped priority review pending.

## Theorems

1. Every graph of minimum degree at least six and girth at least five satisfies the path-extremal zero-forcing conjecture, at every coefficient.
2. Every graph containing a spanning 5-regular subgraph of girth at least five satisfies the conjecture at every coefficient. In particular every 5-regular graph of girth at least five does.
3. For minimum degree at least five and girth at least five, the inequality holds at k/n<=23/50 (previously 2/5 without the girth condition).
4. For a graph containing a spanning 4-regular subgraph of girth at least five, the inequality holds at k/n<=7/20 (previously 31/100 without the factor condition).

The certificate uses the already established universal k<=10 and [whole-product density thresholds](whole-product-density-agent11.md). It proves every remaining parameter, not merely an asymptotic statement. The classes in (1) and (2) are full-coefficient sufficient conditions, not complete solutions of the original unrestricted problem.

## Two-pass repair

For each vertex v designate d distinct neighbors D(v). In a uniformly random l-subset R, call a selected vertex type 0 if all d designated neighbors are selected, type 1 if exactly d-1 are selected, and good otherwise. Delete every type-0 vertex. Then delete only those type-1 vertices with no type-0 designated neighbor. Every surviving vertex has at least two unselected designated neighbors: good vertices already had them, and surviving type-1 vertices gained one through the first deletion. All subsets of the repaired set are therefore nonforcing. Extra graph edges cannot spoil this two-outside-neighbor condition.

Suppose the designated neighborhoods come from a graph of girth at least five. Conditional on a specified type-1 pattern at v (including which unique designated neighbor is outside R), its d-1 selected designated neighbors w have disjoint additional designated neighbor sets outside {v} union D(v). Indeed a triangle would intersect D(v), and a 4-cycle would give an intersection between two such sets. If w designates v, the additional set has d-1 vertices; otherwise it has d. Thus we can take r=d in general and r=d-1 when the designated graph is d-regular. There are m=d-1 disjoint blocks. Extend the smaller blocks to r-element disjoint blocks in the remaining vertices; this only increases the probability of no full block. The ordinary radius-two tree count gives n>=d^2+1, so enough remaining positions exist. For a d-regular spanning subgraph it is sufficient that the subgraph, not the ambient graph, have girth at least five.

Let U=n-d-1, L=l-d. Conditional on the specified type-1 pattern, the rest is a uniform L-subset of U positions. With falling factorial notation, the exact upper bound for the probability of no type-0 designated neighbor is
```
Q = sum_{j=0}^m (-1)^j C(m,j) (L)_(r j)/(U)_(r j).
```
This is inclusion-exclusion on the disjoint extended blocks. Consequently the expected number of deletions is at most
```
b = n (l)_d/(n)_d * [(l-d)+d(n-l)Q]/(n-d).
```
If l<d then b=0. As in the preceding repair argument, double-counting pairs (R,A) with A a k-subset of the repaired set and discrete Jensen give
```
N_k(G)/C(n,k) >= C(l-b,k)/C(l,k)
```
when l-b>=k-1, using the falling factorial for the fractional binomial. Compare this with the path fraction C(n-k-1,k)/C(n,k).

## Uniform tail and exact finite certificate

Take p=k/n, l=floor(c k), Q0=c p, and n>=N. For any one of the disjoint r-blocks the full-block probability is at least
```
P >= [ Q0 - (d+r-(d+1)Q0)/(N-d-1) ]^r.
```
Indeed the least factor (l-d-r+1)/(n-d-1) is at least the displayed base. The events that disjoint blocks are not full are negatively associated under uniform sampling, giving Q<=(1-P)^m. An elementary proof for these events: condition on the count selected in the union of the first blocks. The probability none of those blocks is full decreases with that count, while the probability the next block is not full increases with it; the choices in the two regions are conditionally independent. The covariance of oppositely monotone functions of one scalar is nonpositive. Induct on the blocks.

Since Q0<=d/(d+1) in the selected intervals, q^d(1-q) increases for q<=Q0, where q=l/n. The bound becomes
```
b/n <= Q0^(d+1) + d Q0^d(1-Q0) N/(N-d) *
           (1-[Q0-(d+r-(d+1)Q0)/(N-d-1)]^r)^m.
```
For a rational density subinterval [a,b0], use Q0=c*b0 in the two leading factors (including 1-Q0 within the increasing product) and Q0=c*a in the decreasing block-complement factor. Divide by a to obtain an upper bound beta on b/k. Require beta<c-1. The preceding whole-product argument then bounds the repair negative log divided by k by I(c,beta)+(g(1)-g(0))/K, where K=a_original*N, g(u)=log((c-u)/(c-u-beta)), I its integral. The path negative log divided by k is at least I(1/a,1) by monotonicity in p and the right Riemann sum. The exact logarithm bounds and integral evaluation are the same as in the whole-product theorem. For endpoints b0=1/2 we only evaluate the path integral at a<1/2; k>=n/2 is already trivial.

[Standard-library checker](../sims/check-two-pass-repair-agent11.py) covers these intervals (d,r,m; a,b0,c,N; finite cases, rational interval leaves):
* 6,6,5; 231/500,1/2,3/2,500; 4600,9.
* 5,4,4; 2/5,1/2,3/2,1000; 49577,12.
* 5,5,4; 2/5,43/100,7/5,800; 9504,5.
* 5,5,4; 43/100,9/20,31/20,1000; 10004,32.
* 5,5,4; 9/20,23/50,8/5,2000; 19957,16.
* 4,3,3; 31/100,7/20,13/10,600; 7178,7.

For n<N enumerate n>=d^2+1 and max(11,floor(a*n)+1)<=k<=min(floor((n-1)/2),floor(b0*n)); compare the exact rational products after clearing denominators. Every listed case passes with l=floor(c k). For n>=N rational bisection certifies the entire interval via the inequalities above; the checker uses no numerical logs, tolerance, or graph enumeration. The six rows certify 100820 finite (n,k) pairs and 81 tail intervals. The unconditional higher-density gap at minimum degrees 3 through 6 remains open; in particular this argument does not assume or establish radius-two separation in arbitrary graphs.

## Additional density extension (same method)

The following two extra parameter rows pass the identical exact certificate, extending the minimum-degree-four girth-five theorem to k/n<=33/100 and the spanning 4-regular girth-five theorem to k/n<=19/50:

| d | r | m | density interval | c | N | finite checks | interval leaves |
|---|---|---|---|---|---|---|---|
|4|3|3|(7/20,19/50]|7/5|3000|134899|30|
|4|4|3|(31/100,33/100]|5/4|3000|89962|11|

All prescribed l=floor(c*k) checks passed; no alternate sample size was required. This is 224861 additional finite checks and 41 interval leaves.
