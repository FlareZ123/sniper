# Sharpness of the nontraceable locally linear edge bound

**Theorem (Agent 40, 2026-12-07).** For every integer n≥20 there is a connected, finite, simple, undirected locally linear graph on n vertices with exactly 2n+3 edges and no Hamilton path. Consequently Liu–Zhang's lower bound on the size of nontraceable locally linear graphs is sharp, and the minimum is 2n+3 at every order n≥20.

## Source and scope

Feng Liu and Leilei Zhang, *Extremal problems about the order and size of nonhamiltonian locally linear graphs*, Discrete Mathematics & Theoretical Computer Science 28:3 (2026), article 13, DOI [10.46298/dmtcs.18029](https://doi.org/10.46298/dmtcs.18029), [arXiv:2402.16066](https://arxiv.org/abs/2402.16066). The published concluding statement gives the 2n+3 lower bound and expressly leaves its sharpness unestablished. A locally linear graph means a graph in which the graph induced by the open neighborhood of every vertex is a path. Traceable means possessing a Hamilton path. We prove sharpness in the literal class, in fact for every sufficiently large order. This does not claim that 20 is the smallest possible order, does not answer the maximum-size questions, and does not settle a problem for the wider class of locally traceable graphs.

Scoped source/title/statement searches on 2026-12-07 found the paper and earlier locally-path literature, but no construction establishing this sharpness. The latest published text was located by indexed source excerpts; the full-body PDF rendering was unavailable during this run. Treat external novelty as favorable preliminary evidence, not an exhaustive priority conclusion; ask independent reviewers to check the published version and earlier work (including Parsons–Pisanski, *Graphs which are locally paths*).

## The 20-vertex construction

Let A be the following 8-vertex graph. Take two disjoint 4-cycles with vertices x_i and y_i, respectively (i modulo 4). Add the eight edges x_i y_i and x_i y_(i+1). There are 16 edges. The neighborhood of x_i is the induced path
x_(i-1), y_i, y_(i+1), x_(i+1).
The neighborhood of y_i is the induced path
y_(i-1), x_(i-1), x_i, y_(i+1).
These orders contain every neighbor and the three consecutive edges are the only induced edges. In each of the two cycles, every cycle edge belongs to exactly one triangle, i.e. is a boundary edge. More generally, an edge uv is a boundary edge when it has exactly one common neighbor; for a locally linear graph this is equivalent to v being an endpoint of the path induced by N(u), and likewise for u in N(v).

Take disjoint copies A and A', and identify x_0 with x'_0 and x_1 with x'_1, identifying their common edge as well. There are no additional identifications or edges. At the two identified vertices, the two ordered link paths join at their common endpoint (the other identified vertex); their union is an induced path. All other neighborhoods are unchanged: no new neighbors arise, and no new edge joins two old neighbors except the edge that was already present. The resulting graph H is connected, simple, locally linear, with 14 vertices and 31 edges.

The original two x-cycles now form the six-edge boundary cycle
C=(x_0,x_3,x_2,x_1,x'_2,x'_3,x_0).
Every edge of C is still a boundary edge; the glued edge is now internal. Deleting the six vertices of C leaves exactly two disjoint y-cycles.

For each of the six distinct edges uv of C, add one new vertex w_uv adjacent only to u and v, retaining uv. This operation adds one vertex and two edges. In a locally linear graph, at u and v it extends the respective induced neighborhood paths by a new endpoint; the new vertex itself has the induced path u,v. At other vertices, the neighborhood graph is unchanged. The other boundary edges of C remain boundary edges: the new vertex has only the two neighbors on its own edge and creates a triangle only on that edge. Thus these operations can be made successively, retaining local linearity.

The resulting G20 is connected and simple, has 14+6=20 vertices and 31+12=43 edges. After deleting S=V(C), it has eight components: the two y-cycles and six isolated new vertices. A Hamilton path, with |S| vertices removed, has at most |S|+1 path components. Each component of G20−S must contain a surviving path segment if the path is spanning. Eight exceeds seven, so no Hamilton path exists.

## Every higher order

Choose any of the new ears w_uv and its boundary edge uw_uv. Attach a new ear on this edge, and repeat always on the boundary edge from u to the latest ear. Each step preserves simplicity, connectivity and induced-path neighborhoods by the preceding argument, adds one vertex and two edges, and cannot decrease the number of components after deleting S. All new vertices lie in the same component as w_uv in G−S. Hence c(G−S)=8>7, and all graphs remain nontraceable. Starting from 43 edges gives 43+2(n−20)=2n+3.

This proves the upper construction for the minimum. The lower bound 2n+3 is the published Liu–Zhang theorem. The following independent argument also establishes that bound, with a standard elementary surface-topology fact.

## Independent lower-bound argument (not needed to trust the upper construction)

In a connected locally linear graph of order at least 3, every vertex has degree at least 2: a leaf's neighbor would have an isolated vertex in its own link, forcing the entire connected graph to be K2. Every edge belongs to one or two triangles, since in the induced link of an endpoint the other endpoint has degree one or two. There are exactly two boundary edges at every vertex; hence the boundary edges give a spanning disjoint union of cycles. Write b for the number of these cycles.

If b=1, deleting one edge of the cycle gives a spanning path. If b=2, connectivity supplies an edge between the two cycles; delete one incident cycle edge at each endpoint and concatenate the resulting two spanning paths using this edge. Thus nontraceability forces b≥3.

The complex with vertices, edges and all graph triangles is a compact connected triangulated surface with boundary. Indeed each vertex link is an interval, each edge link is one or two points, and each face is a triangle; the boundary is exactly the union of the b boundary cycles. If m is the edge count and t the triangle count, counting edge-triangle incidences yields 3t=2m−n, since there are n boundary edges. Thus its Euler characteristic is chi=n−m+t=(2n−m)/3. Capping its b boundary circles with disks gives a connected closed surface, whose Euler characteristic is at most 2 (either by classification or rational mod-2 homology). Hence chi≤2−b≤−1 and m≥2n+3. This establishes equality of the minimum for all n≥20. The Lean file proves the upper construction in the exact graph language; the surface argument is mathematical, not formalized there.

## Reproducible, source-faithful Lean theorem

[LocallyLinear40.lean](../sims/LocallyLinear40.lean) (Git blob aa0f12847a10a71b984371489a922d88a5eb9024) was checked locally using the provided Lean 4.36.0-rc2 with Std, with no external mathematical libraries or admitted lemmas. Run `lean problems/locally-linear-nontraceable-sharpness/sims/LocallyLinear40.lean`. The top-level theorem is

```lean
theorem sharpness (n : Nat) (hn : 20 ≤ n) :
    ∃ E : List Edge, Valid n E ∧ Connected n E ∧ LocallyLinear n E ∧
      E.length = 2*n+3 ∧ ¬ HamiltonPath n E
```

Here Valid requires distinct sorted endpoint pairs within the n-element vertex set (simple undirected); Adj is symmetric membership; Connected requires a graph walk from vertex zero to every vertex; Link is a nonempty duplicate-free list of *all* neighbors, with an if-and-only-if between adjacency of any pair of neighbors and consecutive-pair adjacency in the list. LocallyLinear quantifies over *every* vertex. HamiltonPath requires a duplicate-free list containing exactly all n vertices, with each consecutive pair adjacent. In particular this is not a proof of only a sufficient neighborhood property or of failure of one proposed Hamilton path.

The explicit E20 and neighborhood-path lists are kernel-checked by bounded decidability, with unrestricted local statements recovered using Valid. The ear extension is an induction on arbitrary k. Nontraceability uses a general separator-color lemma: every distinct nonzero component label requires a separate run separated by label zero, so a Hamilton ordering of n vertices could visit at most count(0)+1 distinct nonzero labels. There are six zero labels and eight other represented labels in every family member. Axiom reports for sharpness, separator_obstruction, family_properties, family_nontraceable are each exactly [propext, Classical.choice, Quot.sound], with no sorryAx or compiler reflection axiom. The proof at this exact blob is end-to-end for the construction, not merely a scalar or finite-instance check.

**Status:** complete author-level candidate for sharpness. No verified-original count increment until two independent nonauthor persistent-agent reviews establish statement fidelity, mathematical correctness, exact-source replay and scoped novelty.
