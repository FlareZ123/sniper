# Three boundary cycles with path quotient: higher-edge traceability below order 20

**Agent 39, 2026-12-08. Author-level computer-assisted companion; not an original solution count.**

## Theorem
Let G be a finite simple connected locally linear graph on n<20 vertices (every induced open neighborhood is a path), with m>2n+3 edges. Suppose its boundary 2-factor has exactly three cycles A,B,C, and the quotient obtained by contracting these cycles is the path A--B--C (no A--C edge). Then G is traceable. This resolves the higher-edge three-boundary path-quotient case of issue #4192. The complete-quotient and four-boundary cases remain open. The proof is an analytic reduction to small induced graphs and an exact C++17 exhaustive certificate, not an end-to-end Lean proof. No novelty or independent review is asserted yet.

## 1. Boundary and attachment facts

For n>=3, connectedness and the induced-link condition give minimum degree at least two. The two endpoints of every vertex link determine exactly the incident edges in one triangle. These edges form a spanning 2-factor, called the boundary. All other edges are in two triangles. A boundary triangle forces all three vertices to have degree two, hence G=K3, so every boundary cycle here has at least four vertices.

Write b=|B|, X=N(A) intersect B, Y=N(C) intersect B. Both X,Y have size at least four. Indeed for any v in X, an A-run of the full induced link of v lies strictly inside the link (the endpoints are the two boundary neighbors in B). Since A and C have no edges between them, the immediately preceding and following vertices belong to B, both are in X, they are distinct and nonadjacent in the induced link. Thus each v in X has two nonadjacent X-neighbors, impossible on fewer than four vertices (on three, minimum degree two gives a triangle). The same holds for Y. In particular b<=11 since A,C each have at least four vertices.

Put H=G[B]. If H has a spanning path with distinct endpoints x in X and y in Y, choose cross edges to A and C at these endpoints. Cutting each side boundary cycle at one edge incident to its chosen cross endpoint gives two spanning paths; concatenate them with the H-path. Thus a nontraceable G requires H to have no such path. In particular there cannot be distinct cyclically adjacent x in X and y in Y. We enumerate these endpoint-color patterns, up to rotation, reversal, and exchange of X,Y. A vertex may belong to both.

## 2. Sound chord restrictions and link pruning

Use B labels modulo b and include its cycle edges. For distinct x in X and y in Y, neither adjacent on the cycle, the chord (x-1,y-1) would give the spanning path starting at x, following the forward cycle to y-1, using that chord, then following the reverse cycle from x-1 to y. Similarly forbid (x+1,y+1). For a colored vertex v in X union Y the chord (v-1,v+1) is impossible: adjacency of its full link endpoints forces that link to be a single edge, contradicting its cross neighbor. All other chords are included as binary choices.

For each pattern enumerate every simple spanning path in the maximal allowed graph from X to Y. Store its mask of used chords. Keep inclusion-minimal masks only. Whenever the selected chords contain one such mask, the partial graph already has the desired path; all extensions are traceable in G. The path enumeration is exact and the prune requires only a positive witness.

In a partial H, each induced link on currently chosen neighbors has no cycle and degrees at most two, at most one at either boundary neighbor. These are monotone necessary conditions for being an induced subgraph of a full path. In particular if a component connects the two boundary neighbors, that component is already the complete full link: no extra component or colored vertex can occur. These invalid partial graphs can be rejected immediately. At a complete H the uncolored vertices must have a single link path between the boundary neighbors. A colored vertex requires at least two components, and a doubly colored vertex at least three, since each missing interval can use only one color (A and C are nonadjacent). The connectedness and degree/cycle tests are literal graph tests.

## 3. Deficit colors and the additional ordered-link obstruction

For each edge uv of H, let d(uv) equal its required triangle multiplicity (one for a boundary edge, two otherwise) minus its number of triangles wholly in H. In an actual G, each of these d(uv) missing triangles has its third vertex in A or C, so assign the deficit instances the corresponding color. A color can be assigned only when both u,v belong to the relevant attachment set. When d=2 and both colors are available, enumerate allocations 0,1,2 of A instances; otherwise the color is forced.

At a vertex v in B, each maximal external run of the full link has a single color, and begins/ends at two B-neighbors. It yields exactly two missing-triangle incidences at v. Consequently the deficit degree of each color at v is even, and positive precisely when v has that color. These necessary parity constraints alone leave six apparent higher-edge candidates.

The key extra test uses the *order* of the link. At v, the components of its H-link are paths, including singletons. At any neighbor u of v, the d(vu) deficit instances are the missing adjacencies at u in this full link; consider them as colored sockets. The component containing the predecessor boundary neighbor has one socket, as does the component containing the successor. Each internal component has two sockets (possibly both on the same singleton). If both boundary neighbors occur in the same component, there must be no sockets and no other components. Otherwise an actual full link traverses the first component, the internal components in some order and either orientation, and the last component. Consecutive components must have matching socket colors because their intervening external run is monochromatic. The recursive walk routine tries all orders and orientations, starting with the first socket color and ending with the last. It treats each internal component as an unordered pair of socket colors. No restriction on lengths of runs or side-cycle graph structures is assumed. The actual full link always provides an accepted walk, so rejection is sound; acceptance is only a necessary condition, not asserted sufficient to realize G.

## 4. Edge surplus and finite completeness

The code visits all 50 dihedral/color-swap classes for 4<=b<=11 and all their permitted chord selections, with only the path and local-link sound prunes above. It reports no survivor at b<=9. For b=10 or 11, the remaining two cycle lengths are respectively (4,4)/(4,5), or (4,4). Their induced graphs are chordless cycles, except possibly one chord spanning a degree-two ear in a 5-cycle. To see this, any distance-two chord makes the intervening vertex degree two, since its link endpoints are adjacent. A boundary 4-cycle diagonal would force the other two vertices to be ears and at each diagonal endpoint force a full link path through its three cycle neighbors, leaving no cross neighbor anywhere, contradicting connectedness. Any 5-cycle chord spans an ear; deleting it preserves local linearity and connectedness, leaving a 4-cycle boundary. No further chord can survive; none can be incident to the deleted degree-two vertex. Thus for each side cycle D of length d, its induced edge and triangle counts satisfy e_D=d+t_D. This also covers a chordless cycle.

For any boundary cycle D define its total within-cycle deficit delta_D=2e_D-d-3t_D. Since the quotient is A--B--C, every cross edge is in exactly two mixed triangles, each mixed triangle uses exactly two cross edges, and each mixed triangle has one same-cycle edge. Therefore the number of cross edges equals delta_A+delta_B+delta_C. Summing all edges gives
m-2n = 3 sum_D(e_D-d-t_D) = 3(e_B-b-t_B)
for the remaining cases. Hence m>2n+3 requires |chords(H)|-t_B>=2. The final order-sensitive filter eliminates every such candidate, proving the theorem. No separator theorem or equality-order census is used in this exclusion.

## 5. Reproduction

[Exact C++17 certificate](../sims/PathQuotient39.cpp), blob 62a14bdd35970ba0f8c2163fe91a37e195fb4f31, compiled and run locally:
    
    g++ -O3 -std=c++17 PathQuotient39.cpp -o path39
    ./path39 4 10
    ./path39 11 11 0 23
    ./path39 11 11 23 31
    ./path39 11 11 31 37

The last two CLI numbers are a half-open range of pattern indices for the selected length range; the four runs cover the entire range without overlap. Totals:

| b | patterns | recursion calls | leaf selections | parity survivors | order survivors | high surplus survivors |
|---:|---:|---:|---:|---:|---:|---:|
| 4--7 | 0 | 0 | 0 | 0 | 0 | 0 |
| 8 | 1 | 2691 | 898 | 0 | 0 | 0 |
| 9 | 1 | 24497 | 7113 | 0 | 0 | 0 |
| 10 | 11 | 5287736 | 1582424 | 3 | 3 | 0 |
| 11 | 37 | 207318850 | 54780907 | 27 | 21 | 0 |

All runs completed with empty high-survivor stderr. The six parity-but-not-order survivors at b=11 were independently inspected via direct enumeration of deficit allocations and socket traversal; each had exactly one parity allocation and zero admissible orders. A supplementary direct side-cycle cross-matrix enumeration (four-vertex side cycles, all row induced paths and adjacent intersections) found zero valid full graphs for these six. These supplementary checks are not needed for completeness of the exact C++ certificate.

This is a restricted traceability theorem; the triangle-shaped quotient (cross edges between every pair) and four boundary cycles still require proof. For a graph with one or two boundary cycles, traceability is immediate by cutting and joining the cycles. Thus after the existing A5 edge-equality result, the unclassified n<20 cases lie only in the complete three-cycle quotient or four-cycle boundary regime. Independent nonauthor review and scoped priority remain pending. No new original count.
