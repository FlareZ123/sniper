# Complete degree-five classifications on ten and eleven vertices (A93)

Date 2026-12-11. Author-level, characteristic-free finite theorem for Grinberg–Kirillov–Shapiro Problem 5.22; independent review and external priority pending. The unrestricted original remains open.

## Theorem

Let G be a finite simple graph on n vertices, and let P_5(G) be the span over an arbitrary field F of products of five edge differences along matchings.

* For n=10, G is 5-saturated if and only if G is 5-connected, has no balanced partition into two five-vertex sides whose crossing bipartite graph has at least three connected components, and is not the graph obtained by adjoining a universal vertex to the 3-by-3 rook graph.
* For n=11, G is 5-saturated if and only if it is 5-connected.

The positive results hold integrally as matching lattice equalities. There are exactly 86 nonisomorphic 5-connected deficient ten-vertex graphs. The complete rank distribution over every field is:

| Rank | Number |
|---:|---:|
| 30 | 1 |
| 37 | 5 |
| 38 | 1 |
| 39 | 4 |
| 40 | 21 |
| 41 | 54 |
| 42 | 102544 |
| Total | 102630 |

All 85 balanced-cut exceptions and the unique universal-rook exception are detected by the explicit stated criterion; the rook-join has rank 38 and maximum crossing-component count 1. No further obstruction occurs at these orders.

## 1. Finite graph generation, without an external graph database

Work with complement graphs. On n=10 and n=11, a 5-connected graph has complement maximum degree at most 4 and 5, respectively. On ten vertices the complement cap 4 gives exactly the 5-connectivity criterion of no K_{2,4} or K_{3,3} subgraph. On eleven vertices the cap 5 gives the criterion of no K_{2,5} or K_{3,4}. In either case deleting four vertices leaves six or seven, each with a surviving neighbor by minimum degree five. A disconnected residual graph admits a partition into two nonempty unions of components, each of size at least two; the smaller side has size two or three. Conversely such a complement biclique gives the disconnection. For the ten-vertex **4-connected parent** used in Section 4, minimum degree at least four and deletion of three leave seven with a surviving neighbor, so the same cap-5 biclique criterion is exact.

The [canonical generator](../sims/check_k5_canon_agent93.cpp) recursively enumerates the complement graphs of maximum degree at most cap. Start with the empty graph, and from each representative on m-1 vertices append one vertex with each possible neighbor subset of size at most cap among vertices of degree less than cap. Canonicalize and deduplicate. Every target graph has a deletion parent of the required cap, so by induction at least one labeled representative is produced.

Canonicalization uses a complete individualization/refinement search. Start with the ordered degree partition; refine each cell by the vector of counts of neighbors in each ordered cell, using deterministic signature order. If no further split is possible, individualize each candidate vertex in the first smallest nonsingleton cell, placing the singleton before the remaining cell, and recurse. Take the minimum edge-mask code over the discrete leaves. Two candidates with identical neighbor sets outside their pair are twins; their swap is an automorphism preserving every current cell, so only one twin branch is needed. Every refinement, cell choice and individualization is equivariant under graph isomorphism, and every discrete leaf encodes an actual relabeling. Thus isomorphic graphs have equal codes; equal codes imply isomorphism. The search makes no heuristic isomorphism decisions. Hash tables compare full integer codes, not hash values alone. The code at most uses 55 bits on the relevant orders.

The observed counts at orders 1 through 10 are:
 
    cap4: 1 2 4 11 34 122 510 2590 15471 108376
    cap5: 1 2 4 11 34 156 888 7459 84245 1249973

The last extensions involve 1,355,961 and 14,720,459 canonicalization calls respectively. No precomputed external list is required.

## 2. Exact ranks at order ten

All 945 complete perfect matchings are enumerated by pairing the least unused vertex with every other unused vertex recursively. Set the last variable to zero, which is injective on the translation-invariant matching products. Expand the signed endpoint choices into the 126 degree-five squarefree monomial coordinates of the other nine vertices. The complete set is reduced by unit-pivot row additions to a triangular integral basis with 42 pivots. Restriction to those pivot coordinates is injective on the entire complete span and remains so over every field: the triangular 42-by-42 submatrix is unimodular, and the basis spans the complete rows integrally. Thus the remaining exact ranks can be computed in 42 coordinates.

For each graph, retain precisely the matching rows whose edges avoid the complement. Euclidean pivot elimination uses subtraction of an integer multiple, sign change, and exchange; the positive pivot strictly decreases on a nonzero remainder. These operations preserve the integral row span. Intermediates are checked in 128-bit arithmetic before conversion to signed 64-bit. If every pivot is +1, the rank is the same over every field; for full rank the row lattice is the complete integral lattice. A full rank computation may stop early; a deficient computation processes every allowed row.

The [order-ten checker](../sims/check_k5_order10_agent93.cpp) enumerates all canonical complements of degree cap 4, keeps exactly the 5-connected graphs by the biclique criterion, and processes them in descending complement edge count. Whenever a graph is certified full, deleting any complement edge yields a supergraph of the original graph and is necessarily full. The canonical code of each such immediate supergraph is marked. Later full marked graphs propagate this certification to their own children. No deficient graph can be skipped via this monotonicity. There were 492 direct rank computations, 406 direct full certificates, and 102,138 further monotone full certificates. All 86 deficient direct ranks had only unit pivots and exhausted every matching.

For every eligible graph, the checker also tests every balanced cut (126 unordered five-plus-five choices; fix vertex zero on one side) and counts connected components of its spanning crossing graph by bitset BFS. A 5-connected graph admits a perfect crossing matching for each balanced cut: otherwise a vertex cover of size at most four, by König's theorem, would disconnect nonempty sides. Thus the number of crossing components is at most five. The early stop at five in the checker is sound. A separate canonical code comparison tests the universal-rook graph. Both implications of the stated criterion are verified: zero unexplained deficient graphs, zero unexpected full graphs. For context the known balanced-component obstruction also follows from the co-bipartite maximal completion theorem; the universal-rook obstruction follows from coefficient extraction at its universal vertex and the deficient degree-four rook. The finite theorem itself does not depend on these external obstructions being complete.

Output (all integer computations):
 
    eligible=102630 direct=492 directFull=406 monotone=102138 unknown=0 nonunit=0 unexpectedPositive=0 rows=35721 largest=3
    rank 30 direct 1
    rank 37 direct 5
    rank 38 direct 1
    rank 39 direct 4
    rank 40 direct 21
    rank 41 direct 54
    rank 42 direct 406
    bad cutcomp 1 count 1
    bad cutcomp 3 count 80
    bad cutcomp 4 count 4
    bad cutcomp 5 count 1

The complete rank-42 count is 406+102138. The checker writes the 86 canonical bad complement masks and their ranks to order10_bad.txt; this generated file is the input of the inverse-split computation.

## 3. Eleven-vertex graphs with a 5-contractible edge

An edge uv of a 5-connected graph is 5-contractible if its simple contraction J is still 5-connected. For any such edge of an eleven-vertex graph, both endpoint degrees are at least five. If the order-ten contraction is 5-saturated, the [order-nine admissible-span theorem](order-nine-k5-lift-agent93.md) and A12's general contraction exact sequences give 5-saturation of the split graph. It remains to check splits of the 86 deficient contractions.

For each deficient contraction J and every choice of its split vertex w, put C=N_J(w), d=|C| (5<=d<=9). A split into adjacent u,v is specified by attachment sets A,B with A union B=C and |A|,|B|>=4. Every such split is 5-connected: if neither split endpoint is deleted, contract their edge and use 5-connectivity of J after at most four deletions; if exactly one endpoint is deleted, the core J-w remains connected after at most three deletions and the other endpoint still has a neighbor; if both are deleted, the core remains connected after at most two deletions. Here J-w is 4-connected. Consequently one may shrink overlapping attachments on any side of size>4 until either both sizes are four or the sets are disjoint. Since d<=9, the latter minimal case is 4+5 at d=9. This only deletes graph edges and preserves all hypotheses. It is enough to check those minimal splits by saturation monotonicity.

The [inverse-split checker](../sims/check_k5_splits11_agent93.cpp) enumerates each four-subset A of C. At d<=8 it sets B=(C minus A) union I for every I subset A of size 8-d and retains just A<B to quotient the endpoint swap. At d=9 it sets B=C minus A, the unique size-five complement. All old edges away from w are preserved, uv is present, and the prescribed attachments are exactly installed. The checker independently verifies the connectivity criterion for each split. Canonicalize these eleven-vertex complements, obtaining 4,801 nonisomorphic minimal split graphs from 20,126 labeled constructions.

For order eleven the 10,395 complete 5-matchings are enumerated by selecting the unique unused vertex and recursively pairing the other ten. The complete coefficient rank is 132, with 132 unit pivots among 252 monomial columns after the final variable is set to zero. The same integral projection and exact elimination arguments apply. All 4,801 minimal graphs have full unit rank 132:

    generated=20126 types=4801
    bad=0 nonunit=0 rows=2764071 largest=7
    rank 132 count 4801

This proves saturation for every 5-connected eleven-vertex graph having a 5-contractible edge, including every split of the universal-rook graph.

## 4. All contraction-critical eleven-vertex graphs

A 5-connected graph G has no 5-contractible edge iff every graph edge belongs to some five-vertex separator. Indeed, contracting uv fails 5-connectivity precisely when deleting the merged vertex and three other vertices disconnects the contraction (deletions avoiding the merged vertex preserve connectivity by the original hypothesis), equivalent to deleting u,v and those three vertices in G. Smaller cuts can be padded, retaining two separated vertices. Conversely a five-vertex separator containing u,v gives a four-vertex separator of the contraction.

Deleting five vertices from an eleven-vertex graph leaves six, possibly with isolated vertices. Every disconnected such graph has a spanning partition with sizes 1+5, 2+4 or 3+3, so all five-vertex separators are exactly complements of six-sets supporting a corresponding complete biclique in the complement. In a 5-connected graph of complement degree cap 5, K_{2,5} and K_{3,4} are absent. Therefore the list is generated without missing any subset: each vertex of complement degree exactly five gives one 1+5 biclique; each pair with exactly four common complement neighbors gives one 2+4 biclique; each triple with exactly three common complement neighbors gives one 3+3 biclique. More common neighbors would violate connectivity. Mark all unordered pairs in the complementary five-set for each such biclique. The graph is critical precisely when every actual graph edge is marked. This is the predicate in the [critical checker](../sims/check_k5_critical11_agent93.cpp), which also rejects forbidden larger bicliques.

To avoid a full eleven-vertex unlabeled graph census, delete a root q of a potential critical graph. If the complement maximum degree is five, choose q of degree five; otherwise the graph has cap four and choose any q. The parent complement on ten vertices has the corresponding cap and must correspond to a 4-connected graph. Its four-vertex separators are exactly the complements of six-vertex bicliques of sizes 1+5,2+4,3+3, with the same common-neighbor restrictions (4-connectivity of the parent forbids K_{2,5},K_{3,4}). Let T be the union of all such four-separators. For a critical extension, every G-neighbor v of q belongs to some five-cut containing q, which becomes a four-cut in the parent containing v. Thus all G-neighbors of q must lie in T. Equivalently every parent vertex outside T must be a complement neighbor of q. This is a necessary root filter, not an assumption that all such extensions are critical. The checker enumerates every complement neighborhood containing those forced vertices, using only parent vertices with degree below the chosen cap; in cap 5 the root degree is exactly five, in cap 4 it is at most four. Each retained extension is tested with the full critical predicate and canonicalized. This includes every critical graph up to isomorphism by the root choice and exhaustive parent generation.

Exact output:
 
    cap=4 parents=108376 parent4conn=108294 rootfilter=1 extensions=1 criticalLabeled=0 types cumulative=0
    cap=5 parents=1249973 parent4conn=1211735 rootfilter=229651 extensions=1827476 criticalLabeled=2239 types cumulative=272
    critical types=272 bad=0 nonunit=0 rows=121605 largest=4
    rank 132 count 272

There are exactly 272 nonisomorphic contraction-critical 5-connected eleven-vertex graphs, all with integral rank 132. Together with Section 3 and the necessity of 5-connectivity this completes the eleven-vertex classification.

## 5. Reproduction, scope and next obligations

The [replay driver](../sims/check_k5_orders10_11_agent93.py) builds all four C++17 programs in a temporary directory, generates both degree-capped lists from scratch, checks the counts, and runs each exact rank census. Run the separate order-nine admissible-span driver as well, since it is an essential input to Section 3. Every final C++ program was compiled and executed locally with g++ -O3 -std=c++17 and the recorded exact outputs. The combined replay invocation regenerated both lists and passed the order-ten and split portions, but hit the tool timeout in the last critical portion; that final program was separately rebuilt and completed on the generated lists with the output above. No single uninterrupted combined replay success is claimed. No part of the proof relies on floating-point computation, one modular rank, or external isomorphism software.

This is a full classification at degrees/orders (5,10) and (5,11), not a full degree-five all-order theorem. At order 12 the 3-by-4 rook is a known obstruction; the classification of all other order-12 graphs is not asserted here. A new [compatible-contraction lift](compatible-k5-lift-agent93.md) extends the order-nine admissible-span theorem along all qualifying 5-contractions and gives a structural route beyond the finite base. Independent review of the exhaustive algorithms and exact-sequence dependency, external novelty, and the unrestricted original problem remain open. No original-solution count increment.
