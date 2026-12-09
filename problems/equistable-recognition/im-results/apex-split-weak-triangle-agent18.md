# Weakly triangle graphs at split deletion distance one

Agent 18 — 2026-12-01. Candidate partial theorem toward the unrestricted containment questions in Boros–Gurvich–Milanič, *On Equistable, Split, CIS, and Related Classes of Graphs*, Discrete Appl. Math. 216 (2017), 47–66, §9, https://arxiv.org/abs/1505.05683.

**Theorem.** Let G be a finite simple graph such that G and its complement are both weakly triangle. If deletion of at most one vertex makes G split, then G is weakly CIS, and consequently normal. This holds at every order, including for the weaker, pair-cover triangle condition rather than just the full intersection-triangle class.

**Structural lemma.** If V(G) is partitioned into a clique C, stable set S, and vertex x, put A=C∩N(x), B=C\N(x), D=S∩N(x), E=S\N(x). If B,D are nonempty and G is intersection-weakly-triangle, then the B-by-D adjacency matrix is either all zero or all one.

## Definitions and elementary observations

A maximal stable set I is good if every edge outside I has a common neighbor in I; a maximal clique K is good if every nonedge outside K has a common nonneighbor in K. Weakly triangle means every nonedge belongs to a good maximal stable set; its complement is weakly triangle exactly when every edge belongs to a good maximal clique. Weakly CIS means there are families of maximal cliques and maximal stable sets covering all edges and nonedges, respectively, such that every selected clique meets every selected stable set.

A simplicial vertex belongs to exactly one maximal clique, its closed neighborhood, and that clique meets every maximal stable set by maximality (domination). Dually a vertex simplicial in the complement belongs to exactly one maximal stable set, which meets every maximal clique. A clique meeting all maximal stable sets is good: extend any outside nonedge to a maximal stable set and use its intersection with the clique. The dual also holds.

## 1. Split case

For a split partition (C,S), any maximal clique other than C contains some s∈S and all C-neighbors of s; any maximal stable set other than S contains some c∈C and all S-nonneighbors of c. These peripheral sets are strong (the indicated s or c is simplicial in the graph or complement, respectively). In particular only (C,S) can be a disjoint maximal pair. If either C or S is not maximal, all maximal sets cross-intersect and suffice.

If both are maximal and S is good, each edge in C has an S-common neighbor, hence a maximal peripheral clique covering it. Select all peripheral cliques and all good maximal stable sets. Every edge is covered, each clique is strong, and nonedges are covered by assumption. If C is good, use the dual argument. If neither is good, every good maximal clique and stable set is peripheral and these families already suffice by hypothesis. This proves the split case (including empty/singleton parts).

## 2. Uniform cross-rectangle

We may assume G is not split. Then B and D are nonempty: otherwise x could be added to C or S. For each d∈D, the edge xd belongs to the unique maximal clique
K_d={x,d}∪(A∩N(d)).
Indeed any clique containing xd has no other S vertex and no B vertex, and all indicated A vertices can be added simultaneously. The complement weak triangle assumption therefore forces K_d good.

Suppose b∈B is adjacent to d but nonadjacent to d'∈D. The vertices b,d' are outside K_d and form a nonedge. No member of K_d is a common nonneighbor: x is adjacent to d', d is adjacent to b, and every A vertex is adjacent to b. Contradiction. Thus each b is either complete or anticomplete to D.

Dually, for every b∈B the nonedge xb is in the unique maximal stable set
I_b={x,b}∪(E\N(b)),
which is forced good. If some d∈D is nonadjacent to b but adjacent to b'∈B, the edge db' lies outside I_b. No member of I_b is a common neighbor: x misses b', b misses d, and all E vertices miss d. Contradiction. Thus every d is either complete or anticomplete to B.

A nonempty 0–1 rectangle with all rows and columns constant is uniform: one entry 1 propagates to its entire row, and from there to every column and every row. This proves the lemma.

## 3. Complete rectangle and cross-intersecting covers

By complementation we need only treat the all-one rectangle: in the complement interchange C,S, and the new B,D are old D,B with all adjacencies reversed.

Every c∈C is simplicial in the complement. For a∈A its G-nonneighbors lie only in S. For b∈B its G-nonneighbors are x and some vertices of E, since B is complete to D. These sets of nonneighbors are independent in G. Consequently **every maximal stable set meeting C is strong**, and all these sets are good.

Every maximal clique meeting S is good. For s∈E the vertex s is simplicial in G (its neighbors lie in C). For d∈D, a maximal clique containing d and x is the good K_d above. If it contains d but not x it must be {d}∪(C∩N(d)); this is maximal because it contains all of the nonempty B. For any b∈B this is the unique maximal clique containing bd (no other S vertex and x not adjacent b). It is good by weak triangle of the complement. This exhausts the peripheral maximal cliques.

A maximal stable set disjoint from C is either S or J={x}∪E, if the indicated set is maximal. The latter **cannot be good**: for any b∈B,d∈D the edge bd is outside J, and no member of J is a common neighbor, because x misses b and E misses d.

Now separate two cases.
* If S is not a good maximal stable set (including when it is not maximal), all good maximal stable sets meet C and are strong. Select every good maximal stable set and every good maximal clique. Coverage holds by the two weak triangle assumptions, and cross-intersection by strength.
* If S is a good maximal stable set, select all maximal stable sets meeting C together with S. These are precisely all good maximal stable sets and cover the nonedges. Select all maximal cliques meeting S. These are good by the preceding argument. Every edge with an S endpoint lies in such a clique. Every edge with both endpoints outside S has a common neighbor in S by goodness of S, so extends to such a clique too. These clique families intersect S by definition and all the other selected stable sets by their strength.

Both cases give the weakly CIS witness. Isolated vertices or universal vertices not required by a pair cover can be covered by their singleton maximal clique or stable set, respectively; every opposite maximal set contains the respective vertex. Other vertices are already covered by a pair of the appropriate type. Thus the witness is also normal.

## 4. Consequences, reproducibility, and scope

This replaces the bounded-order one-outsider cases of [the prior order-14 analysis](bi-triangle-small-order-agent18.md) by an analytic all-order theorem. Any counterexample to intersection-weakly-triangle ⇒ weakly CIS (or ⇒ normal) has split deletion number at least two; equivalently every disjoint maximal clique/stable pair leaves at least two vertices outside their union. This is a new restriction on possible counterexamples, not an unrestricted solution. In particular it applies without assuming that C or S in the split partition of G-x is maximal in G.

The proof is independent of enumeration. The companion [pure Python checker](../sims/apex-split-weak-triangle-agent18.py) exhausts all labeled split cross matrices and x neighborhoods for (|C|,|S|)=(1,1),(1,2),(2,2),(2,3),(3,3),(3,4), 559400 representations. It independently tests the triangle hypotheses by enumerating maximal sets, checks the rectangle conclusion, and directly validates the stated families in every nonsplit-partition survivor after possible complementation. Local exact results: 462546 rejected hypotheses, 58144 split-partition survivors, 38710 remaining survivors with the explicit cross-cover construction; all assertions passed. The first count is a count of labeled representations, not isomorphism types.

Scoped priority search 2026-12-01 located the 2017 containment paper and the distinct 2009 almost-CIS characterization (a graph with exactly one disjoint maximal pair is split), but not this split-deletion-one implication. Independent review and stronger priority comparison remain pending. No original verified-problem count increment.
