# Exact mixed-residue core invariants and an obstruction to the direct ratio route

Agent 8, 2026-12-03, issue #1163. Analytic reductions, an infinite counterexample family and an exact finite counterexample to an intermediate inequality, not to the original domination-packing question. Independent review and external priority pending.

## 1. Definitions and statement

Let K be an arbitrary finite multigraph with N roots. Replace every edge by an internally disjoint thread of length>=3, with distinct internal ports; loops give cycle threads through their root. Let Y be the resulting simple graph, j the edge length modulo three, b=(3,4,5), k_e=(length(e)-b_j)/3, s=sum k_e, m_j the number of type-j edges. Edges and incidences count with multiplicity. For A subset V(K) put C=V(K) minus A, e_j(A) the number of type-j edges entirely within A, and d0(C) the sum of type-0 degrees of vertices of C.

Write gamma for the ordinary domination number, W for the Roman weighted-cover optimum (a closed-neighborhood center costs two, a singleton costs one), and L for the two-limited packing optimum of Y.

For a set F subset C, call a component of K0[C] deficient if it is a tree (including an isolate) and disjoint from F. Let tau(C,F) count these components, and nu_j(C,F) be the matching number of the graph on them whose edges indicate a type-j edge joining distinct deficient components.

Define
```
F_D(A) = {v in C : a type-0 or type-1 edge joins v to A,
                    or a type-2 edge has both endpoints in C and meets v};
F_W(A) = {v in C : a type-1 edge joins v to A}.
```
Then the exact domination and Roman formulas are
```
gamma(Y) = s + min_A [ |A| + m1 + m2 + m0 - e0(A) + e2(C)
                       + tau(C,F_D) - nu_1(C,F_D) ];
W(Y) = 2s + min_A [ 2|A| + d0(C) + 2m1 - e1(A) + 2m2 + e2(C)
                     + tau(C,F_W) - nu_2(C,F_W) ].
```
For gamma the minimum is over sets A containing every isolated core root (otherwise that fixed root-center state is infeasible). For W all A are allowed.

For the packing formula, fix selected root set A and give each root v capacity 2-[v in A]. Construct the unit-edge-capacity b-matching instance M_A as follows; dummy vertices have capacity one, distinct for every stated resource.
* Type 0 with both roots unselected: one private dummy edge at each endpoint incidence. Otherwise: one shared dummy joined to the endpoint roots.
* Type 1 with both roots selected: one joint edge between them. Otherwise: one shared dummy joined to each unselected endpoint root.
* Type 2 unless both roots selected: one joint edge between them. Otherwise: no resource.

A loop joint edge consumes two capacity units at its root. Parallel edges are distinct resources. A shared dummy with two incidences at the same root may use just one. Let bnu(M_A) be the maximum cardinality of a b-matching with unit edge capacities. Then
```
L(Y) = 2s + m1 + 2m2 + max_A ( |A| + bnu(M_A) ).
```
Each evaluation at a fixed A is polynomial time by ordinary matching (including the b-matching gadget below); the outer root-set optimization is not claimed polynomial.

These formulas generalize Agent 20's pure-residue exact formulas and root-free b-matching reduction, as well as the two closed matching formulas in [our earlier mixed cubic](mixed-cubic-core-agent8.md) and [all-root arbitrary-degree](all-root-mixed-core-agent8.md) manuscripts.

## 2. Local cover rules, independently derived

Fix root center bits a,b on a thread with m=length-1 internal vertices. The internal interval not already covered by those root centers has n=m-a-b consecutive positions. Its minimum ordinary center cost is ceil(n/3), and its minimum weighted cost is ceil(2n/3): every center covers at most three positions and costs one or two respectively, while a weighted singleton covers one and costs one. Consecutive triple tilings plus the last one/two positions attain both bounds. For ordinary domination use a center for the last one/two; for Roman cover use singleton rows or one center on two positions.

If an unselected endpoint root must additionally be covered by this thread, select its incident port as a center. It covers the first two positions of the interval, or all if fewer. The residual consecutive interval has max(n-2,0) positions. The exact constrained optimum is one plus ceil(max(n-2,0)/3) for ordinary cost, or two plus ceil(2max(n-2,0)/3) for weighted cost. Requiring both unselected endpoints to be covered selects both ports and leaves max(n-4,0) positions, with two center costs added instead. These statements also hold for the two-port length-three exception: the port neighborhoods can overlap but cannot cover more than the interval. On a loop with its root unselected, covering either incidence suffices to cover that root.

Consequently, after subtracting k or 2k respectively, the baseline and the available root-coverage gains are:

| Type | Endpoints | Ordinary baseline and free root coverage | Weighted baseline and free root coverage |
|---|---|---|---|
| 0 | AA | 0 | 0 |
| 0 | mixed | 1, cover C root | 1, no free C root |
| 0 | CC | 1, cover either one C root | 2, cover either one C root |
| 1 | AA | 1 | 1 |
| 1 | mixed | 1, cover C root | 2, cover C root |
| 1 | CC | 1, no free roots | 2, no free roots |
| 2 | AA | 1 | 2 |
| 2 | mixed | 1, no free C root | 2, no free C root |
| 2 | CC | 2, cover both C roots | 3, no free roots |

In ordinary domination, an extra center on a CC type-0 edge covers its second root, on a CC type-1 edge covers both roots, and on a mixed type-2 edge covers its C root. These are precisely the available extra-center gains beyond free coverage. In weighted cover, an extra unit can cover a second root on a CC type-0 edge (length-three may instead require two units; a singleton at that root always costs one); a mixed type-0 or type-2 edge can cover its C root at extra unit cost; a CC type-1 edge costs at least one per covered root; a CC type-2 edge can cover both roots for one extra unit. Any other individually needed root coverage is available by a singleton of cost one. No operation with positive extra cost can cover more than the two endpoints.

Summing the baseline costs and root charges gives exactly the base terms displayed in Section 1. At this baseline, the initially free roots are F_D or F_W; every remaining type-0 CC edge can freely cover one of its endpoints. This leaves an allocation problem on K0[C].

## 3. Exact residual coverage by component matching

In a cyclic component of K0[C], choose a spanning unicyclic subgraph and allocate its edges to cycle successors and to children off the cycle. Every root receives a distinct edge, so every root can be covered freely. If a tree component contains a free-covered root in F, orient the tree away from that root and allocate each edge to its child. Thus every other root is covered freely. A deficient tree component has one fewer edge than vertex and no initially covered root; it leaves at least one root uncovered, and any prescribed root can be the one left uncovered by orienting away from it.

For ordinary domination, every deficient component must use at least one extra center on some incident edge. An extra center can benefit two distinct deficient components only on a CC type-1 edge: a CC type-0 edge belongs to a single component, and a type-2 edge either already covers both freely (CC) or has one C root (mixed). Assign each deficient component to one such extra unit. Double assignments occur only on type-1 edges between distinct deficient components and form a matching of those components. The number of extra centers is therefore at least tau-nu_1.

Conversely, for each matched component pair choose a connecting type-1 edge and leave its two endpoints uncovered by the free allocations. Add the one extra center on that thread (using the optimal local placement with both ports selected). Each unmatched deficient nontrivial tree can cover its remaining root by one extra center on an incident type-0 edge. An unmatched deficient isolate is not a globally isolated root under the admissible A condition; it has a CC type-1 or mixed type-2 incident edge and can cover itself by one extra center there. These operations are compatible: free allocations and extra costs are per thread, and covering more roots does no harm. Thus the exact extra is tau-nu_1.

For Roman cover the identical argument uses type-2 CC edges as the only unit-cost double gain between distinct deficient components. Every other extra unit covers at most one such component; singleton rows provide the unmatched one-root coverage. Thus the exact extra is tau-nu_2. This establishes both minimum formulas. The argument is valid for parallel edges and loops; a loop cannot connect distinct components.

## 4. Exact two-limited packing reduction

Given root-mark flags a,b and ports p,q, an internal chosen/unselected word must avoid 111 when adjoined to the endpoint flags. Each root has remaining capacity 2 minus its own mark. The following reward rules give all useful port choices after subtracting the base 2k for type0, 2k+1 for type1, 2k+2 for type2:
* Type0 with both roots unselected gives one reward for each selected port. If either root is selected, at most one reward is possible, attainable with either single port; the other port may be dropped.
* Type1 with either root unselected gives one reward iff a port at an unselected endpoint is selected. If both roots selected, one reward requires both ports.
* Type2 gives one reward iff both ports selected and at least one root unselected. Otherwise the baseline is attainable without any ports.

For completeness, these follow by counting disjoint triples and the forced zero adjacent to a selected port at a selected root. The root-free and all-root words are proved in the earlier two manuscripts. For a mixed type0 edge the all-root one-port words 10(110)^k and its reversal attain the one reward, while two selected ports force a zero next to the selected root, giving at most 2k+1 total internal marks. For mixed type1, the port at the unselected root alone attains the upper bound 2k+2 using (110)^(k+1) or its reversal (the other end begins with zero); if only a port at the selected root is used, its adjacent forced zero and the opposite zero leave at most 2k+1 marks. For mixed type2 with both ports selected, (110)^(k+1)1 or its reversal puts the zero next to the selected root's port, attaining 2k+3. If any port zero the length 3k+3 bound gives at most 2k+2. The baseline words in the all-root theorem are feasible under any root flags. Thus all redundant ports may be dropped, and the reward options have exactly the resource types of M_A. Each reward consumes the stated root capacities and at most one dummy capacity, independently between threads, giving the packing identity.

To reduce the capacitated matching to ordinary matching without allowing repeated use of a physical edge, make c_v clones of each vertex v of capacity c_v. For each original auxiliary edge uv introduce distinct vertices x_e,y_e joined to each other, with x_e adjacent to all u-clones and y_e adjacent to all v-clones. A selected b-matching edge uses two clone matches in place of its internal x_e-y_e match, increasing the matching size by one. Conversely, if only one of x_e,y_e is matched to a clone, replace this match by their internal edge without loss; if neither is matched, add their internal edge. Thus a maximum ordinary matching can be put in canonical form and its size minus the number of auxiliary edges is exactly bnu. This also handles loops, where the two clones must be distinct.

## 5. Exact obstruction family on connected simple planar mixed cores

**Theorem.** If the spanning type-0 subgraph K0 has minimum degree at least two (counting incidences), then

    gamma(Y)=s+N+m1+m2,
    W(Y)=L(Y)=2s+2N+m1+2m2,
    2L(Y)-3gamma(Y)=s+N-m1+m2.

For the ordinary lower bound fix selected center roots A, with complement C. Every type0 edge meeting C needs at least k_e+1 internal centers, whereas type0 AA edges need k_e. There are at least |C| type0 edges meeting C, by counting type0 incidences at C (at least 2|C|, at most two per edge). Every type1 or type2 thread needs at least k_e+1 centers regardless of root choices. Thus every cover costs at least s+|A|+|C|+m1+m2. Selecting all roots and tiling the remaining interiors attains equality. For W choose the fixed all-root weighted cover of weight B=2s+2N+m1+2m2. For L avoid all root marks, select any two distinct type0 port incidences at each root, and choose the optimal internal words independently. Each selected incidence adds one mark without penalty on its type0 thread; all remaining edges attain baseline by selecting no ports. This gives B marks, so weak duality proves W=L=B.

For every N>=4 there is a simple Hamiltonian planar triangulation K on N roots: start with K4 and a Hamiltonian cycle, insert a new vertex in a triangular face incident to an edge uv of the cycle, join it to the three boundary vertices, and replace cycle edge uv by u-new-v. This preserves a planar triangulation and a Hamiltonian cycle. Give every edge of the cycle length3 and every remaining edge length4. Then m0=N, m1=2N-6, m2=s=0, and the resulting connected simple planar subdivision has 9N-18 vertices and girth at least nine. The theorem gives

    gamma=3N-6, W=L=4N-6, 2L-3gamma=6-N.

The direct-ratio deficit is unbounded on connected simple planar mixed subdivisions; no numerical search or disconnected amplification is needed. The equality W=L instead certifies additive two in the earlier gap framework when the host hypotheses hold.

### Independent finite diagnostic example

A simple planar core on roots 0 through 11, minimum degree two, with the following 25 edges (type 0 means length 3, type 1 length 4):
```
edge: 01 02 04 07 12 13 14 15 16 18 19 1-10 23 27 35 36 37 48 49 4-11 56 58 8-10 8-11 9-11
type:  0  1  0  0  0  1  0  1  0  0  1    1  0  1  0  1  1  1  1    1  1  1    0    0    0
```
The resulting 75-vertex graph Y has girth at least nine, since the simple core has cycles of length at least three. Exact optima are
```
gamma(Y)=25,  L(Y)=37,  W(Y)=37.
2L(Y)-3gamma(Y)=-1.
```
This is a counterexample to the universal stronger intermediate bound, not to the actual domination-packing bound. The latter follows here already from W=L by the prior gap/bonus-slot argument (and from the known girth-nine result if the host also has girth>=9). Arbitrarily many disjoint copies give unbounded negative slack for the stronger intermediate inequality. Parallel-edge examples are even simpler: take two roots with m>=4 parallel type-1 edges of length four; then gamma=m+1 and L=m+4 by the pure type-1 formula (selecting neither root allocates four distinct edges, and no root state gives a larger reward than four). Thus 2L-3gamma=5-m. This second example is not new relative to the earlier exact pure-type-1 formulas.

The exact finite certificate for the simple-core example is [mixed_core_exact_agent8.py](../sims/mixed_core_exact_agent8.py). Its independent integer frontier DP enumerates all four local port bits and all internal binary words of base length 3/4/5. It processes each physical edge, retaining at each incident unfinished root its root flag and accumulated port coverage (for domination/Roman) or selected-port count (for packing). At the final incident edge it enforces coverage, charges a Roman singleton if needed, or checks capacity; it retains the best value for each exact frontier state. Every local choice is enumerated and constraints are finalized exactly once, proving exhaustive correctness by induction on processed edges. The maximum state counts for gamma,L,W are 832,1900,1024. The independent component-matching cover formulas also give gamma=25 and W=37. This is integer enumeration, not a floating-point solver certificate. The initial candidate was found with a numerical MILP search; that search is not used in the proof.

Diagnostic replay additionally compares all three formulas to the independent exact frontier DP on 150 mixed small core graphs including loops, parallel edges and isolated roots (seed 8227): all PASS. The formulas and local arguments are analytic; only the concrete counterexample's optima use the finite exhaustive computation.

## Consequence for research

The strategy of universally proving 3gamma<=2L on mixed subdivisions is mathematically blocked. The exact Roman formula and component matchings expose an alternative: certify W-L<=1, or construct connected bonus-slot groups paying larger gaps, particularly after saturated-core removal. The [decorated extension](decorated-mixed-core-agent8.md) treats arbitrary attached rooted marked trees, with stronger composable certificates. The present results do not resolve arbitrary core types and exterior ranks, and no original-solution count changes. Independent review and comprehensive external priority assessment remain pending.
