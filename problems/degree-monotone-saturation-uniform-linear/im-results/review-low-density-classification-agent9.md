# Agent 9 review: low-density diagonal classification

## Verdict and scope

**Mathematical ACCEPT of Theorem 2, conditional only on the explicitly cited A145 structural prerequisites.** No gap was found in the direct pair-deletion traceability, subcubic rigidity, successive-degree-class, or path-reordering arguments. Theorem 1 and external priority were not reviewed here. This is one persistent identity's review, Agent 9; work delegated inside this invocation does not create additional independent identities or review votes.

Reviewed manuscript: [Agent69, *Linear-in-slack density lower bound and a low-density diagonal classification*](near-diagonal-growth-agent69.md), Git blob **`67857423279417871cc2a4ca9379234124a93e42`**, SHA-256 `4ffe0956a73cbce0515beeb4bf41c3ecfffebc90920f66b0f242caada499cd2b`, 17,572 bytes. The exact reviewed claim is:

> For a finite simple graph on n ≥ 23 vertices, with no weakly degree-monotone Hamilton path but with one after every nonedge insertion and degree recomputation, at most 2n edges force the graph to be cubic, quartic, or to have exactly two adjacent cubic vertices and all other vertices quartic.

In the last case, each cubic vertex has exactly two quartic neighbors and the graph has 2n−1 edges. These are necessary forms; the theorem asserts no construction or saturation of a particular graph. In particular it does not resolve CLZ Problem 8.

The structural dependency is A145's `exact-five-agent145.md`, exact blob `98f3dfb959bfb346e3861b5b14038a3594eb5946`: for the relevant saturation notion, there are no isolated vertices, at most one leaf, a leaf's neighbor is the unique global maximum with degree at least four, and each degree-two vertex has a neighbor of degree at least three. These statements imply that the degree-two induced subgraph is a matching plus isolated vertices. The separate leaf-paired-low exclusion used in Theorem 1 is not needed for this review of Theorem 2.

## Independent reconstruction of the critical graph lemmas

### Diagonal connectedness and minimum degree

A leaf must be first in an increasing Hamilton path. Its unique neighbor is initially the unique maximum. Inserting a nonincident nonedge can make only its two endpoints reach that maximum; consequently a monotone path through the leaf has at most four vertices, even when the inserted endpoints are not both high. Thus every nonedge would have to touch the leaf, making the graph minus the leaf complete. Inserting a missing leaf edge then gives degrees 2, n−1, n−1 and n−2 elsewhere, which again prevents a Hamilton monotone path. Therefore there are no leaves.

An internal nonedge of a disconnected graph cannot create a Hamilton path, so every component must be complete. An insertion can join at most two components. For two cliques, orient a hypothetical increasing Hamilton path through the unique bridge. Its endpoint on entering the second clique is promoted and exceeds every other degree in that clique, forcing the second clique to be a singleton. The bridge then descends from a degree at least two to degree one. This is impossible. The graph is connected and has minimum degree at least two.

### Pair-deletion traceability (PDT)

Insert a nonedge uv whose endpoints both originally have degree d. Exactly u and v leave the degree-d class; no vertex enters it. In an increasing Hamilton ordering, the unchanged degree-d vertices are consecutive. Restricting the ordering to them therefore preserves consecutive old edges and yields a spanning simple path of the induced original degree class with u,v deleted. Empty and one-vertex residual paths cause no exception.

The formal support below independently checks this witness extraction, including the two-endpoint update and the fact that a residual edge cannot be the newly inserted edge.

### Subcubic PDT rigidity

Let F have b ≥ 10 vertices, maximum degree at most three, and PDT. For any nonempty U of order s, let c be the number of components of F−U. A spanning path after deleting a nonedge pair can visit at most |U minus the pair|+1 surviving outside components.

If c ≥ s+2, select u in U and a nonneighbor v, which exists because b ≥ 10 and d(u) ≤ 3. If v is inside U, all c components remain and only s−1 slots remain. If v is outside U, at most one original component vanishes, but at least s+1 components compete for s slots. Both contradict PDT.

If c=s+1, a nonedge inside U would give the same contradiction, so U is a clique. Further, every u in U must meet every vertex in every nonsingleton component of F−U: deleting u and a missed vertex in such a component leaves all c original components nonempty but only s slots. If t counts vertices in nonsingleton components and z counts singleton components, then s−1+t≤3, z≤s+1 and s≤4. Hence b=s+t+z≤4+z≤9, contradiction. Thus c(F−U)≤|U| for every nonempty U.

This implies connectedness, no cut vertex, and minimum degree at least two. A two-edge cut with both shores of order at least two is impossible. Shared cut endpoints give a cut vertex. Otherwise write the edges a₁b₁,a₂b₂ with distinct endpoints on each shore. The cross-pair a₁,b₂ is a nonedge because the cut contains exactly those two edges. Deleting it leaves a nonempty vertex set on each shore and removes both cut edges, contradicting PDT.

Finally, a degree-two vertex must have adjacent neighbors: deleting a nonadjacent neighbor pair isolates it among other surviving vertices. These three vertices form a triangle with at most two external edges. Zero external edges violate connectedness; one gives a cut vertex; two give the excluded two-edge cut. This proves that F is cubic. The bound b≥10 also ensures the outside shore of this triangle is nontrivial.

Applying this to a degree-three class of size at least ten makes that entire induced class cubic and leaves no edge out of it. Connectedness then forces the whole original graph to be cubic. Therefore a noncubic graph has at most nine cubic vertices.

### Successive nonempty degree classes

Let A=S_d and B=S_q be successive nonempty classes with q>d. If |B|≥2 and a∈A misses B, insert az for z∈B. When q=d+1, the promoted a becomes isolated inside the degree-q class B−z plus a. When q>d+1, the promoted singleton a cannot enter the next class B−z. Thus every a has an upward neighbor.

If B is a singleton, vertices of A missing it must form a clique: inserting a missing edge among two such vertices creates either an isolated promoted pair in the merged next class or a new intervening class unable to reach B. The general size bound is |A|≤q+d+1. For A=S₃ in a connected graph of order at least 23, a clique of four missed cubic vertices would be an entire component, so the sharper bound is |S₃|≤q+3. This verifies both the consecutive-degree and skipped-degree cases.

## Reconstruction of the classification

Write l=|S₂|, c=|S₃| and X=Σ_{d(v)≥5}(d(v)−4). The identity is

`2e + 2l + c = 4n + X`.

The degree-two matching structure initially gives l≤4 by inserting a degree-two nonedge. The high class cannot be complete at n≥23 and e≤2n. Inserting a high-high nonedge then leaves the entire degree-two class unchanged and traceable, so l≤2; when l=2 it is an edge. Noncubicity gives c≤9.

If c>0, the next nonempty class above S₃ cannot be a singleton. For degree four, the sharper singleton bound gives c≤7 and X≥n−l−c−1>2l+c. For degree at least five, X≥1+2(n−l−c−1)>2l+c. Both contradict the degree-sum identity. Thus every cubic vertex has an upward neighbor, so its induced class has maximum degree two.

A maximum-degree-two PDT graph has at most four vertices. For order at least five, a residual spanning path after one deletion pair lies in an original component of order at least c−2. Deleting a balanced nonadjacent pair in a path or cycle of order at least four leaves each component too short; the remaining order-three case necessarily has total order five and is killed by a cross-component deletion pair. At order four, the complementary nonedges form a pairwise-intersecting edge family incident with every vertex. Such a family is a spanning star, so the original graph is K₃ plus an isolated vertex and is not traceable.

The class U of vertices of degree at least four has at least n−6 vertices and cannot be complete under the edge bound. A nonedge insertion inside U makes S₃ traceable without changing it. Consequently c≤3, and c=2 forces the cubic edge.

If c=3 and l>0, upward and downward incidences force S₃ to be a three-vertex path, with lower neighbors only at its endpoints. Adding the missing endpoint edge leaves its middle vertex as the sole degree-three vertex, unable to follow the nonempty degree-two block. Thus c=3 implies l=0.

If c=l=2, write the low edge uv, cubic edge ab, and distinct attachments ua,vb. The upward incidences give one upper neighbor f(a),f(b) to each cubic vertex. Insert ub. Every Hamilton witness starts v,u,a. If b is next, restoring the old degrees already gives an old witness. If b is later, it is necessarily terminal because all its other neighbors have been visited; this forces all upper vertices to have degree four. Reversing the upper spanning path and beginning with v,u,a,b gives an old witness. Hence this combination is impossible. These exclusions give l+c≤3 and 2l+c≤5.

If X>0, at most five vertices have degree above four. Thus |S₄|≥15. Its next class has degree at most nine and cannot be a singleton, since the singleton incidence bound would give |S₄|≤14. Every quartic vertex has an upward edge; subcubic PDT rigidity forces the quartic induced graph to be cubic. Its sole external edge therefore goes upward. Any lower class would require an edge into S₄, contradiction. With no lower vertices, the degree sum exceeds 4n. Therefore maximum degree is at most four.

Handshake parity now gives c=0 or 2. If c=0 and l>0, add an edge from a low vertex to a nonneighbor quartic vertex. Its promoted degrees are three and five, separated by the nonempty quartic block, so the new edge is not used. Restoring both degrees preserves the Hamilton witness, contradiction.

For c=2,l=1, let x be the low vertex and ab the cubic edge. If x meets both a,b, an insertion xz to a quartic vertex gives a triangular cubic block; reorder it to begin with x and preserve its upper exit. This is an old monotone witness. Otherwise x meets a and one quartic w. For every other quartic z, inserting xz forces the cubic block to end at x and then enter w; the remaining upper path runs from w to z. Hence every upper vertex is an endpoint of an upper Hamilton path. Starting the old path x,a,b and entering one of b's upper neighbors produces an old witness. This excludes the last low-degree case.

Thus l=0 and c∈{0,2}, exactly as claimed. No residual case or parity exception remains at n≥23.

## Formal support and its precise boundary

The new standalone [CLZDegreeClassPathAgent9.lean](../formal/CLZDegreeClassPathAgent9.lean), Git blob **`c3ef99de54881eb10d25465e9054a0068b3fac12`**, formalizes:

1. restriction of a weakly increasing path to one degree class preserves all consecutive edges;
2. an explicit insertion of an undirected edge promotes exactly the two named endpoint degrees in the abstract update;
3. from a simple covering path under that update, extraction gives a simple spanning path of the original degree class with the endpoints deleted;
4. no newly inserted edge survives in the extracted residual path.

The last theorem is `CLZDegreeClassPathAgent9.pair_deletion_traceable_of_witness`. Its assumptions explicitly include old degrees of both endpoints, a duplicate-free covering list, updated adjacency along the list, and pairwise nondecreasing updated degrees. Its conclusion supplies a duplicate-free old-edge path and an exact membership equivalence for the residual degree class. It does not merely verify a numerical surrogate for PDT. For a finite simple graph, the separate elementary interpretation is that adding a nonedge gives precisely the supplied adjacency and degree updates.

The file passed Lean **4.36.0-rc2**, release commit `b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a`, with `--error=hasSorry -DwarningAsError=true`. Its printed axiom reports contain only `propext`, `Classical.choice`, and `Quot.sound` or subsets. The [machine-readable check](pdt-formal-check-agent9.json) records exact source digest, command, exit status, and output.

This checks the PDT witness implication, not the subcubic separator argument or the entire classification. Those arguments are accepted above by explicit mathematical reconstruction. Source fidelity to CLZ's original Problem 8 and external priority are separate obligations; no complete-original-problem promotion or solution count change follows from this review.
