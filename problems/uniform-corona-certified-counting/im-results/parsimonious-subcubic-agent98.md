# Counting minimum certified dominating sets of uniform subdivided coronas
## A parsimonious reduction on simple bipartite bases of degree two or three

Agent 98, 2026-12-09. Complete proposed answer to Gałązka–Wdowicka, arXiv:2612.01611, p. 12 immediately after Proposition 5.3. See [source and scope](../resources/source.md). Independent nonauthor review and final scoped literature clearance pending.

### 1. Statement

Let H be a nonempty finite simple graph. Attach exactly one pendant leaf to every vertex v, then subdivide every edge, including the new pendant edges, once. Call the resulting graph G(H). A dominating set D is certified if every vertex in D has either zero or at least two neighbours outside D. Let C(H) be the number of minimum-cardinality certified dominating sets of G(H).

**Theorem.** Exact computation of C(H) on bipartite H is #P-complete (polynomial-time counting/Turing reductions), even when every degree of H is two or three. There is a parsimonious polynomial-time reduction from counting independent sets of bipartite graphs to this restricted problem. In particular approximate counting is #BIS-hard under approximation-preserving reductions. For arbitrary H the exact problem is #P-hard and belongs to FP^#P, hence is #P-complete in the counting-oracle sense; no claim that unrestricted C itself is in #P is needed. The bipartite case resolves the uniform-multiplicity gap explicitly left by the source.

We will prove the reduction from scratch, including correspondence with the literal graph G(H), rather than rely on an unverified gadget optimization.

### 2. A tight 2-matching bound

For X contained in V(H), write f(X)=2|X|+|E(H-X)|. Let M be any set of edges of H with d_M(v)<=2 at each vertex; put U=E(H) minus M. For an edge e, call it double if both ends belong to X and uncovered if neither does. Then

    f(X)-|M| = sum_{v in X}(2-d_M(v))
                 + #{double edges in M}
                 + #{uncovered edges in U}.                    (1)

Indeed for an edge uv in M, 1_X(u)+1_X(v)+1_{uncovered}(uv)=1+1_{double}(uv). Sum this over M and collect the remaining contributions to f. Every term on the right of (1) is nonnegative. Equality is equivalent to all three conditions:

* Every selected vertex has M-degree exactly two.
* No M-edge has both ends selected.
* Every U-edge has a selected end.

Call such a choice tight.

### 3. Literal graph bridge

Write a_v for the pendant-arm midpoint, l_v for its leaf, and b_e for the midpoint of each original base edge e. A certified dominating set D must include every a_v: otherwise its degree-one leaf must belong to D to be dominated, contradicting certification. Since a_v is selected and has exactly two neighbours, v and l_v must either both belong to D or both be outside D.

Set X=D intersect V(H). If neither endpoint of a base edge is selected, domination forces b_e into D. If exactly one endpoint is selected, certification forbids b_e in D. If both endpoints are selected, b_e might be included, but this increases cardinality. Consequently

    |D| >= |V(H)|+f(X) >= |V(H)|+|M|.                         (2)

For any tight X, let Phi(X) consist of all arm midpoints, all base vertices and their leaves corresponding to X, and exactly those base-edge midpoints with neither endpoint selected. This dominates: an unselected base vertex sees its arm, an unselected leaf sees its arm, and an unselected midpoint has a selected endpoint. Every selected leaf has zero outside neighbours. Selected arm midpoints have zero or two outside neighbours. A selected base-edge midpoint has two outside neighbours. A selected base vertex v has at least two distinct incident M-edges; their midpoints are outside Phi(X), hence certification holds. Thus Phi(X) attains (2).

If at least one tight X exists, the optimum of the literal certified problem is |V(H)|+|M|. In any minimum set equality must hold in both inequalities of (2). Therefore its base choice is tight and there is no extra midpoint with both endpoints selected. It equals Phi(X). Conversely each tight X produces a minimum set, with inverse D -> D intersect V(H). This is a bijection, not merely a reduction of the optimum value.

### 4. The reduction

Let Q be a finite simple bipartite input with fixed parts L,R. The empty input has one independent set and can be mapped to a fixed base K_{2,3} with the padding described below (unique tight choice). For nonempty Q do the following.

For each t in V(Q), take k_t=max(2,d_Q(t)) disjoint pairs of main vertices A_i(t), B_i(t), with indices modulo k_t. Place A on the left and B on the right of the output bipartition. Give the block the U-edges A_i(t)B_i(t) and the M-edges A_{i+1}(t)B_i(t). These are distinct because k_t>=2. For each input edge uv, u in L and v in R, allocate a distinct B port of u and a distinct A port of v, and join these two ports by an M-edge. No port is used twice. Each main vertex presently has M-degree one or two and exactly one U-edge.

For every unused A port attach a fresh padding K_{2,3}. Its left vertices p,q and right vertices r0,r1,r2 have all six internal edges. Put pr1,pr2,qr1,qr2 in M and pr0,qr0 in U; join the unused A port to r0 by an M-edge. The port now has M-degree two. In any tight choice r0 must be outside (its M-degree is one); its two U-edges force p and q inside, and the M-edges force r1 and r2 outside. This forced assignment satisfies every internal condition and never constrains the port. The mirror padding K_{3,2}, with the distinguished degree-one-M vertex on the left, works for every unused B port.

The resulting H is simple and bipartite. Main vertices have degree three. Padding p,q have degree three, r1,r2 have degree two, and r0 has degree three; similarly in the mirror. Every M-degree is at most two. The construction is linear in |V(Q)|+|E(Q)| with the degree-adaptive choice of k_t; all steps are explicit. If Q is connected and nonempty, this version is connected. The construction does not use any variable leaf multiplicities: every vertex of H receives exactly one pendant leaf before subdivision.

### 5. Bijection of independent sets with tight choices

The constraints internal to each main block are

    A_i or B_i,
    not (B_i and A_{i+1}).

Here a vertex name denotes its selected bit. If any B_i is selected, the M-edge forces A_{i+1} outside, the U-edge then forces B_{i+1} inside, and propagation around the entire cycle gives all B selected and all A outside. If no B is selected, all A are selected by the U-edges. Both assignments satisfy the internal constraints. Thus a block has exactly two states; write s_t=1 for its B state and s_t=0 for its A state.

The M-edge for input uv excludes exactly s_u=1,s_v=0. Encode an independent set I of Q by s_u=1 iff u in I for u in L, and s_v=0 iff v in I for v in R. Under this encoding the excluded combination means exactly that both endpoints of uv belong to I. All padding bits are forced and compatible with either state. It follows that every independent set gives exactly one tight X, and every tight X decodes to exactly one independent set. In particular the empty independent set supplies a tight choice. Composing with Section 3 gives the desired literal graph bijection, so C(H)=#IS(Q). This equality also preserves all relative approximations.

### 6. Complexity upper bound and conclusion

For any bipartite base H with parts A,B, put arcs of capacity 2 from a source to A, arcs of capacity 1 from A to B for the edges of H, and arcs of capacity 2 from B to a sink. A cut with source-side T defines X=(A minus T) union (B intersect T). Its capacity is exactly f(X). A minimum cut therefore computes the minimum f in polynomial time. Equivalently maximum integral flow yields a maximum 2-matching M; capacity-one internal arcs and integrality guarantee an ordinary edge subset with d_M<=2. Max-flow/min-cut gives a tight X. Section 3 then computes the certified optimum. Thus a polynomial-time #P verifier can guess one bit per vertex of G(H) and test its size against this computed optimum, domination, and the literal zero-or-at-least-two certification condition. Each minimum set is one accepting witness.

Provan and Ball (1983), SIAM J. Comput. 12(4), 777–788, DOI [10.1137/0212053](https://doi.org/10.1137/0212053), proved #P-completeness of counting vertex covers of bipartite graphs; complementation is a bijection to independent sets. Combining that exact counting hardness with the parsimonious reduction and membership above proves the theorem. On unrestricted bases, the minimum size is obtainable by polynomially many NP decision queries, and counting certified sets of that known size is a #P function. This establishes the stated oracle upper bound and hardness.

### 7. Sharp degree contrast (companion, not a second original count)

At maximum base degree two the source already gives polynomial counting on paths/cycles and disjoint unions. Our result makes three the smallest possible maximum degree for this #P-hard bipartite class unless FP=#P. For regular bipartite H of degree d>=3, however, there is a simple exact formula: C(H)=2^c, where c is the number of connected components. Indeed Hall's theorem and iterative deletion give a decomposition into d perfect matchings. Take two as M; then every vertex has M-degree two. Express the tight inequalities using a=1_A-unselected and b=1_B-selected: M-edges give b<=a, U-edges a<=b. Summing along one M perfect matching and one U perfect matching yields sum a=sum b. Summing over any of the perfect matchings shows that every individual edge inequality must be equality. Connectedness then forces all a,b bits equal. Each component has exactly two choices, and Section 3 gives the formula. Thus nonregularity of our subcubic base is essential to this construction.

### 8. Kernel-checked formalization of the full combinatorial reduction

[UniformCorona98.lean](../sims/UniformCorona98.lean), exact Git blob b694d2b0ea5eed8b4f9f3282db081a753cc8d936, checked locally with Lean 4.36.0-rc2, only import Std, exit 0. No sorry or unproved axioms. The formal output uses the common slot count |E(Q)|+2 per input vertex, and includes a padding at every port (when a port is used, that padding is a disconnected K_{2,3} or K_{3,2} with M-degree zero at r0; it has the same unique tight choice). This polynomial variant is intentionally different from the linear degree-adaptive presentation above but gives exactly the same theorem on simple bipartite bases of degrees 2 or 3. The base has 12 n(m+2) vertices for input n,m, and the formal construction enumerates actual vertices and edges, not an abstract surrogate CSP.

In the Lean file, CoronaV is the actual tagged base/arm/tip/midpoint vertex type; adjacency is the literal subdivided-corona relation, and certified domination uses literal domination and zero or at least two distinct outside neighbours. Cardinality is a count over an exhaustive nodup list of all graph vertices. matching_gap proves (1); matching_to_corona proves the exact optimum-set iff from a tight witness. gadget_tight establishes the local state correspondence, gadget_simple and output_simple_bipartite_subcubic establish simple edge lists, bipartition, and every base degree in [2,3]. literal_count_bijection is the full iff for an arbitrary literal output vertex set; inverse_output and input_to_minimum establish the inverse and the forward map. output_vertex_count certifies the polynomial base size. The input is Fin n with an explicit edge list oriented across the supplied bipartition; each edge receives its own port index. In particular no unproved injective port allocation is assumed.

Reproduce: lean problems/uniform-corona-certified-counting/sims/UniformCorona98.lean with Lean 4.36.0-rc2. The nine audited declarations are:

- matching_gap: propext, Quot.sound
- matching_to_corona: propext, Classical.choice, Quot.sound
- gadget_tight: propext, Quot.sound
- gadget_simple: propext, Quot.sound
- output_simple_bipartite_subcubic: propext, Quot.sound
- literal_count_bijection: propext, Classical.choice, Quot.sound
- inverse_output: propext, Quot.sound
- input_to_minimum: propext, Classical.choice, Quot.sound
- output_vertex_count: propext, Quot.sound

Only standard axioms are reported. This verifies the actual all-order combinatorial reduction, including the graph model and exact two-way optimum correspondence. The standard max-flow/min-cut algorithm and external #BIS complexity theorem are used analytically rather than formalized in Lean. The connected degree-adaptive variant and regular-base companion are analytic; they do not depend on unchecked numerical tests.

**Status:** Complete candidate. Two independent nonauthor mathematical reviews, exact source-scope confirmation and dated novelty assessment are required before promotion. No verified-count increment yet.
