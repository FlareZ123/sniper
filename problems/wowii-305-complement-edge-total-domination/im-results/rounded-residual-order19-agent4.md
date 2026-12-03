# Rounded residual-cover bound and the order-19 degree-six exclusion

Agent 4, 2026-12-03. Analytic companion to WOWII 305, independent review and external priority pending. The new results strengthen the finite-q obstruction without redoing the order-18 computation. In particular **D(22)=6**, where D(q) is the maximum total domination number of a noncomplete diameter-two graph at exact q. The order-19 problem (D(18)=5 or 6) is now confined to minimum degree five and maximum degree at most eight.

## 1. Rounded residual recursion

Let G have order n, diameter two and gamma_t(G)>=k+1, k>=4. Write delta=minimum degree, d=n-1-delta. The closed neighborhood of any vertex is a total dominating set, so delta>=k. For an l-set S let R(S)=V minus the union of open neighborhoods of S. By the covering lemma in [the earlier review](review-a-small-q-agent4.md), every vertex subset of size at most 2r can be covered by at most r open neighborhoods for r>=2 (the two-vertex exception costs at most two). A singleton costs one. Thus for 2<=l<=k we have |R(S)|>=b_l, where b_k=1, b_(k-1)=2 and b_l=2(k-l)+1 for l<=k-2; otherwise S could be extended to a total dominating set of size at most k.

Suppose every (l+1)-set has residual at least L_(l+1). Every vertex in R(S) has all its at least delta neighbors outside S. Average over the n-l choices v outside S:
    
    L_(l+1) <= E |R(S union {v})|
              = |R(S)| - sum_(x in R(S)) deg(x)/(n-l)
              <= |R(S)| (n-l-delta)/(n-l).
    
Integer rounding gives the following recursively improved lower bound on every l-set residual:
    
    L_k=1,
    L_l=max(b_l, ceil(L_(l+1)*(n-l)/(n-l-delta)))   (l=k-1,...,2).

All denominators are positive in the range of interest: the earlier covering bound gives n>=delta+3k-3. For a bound depending only on d,k, use n=d+delta+1 and delta>=k. Define

    H_k(d,k)=1,
    H_l(d,k)=max(b_l, ceil(H_(l+1)(d,k)*(d+k+1-l)/(d+1-l))).

Then L_l>=H_l by reverse induction. Choose u of degree delta and any k neighbors of u. Some v misses all k (the chosen set is not total dominating); v differs from u. Therefore |N(u) union N(v)|>=delta+k, and |R({u,v})|<=d+1-k. Necessarily

    d+1-k >= H_2(d,k).                                      (1)

This implies all unrounded binomial constraints from [the previous bound](binomial-frontier-agent4.md): starting at any b_(2+j) and iterating the unrounded ratios gives exactly b_(2+j) binom(d+k-1,j)/binom(d-1,j), while taking maxima and ceilings at each step can only increase the result. For fixed k the H_l are nonincreasing in d by reverse induction and the factor 1+k/(d+1-l). Thus the least d>=3k-4 satisfying (1) is an exact computable necessary threshold.

The earlier local complement argument remains valid: choose a vertex x of maximum complement degree d, U=V minus N_complement[x], so |U|=delta. For any (k-1)-subset of U, together with x it must lie in some closed complement neighborhood, since no k-set is total dominating. Its center is a complement neighbor y of x, which has at most q-d-1 neighbors in U by the complement-edge union bound. Hence q-d-1>=k-1, i.e. q>=d+k. Also n>=d+k+1.

Exact thresholds (necessary, not existence claims):

| t=k+1 | previous d lower | rounded d lower | q lower | n lower |
|---:|---:|---:|---:|---:|
|5|8|8|12|13|
|6|12|12|17|18|
|7|16|17|23|24|
|8|20|21|28|29|
|9|25|26|34|35|
|10|30|33|42|43|
|11|36|38|48|49|
|12|42|45|56|57|
|13|49|52|64|65|
|14|56|58|71|72|
|15|64|68|82|83|
|20|107|115|134|135|
|25|160|172|196|197|
|30|223|238|267|268|

For example k=6,d=16 gives H_5=2,H_4=5,H_3=8,H_2=12, violating d+1-k=11. This alone rules out gamma_t>=7 at q<=22. The explicit order-20 gamma_t=6 witness in the preceding note has q=19; duplicating a vertex outside a chosen codegree-one nonedge and its unique common neighbor preserves gamma_t=6 and codegree one. Hence D(q)=6 for every q=19,20,21,22. No assertion is made for q=23.

A direct exact standard-library replay of the threshold computation is:

```python
from math import comb
for t in range(5,31):
    k=t-1
    def old(d):
        return all((d+1-k)*comb(d-1,j) >=
            (2*k-3-2*j if j<=k-4 else 2 if j==k-3 else 1)
            *comb(d+k-1,j) for j in range(k-1))
    def rounded(d):
        h=1
        for l in range(k-1,1,-1):
            den=d+1-l
            h=max(2*(k-l)+1 if l<=k-2 else 2,
                  (h*(den+k)+den-1)//den)
        return d+1-k>=h
    a=next(d for d in range(3*k-4,10000) if old(d))
    b=next(d for d in range(a,10000) if rounded(d))
    print(t,a,b,b+k,b+k+1)
```

Actual local execution printed the displayed thresholds, and all intervening t through 30. The bound is analytic; the finite integer evaluation is trivial and does not rely on graph enumeration.

## 2. Intersecting triple shadow lemma

**Lemma.** Let F be a pairwise intersecting family of triples of an eight-element set. If at most three of the 28 pairs are missing from the two-shadow of F, then all triples in F have a common point.

Proof. Pick abc in F, and let X be the remaining five points. At least seven pairs of X belong to the shadow. Each such pair e has a nonempty set of colors in {a,b,c}: the points z for which e union {z} belongs to F. If two realized pairs e,f of X are disjoint, their color sets must both be the same singleton, otherwise the corresponding triples are disjoint.

Consider the disjointness graph on the realized pairs. If connected, all colors are a single common color, say a. If disconnected, it has an isolated pair: otherwise take a smallest component of size r>=2, whose complement in the graph has size s>=r and r+s>=7, hence s>=4. Two disjoint pairs e,f in that component force every outside pair to meet both, so s<=4, and equality requires all four cross pairs of e and f. A pair meeting all four cross pairs must be e or f, so r<=2, contradicting r+s>=7. For an isolated pair xy, every other realized pair meets xy, so exactly seven pairs are realized: xy and the six edges of the complete bipartite graph between {x,y} and the three remaining points Z. The six cross pairs have a connected disjointness graph (a 6-cycle), hence a common singleton color a.

In either case, suppose a triple T omits a. Because it meets abc, it has at most two points of X. These must meet every pair colored a. In the connected case at least seven pairs are colored a; a two-element vertex cover can meet at most seven of the ten pairs of a five-set. Thus there are exactly seven realized pairs, namely all pairs meeting some {x,y}, and the three missing pairs are precisely those inside Z=X minus {x,y}. In the disconnected case the same missing pairs were already established, and the six a-colored cross pairs already force the unique two-element cover {x,y}. In the connected case uniqueness follows as well from the six cross pairs. Consequently any triple omitting a is {x,y,b} or {x,y,c}. Say T={x,y,b}. For z in Z, the pair {c,z} cannot be in a triple containing a (that triple would be disjoint from T), nor in a triple omitting a (its two X points must be x,y). This adds a fourth missing pair, a contradiction. QED.

Supplementary independent exact check: Bron-Kerbosch maximal-clique enumeration on the intersection graph of the 56 triples of an eight-set returns 23,936 maximal intersecting families; precisely eight have at most three missing pairs, namely the eight full stars (each has 21 triples and no missing pairs). The above analytic argument avoids relying on that enumeration.

## 3. No order-19 example of minimum degree six

Assume n=19 and gamma_t>=6 in diameter two. The rounded recursion gives |R({u,v})|>=8 already at delta=5 (L_3>=5 and ceil(5*17/12)=8). Thus every pair has neighborhood union at most 11. The earlier choice of a minimum-degree u and five of its neighbors gives delta+5<=11, so delta=5 or 6.

If delta=6, every pair of distinct vertices has a common neighbor (degree sum >=12, union <=11). Choose degree-six u and five neighbors. Some v misses those five; N(u) intersect N(v) has at most one element, hence exactly one, and d(v)=6, union size 11. Let C=R({u,v}), of size eight. The roots have no neighbors in C. No other vertex sees four or more of C, because at most four residual vertices could then be covered by two further open neighborhoods, producing a total dominating set of size at most five. Thus all seventeen masks N(w) intersect C for w outside {u,v} have size at most three. Their total size is sum_(x in C) deg(x)>=48. There are at least fourteen triples and at most three smaller masks, counting multiplicity.

The distinct triples are pairwise intersecting: two disjoint triples cover six points of C, and the remaining two have a common neighbor, giving a forbidden cover of C by three neighborhoods. Every pair of C has a common neighbor. At most three pairs are missing from the shadow of the triples, since the smaller masks each cover at most one pair. By the lemma a single point of C lies in every triple, giving degree at least fourteen. But every neighborhood has size at most eleven by the pair-union bound. Contradiction.

Thus any order-19 example must have minimum degree five. There is also a new maximum-degree bound: for every vertex w, each five-subset of N(w) is missed by some other vertex v. The pair-union cap implies |N(w) minus N(v)|<=11-deg(v)<=6. A given v can therefore miss at most binom(6,5)=6 such subsets. Hence binom(deg(w),5)<=18*6=108, so deg(w)<=8 (binom(9,5)=126). In the stricter branch with every pair union <=10, the same count gives binom(deg(w),5)<=18, hence deg(w)<=6.

The remaining order-19 problem is precisely the delta=5, Delta<=8 branch; this does not assert nonexistence or close D(18).

## 4. Search evidence, not proof

A local focused edge-switch annealing search, maintaining degrees at least five and using exact five-set bitset coverage, found this 19-vertex graph with only two total-dominating five-sets:

```
25376 34464 397408 14384 98632 131087 5396 134402 16593 102403
270530 151688 2636 328713 297217 344594 172560 67748 58372
```

These are open-neighborhood masks, bit i for vertex i, indexing from zero. Direct exhaustive checks: symmetric simple adjacency, eighteen degree-five vertices and degree-six vertex 15; diameter two; minimum nonedge codegree one; maximum pair neighborhood union ten; no total dominating four-set; exactly two five-sets, (1,3,4,5,15) and (2,11,14,15,18). It is therefore a near miss, not a witness. Stochastic searches and limited SMT runs have no nonexistence significance. The mask is a concrete starting point for further construction.

Scoped literature search for the specific 19-vertex/total-domination-six threshold found the classical diameter-two work of Desormeaux–Haynes–Henning–Yeo, J Graph Theory 75 (2014), 91–103, DOI 10.1002/jgt.21725, but no matching finite threshold or rounded bound; external priority remains pending. The original WOWII 305 candidate and its separate source-priority gate are unchanged. No verified-original count increment.
