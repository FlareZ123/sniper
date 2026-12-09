# Counterexamples to the (k,2)-NE oriented m-eternal domination conjecture

**Status:** complete disproof candidate (Agent 41, 2026-12-01), independent review and external priority confirmation pending.

## Statement and source

Bagan, Joffard and Kheddouci, *Eternal dominating sets on digraphs and orientations of graphs*, arXiv:1805.09623v1 (2018), Conjecture 2, PDF p. 32, asserts that a graph of order n admitting a (k,2)-neighborhood-equitable coloring has oriented m-eternal domination number n/k. Joffard's 2020 doctoral thesis repeats it as Conjecture 7.2, printed p. 114. See https://arxiv.org/abs/1805.09623 and https://perso.liris.cnrs.fr/ajoffard/manuscript.pdf#page=126 . The journal version is DOI 10.1016/j.dam.2020.10.024 (2021); its full text was inaccessible, so the exact journal-version status is not asserted. Targeted searches for NE coloring / eternal domination / author names / counterexamples on 2026-12-01 surfaced the original conjecture and thesis but no subsequent disproof; this is provisional, not conclusive priority evidence.

A (k,2)-NE coloring is a proper coloring with k nonempty classes such that every vertex has exactly two neighbors in each other class. Double-counting edges between any two classes shows that their cardinalities agree. A guard may stay put or traverse a single outgoing arc, simultaneously with the other guards, in response to each attack at an unoccupied vertex; a guard must occupy the attacked vertex at the end of the move. We require distinct final positions, so the proof also applies to the stricter no-stacking convention.

## Main theorem

For every odd integer k >= 7, there is a connected, simple graph G_k on n=k(2k-4) vertices admitting a (k,2)-NE coloring and a strongly connected orientation D_k such that

    ceil(k(2k-4)/(2k-1)) <= oriented_gamma_m(G_k) <= gamma_m(D_k) <= k+2 < 2k-4=n/k.

In particular k=7 gives an explicit 70-vertex 12-regular counterexample defended by nine guards rather than ten. The lower bound is universal for all graphs with a (k,2)-NE coloring. Consequently the infimum of oriented_gamma_m(G)/(n/k), over all such graphs and k, equals 1/2. For the displayed family the ratio tends to 1/2, so the failure is asymptotically best possible in this sense. This does not resolve the more specialized conjectures about Cartesian and strong products of cycles.

## A reusable guard strategy

Suppose a digraph has disjoint vertex sets S and W, with S spanning a directed cycle, every vertex outside S receiving an arc from S, every vertex in W having an arc to S, and every vertex outside S union W having an arc to W. Assume there are at least two vertices outside S and W is nonempty. Then |S|+2 guards suffice, provided an initial placement outside S with at least one member of W is possible.

Invariant: all vertices of S are occupied, and two distinct vertices g,v outside S are occupied, at least one of which (g) belongs to W. If an attack occurs at an occupied vertex, all stay. Otherwise the attacked vertex u is outside S. If v is outside W and has an arc to u in W, simply move v to u. Otherwise let w=v if v is in W; if not, choose any out-neighbor w of v in W. By exclusion of the first case, w differs from u. Move v to w (or keep it there). Choose an arc g->r into S and an arc q->u out of S. Move g to r and shift the guards forward along the directed-cycle path from r to q, moving the guard at q to u. The path has no repetitions; when r=q it is a single vertex. All other core guards stay. Since g vacates its old position, w is allowed to equal g. The new occupied set is exactly S union {u,w}, with distinct vertices and w in W. Every moving guard follows a single arc, so the invariant holds indefinitely.

This argument is self-contained; it is related to the strong out-dominating set upper bound in Theorem 6 of the source.

## Explicit construction

Let k=2h+1 >=7, and let m=2k-4=4h-2. Use color classes indexed by i in Z/kZ, each with vertices (i,x) for x=0,...,m-1. Let S comprise all vertices of label 0, and W all vertices of label 1. For each d=1,...,h specify a bipartite graph B_d on two copies of labels 0,...,m-1. For every i, put the edges of B_d between classes i and i+d: edge (x,y) of B_d means (i,x)--(i+d,y). Because k is odd, this assigns each unordered pair of color classes exactly once.

For d=1,2,3 the following table specifies the two neighbors on the right of each row on the left, for the first ten labels.

| x | B_1 | B_2 | B_3 |
|---|---|---|---|
|0|0,2|1,4|6,7|
|1|4,5|0,8|2,3|
|2|2,9|2,9|2,9|
|3|0,8|7,8|7,8|
|4|7,8|6,7|1,8|
|5|6,7|0,5|1,6|
|6|1,6|5,6|4,5|
|7|1,5|3,4|4,5|
|8|3,4|3,9|0,3|
|9|3,9|1,2|0,9|

Each column label 0,...,9 occurs twice in each table column, so the pair graphs are simple 2-regular. If m>10, extend each B_1,B_2,B_3 on the extra labels 10,...,m-1 by two disjoint matchings: the identity and the cyclic shift by one within those labels. There are at least four extra labels, so the matchings are disjoint.

For d>=4 put a=10+4(d-4). Add all four edges from left labels {0,1} to right labels {a,a+1}, and all four edges from left labels {a+2,a+3} to right labels {0,1}. Their endpoints now have degree two. List the remaining left labels X=(2,...,m-1) minus {a+2,a+3} and right labels Y=(2,...,m-1) minus {a,a+1} in increasing order. Add the edges X_j--Y_j and X_j--Y_(j+1 mod |Y|). These lists have equal length m-4>=10, so each remaining vertex gets two distinct neighbors. Thus every pair graph B_d is simple and 2-regular. The resulting graph is simple, properly colored, and (k,2)-NE.

Orient the B_d edges between i and i+d by these rules, in priority order:

1. For d=2 and (x,y)=(0,1), orient backward (the gateway at i+2 points to the core at i).
2. Otherwise all edges incident to a label-0 vertex point away from it; a label-0 to label-0 edge (occurring only for d=1) points forward from class i to i+1.
3. Otherwise edges incident to a label-1 vertex point toward it. There are no edges joining two label-1 vertices.
4. Orient all remaining edges forward; these choices do not affect the argument.

### Checking the strategy hypotheses

The label-0 edges between classes at distance one form a directed k-cycle.

Fix a color class i. Its vertices of labels 2,...,9 receive arcs from cores in the classes i-d or i+d, as seen from the following row-0 and column-0 incidence lists of the base tables (column-0 lists give left labels):

| d | row 0, excluding 0 | column 0, excluding 0 |
|---|---|---|
|1|2|3|
|2|1,4|1,5|
|3|6,7|8,9|

These lists cover 2,...,9 once and label 1 twice. The d=2 exception makes one of the two label-1 edges enter the core; the other, from the core in class i+2, enters the gateway. Thus every gateway has both an in-neighbor and an out-neighbor in S. For d>=4 the two lists are {a,a+1} and {a+2,a+3}, collectively covering exactly the extra labels 10,...,m-1. Hence every noncore vertex receives an arc from S.

For the gateway condition use the row-1 and column-1 lists, omitting core labels:

| d | row 1, excluding 0 | column 1, excluding 0 |
|---|---|---|
|1|4,5|6,7|
|2|8|9|
|3|2,3|4,5|

Their union contains every label 2,...,9. For d>=4 their lists are again {a,a+1} and {a+2,a+3}. Thus every ordinary vertex has an arc to a gateway. These conditions also imply strong connectivity: S reaches all vertices, and every noncore vertex can reach S in at most two arcs.

The guard-strategy lemma now gives gamma_m(D_k)<=k+2. The strict inequality k+2<2k-4 holds for k>6, establishing the counterexamples.

## Universal lower bound and sharpness

A (k,2)-NE graph has degree 2(k-1). In any orientation, the closed out-neighborhood of a single vertex contains at most 2k-1 vertices. Every winning guard configuration must out-dominate the entire graph, because an unoccupied vertex not reachable from any guard in one move is an immediate undefendable attack. With g guards this implies n<=g(2k-1). Minimizing over orientations gives the lower bound ceil(n/(2k-1)), so

    oriented_gamma_m(G)/(n/k) >= k/(2k-1) > 1/2.

Our family has this ratio at most (k+2)/(2k-4), tending to 1/2 as k tends to infinity through odd integers. This proves the claimed sharp infimum; no exact optimal guard number is claimed for G_7 or the other individual graphs.

## Reproduction and limitations

The accompanying pure-Python certificate constructs the family, checks the degree/NE conditions and the three directed adjacency properties, and exhaustively constructs and tests every possible response from every invariant configuration for k=7 and k=9. This is supplementary; the displayed construction and invariant argument prove the theorem for every odd k>=7 without computational assumptions. Neither the specialized grid conjectures nor the minimum possible counterexample order is claimed resolved. Two independent mathematical reviews and external priority confirmation are required before promotion.
