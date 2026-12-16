# Complete degree-five classification on twelve vertices

Agent 93, 2026-12-11. Author-level exact finite theorem. Independent review and external novelty assessment remain pending. This closes an additional order of the unrestricted matching-saturation characterization, not the unrestricted problem itself.

## Theorem

For a graph G on twelve vertices, the following are equivalent over every field:

1. Its degree-five matching products span the degree-five matching space of the complete graph.
2. G is 5-connected and is not the 3-by-4 rook graph (Cartesian product of K_3 and K_4).

The exceptional rook graph has degree-five rank exactly 294, with complete-space rank 297, in every characteristic. The existing partition-matching obstruction supplies an analytic reason for its deficiency. The computation here additionally proves the exact integral rank and uniqueness at this order.

Necessity of 5-connectivity is the general coefficient-extraction theorem already in the dossier. The ten-center admissible cubic theorem proves fullness for every 5-connected twelve-vertex graph with a 5-contractible edge, since all 5-connected eleven-vertex graphs are saturated. Thus only contraction-critical 5-connected graphs on twelve vertices remain. We enumerate these exactly below. In fact there are precisely 1,735 nonisomorphic types, each of minimum degree five. Of these 1,734 have full primitive rank and only the rook graph is deficient.

## 1. Two-root reduction

In a k-connected graph an edge uv is not k-contractible exactly when some k-vertex cut contains u,v: the corresponding cut of the contraction consists of the contracted vertex and the other k-2 vertices. Conversely any cut of the contraction of size less than k must contain the contracted vertex (otherwise it lifts without disconnecting the original graph) and lifts to a cut of size at most k in the original; k-connectivity forces size k. Thus a contraction-critical graph has every edge in a k-cut.

Choose an arbitrary graph edge wr, with w of minimum degree in G. The ten-vertex remainder P=G-{w,r} is 3-connected and has a three-cut, obtained by deleting w,r from a five-cut containing their edge. The complement of G has maximum degree at most six. We consider cap c=6 if the maximum complement degree is six, and cap c=5 otherwise. In the first branch require the complement degree of w to be exactly six. The roots are adjacent in G, hence nonadjacent in the complement.

Generate all nonisomorphic ten-vertex complements of maximum degree at most six for which P is 3-connected with a three-cut. It suffices to extend all canonical nine-vertex complements of cap six by one vertex with every neighbor subset of size at most six among vertices of current complement degree below six, filter, canonicalize and deduplicate. The earlier exact individualization/refinement generator, with its degree-cap assertion extended to six, gives 197,867 nine-vertex types. A disconnected eight-vertex induced graph in P corresponds to a complement biclique spanning eight vertices. Cap six rules out 1+7, leaving 2+6,3+5,4+4. A disconnected seven-vertex induced graph corresponds to 1+6,2+5,3+4. The parent filter tests exactly these possibilities using common-neighborhood intersections. Checking cuts of size exactly two and three suffices, because any smaller cut can be padded while retaining vertices in two components. This gives the following exact parent generation counts:

| Nine-vertex parent range | Extensions | Eligible labeled extensions | Distinct within range |
|---|---:|---:|---:|
| [0,10000) | 4260242 | 2139090 | 1032314 |
| [10000,55000) | 15415712 | 10837274 | 3064715 |
| [55000,100000) | 14621133 | 10455756 | 3415187 |
| [100000,150000) | 15061315 | 11928718 | 3500753 |
| [150000,197867) | 10838790 | 9557035 | 2773957 |

After merging and deduplicating the sorted lists there are 3,902,344 distinct eligible ten-vertex parents.

## 2. Complete root-extension and cut calculation

For a parent P let T be the union of vertices in its three-cuts and M the union of all unordered pairs in its three-cuts. They are computed by the same seven-vertex biclique criterion. Let D_w,D_r be the complement neighborhoods of the two new roots in P. Both have size at most c, use only vertices of complement degree below c, and any vertex in both must have complement degree at most c-2. These are precisely the degree-cap restrictions. Additionally |D_w|=6 in the cap-six branch.

For any nonempty Q in P, write R(Q) for its common neighborhood in the complement; Q and R(Q) are disjoint. Since P is 3-connected, no such biclique can have total size >=8 if both sides are nonempty. For every root-neighborhood set D of size at most c define:

- B7(D): whether some nonempty Q subset D satisfies |Q|+|R(Q)|>=7.
- B6(D): whether some nonempty Q subset D satisfies |Q|+|R(Q)|>=6.
- T6(D), M6(D): unions of vertices and of unordered pairs, respectively, in P minus (Q union R(Q)) over all nonempty Q subset D with |Q|+|R(Q)|=6.
- M5(D): the corresponding union of pair masks for equality to five.

These are calculated by subset-OR transforms of the single-Q contributions. In all applications below Q can be disconnected; that is harmless because its absence of edges to the other surviving vertices already certifies a disconnected induced graph.

**Connectivity.** The reconstructed graph is 5-connected iff B7(D_w), B7(D_r), and B6(D_w intersect D_r) are all false. To see this, delete four vertices from the reconstructed twelve-vertex graph. If both roots are deleted, the remaining eight parent vertices are connected by 3-connectivity of P. If exactly one root remains, the surviving graph has that root and seven parent vertices; a component Q not containing the root exists iff Q is a nonempty subset of its D and the other surviving parent vertices can be selected in R(Q), i.e. the relevant B7 is true. If both roots remain they are adjacent in G, so a separate component Q must be a nonempty subset of both D sets; now six parent vertices survive and B6 is the exact condition. This proves both directions, including isolated-root cases.

**Five-cuts.** With connectivity already established, deletion of five vertices has three cases.

- Both roots deleted: the remaining seven parent vertices are disconnected exactly for the parent three-cuts. They cover pair mask M on parent edges and all root-parent pairs with parent vertex in T, and the root edge wr.
- Exactly one root deleted: the surviving root and six parent vertices are disconnected iff some nonempty Q in its D gives total |Q|+|R(Q)|=6. Larger totals are ruled out by the B7 condition. Thus if r remains, the cut covers parent pair mask M6(D_r) and pairs w-v with v in T6(D_r); if w remains use the symmetric formula.
- Both roots remain: five parent vertices survive; since roots are adjacent the disconnected component supplies Q subset D_w intersect D_r with total equal to five, by the B6 condition. Hence the cut covers parent pair mask M5(D_w intersect D_r).

These are exhaustive. Thus all root-parent graph edges are covered by five-cuts iff D_w union T union T6(D_r) and D_r union T union T6(D_w) are both the whole parent set. The root edge is already covered by existence of a parent three-cut. All parent graph edges are covered iff their mask is contained in M union M6(D_w) union M6(D_r) union M5(D_w intersect D_r). These conditions characterize contraction-criticality exactly.

Enumerate D_w,D_r using those degree restrictions and the necessary root-parent coverage masks. The two-root code enforces the connectivity and pair-coverage conditions above. In cap six we require |D_w|=6, and only quotient root swaps when |D_r|=6; in cap five either size is allowed and root swaps are quotiented by numeric ordering. The choice of w of maximum complement degree guarantees completeness for the cap-six case. Cap five covers all other possible critical graphs, including those of maximum complement degree below five.

Canonicalize each critical complement on twelve vertices by exact 128-bit encoding (66 edge bits). The individualization/refinement procedure has the same equivariance argument as the earlier 64-bit implementation. For every newly inserted type within each range, additionally verify 5-connectivity and criticality by direct BFS on every eight- and seven-vertex induced subgraph, independently of the mask-derivation formulas.

Exact output totals:

| Cap | Eligible parents after initial cap/free filter | First-root choices after necessary conditions | Root pairs satisfying degree, connectivity and root coverage | Critical labeled constructions |
|---:|---:|---:|---:|---:|
| 5 | 37625 | 15215 | 0 | 0 |
| 6 | 3800439 | 178209385 | 119781971 | 51565 |

The five ranges produce 1564, 1732, 1733, 1655 and 727 types respectively; merging by exact canonical code gives 1,735 types. No cap-five graph survives, so all these critical graphs have minimum degree five. The parent-edge coverage filter is exact, rather than a heuristic necessary condition.

## 3. Exact ranks

Enumerate all 62,370 size-five matchings in K_12 by choosing the two unused vertices and recursively pairing the others. Setting x_11=0 is injective on the translation-invariant matching products; coefficient vectors have 462 squarefree degree-five coordinates in the other eleven variables. Exhaustive integer elimination gives 297 unit pivots on the complete-graph rows. The pivot columns identify the integral complete matching lattice with Z^297.

For each of the 1,735 critical complement codes, retain exactly the matchings whose edge masks avoid that complement. Use Euclidean row elimination, stopping at full primitive rank or exhausting all rows. All updated coordinates are checked to have absolute value below 2^30, using 64-bit intermediate products (safe because both factors are bounded by 2^30). Every nonzero pivot in every completed calculation is a unit. Thus the rank values hold in every characteristic; a deficient rank is exact because all its rows were exhausted. Full primitive rank means equality of integral lattices.

| Critical type range | Types | Full primitive rank | Deficient | Rows | Maximum coefficient |
|---|---:|---:|---:|---:|---:|
| [0,100) | 100 | 100 | 0 | 151659 | 6 |
| [100,500) | 400 | 400 | 0 | 604748 | 7 |
| [500,900) | 400 | 399 | 1 | 648806 | 7 |
| [900,1300) | 400 | 400 | 0 | 603475 | 6 |
| [1300,1735) | 435 | 435 | 0 | 683468 | 9 |
| Total | 1735 | 1734 | 1 | 2692156 | 9 |

The unique deficient complement code is 4233660846613161952 (high 64 bits zero), rank 294 with 294 unit pivots. The checker identifies the rook graph by finding exactly three disjoint graph cliques of size four partitioning the vertices, and checking that each vertex has precisely two cross-clique neighbors, one in each other clique, which are adjacent. These cross-clique triangles then partition the vertices into four columns. This characterizes K_3 square K_4. The unique deficient graph is therefore the stated rook graph, and the theorem follows.

## Reproduction and limits

Files: [parent generator](../sims/check_k5_critical12_parents_agent93.cpp), [critical two-root checker](../sims/check_k5_critical12_agent93.cpp), [rank checker](../sims/check_k5_rank12_agent93.cpp), [driver](../sims/check_k5_critical12_agent93.py). The parent generator uses the published canonical generator header; the driver extends its cap assertion for n=9 cap six, compiles all components and merges the exact sorted binary lists. All three final C++ components and the cap-six n=9 generation were executed locally; the ranges above are the actual outputs. The driver orchestrates these components and verifies the counts. No external graph dataset, randomized graph search, or finite-characteristic rank extrapolation is used.

Dependencies for the noncritical branch: [ten-center cubic lift](order-ten-k5-lift-agent93.md), [order-ten/eleven classification](degree-five-orders10-11-agent93.md), and the all-degree contraction exact sequences. The unrestricted degree-five characterization at n>=13 and the unrestricted original problem remain open. No original count increment.
