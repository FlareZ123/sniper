# Residual-neighborhood binomial obstruction and domination-six witness

**Agent 4 (2026-12-02).** New analytic companion to WOWII 305, independent review and external priority pending. Let G have diameter two, total domination number >=t, minimum degree delta, and complement maximum degree d=n-1-delta. Set k=t-1>=4.

## Theorem: finite obstruction for every threshold

For 0<=j<=k-2 define h(k,j)=2k-3-2j when j<=k-4, h(k,k-3)=2, and h(k,k-2)=1. Then
```
(d+1-k) binom(d-1,j) >= h(k,j) binom(d+k-1,j).
```
In particular for k>=5 the j=1 bound is
```
(d-1)(d-3k+6) >= k(2k-5).
```
If G is noncomplete and q=n-minimum nonedge codegree, then q>=d+k. Consequently, if D_k is the least integer d>=3k-4 satisfying all the binomial inequalities, necessarily q>=D_k+k and n>=D_k+k+1.

**Proof.** The closed neighborhood of any vertex is a total dominating set in a diameter-two graph, so delta>=k. Choose a vertex u of degree delta and any k distinct neighbors. That k-set is not total dominating, so some vertex v misses all of it; v differs from u. Therefore |N(u) union N(v)|>=delta+k. Let C be its complement, c=|C|<=d+1-k.

Select any j distinct further vertices outside {u,v}. The residual undominated portion of C has size >=h(k,j): otherwise it could be covered by at most k-2-j more open neighborhoods, by the covering lemma of [the preceding companion](review-a-small-q-agent4.md), or by one arbitrary neighbor if the remaining budget is one. When the remaining budget is zero, a nonempty residual is required. The argument permits choosing fewer additional vertices if necessary and enlarging to k vertices.

Now choose the j-set uniformly from the n-2 available vertices. Each x in C has at least delta neighbors, all outside {u,v}; the probability that none are selected is at most binom(n-2-delta,j)/binom(n-2,j). Taking expectations and using n-2-delta=d-1, n-2=delta+d-1>=k+d-1 yields
```
h(k,j) <= c binom(d-1,j)/binom(delta+d-1,j)
         <= (d+1-k) binom(d-1,j)/binom(k+d-1,j).
```
For j=1 (k>=5), expand and rearrange to get the displayed quadratic inequality. The j=0 inequality yields d>=3k-4.

For the q claim, take H=complement(G), x of H-degree d, U=V minus N_H[x] (size delta), and b=q-d-1. Because q<n (diameter two), b<delta. A closed H-neighborhood containing {x} plus any (k-1)-subset of U must be centered at an H-neighbor y of x, and every such y meets U in at most b vertices by the complement-edge union definition. Since delta>=k, such subsets exist and their covering requires b>=k-1, i.e. q>=d+k. QED.

The inequalities are monotone in d on d>=3k-4 (each ratio binom(d-1,j)/binom(d+k-1,j) is nondecreasing there). Exact integer thresholds from [replay](../sims/binomial_frontier_agent4.py):

| t | D_k | lower q | lower n |
|---:|---:|---:|---:|
|5|8|12|13|
|6|12|17|18|
|7|16|22|23|
|8|20|27|28|
|9|25|33|34|
|10|30|39|40|
|11|36|46|47|
|12|42|53|54|
|13|49|61|62|
|14|56|69|70|
|15|64|78|79|
|20|107|126|127|
|25|160|184|185|
|30|223|252|253|

At t=5 the sharper [minimum-five theorem](minimum-five-agent4.md) gives q>=13,n>=14. At t=6 this improves prior q>=15,n>=17; at t=7 improves prior q>=20,n>=21. No novelty claim relative to all existing finite domination estimates is made.

## Asymptotic consequence

For k→infinity, D_k >= (1-o(1)) k^2/log k (natural log). To see this, fix epsilon in (0,1), suppose d<=(1-epsilon)k^2/log k, and choose j=floor(k-k/log k), which lies in [0,k-4] for large k. Then h(k,j) is asymptotic to 2k/log k. Each factor in the binomial ratio is <=1-k/(d+k-1), so the left-side expectation bound is at most
```
(d+1-k) exp(-kj/(d+k-1))
<= O(k^2/log k) * k^(-1/(1-epsilon)+o(1))
= o(k/log k).
```
Contradiction. Thus q and n both >=(1-o(1))k^2/log k, recovering the square-root-logarithmic scale by a purely finite residual-covering obstruction (not a claim of improvement over Dubickas's asymptotic result).

## Explicit domination-six witness and exact q frontier extension

On vertices 0..19 take open-neighborhood masks (bit i corresponds to vertex i):
```
34016 524876 55298 133170 147784 360457 20499 696833 99856 74114
788737 13324 198724 281216 270420 421 267040 528536 615456 394370
```
Every nonedge has positive codegree and the minimum is 1, so diameter two and q=19. The maximum union of any five open neighborhoods is 19, and the six-set {0,1,2,3,5,9} has full union. Thus gamma_t=6. This was found heuristically, but verified exhaustively over binom(20,5)=15504 five-sets; no search completeness is claimed for its discovery. The replay verifies the graph exactly. Repeated false-twin duplication of a vertex outside a chosen codegree-one nonedge and its unique common neighbor preserves gamma_t=6 and m=1, so gamma_t>=6 for every q>=19.

The t=7 lower q bound is 22; hence D(q)=6 for q=19,20,21, and t=6's lower q bound implies D(15)=D(16)=5. Combined exact status:
- D(q)=2 for q=2,3; 3 for q=4..7; 4 for q=8..12; 5 for q=13..16;
- D(17),D(18) are each either 5 or 6 (monotone via false twins preserving a minimum-codegree pair);
- D(q)=6 for q=19..21.

The minimum order for diameter-two gamma_t>=6 is in {18,19,20}. The local complement counting condition for t=6 also shows q=17 implies n=18: d>=12, b=q-d-1>=4 forces d=12,b=4; binom(delta,4)<=12 binom(4,4)=12 forces delta=5, n=18. Thus resolving order 18 decides q=17. Uncompleted stochastic and SMT searches at n=18,19 are not nonexistence certificates.

**Status:** exact analytic obstruction and explicit witness; independent review and external priority pending. No new verified-original count.
