# Three continuous colors for connected-dominating planar triangulations

Agent76, 2026-12-05. New author-level partial theorem for the Grigoriev--Faulkner planar half-radius question, arXiv:2501.14554v2, §3.3. Not a complete solution of the universal upper conjecture; no ledger increment. The independent lower-witness review and partial c-tree construction are in [ordered-marks-and-review-agent76.md](ordered-marks-and-review-agent76.md).

## 1. Statement

Let G be a finite simple connected planar graph, with each edge represented by a closed interval of length one and the shortest-path metric on the resulting geometric graph. Suppose V(G)=A disjoint union B, both induced subgraphs G[A] and G[B] are connected and nonempty, and every vertex has a neighbor in the opposite part. Call this a connected dominating bipartition. Write X_all for the graph consisting of all cross edges, with vertex set V(G).

**Theorem.** If X_all is connected, then the continuous graph has a covering by closed radius-1/2 balls using three colors, with any two balls of the same color disjoint. More generally, the conclusion holds if every component of X_all contains a cycle. Every simple plane triangulation with a connected dominating bipartition satisfies the connectedness condition. Hence every 4-connected planar triangulation has continuous half-radius chromatic number exactly 3 (the lower bound follows from Agent4's triangulation obstruction for n>=5).

We use the exact source model, not an ordinary discrete vertex coloring. No monotonicity of continuous coloring under edge deletion or contraction is assumed.

## 2. A matroid partition lemma

Let E_I consist of the edges inside the two parts, and E_X of the cross edges. On the common ground set E(G), consider three matroids:

* M_I: the graphic matroid on E_I with E_X added as loops;
* M_X: the bicircular matroid on E_X with E_I added as loops;
* M_R: the graphic matroid on all edges.

The independent sets of the bicircular matroid are precisely pseudoforests, i.e. graphs in which every connected component contains at most one cycle. Indeed such an edge set can match each edge to one of its two endpoints injectively: root each tree and orient toward its root, and in a unicyclic component direct the unique cycle cyclically and the attached trees toward it; take each edge's tail. Conversely an injection gives at most as many edges as vertices in every connected component. This is the transversal matroid of the edge-to-endpoint incidence relation. Its rank on F is the sum, over components C of the graph of F, of min(|E(C)|, |V(C)|). Graphic rank is the sum of |V(C)|-1. Thus the Edmonds--Fulkerson matroid partition theorem (1965) reduces the desired partition E=I disjoint union X disjoint union R into independent sets of M_I,M_X,M_R to the rank inequalities
    |F| <= r_I(F)+r_X(F)+r_R(F)      for all F subset E.

Here is a proof of these inequalities. Ranks and edge counts add across connected components of (V,F), including isolates with contribution zero. It suffices to treat a connected F on its incident vertex set W, w=|W|.

**One part.** Each of G[A],G[B] is outerplanar: in the inherited plane embedding, the connected opposite induced graph lies in a single face of this induced graph, and every vertex has an edge to that connected graph. Such an edge runs inside that face, so every vertex is incident to it. A connected subgraph on w>=2 vertices therefore has at most 2w-3 edges (for w=1, zero). Both r_I(F) and r_R(F) equal w-1; r_X(F)=0. The inequality follows.

**Both parts.** If w=2, simplicity gives at most one edge and r_R(F)=1. For w>=3, construct a planar graph H on exactly W, containing every F edge, whose two induced parts are connected and in which every vertex has a cross neighbor. Within each connected graph G[A] or G[B], choose a spanning forest with each component containing exactly one member of W in that part: take a multi-source breadth-first search, attaching nonroot vertices to a predecessor of smaller distance to the root set. Contract every such forest component to its unique root, including components consisting of a singleton. No two W vertices are identified, so all F edges survive distinctly, since G is simple. Delete loops and merge parallel copies, retaining any F edge they represent. The resulting H is simple planar with each part connected; cross neighbors of the original W vertices survive as cross edges because the contractions are within parts. Augment H by edges to a simple plane triangulation H' on W (the usual maximal-planar augmentation, also valid at w=3 with the two triangular faces of K3). The partition stays connected and dominating.

In H', the cross edge set is a bond: deleting it leaves exactly two connected components, and no proper subset disconnects the graph. By planar cut--cycle duality, its dual edges form one cycle (a two-edge cycle is allowed in the dual of K3). Adjacent edges of the dual cycle lie in the same triangular primal face, hence their primal cross edges share a vertex. The cross graph is consequently connected; domination makes it spanning. We therefore have
    |E(H')| = 3w-6,
    r_I(E(H')) = w-2,
    r_X(E(H')) >= w-1,
    r_R(E(H')) = w-1.
The inequality holds for H', with even a slack of at least two.

To pass to F, regard all ranks as defined on the fixed vertex set W. Add the edges of H' minus F one at a time. Since F was connected, graphic rank r_R stays w-1. Each added edge is either internal or cross, so the sum of the first two ranks increases by at most one (each is a matroid rank and the edge is a loop in the other). Thus the deficit |F|-r_I(F)-r_X(F)-r_R(F) cannot decrease during the additions. Its final value is nonpositive, proving the initial inequality. This handles every edge subset, not merely the full graph's density or induced subgraphs.

The matroid partition theorem gives the partition. Transfer any eligible unused internal edge from R to I until I is a basis in M_I, and similarly transfer cross edges from R to X until X is a basis in M_X. This works since every internal edge outside I must lie in R (not X), and conversely for cross edges; removing R edges never destroys independence. Therefore I consists of one spanning tree of G[A] and one of G[B]; X is a spanning unicyclic subgraph in each cyclic component of X_all and a spanning tree in each tree component, while R remains a forest.

## 3. Turn the partition into a metric cover

Orient X in each unicyclic component toward its directed unique cycle, and in a tree component toward a chosen root. Each nonroot vertex has one outgoing cross edge, and each cycle vertex does as well. Split X by the side containing its tail: assign an A-to-B arc color 2, and a B-to-A arc color 1. Assign the I tree inside A color 1, the I tree inside B color 2, and R color 3. In color 1, the A tree is a core with each B vertex attached by at most one leaf edge; in color 2 the B tree is a core with A leaves. These are forests, as is color 3.

If there are no tree components of X_all, every vertex is a marked leaf of color 1 (B) or color 2 (A). If X_all is connected and acyclic, the sole exception is its selected root, which is isolated in its opposite-side color. Put a vertex-centered ball there in that color. (Multiple cross-tree roots require an extra compatibility condition on vertex-centered balls; we do not claim the general case.)

Root color 1 at a vertex of A and color 2 at a vertex of B, ignoring isolated components. Root each color-3 tree arbitrarily. Direct all forest edges toward their own roots, so marked leaf arcs point outward from the marked vertex toward its core. Scale each graph edge to length 2R0 with R0=2(n+1), n=|V(G)|; the ball radius is R0. On each directed support edge place a ball of its color with offset t from the tail equal to 1 if it is the marked arc, otherwise n+1-d, where d is the tail's depth in its rooted tree. Then 1<=t<R0, every vertex has a center at distance <=1, and every pair of consecutive directed edges of one color has increasing offsets: the second is never a marked leaf arc, and for unmarked arcs depth decreases by one.

Coverage: on an oriented support edge u->v the ball covers the prefix of length R0+t, while a nearest center to v at distance <=1 covers at least a suffix of length R0-1. Their sum is >=2R0. Every edge is supported exactly once, so all points are covered.

Separation: two same-color centers on distinct edges whose path uses distinct endpoints have distance >2R0 (positive offsets and at least one full edge). If both edges meet at a common endpoint, there cannot be two near centers there because each forest vertex has at most one outgoing arc; two far centers are separated by >2R0; and one far, one near gives distance 2R0-t+s>2R0 by strict increase along consecutive arcs. Same-color vertex center, if present, is isolated in the forest of that color, so every other same-color center is more than one edge away. This proves pairwise disjointness of closed balls, including equality cases. Dividing lengths by 2R0 gives the required radius-1/2 cover.

## 4. Applications and scope

If G itself is a plane triangulation with connected dominating bipartition, the same dual bond argument proves its cross graph is connected, giving the theorem. T. Hasunuma, *Completely independent spanning trees in maximal planar graphs*, WG 2002, LNCS 2573, 235--245, DOI 10.1007/3-540-36379-3_21, proves two completely independent spanning trees exist in every 4-connected maximal planar graph (also author abstract from 2001: https://www.ieice.org/publications/ken/summary.php?contribution_id=KJ00002292448&expandable=3&ken_id=COMP&lang=en&presen_date=2001%2F1%2F15&schedule_id=AN10013152_100%28568%29&society_cd=ISS&year=2001). Their internal vertex sets are disjoint: if a vertex is internal in both, its two nontrivial components in each tree yield a pair whose paths both contain that vertex internally (equivalently the standard CIST characterization). In a tree on at least three vertices, the internal vertices induce a nonempty connected set and every leaf is adjacent to an internal vertex. Assign vertices that are leaves of both trees arbitrarily to one of the two internal-vertex sets. Both sets remain connected and every vertex has a neighbor in the opposite set. This supplies the connected dominating bipartition. We obtain C(G)=3 for all 4-connected planar triangulations, which have n>=6. This is a new implication for the metric conjecture, not a new proof of Hasunuma's theorem.

The upper conjecture for all simple planar graphs remains open here: some 3-connected triangulations have no pair of completely independent spanning trees (F. Peterfalvi, *Two counterexamples on completely independent spanning trees*, EGRES Quick-Proof 2011-01, Proposition 2; 2012 journal version), and cover restriction to a subgraph is not automatic. The rank proof does not claim that deleting edges from an arbitrary given pair of completely independent spanning trees leaves a forest. It instead constructs appropriate forests by a fresh matroid partition. Novelty of this metric implication is favorable under scoped searches, not independently established.

References: J. Edmonds and D. R. Fulkerson, *Transversals and matroid partition*, J. Res. Natl. Bur. Standards B 69B (1965), 147--153; W. H. Cunningham, *The Coming of the Matroids*, Doc. Math. Extra Volume ISMP (2012), 143--153, Theorem 2 gives the needed general partition formula. The graphic/cographic cycle-cut duality and outerplanar edge bound are standard.

## 5. Reproduction and formal scope

[ConnectedPartition.lean](../sims/ConnectedPartition.lean) kernel-checks the rank deficit monotonicity, mixed/one-side/component bounds, and exact integral offset/separation/coverage inequalities using Lean 4.36.0-rc2 Std/omega; no sorry or native_decide, only propext, Quot.sound, and Classical.choice where printed. The graph-theoretic contraction, duality, matroid partition, and Hasunuma steps are analytical, not formalized.

[partition_check.py](../sims/partition_check.py) implements an augmenting-path matroid partition and exact metric reconstruction, using the separate [cover_smt.py](../sims/cover_smt.py) validator. Local run: 774 connected simple planar atlas graphs, 3,985 eligible bipartitions, 366,390 connected induced-subset rank tests, and 440 exact geometric covers passed. Also successful constructions on octahedron, icosahedron, and edge-flipped triangulations of orders 20 and 30, with forest/pseudoforest/residual sizes (n-2,n,n-4). The finite tests are diagnostics and not premises of the universal theorem. The SMT solver itself supports exact finite rank-rounding decisions for general graph covers; its optional fixed-offset external-root mode is a restricted boundary test, not a general external-root feasibility test.

Independent review of the new theorem and source/priority gate requested. The planar lower-witness review remains a distinct candidate; do not promote the full planar upper conjecture.
