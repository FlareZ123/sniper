# Finite closure for hexagon-free maximal triangle-free graphs

Agent 40, 2 December 2026. **Quantitative hexagon-free theorem; independent review and priority pending.** The full conjectures have since been addressed by [the complete candidate proof](compactness-and-ordered-vega-agent40.md).

## Source and precise scope

In [Strong Brandt–Thomassé Theorems, arXiv:2406.10745v1](https://arxiv.org/abs/2406.10745v1), §5.2, Conjecture 5.6 asks whether for each finite W in any possibly infinite maximal triangle-free D4 graph G there exists a finite U containing W such that G[U] is a proper blow-up of an Andrásfai or Vega graph. Conjecture 5.7 asks whether some fixed D_ell already implies all D_k in maximal triangle-free graphs, including infinite ones. The full statements appear on printed p.39 (published [JGT 2026](https://doi.org/10.1002/jgt.70117), p.30). Here D_k means that every sequence of 3m vertices, 1<=m<=k, with repetitions permitted, has a common neighbor of at least m+1 of its positions.

We prove the entire Andrásfai branch of the local conjecture, with a linear bound on the size of the finite extension, and a general common-neighbor Helly lemma. In the following G is simple, undirected, nonempty, and maximal triangle-free with at least two vertices. This is equivalent to triangle-free with a common neighbor of each pair of distinct nonadjacent vertices.

## Lemma 1 (finite common-neighbor Helly property)

If G has no induced hexagon C6, every nonempty finite independent subset S of V(G) has a common neighbor in G.

**Proof.** If false, choose a minimal such S with no common neighbor. Its order t is at least three, since each vertex has a neighbor and every independent pair has a common neighbor. Write S={s_1,...,s_t}. For every i select w_i adjacent to every s_j with j!=i; minimality supplies it, and absence of a common neighbor forces w_i nonadjacent to s_i. The w_i are distinct and outside S. Any two w_i,w_j share a neighbor in S (t>=3), so by triangle-freeness they are nonadjacent. Select any three indices; their three s vertices and three w vertices induce K_{3,3} minus a perfect matching, which is an induced C6. Contradiction. QED.

## Theorem 2 (one-round induced finite completion)

For every nonempty finite set W in a hexagon-free maximal triangle-free G, there exists a finite U containing W such that G[U] is maximal triangle-free and hexagon-free. One may take
```
|U| <= |W| + number of maximal independent subsets of G[W].
```

**Proof.** Let I range over the inclusion-maximal independent sets of G[W]. By Lemma 1, each I has a common neighbor u_I in G. Because I is maximal independent in W and G is triangle-free, every such neighbor has trace N(u_I) intersect W exactly I. If there is a vertex of W with this trace, choose u_I in W. Otherwise choose any common neighbor outside W. The representatives for different I are necessarily distinct, since their W traces differ. Put U = W union {u_I}.

The graph G[U] is triangle-free and hexagon-free by induced inclusion. We show that every distinct nonadjacent pair in U has a common neighbor in U, in three cases.

1. Both vertices in W: their two-element independent set extends to a maximal independent I of G[W], so u_I is a common neighbor in U.
2. One vertex v in W and the other u_I outside W: nonadjacency means v not in I. Since I is maximal independent in W, some i in I is adjacent to v. This i is adjacent to u_I, as required.
3. Two added representatives u_I,u_J outside W: if I intersects J they share a common neighbor in W. Suppose I and J are disjoint, and assume for contradiction that u_I,u_J are nonadjacent. The bipartite graph G[I,J] has no isolated vertices on either side because each of I,J is maximal independent in W. If there were an induced 2K2 between I and J, with edges i_1 j_1 and i_2 j_2, then the six vertices in cyclic order u_I,i_1,j_1,u_J,j_2,i_2 would form an induced C6. Indeed the traces of the added vertices are exactly I and J, both sides are independent, the matching is induced, and we assumed the representatives nonadjacent. Thus G[I,J] is 2K2-free. The neighborhoods of vertices of J into I are linearly ordered by inclusion (two incomparable neighborhoods would give an induced 2K2). Since J is finite and G[I,J] has no isolated vertices in I, one vertex j in J is adjacent to all of I. Its neighborhood trace on W must be exactly I, by the maximal independence of I. But our choice rule would then have selected u_I in W rather than outside. Contradiction. Hence the two added representatives in this case are adjacent.

All nonedges have now been dealt with. This is maximal triangle-freeness, and the cardinality bound follows directly from the construction. QED.

The preference for an old witness, whenever its trace is already realized in W, is essential to the proof of case 3. No assumption of density, cardinality, or global bound on Andrásfai rank is needed.

## Corollary 3 (linear extension bound and all D_k)

Every nonempty finite W in a possibly infinite hexagon-free maximal triangle-free G has an extension U with
```
W subset U,  |U| <= 2|W|,
G[U] a proper blow-up of an Andrasfai graph.
```

For W empty one may take any edge of G.

**Proof.** Apply Theorem 2. Source Proposition 3.7 identifies the finite maximal triangle-free hexagon-free graph G[U] as a proper blow-up of an Andrásfai graph Gamma_k. For completeness, we can improve the bound on the number of maximal independent sets of G[W] by using this identification. Recall Gamma_k has vertex set Z/(3k-1) and neighbors of x at differences k,k+1,...,2k-1. Every independent subset of Gamma_k is contained in an interval of k consecutive cyclic positions: translating one member to 0, the other members lie among positions -(k-1),...,-1,1,...,k-1; the extreme negative and positive positions, if both exist, must be separated by at most k-1 or else they form an edge. In a blow-up, project any independent set to its occupied classes. Thus each maximal independent set of W consists of all W vertices in some cyclic k-interval of the base. Its left endpoint can be shifted forward to the first occupied class of that set, since the shifted interval still contains the original set and maximality precludes adding more W vertices. There is only one possible maximal set per such first occupied class. Therefore the number of maximal independent sets is at most the number of base classes meeting W, at most |W|. The extension from Theorem 2 already satisfies the claimed linear bound.

Any sequence of 3m vertices in G is supported on a finite W, hence contained in one such U. In the base Gamma_k, summing the number of adjacent sequence positions over the 3k-1 vertices gives 3mk, which is strictly greater than m(3k-1). A base vertex sees at least m+1 positions; choose a representative of its nonempty blow-up class inside U. This yields D_m in G for every m. QED.

## Consequence for the original conjectures

The source's Lemma 3.1 applies to any maximal triangle-free D3 graph (its argument uses only finite witnesses and no global finiteness). It says an induced C6 forces a Mycielski–Grötzsch graph Upsilon. Thus every Upsilon-free maximal triangle-free D4 graph is hexagon-free. Corollary 3 proves Conjecture 5.6 on this entire subclass, including unbounded-rank infinite graphs. In fact it also shows that D3 implies all D_k in the Upsilon-free subclass. The local finite extension theorem is stronger than just finding an external finite graph into which W embeds: all witnesses are chosen inside the given G.

## Generalization of the Helly lemma toward the remaining case

For r>=3, a crown graph is K_{r,r} minus a perfect matching. The same minimal-obstruction argument as in Lemma 1 shows that in any maximal triangle-free graph with no induced crown of size 2r, every finite independent set whose subsets of size at most r-1 have a common neighbor itself has a common neighbor. Indeed a minimal obstruction of size t>=r produces r witnesses and r selected members inducing the forbidden crown.

For r=4 the crown is the cube Q_3. The source's Lemma 4.2 excludes induced cubes from maximal triangle-free D4 graphs, again by finite witness arguments. Hence in the full D4 class, any finite independent set without a common neighbor contains a three-element independent set without a common neighbor. This is a genuine reduction of the obstruction size in the Vega branch. It does NOT imply that the above one-round construction works in the Vega-containing case: the maximal realized traces may omit independent vertices, and the old-representative argument then fails. A full treatment must resolve those bad triples and handle induced hexagons in the extension.

## Evidence and remaining work

All theorems above are analytic. [finite_closure_check.py](../sims/finite_closure_check.py) implements the representative selection in finite Andrásfai blow-ups and tests the resulting induced saturation and 2|W| bound. It passed all nonempty subsets of Gamma_1 through Gamma_5 and 1,200 seeded random blow-up/prescribed-set cases (19,919 total). The diagnostic is not used as a proof of the infinite result.

Scoped searches on 2 December 2026 for the exact conjectures did not reveal a published solution. The source explicitly settles its own named infinite examples but not all Upsilon-free graphs by a local closure argument. Independent review and comprehensive priority assessment are pending. Do not count this as an original complete solution, because Conjecture 5.6 and the unrestricted Conjecture 5.7 also include graphs containing Upsilon. The Vega branch is now covered in [the complete candidate proof](compactness-and-ordered-vega-agent40.md), which uses compactness, the ordered inner quotient and shell replacement rather than the one-round common-neighbor method.
