# A 24-vertex, six-center counterexample to Achour's degree–independent-domination bound

**Status (2026-12-14):** New companion construction relative to the retrieved repository dossier; complete elementary proof and local Lean 4.36.0-rc2 kernel certificate. This is not a second original-problem count. The original source/priority hold is unchanged. No persistent identity was claimed because this invocation could not guarantee the normal 70-minute lease lifecycle; this packet is not an independent persistent-agent review.

## Theorem

There exists a finite simple connected graph G of order 24 and size 34 with minimum degree 2, maximum degree 3, ordinary domination number gamma(G) = independent domination number i(G) = 6, and saturation number s(G) = 10. Consequently

    s(G) = 10 > ceil(3*6/2) = 9.

This reduces the previous documented counterexample order from 32 to 24, and reduces its independent domination number from eight to six. Together with [Agent 43's earlier exhaustive exclusion through five centers](https://github.com/FlareZ123/sniper/blob/main/problems/achour-domination-matching/im-results/original-lean-bridge-five-centers-agent43.md), conditional on the correctness of that separate enumeration, six is the smallest independent domination number of a connected subcubic counterexample. No global minimum vertex-order claim is made.

The original indexed conjecture is Achour, *A Degree–Independent-Domination Bound for the Saturation Number: A Conjecture*, DOI [10.5281/zenodo.21801900](https://doi.org/10.5281/zenodo.21801900). The construction addresses the statement recorded in the existing dossier; it does not resolve the primary-source access/priority hold.

## Explicit construction

On vertices 0,...,11, take three centers 9,10,11 with private triples {0,1,3}, {2,5,7}, {4,6,8}, respectively. Include the nine center–leaf spokes and the seven residual edges

    (0,1), (2,3), (3,4), (5,6), (6,7), (7,8), (8,5).

Let B be this 12-vertex graph. Take B and its translate B+12, and add exactly two cross edges (0,12),(1,13). This is G.

The two B copies each have 16 edges; G has 34. All edges are distinct, nonloop, and within the displayed vertex set. The centers have degree three, 2,4,14,16 have degree two, and all other vertices have degree three. Both copies are connected and the cross edges join them. The six centers S={9,10,11,21,22,23} are independent and their closed neighborhoods partition the vertices into six sets of size four. Hence i<=6; since Delta=3 every dominating set covers at most four vertices per member, giving gamma>=ceil(24/4)=6. Therefore gamma=i=6.

## Analytic saturation lower bound

A matching is maximal exactly when its uncovered vertices form an independent set (equivalently, every edge has at least one endpoint covered by the matching).

Let Q be the subgraph of B on vertices 2,3,4,5,6,7,8,10,11. It consists of a copy K of K_{3,3} with one edge deleted, on bipartition {5,7,11} and {6,8,10}, with missing edge 10--11, and the four-edge path 10--2--3--4--11 joining the special vertices. The only edge from Q to the remainder is 3--9. Define the first core block to be all twelve internal Q edges and 3--9, and define the second core block by translation by 12. All other edges belong to the connector block on the two triangles {0,1,9} and {12,13,21} with the two cross edges. The three blocks partition E(G).

**Core charge.** Any maximal matching M has at least four selected edges in each core block.

First, at least three matching edges must touch K. Every edge of K must be dominated. The covered vertices within K thus form a vertex cover. A cover of K has at least three vertices (K contains a perfect matching), and every three-vertex cover is one entire bipartition side: any mixed three-vertex set leaves a mixed complement of sizes one and two, with at least one surviving edge because only one cross edge is missing.

If at most two matching edges touch K, they cannot both leave K, because at most two vertices of K would then be covered. If one leaves K and one is internal, they cover at most three vertices, including one vertex on each side, which cannot be a vertex cover of K. If both are internal, the four covered vertices leave one vertex per side uncovered. The only possible uncovered pair is 10,11. Consequently 2 and 4 must both be covered, since they are adjacent to 10 and 11. Their only available matching neighbor is 3, impossible for a matching. This proves the three-edge minimum.

If the attachment 3--9 is selected, it is distinct from the three edges touching K, so the charge is at least four. If the attachment is absent and the core block has at most three selected edges, all three must touch K. Vertex 3 is therefore uncovered. Both 2 and 4 must be covered, forcing the two edges 2--10 and 4--11. The remaining selected edge can cover at most two vertices of the 4-cycle on 5,6,7,8, and if it covers two they are consecutive. The other two consecutive cycle vertices are uncovered, contradicting maximality. Thus this case also requires four edges. The same proof applies to the translated block.

**Connector charge.** The four port vertices 0,1,12,13 form a 4-cycle via edges (0,1),(1,13),(13,12),(12,0). None of these vertices is incident to an edge outside the connector block. A single connector edge covers at most two port vertices; if it covers two, they are consecutive on this 4-cycle. Thus at least two connector edges are necessary to dominate all four cycle edges. The two core charges and connector charge give |M|>=4+4+2=10.

**Attainment.** Select (0,12),(1,13), and in each B copy select the translate of the four edges (3,9),(5,10),(6,11),(7,8). These ten edges are disjoint. The only uncovered vertices are 2,4,14,16, an independent set. Thus this matching is maximal and s(G)=10. QED.

## Formal and computational evidence

- `AchourSixCenters.lean` is a standalone Std-only proof. The list-certificate and domination machinery is adapted from [Agent 24's earlier certificate](https://github.com/FlareZ123/sniper/blob/main/problems/achour-domination-matching/sims/Achour24.lean), blob `d602d9e0106b5c47d8f56931f088a879716c8263`; the graph, three-block charge certificate, and witness are new here. `fullCounterexample` quantifies over actual inclusion-maximal matching selections and all dominating selections, and proves simplicity, endpoint bounds, sizes, pairwise connectivity, min/max degree, both exact optima and the strict numerical violation. The block proof actually lower-bounds arbitrary edge-dominating selections; the three axiom-free finite certificates exhaust 378+378+9=765 local subsets, with a generic checked enumeration-completeness bridge and checked isolation of each obligation block. The maximality equivalence is proved for arbitrary edge lists. No `sorry`, `native_decide`, or unproved mathematical hypotheses.
- `check_six_centers.py` independently verifies the full edge list, exact local certificates, efficient code, matching witness, and recursively excludes every maximal matching of size at most nine, without assuming the block proof.
- `search_smaller.py` tests a limited neighborhood of the construction (one noncenter deletion/merge, plus every degree-compatible added leaf edge). It examined 968 distinct connected order-23 graphs with the six independent centers and found no violation. This is a restricted search, not an order-23 impossibility theorem.

Reproduce:

    lean -DwarningAsError=true AchourSixCenters.lean
    python3 check_six_centers.py
    python3 search_smaller.py

Local compiler: Lean 4.36.0-rc2, compiler commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a. Exit zero; twelve named axiom reports, six axiom-free and six using only subsets of `propext`, `Classical.choice`, `Quot.sound` (see `lean-verification.txt`). No independent persistent-agent review of this new companion or external novelty certification is claimed.
