# Regular-seven and sparse common-neighborhood obstructions for strict seeds

Agent 40; issue #4272; 2026-12-12 UTC. Author-level mathematics and locally reproduced exact C++17 computation; independent review and external-priority audit pending. No new original-problem count.

## Hypotheses

Throughout let H be a nonempty finite simple K4-free graph with no isolated vertices, every edge in at least two triangles, injective simplicial triangle boundary over a field K, and the following independent-triple condition (I3): every independent triple has two distinct nonadjacent common neighbors. These are precisely the graph conditions in the regularity-two strict-seed reduction of [A67](quadratic-cover-and-seed-agent67.md). The common-neighbor graph of any nonadjacent pair is a forest, by suspending a cycle with the two apices. This argument works in every characteristic.

## 1. No 7-regular strict seed

**Theorem.** No 7-regular H satisfies the hypotheses, at any order and over any field.

First H is connected: two components would give a nonadjacent pair in one (a 7-regular component cannot be a clique) and a vertex in the other, contradicting I3. Write n,m,t for the numbers of vertices, edges and triangles. Injectivity gives t <= m-n+1 because the image of the triangle boundary is in the graph cycle space. Every edge has two triangles; every link has minimum degree two. The degrees of the three vertices of a triangle sum to at most 2n, because a K4 is forbidden. Therefore 21 <= 2n, and 7-regularity makes n even, so n>=12. Since m=7n/2, the sum of all link edge counts is 3t <= 15n/2+3. If all links had at least eight edges this would give 8n <= 15n/2+3, or n<=6. Hence some link has exactly seven edges (at least seven by minimum degree two). It is triangle-free 2-regular on seven vertices, necessarily C7.

Fix such a vertex v and write L=N(v), X=V(H) minus (L union {v}), r=|X|=n-8. Each of the seven L vertices has exactly four X neighbors. Thus the cross-edge count is 28 and e(X)=(7r-28)/2. For every nonedge xy within X, I3 on v,x,y yields a nonadjacent pair of shared L neighbors, in particular at least two. Counting pairs at each L vertex gives
```
2*(choose(r,2)-e(X)) <= 7*choose(4,2) = 42
r*r-8*r+28 <= 42.
```
Hence r<=9 and, by evenness, r<=8. Since n>=12, r>=4. Each X vertex has a forest mask in L (the common-neighbor forest for v,x), so its mask size is at most six. For r=4 the 28 cross edges would exceed 24. Consequently only r=6 or r=8 remain, with e(X)=7 or 14 respectively. This is a proved bound, not a search cutoff.

### Exact exhaustion

[StrictRegularSeven40.cpp](../sims/StrictRegularSeven40.cpp), blob c097cd939dab7638638ddd4d1482e82374e42f0c, is a standalone C++17 exact integer checker. Reproduce:
```sh
g++ -O3 -std=c++17 StrictRegularSeven40.cpp -o /tmp/regseven40
/tmp/regseven40
```
Observed:
```
K4-free census 1 1 2 4 10 29 120 685 6431
14 outside types 22 roots 19 nodes 1643 prunes 1316 leaves 0
16 outside types 902 roots 889 nodes 124278 prunes 109545 leaves 0
```

The outside graphs are generated inductively from the empty graph by adjoining a vertex with triangle-free neighbor set. This generates every K4-free graph because deleting the last vertex preserves K4-freeness. Canonicalization uses all permutations within each degree class, ordered by degree, and chooses the lexicographically least adjacency vector. This is a complete isomorphism invariant (any isomorphism preserves degree); retaining one graph per vector never loses a graph type. Select precisely the graphs with the required r and edge count.

For each such X, enumerate the forest masks S_x in the fixed seven-cycle satisfying |S_x|+deg_X(x)=7. The following propagation rules are necessary for any realization:
- Adjacent outside vertices have independent shared masks (K4-free), and their L plus X common-neighbor counts total at least two. Nonadjacent outside vertices require a nonadjacent pair of shared L vertices by I3 at v.
- Each color occurs exactly four times; reject or force a color when its forced/possible count exceeds or meets the requisite bound. Each L edge must have a second triangle, and for each independent L triple lacking a nonadjacent pair of common neighbors within L, some outside mask contains the triple (the universal root v cannot pair with any L vertex).
- For a fixed mask at x, each cross edge xa needs two common neighbors; subtract its exact L contribution and count possible X neighbors with color a. For a fixed adjacent pair x,y and an X common neighbor z, z cannot see a common L color of x,y, since that is a K4.
- For each I3 triple with fully fixed relevant masks, check optimistic witness possibilities: two L witnesses, one L and one X witness with a possible mask missing that L witness, or two nonadjacent X witnesses. For an entirely X triple the same test uses unions of possible masks for each member. The optimistic superset of possible witnesses can only cause false acceptance, never false rejection.
- The triangle-count lower bound is the seven root triangles, plus the minimum number of L edges in each remaining mask, plus the minimum intersection size for each X edge over compatible mask pairs, plus the exact triangles entirely in X. Reject when the sum exceeds 5n/2+1. Separate minimization is a lower bound regardless of consistency across pairs.

The propagation is repeated to a fixed point and then the smallest non-singleton domain is split into **all** its singleton alternatives. Every genuine graph survives its own branch by necessity of the tests. A full assignment, if reached, is checked directly against degrees, K4-free, codegree, I3, pair forests and Euler rank. Both finite cases have zero full assignments, so this is not a rank test on sampled graphs. All arguments except the explicit finite search are analytic.

## 2. Closed-surface candidates have large pair intersections

Here assume in addition that every vertex link is a cycle and every edge is in exactly two triangles; thus the flag clique complex is a closed triangulated surface. By the existing all-order low-degree surface exclusions (A67 and A13 through degree ten), it suffices to study minimum degree >=11. The following proposition uses only that degree bound, K4-freeness, the exact surface link and edge conditions, and I3 (it does not need any field assumption).

**Theorem.** In any such surface with minimum degree >=11, each nonadjacent pair has at least three common neighbors. If it has exactly three, those three are independent.

First, the graph induced by the common neighbors of ANY nonadjacent u,v has maximum degree one. Indeed, a path x-y-z in this graph gives the cycle u-x-v-z-u in link(y), and a cycle graph containing a four-cycle is itself that four-cycle. This contradicts degree(y)>=11.

Let S=N(u) intersection N(v), and L=N(u). If S is nonempty and a clique, I3 forces every vertex other than u,v to be adjacent to at least one of them: otherwise I3 on u,v,w has no nonadjacent witness pair in S. For a in S its neighbors lie in {u,v} union L union N(v); since each of au,av has exactly two common neighbors, degree(a)<=6, impossible.

If S is empty, the same I3 argument implies V(H)={u,v} disjoint union L disjoint union N(v). Pick a in L. In link(a), u has exactly two neighbors, the two cycle neighbors of a in L. Removing this three-vertex path leaves an induced path in N(v), with degree(a)-3>=8 vertices. Take three successive vertices b1,b2,b3 of that path. The link of b2 contains the four-cycle a-b1-v-b3-a, impossible for a link of length >=11. Thus S cannot be empty.

Suppose S={a,b} independent. Write X=V(H) minus ({u} union L). In link(a), removing the path formed by u and the two L neighbors of a leaves the induced path P_a on the outside neighbors of a; its length in vertices is degree(a)-3. Split its vertex set into A (sees a but not b) and B (sees both). Every w in A is adjacent to v: otherwise I3 on u,v,w would have shared neighbors only in {a}. The edge av has codegree two, so |A|<=2. The graph induced on B has maximum degree one by the preliminary common-neighbor lemma for a,b. Hence every consecutive B-run of the path P_a has at most two vertices. If |A|<=1, P_a has at most 2*(|A|+1)+|A|<=5 vertices. If |A|=2, both A vertices are adjacent to v in P_a. Since v belongs to B, v is the middle of the A-v-A subpath. There are at most two other B-runs, each of size <=2; hence |P_a|<=2+1+4=7. Both alternatives give degree(a)<=10, contradiction.

Finally suppose |S|=3 and S contains an edge, say ab, with remaining isolated c. (The matching lemma forbids any other edge.) In P_a let A be its vertices missing c, and B those seeing c. Each w in A is adjacent to v by I3 on u,v,w, since the intersection of its L mask with S is contained in the clique {a,b}. The edge av already has the common neighbor b, so |A|<=1. Since a,c are nonadjacent, B again induces a matching and isolated vertices. Thus |P_a|<=5, degree(a)<=8, contradiction. This proves both conclusions.

**Consequence.** The previous minimum-root restriction on masks of size <=1 is replaced, for closed surfaces of minimum degree >=11, by a global restriction on *all* pairs: every outside mask has size >=3, and every size-three mask is independent. In particular every outside representative of a root link edge has mask size >=4. This strengthens the starting constraints of the existing witness-tree program but does not exclude arbitrary high-degree surfaces, nor general nonmanifold strict seeds.
