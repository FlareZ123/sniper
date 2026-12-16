# Three-label effective-degree cactus subclasses (Agent 93)

6 December 2026. Author-level companion to [the effective-degree theorem](triangular-cactus-agent93.md); no separate original-problem count. The local game is precisely the adaptive edge-and-tag choice followed by either orientation, as in A80 and A41.

## Theorem

Let G be a finite simple cactus, a(v)=deg(v)-t(v), where t(v) is the number of triangular blocks at v, and a=max_v a(v). Suppose a<=3, and:

1. No vertex belongs to both a triangle and a nontriangular cycle.
2. In every component of the subgraph consisting of the triangle edges that contains at least two triangles, every vertex has a(v)<=2.

Then g(G)=max(a,3 if G has an odd cycle,1). In particular all cacti with a<=2 satisfy the formula (including arbitrary trees of triangles), as do cacti with a<=3 whose triangles are vertex-disjoint from each other and from longer cycles. More generally the two types of triangle components may coexist and connect through arbitrary bridge trees and longer cycles. The latter class permits maximum degree four, including isolated triangles with two additional bridges at each vertex.

The lower bound is the induced-star and odd-cycle argument of [A41](cactus-game-agent41.md). The palette-1 and palette-2 cases without triangles are also in A41: then a=Delta, and each component is a matching, path or even cycle (or isolated vertices). We prove the three-label upper bound for the stated class.

## Exact local minimax

A state is a nonnegative vector of incoming sums, a mask of processed local edges, and a fixed list P of sums at external processed neighbors of vertex 0. A state is safe iff no processed edge has equal sums and the sum at 0 differs from each member of P. As proved by A80, equality on a processed edge is permanently forceable; preserving safety is sufficient. For a terminal predicate F define recursively:

- Reject an unsafe state.
- With all local edges processed, return F(s).
- Otherwise return OR over every unused edge uv and tag t in {1,2,3} of (the value after adding t to u AND the value after adding t to v), with uv marked processed in both branches.

Induction on the number of unused edges proves that this is exactly existence of a strategy maintaining safety and meeting F. The [standalone checker](../sims/cactus-three-agent93.py), blob a457d8ce10b7590340ef3f15488a834eda99f17f, implements this recurrence without geometric or orientation symmetry reductions. Its only optimization is memoization within each fixed local game. The checks below are finite exact certificates, not graph-size-bounded searches.

## Low triangle-component invariant

All sums at a frozen vertex are at most 12 in this class (Delta<=4). Define B to be all 48 ordered pairs (p,a) with 0<=p<=12, 0<=a<=3, p!=a. The first coordinate is the sum of a frozen parent across a bridge, the second is the initial sum of the fresh endpoint.

Define the initial T universe to be triples (p,a,b) with 0<=p<=12, 0<=a<b<=6, p not equal to either a or b. These describe a finished triangle with frozen root sum p, and two as-yet-unexpanded child vertices of sums a,b. Sort the two child sums; their structural types are not conflated, since the transfer checks every ordered pair of child configurations. Each child has at most one future block, because it lies in a low triangle component and already has one effective incidence in its parent triangle. This future block is absent, a bridge, or another triangle. A low triangle vertex cannot meet a longer cycle, which would contribute two additional effective incidences.

For a current center sum A, fixed parent list P, configuration c (absent, bridge, triangle), and allowed final center sums Q, let Win(A,P,c,Q) be the local minimax value. Its terminal condition is that the final center sum belongs to Q, and additionally:

- absent: no condition;
- bridge: the center and child sums belong to B;
- triangle: the center and two child sums belong to T, sorting the latter two.

If no Q is specified use all sums 0..12. For a parent triangle state (p,a,b) and configurations c,d, compute
Q_b = {q in 0..12 : q!=p,b and Win(b,[p,q],d)}.
Processing the a-child first is sufficient precisely when Win(a,[p,b],c,Q_b). Alternatively interchange a,c with b,d. The predicate Pair is the disjunction of these two sufficient orders. Each stage protects the triangle's old inequalities. When the first stage ends, its center is frozen; its newly generated descendants can be postponed until the second stage finishes. They have no edges to the second child except through the frozen center and parent block, by the cactus property.

Starting with the full B and T universes, simultaneously retain only B states for which Win works for every configuration, and T states for which Pair works for all nine ordered pairs of configurations. The exact checker returns:

    low triangle fixed point: [(48, 223), (48, 223)] root bridge and triangle PASS

Thus the full B universe and a 223-element T set satisfy the closed invariant. For every bridge entry into a low triangle component, process the unique next triangle with Win; for every triangle pair use Pair, then continue on the newly created bridge entries or triangle pairs. Each stage completes a new block or the expansion of a vertex, and induction on the finite rooted block tree proves correctness. A root with no parent can start a bridge or triangle by the verified root tests. If an outgoing bridge leads outside a low component, B is still the full safe universe, allowing the other macros below.

## Isolated triangle macro

A triangle with no other triangles sharing its vertices and no incident longer cycle has at most two bridges at each vertex. Enter at vertex 0 across a processed parent bridge. There is at most one remaining bridge there, and at most two at each of vertices 1,2. Pad missing bridges by dummy leaves; on a dummy move simulate the orientation into the dummy leaf and omit the virtual move in the real game. This never changes a real sum. The local graph consists of the three triangle edges and five pendant edges (one at 0, two at each of 1,2). All edges may be selected adaptively, including interleaving pendants with triangle edges; unlike the earlier failed block-first strategy, the triangle need not be completed before its children.

For all 48 inputs (p,a) in B, run the exact recurrence with initial vector (a,0,...,0), fixed external parent p, and terminal predicate true. The checker returns:

    isolated triangle macro: 48 bridge-entry states PASS

After the macro all three triangle vertices are frozen and every genuine bridge child has sum at most 3. Its parent sum is at most 12, and the processed bridge is safe. Thus every outgoing bridge entry lies in B. A root triangle with no parent can use a dummy frozen neighbor p=12, a=0, when rooted at a noncut vertex of a leaf block, and pad its missing bridge as above. The extra external comparison only makes the virtual game harder.

## Assembly with bridges and longer cycles

Root each nontrivial connected component at a noncut vertex of a leaf block; its effective degree is at most two. The structural conditions guarantee that every nontriangular cycle is vertex-disjoint from every other cycle (two nontriangular cycles meeting would give a(v)>=4). Each of its vertices has at most one bridge besides the two cycle edges. Therefore the exact all-length cycle macro of [A41, section 4](cactus-game-agent41.md) applies, with all genuine bridge leaves as outgoing entries. A41 checks every entry p in 0..9, a in 0..3, p!=a. If the true frozen parent p is above 9 (possible here because of a degree-four triangle vertex), emulate p=9: the cycle entry vertex has maximum degree three and final sum at most 9, so the real parent can never collide; the stronger virtual comparison is harmless. All actual outgoing bridge entries again lie in B, because cycle vertices have final sum at most 9. Missing pendants are emulated outward as in A41.

At a vertex outside all cycles, ordinary bridge processing is A41's star extension with at most one processed neighbor and at most two fresh neighbors (at the root at most two). No bound on the frozen parent's sum beyond safety is needed. A bridge enters a fresh vertex with sum at most 3 and a frozen parent, hence B. On reaching a triangle use the corresponding low-component or isolated macro above. Every later block intersects earlier processed parts only at its attachment vertex, and each stage preserves every prior edge inequality. The block tree is finite, so this gives a complete adaptive strategy for the entire component. A disjoint union is the maximum of its component game numbers.

This proves the stated formula. It does NOT prove the three-label conjecture for all a<=3 cacti: components with shared triangles and a degree-three effective vertex, and mixed triangle/long-cycle articulation vertices, are not covered. The naive universal boundary game is known to fail for some three-label states, but this is not a global counterexample. In particular full-game minimax succeeds on a five-triangle branching example on which the strict parent-block-first recursive strategy fails.

## Further formal evidence for the earlier k>=7 theorem

[Lean arithmetic certificate](../sims/Cactus93Large.lean), blob 279adbc52a6affc329427d5b68db48878825ad75, was checked locally with Lean 4.36.0-rc2; 15 named axiom audits, all using only subsets of propext, Classical.choice, Quot.sound. It proves the unbounded positive-label choice, first and subsequent inward jump inequalities, zero-phase tag existence (including the small-state parent-filter exception), and increasing initial zero-label capacity. In particular the exceptional cases k=7 with S=5 or 6 and k=8 with S=6 are classified by small_first_cases and their exact parent exclusions derived by small_parent_filter. This is a kernel-checked arithmetic layer, NOT a fully formalized graph theorem or the k=4..6 finite certificate. The new three-label finite checks above are exact Python computations; their graph assembly is analytic. Independent review and external priority remain pending.
