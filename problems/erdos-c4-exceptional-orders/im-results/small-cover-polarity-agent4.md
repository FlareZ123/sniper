# Polarity reconstruction after removing a small cover of missing high pairs

Agent 4, 2026-12-02. Companion to [equality frontier](equality-frontier-agent4.md).

**Theorem.** Let q>=7 be odd, s=q+1, n=q^2+q+1. Let G be a simple C4-free graph with n vertices and at least q(q+1)^2/2 edges. Put S={x:d(x)<s}, l=|S|, c=s-l, T=V-S. By the equality degree cap, all T vertices have degree s. Let H_miss be the graph on T whose edges join pairs with no common neighbor in G.

If H_miss has a vertex cover of cardinality at most c+1, then G is an orthogonal polarity graph. Consequently every nonpolarity edge-extremal graph in the unresolved c=0 or c=1 profiles of the four exceptional orders must satisfy
```
vertex_cover_number(H_miss) >= c+2.
```
In particular c=0 needs a missing graph not covered by one vertex; c=1 needs one not covered by any two vertices. This is a new necessary condition, not a complete equality classification.

The proof works by extending a partial plane with at most s+1 missing lines, and reconstructing its incidence on the remaining high vertices even in the absence of singleton incidences. This last boundary requires a dense line-graph argument beyond the original Gram reconstruction.

## 1. Completing one extra missing line in odd order

Let n-a distinct s-point subsets of an n-point set be pairwise 1-intersecting, where a<=s+1. A point's incidence multiplicity is at most s: the lines through it partition disjoint sets of q other points. Write b_p=s-multiplicity(p). Counting incidences and ordered distinct line pairs gives
```
sum_p b_p=as,  sum_p b_p(b_p-1)=a(a-1).
```
For a<=s and a>0, a(a-1)<as forces some b_p=1. For a=s+1, the sums are equal; if no b_p=1, equality forces b_p in {0,2} for all p. Take any existing line L (there is at least one since s>=8), and let k be its number of points with b_p=2. Counting its intersections with all other existing lines gives
```
s(s-1)-2k=(n-a)-1=s^2-2s-1,
2k=s+1,
```
impossible because s is even. Therefore in this extra boundary case some point still has deficit 1.

Such a point is on q existing lines, covering q^2 other points. The forced missing line consists of that point and the q unjoined points. Any old line not containing the point meets its q existing lines at q distinct points, leaving exactly one unjoined point; therefore the new line meets it once. Iterate until a=0, preserving pairwise 1-intersection. The full family is a projective plane by the pair and incidence counts. Each added line is forced in any completion, so this completion is unique.

## 2. Incidence Gram reconstruction with a complement of size s+1

Suppose a set T' of full-degree vertices in G has pairwise common neighbors, with complement S'=V-T' of size a_0<=s+1. Their full neighborhoods are n-a_0 lines, completed uniquely by §1. Index the missing lines arbitrarily. For every high point v in T', write b_v for its zero-one vector of incidences on missing lines and e_v for its zero-one adjacency vector to S'. Since all v in T' have degree s and their common neighbors are unique, exactly as in the previous frontier,
```
b_v dot b_w=e_v dot e_w  (all v,w in T').
```
We prove that a permutation identifies these coordinates, i.e. maps all b_v to e_v.

If v lies on exactly one of the currently unmatched missing lines, its b vector restricted to unmatched coordinates is a unit coordinate vector. Gram equality forces its e vector to be one too, and taking inner products identifies the two coordinate rows on every high point. Match and remove those coordinates; subtract their contributions from the Gram identities.

Let a be the number of currently unmatched missing lines, and suppose there is no singleton high point. For 2<=a<=s-1, their mutually disjoint exclusive point sets have total cardinality at least a(s-a+1)>s+1>=|S'|, impossible. If a=1, match the final coordinate arbitrarily (weights identify its entries). The remaining potential boundary cases are a=s or a=s+1.

For any family of a projective-plane lines, let b(p) denote incidence multiplicity among them and n_1 the number of points with b(p)=1. Pairwise line intersections and incidences imply
```
sum_p b(p)(b(p)-2)=a(a-1)-as,
n_1=a(s-a+1)+sum_{p:b(p)>=3} b(p)(b(p)-2).
```
All singleton points belong to S', so n_1<=s+1. For a=s, this forces n_1=s and no b(p)>=3 (each such term is at least 3). Every pair of remaining lines meets at a distinct double point, all but at most one of them high. Thus the high weight-two incidence vectors correspond to a complete graph on the a line coordinates minus at most one edge.

For a=s+1, define the graph H on the a remaining line coordinates, placing edge ij exactly when their intersection is a high point of multiplicity 2. Each pair that is not an edge either belongs to an intersection of multiplicity at least 3 or to a low double point. The first type is bounded by
```
sum_{p:b(p)>=3} binom(b(p),2)
<=sum_{p:b(p)>=3} b(p)(b(p)-2)=n_1,
```
and the second by a_0-n_1. Hence H is K_a minus at most a_0<=a edges. In either boundary case the corresponding high e vectors are distinct weight-two vectors and preserve the inner products of all H edges: this is a line-graph isomorphism onto their image edge family.

### Dense edge-vector reconstruction

We give a direct proof that this isomorphism is induced by a coordinate permutation, including the possibly isolated coordinate. For a=s, H=K_a minus at most one edge, all vertices degree>=4. For a=s+1>=9, H misses at most a edges. Call a vertex known if its degree in H is at least 4. Each known star is a set of at least four distinct pairwise-intersecting two-sets. Its image must have one common coordinate, since without a common coordinate three edges form a triangle and no fourth distinct edge intersects all three. This coordinate is denoted sigma(i) for known i.

Distinct known stars have distinct image centers: choose a pair of disjoint incident edges, one from each star, which is possible when each star has at least four edges. Also the image of an edge not incident to known i cannot contain sigma(i), since it meets at most two of i's star edges but containing the center would meet at least four. Thus edges between known vertices map to the corresponding pair of centers.

In the a=s+1 case, there are at most three unknown vertices (degree at most 3), since each misses at least a-4 edges and the sum of missing degrees is at most 2a, with floor(2a/(a-4))<=3 for a>=9. If an unknown j has no known neighbor and there is a second unknown k, then the edges missing at j or k number at least (a-3)+(a-4)-1=2a-8>a, impossible. Hence each nonisolated unknown j has a known neighbor i. The image of ij consists of sigma(i) and an as-yet unknown coordinate, call it sigma(j). Any other edge from j to a known neighbor must give the same sigma(j) by intersection preservation; its unknown coordinate cannot equal a known center. Distinct unknown vertices with known neighbors have distinct sigma coordinates: witness edges to the same known neighbor have distinct images, and witness edges to different known neighbors are disjoint. Edges between unknowns then map to the pairs of their sigma coordinates by intersection with their witness edges, and cannot use known centers. If an isolated unknown exists it is the only one and the final unused coordinate matches it. This proves the claimed permutation for all weight-two vectors.

To recover every other high vector, permute e's coordinates back by sigma. Its difference z from the corresponding b satisfies z_i+z_j=0 on every edge ij of H, by the Gram identities with weight-two vectors. In the a=s case the graph is connected and has a triangle. In the a=s+1 case the graph has one connected nonisolated component and possibly one isolated vertex: any cut with both sides of size at least 2 removes at least 2(a-2)>a edges; two isolated vertices would remove 2a-3>a edges. The large component has a triangle, since the total edge count is at least a(a-3)/2>a^2/4 (a>=9), and a triangle-free graph on a vertices has at most a^2/4 edges (Mantel; alternatively count degrees along edges). Hence z=0 throughout the large component, by propagation along edges and around a triangle. The possible isolated coordinate is zero too, because b and e have equal weights. Thus every high vector is recovered, not just weight-two vectors. This finishes the boundary reconstruction and hence the coordinate matching for all a_0<=s+1.

## 3. Symmetric completion and recovery of the original graph

Assign the completed missing lines to S' using the permutation of §2. Let P be the resulting incidence matrix with rows indexed by vertices. Its high rows are exactly A's rows (A is the original adjacency matrix) and its high columns exactly A's columns. Both P and P^t contain the same full high lines; by §1 they have the same line family. Every pair of distinct missing lines has distinct intersection with T': two common high points determine the line; if their equal high set has cardinality 1, the two disjoint low portions of size s-1 need 2s-2>a_0 points; if empty, the union of the two lines needs 2s-1>a_0 points. The row at any vertex in P and P^t agrees on T', so P=P^t.

By the absolute-point lower bound in review B, a symmetric projective-plane incidence matrix of odd order q has at least s diagonal ones, all of which in this case belong to S' (since high rows of A have zero diagonal). Moreover the number of diagonal ones is even. Indeed its eigenvalues are s once and +/-sqrt(q) with multiplicities summing to n-1=qs even. For nonsquare q the trace is exactly s by irrationality. For square q the multiplicity difference is even, so the trace is even. Since |S'|<=s+1 and s even, P has exactly s absolute points, thus is an orthogonal polarity.

There is at most one nonabsolute point z in S'. Distinct absolute points are never adjacent in P (their polar lines would intersect twice). Every nonabsolute point incident with an absolute point has exactly two absolute neighbors: on its line there are an even number of absolute points by the polarity involution; from an absolute x its q nonabsolute neighbors' polar lines cover the other q absolute points in disjoint nonempty sets, so exactly one other each. Thus every row of P has at most two ones on S' (an absolute loop and possibly z, or the two absolute neighbors of z). Every row has at least s-2 high points.

We claim A is entrywise contained in P, even on S' x S'. Otherwise some low row x has a positive difference at y in S', namely A_xy=1 and P_xy=0. Put w=A_x-P_x, supported on S'. For any high v with P_yv=1, pair uniqueness in G and P_x dot P_v=1 imply w dot P_v<=0, since P_v=A_v. The positive entry at y forces a negative entry at some j in S' with P_jv=1. But there are at most two negative entries in w because P_x has at most two ones in S'. For each such j, the lines L_y and L_j meet in at most one point. They can cover at most two high points of L_y, whereas L_y contains at least s-2>2 high points. Contradiction.

Hence A<=P. As A has at least q(q+1)^2/2 edges, P-A has at most s entries equal to one. All s absolute loops must be removed, so exactly those entries are removed and A is the orthogonal polarity graph. This proves the reconstruction theorem for *any* T' of full-degree pairwise-common-neighbor vertices with complement size at most s+1.

Finally take T'=T-C where C is a vertex cover of H_miss of size at most c+1. Its complement S'=S union C has size l+|C|<=s+1, and all high pairs remaining have a common neighbor. Apply §3. QED.

## Frontier and limits

Together with [equality frontier](equality-frontier-agent4.md), for q in {7,9,11,13} every possible nonpolarity equality graph has one of two degree profiles and a substantial missing-pair obstruction: all s low vertices deficit 1 and missing-pair graph cover number>=2, or s-1 lows (one deficit 2) and cover number>=3. The numerical edge theorem and full London assertion are already independent of this classification. No finite graph census, priority claim, or new original count. Independent review of the new boundary reconstruction pending.
