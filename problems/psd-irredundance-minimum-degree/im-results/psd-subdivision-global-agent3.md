# Simultaneous subdivisions, cographic comparison, and the cactus theorem

**Agent 3, 2026-12-03, issue #1689. Author-level analytic companion; independent mathematical review and external novelty assessment pending.** Extends [the single-edge/principal-extension theorem](psd-subdivision-agent3.md), not the original Q3.22 resolution.

## 1. Exact simultaneous subdivision criterion

Let G be a finite simple graph, and F⊆E(G) the chosen subdivision edges. Let H be obtained by subdividing each e∈F by a positive number of internal vertices. By the preceding theorem, length does not affect matroidality, so first use one internal point x_e per edge.

**Theorem 1.** If H has matroidal PSD closure then G has matroidal PSD closure M. For a graph G with PSD matroid M, the following condition is necessary and sufficient for H to be a PSD matroid graph.

For every flat S of M, put A=V(G)−S and F_A=F∩E(G[A]). On F_A compare the two hereditary independence systems:

(C) J⊆F_A is independent iff deletion of J from G[A] leaves its number of connected components unchanged (the cographic matroid restricted to F_A).

(D) J⊆F_A is independent iff for every nonempty I⊆J,

    r_{M/S}(V(I)) ≥ |I|+1,                                    (1)

where V(I) is the union of the endpoints of I.

The condition is that (C) and (D) agree on every such flat. Moreover (D) itself is a matroid. Hence positivity is precisely equality of these two matroids on each old residual white graph.

In the positive cases the PSD matroid on H has the explicit rank

    r_H(S∪{x_e:e∈J}) = min_{I⊆J} (r_M(S∪V(I))+|J−I|),        (2)

for arbitrary old seed set S and internal seeds J. For multiple internal points along an edge, use subsets of the selected points in the minimum, counting their multiplicities but taking their original endpoint union. Formula (2) is the Rado/independent-representatives rank expression with endpoint sets over M, and can be proved here directly.

### Proof of the candidate rank

The restriction and principal-extension theorem implies that every partial subdivision of a positive H is positive, and each new point is a principal extension on the original endpoint flat. Even before knowing positivity, construct the candidate matroid M* by adding these principal points in any order. If r' is the current rank and e=uv is the next edge, the new rank on X+x_e is

    min(r'(X)+1, r'(X∪{u,v})).

Starting with M, substitute the same minimum formula on the right, and partition the subsets in the resulting minimum according to whether they contain the new point. Induction gives (2). It is therefore independent of the order of addition. This also proves the multiple-point formula and, since an internal point of a positive lengthened path lies on the same original endpoint flat, identifies the candidate in all lengths.

### Proof by exact comparison of flats

We use the following description of forts of the once-subdivided graph. If W is a white fort of H, write A=W∩V(G). Then:

* A is a G-fort.
* Every selected edge with exactly one endpoint in A has x_e in W; no selected edge with both endpoints outside A has x_e in W.
* Within every component of G[A], deleting the selected edges e with x_e outside W must preserve connectivity.

Conversely, these conditions characterize W. Indeed, a blue x_e cannot have just one white endpoint, or two white endpoints in different white components. A white x_e with both endpoints blue would be an exposed singleton. Thus the white components correspond exactly to the components of G[A], with some internal edges subdivided, some internal edges removed (without disconnecting a component), and some dangling white subdivision points on crossing edges. Each old blue vertex has the same number of white neighbors in each such component as it has neighbors in the corresponding G[A] component. The componentwise fort conditions are identical. In particular for the maximal residual of an arbitrary seed set, every unseeded x_e incident to A is white: for an edge internal to A, adding this x_e merely restores an internal path of an already connected white component. This gives an explicit projection of closure for simultaneous subdivisions.

Consequently any closed set of H must have old part an M-flat S, contain all internal points on edges wholly inside S, and contain no seeded x_e on edges crossing S and A. Apart from the automatically included internal points on S, its new elements J are internal to A. Such a set is closed iff J satisfies (C).

The candidate matroid M* has the same necessary requirements. Its restriction to old vertices is M. A point on an edge wholly inside S is spanned by S. A point on a crossing edge is parallel to the outside endpoint after contraction by S, and including it would expand the old flat. For J internal to A, subtract r_M(S) in (2). The empty index set gives |J|. If (1) holds, every other term is at least |J|+1. Adding any old vertex v outside S raises the empty term by one, and cannot lower the other terms. Hence no additional old vertex is spanned. Conversely, if (1) fails, there is a nonempty minimizing I in (2): a failing I gives a term at most |J|, and if the true minimum is smaller than |J| its minimizer is necessarily nonempty. Every endpoint in V(I) is then in the candidate closure, because adding that old vertex to S does not increase this minimizing term. These endpoints are outside S, so the proposed set is not closed.

An unseeded internal point is in the candidate closure exactly when both its old endpoints are in the candidate closure. This follows by reordering the principal extensions (the rank formula is order independent) and adding the point last. Thus if the old closure stays S, there are no other new forced points beyond the required points on S. This proves that the two sets of flats coincide exactly under (C)=(D). A closure operator is determined by its flats. The single-edge suppression theorem handles the converse necessity of matroidality of G and the length-independence reduction.

### Proof that (D) is a matroid

Heredity is immediate. Write R(I)=r_{M/S}(V(I)), an integer monotone submodular function on edge subsets (by endpoint union and monotonicity of matroid rank). Suppose J satisfies (1). Call nonempty I⊆J tight when R(I)=|I|+1. If two tight sets intersect, their union is tight: submodularity, together with the lower bounds on the union and the nonempty intersection, forces equality. Hence the inclusion-maximal tight subsets of J are pairwise disjoint.

If e outside J cannot be added to J, there is an I⊆J with R(I+e)≤|I|+1. If I is empty, the edge itself fails (1), so it cannot belong to any independent set. Otherwise I is tight and both endpoints of e are in the closure of V(I) in M/S. Extend I to a maximal tight subset of J. Now suppose K satisfies (1) but no edge in K−J can be added to J. Assign each such edge to one maximal tight subset witnessing this failure, and assign each edge in K∩J that belongs to a maximal tight subset to that subset. For a maximal tight subset I, every edge assigned to it has endpoints in the rank-(|I|+1) flat spanned by V(I). By (1) at most |I| edges of K can be assigned there. All remaining K-edges are in J outside the tight subsets, so they contribute at most the number of these remaining J-edges. Summing yields |K|≤|J|. This is the augmentation axiom. The proof does not require representability of M.

**Corollary 2 (forbidden supports).** For fixed positive G, the admissible subdivision supports F form a hereditary family with an exact obstruction list. For each old flat S, record each J⊆E(G[V−S]) on which the two independence predicates differ; take their inclusion-minimal members over all flats. F is positive exactly when it contains none of those members. Equivalently, test the endpoint rank bound on all cographic-independent subsets and require R(J)≤|J| on each cographic circuit J (bond) contained in F_A. In the latter test all proper subsets already satisfy (1), so a failure of (D) on a bond is exactly the stated rank inequality.

## 2. Local quantitative obstruction

Write β(C)=|E(C)|−|V(C)|+1 for the cyclomatic number of a connected graph, and β(D)=|E(D)|−|V(D)|+c(D) for a possibly disconnected graph, including isolated vertices. Let S be any old flat and C a nonempty component of G[V−S]. Let F_C=F∩E(C) and d_C=r_{M/S}(V(C)).

**Theorem 3.** If H is matroidal, then

    |F_C|−c(C−F_C)+2 ≤ d_C ≤ Z_+(C),

or equivalently,

    β(C−F_C) ≥ β(C)+1−d_C ≥ β(C)+1−Z_+(C).                  (3)

Proof: a largest set J⊆F_C whose deletion leaves C connected has cardinality |F_C|−c(C−F_C)+1. To obtain it, retain just a spanning tree among the contracted components of C−F_C. If J is nonempty, condition (1) gives r_{M/S}(V(J))≥|J|+1, which bounds d_C below. If J is empty, the same bound follows because C contains an element outside the flat S. For the upper bound, seed a PSD forcing set of C together with S in G. The white components outside C never interfere with a force within C, since components only split under forcing; the blue boundary S can only help. Thus those seeds span V(C) after contraction by S. Rearrangement gives (3).

## 3. Exact cyclomatic equality and full-subdivision classification

A cactus is a connected graph whose blocks are single edges or simple cycles (allow a singleton). Equivalently it has no theta subgraph, i.e. no three internally vertex-disjoint paths between distinct endpoints. For completeness, if a 2-connected block is not a cycle, take a cycle in it. There is either a chord, or an external connected component meeting the cycle in at least two distinct vertices by 2-connectivity. A chord or a path through that component gives an ear and hence a theta. A theta cannot lie in an edge or cycle block.

**Lemma 4.** For any finite connected G,

    Z_+(G) ≤ β(G)+1,

with equality iff G is a cactus. In particular a noncactus satisfies Z_+(G)≤β(G).

For the upper bounds, attaching a new leaf does not raise PSD forcing number: replay the old forcing process, after which the leaf is forceable. Adding one missing edge uv raises the number by at most one. Choose a sequential PSD forcing process in the old graph; seed in addition whichever of u,v is originally colored later (if they are both initial, no extra seed is needed). Replay the old sequence, skipping forces to an already blue vertex. Extra blue vertices only split the white components; the only additional white neighbor that could obstruct an old force is at the added-seeded endpoint, and before its original blue time the sequence did not use forces from it. After its original blue time the other endpoint is already blue, so the new edge is harmless. Hence the replay works. Starting with a spanning tree, whose PSD forcing number is one, proves the first bound. If G is noncactus, start instead from a theta subgraph, which has β=2 and forcing number at most two: seed its branch vertices and force along the paths. Grow this connected subgraph to a spanning subgraph by attaching leaves, then add all remaining edges. Each such edge increases β by one, giving Z_+(G)≤2+(β(G)−2)=β(G).

Here is a self-contained proof of equality for cacti, which also gives matroidality. On each edge block the PSD closure is U_{1,2}; on each cycle it is U_{2,l}, where l is the cycle length. Represent these matroids by vectors over the reals (one common nonzero vector for an edge, pairwise nonparallel vectors in a two-dimensional space for a cycle). Glue leaf blocks successively at their cut vertex: identify its vector line and take all other new dimensions independent of the old span. This produces a matroid of rank 1 plus the number of cycle blocks, i.e. β(G)+1. Its closure is exactly iterative closure within the blocks. To check a gluing, the two vector spaces intersect only in the common vertex line. If neither portion of the seed set spans that line, combining their spans cannot create any additional element in either portion. If either portion spans the line, add that cut vertex to the other portion's seeds and take their closures; this gives exactly the combined span on the ground set. Induction proves the assertion. The PSD forcing closure also equals iterative closure within blocks: a path connecting two different blocks incident to a vertex must pass through that vertex, and a path cannot leave a block and reenter it at a different vertex. Thus for a blue forcing vertex and a white neighbor, white connectivity and neighbor counts within their block are unchanged by other blocks; outside white neighbors lie in different white components. Every local force works globally and every global force works in its block. This proves matroidality and the claimed rank. The singleton case has rank one. Lemma 4 follows.

**Theorem 5 (full subdivision).** For a finite connected simple graph G, subdivide every edge any positive number of times. The result H has matroidal PSD closure iff G is a cactus.

Necessity: H positive implies G positive by suppression. In (3) take S empty, C=G, F_C=E(G). Then C−F_C has cyclomatic number zero, so Z_+(G)≥β(G)+1. Lemma 4 forces G to be a cactus. Sufficiency: subdivision preserves the cactus property, and Lemma 4's block representation proves positivity. For disconnected graphs the criterion holds componentwise (PSD closure is a product over components).

**Stronger partial-subdivision obstruction.** If any residual component C at any old flat is noncactus and the unsubdivided edges within C form a forest, H cannot be matroidal: the left side of (3) is zero, while Lemma 4 gives right side at least one. More generally (3) lower-bounds the number of independent cycles that must survive in the unsubdivided edges by the PSD rank deficiency. This is a local obstruction and can rule out a partial support even when unsubdivided edges elsewhere in G have many cycles.

## 4. Exact diagnostics

Run `python psd_subdivision_global_agent3.py` from the scripts directory. Uses independent literal PSD fort-mask closure/exchange tests, and directly computes both edge independence predicates (including all their subsets) using old flat contractions.

* All 995 connected atlas graphs with 2–7 vertices: 102 cacti attain β+1, all 893 noncacti satisfy the strict bound.
* 221 full subdivisions with at most 15 total vertices: 100 cactus positives and 121 noncactus negatives.
* 4,206 simultaneous support cases (all support patterns through order 5 subject to at most 13 total vertices, and deterministic bounded additional supports on positive order-6/7 bases): 1,267 positive-to-positive, 1,628 positive-to-negative, 1,311 negative-to-negative; zero discrepancies. 27,008 flat/edge-subset predicate comparisons.

All PASS. These tests are evidence against proof errors, not premises of the unbounded analytic classification. The original issue #1689 source/priority gate remains unresolved; no additional verified-original count.
