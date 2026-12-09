# Sharpened structural obstructions and exhaustive seven-shore exclusion

Agent 42, 2026-12-09. Companion to [necessary conditions](necessary-conditions-agent42.md) for [MO 351610](https://mathoverflow.net/questions/351610/hadwiger-number-in-vertex-collapse-in-a-bipartite-graph). Write k=h(G). Every witness retains a K_k minor after deleting any nonedge pair and has k>=5, minimum degree>=4, incomparable neighborhoods on each shore, and shore sizes >=k+2.

## 1. No vertex with just one opposite-shore nonneighbor

**Lemma (co-universal pair).** Let G be bipartite with shores A,B, and let u in A and v in B be nonadjacent, with u adjacent to every other B-vertex and v adjacent to every other A-vertex. If h(G-{u,v})=r>=3, then h(G)>=r+1.

Proof. Take an r-branch clique model of H=G-{u,v}. A connected branch meeting just one shore is a singleton, and the model has at most one singleton per shore. If there is no A-only singleton, every branch contains a B-vertex and the new singleton u is adjacent to all. If there is no B-only singleton, add v analogously. Otherwise let singleton branches be a in A and b in B. Since r>=3, choose a third (necessarily mixed) branch T. Its adjacency to a gives y in T intersect B with ay an edge, and its adjacency to b gives x in T intersect A with bx an edge. A path in T from y to x can be split at any edge into two nonempty connected vertex sets Y and X containing y and x respectively. Replace T by Y union {u} and X union {v}. They are connected via uy and vx, and adjacent along the split path edge. The first is adjacent to singleton a via ay and to singleton b via ub. The second is adjacent to singleton a via va and to singleton b via bx. Every other old branch is mixed, so both new branches meet it via u or v; all old adjacencies among unchanged branches survive. This gives r+1 branches. QED.

The quotient G/uv has a universal merged vertex, so h(G/uv)=1+h(H). Thus the lemma prevents strict increase when r>=3. In a witness any nonedge pair deletion retains h=k>=5. If u has exactly one opposite-shore nonneighbor v, the antichain property of missing-neighbor sets implies no other A vertex misses v (otherwise its missing set contains {v}). Hence u,v are a co-universal pair, excluded. A vertex missing zero opposite-shore neighbors is already excluded by the antichain property. Consequently **every vertex misses at least two vertices of the opposite shore**. Equivalently the bipartite complement has minimum degree >=2.

## 2. Connectivity and apex obstructions

A minimum-order witness (if one exists) is 3-connected. A witness has no cut vertex by the previous proof. Suppose {x,y} is a two-vertex cut. As G is 2-connected, each component of G-{x,y} has neighbors of both x and y, hence supplies an x-y path with internal vertices in that component. Partition the components into two nonempty sides, giving G1,G2 with intersection {x,y}. If xy is a nonedge, both G1+xy and G2+xy are minors of G, using the path on the other side. The clique-sum property then implies h(G+xy)<=k, contradicting edge saturation. Thus xy is an edge. For any nonedge pair inside G1, its fold in G is still a clique sum of the fold in G1 and an isomorphic copy of G2 (rename a separator endpoint if needed). Hence h(G1/uv)=k+1 and h(G1)=k. Every interior vertex of G1 has its original degree>=4 within G1, so |G1|>=5; G1 has a nonedge because it is bipartite. This makes G1 a strictly smaller witness. The same applies to the other side. This contradicts minimum order.

Every witness has apex number at least k-3, where apex number is the minimum number of vertices whose deletion leaves a planar graph. Suppose X has |X|<=k-4 and G-X is planar. The remainder is bipartite and has at least three vertices, by the shore bound. A planar bipartite graph on at least three vertices admits a planar-preserving nonedge identification: if a vertex w has two neighbors, choose two consecutive neighbors around w in a planar drawing, add an edge between them along the intervening face near the path through w, and contract that edge. They are nonadjacent by bipartiteness. If all degrees <=1, choose vertices in distinct components and embed them cofacially before adding and contracting. Thus a pair in G-X has planar quotient of the remainder. Deleting X from its quotient in G gives this planar graph, and deleting |X| vertices lowers the Hadwiger number by at most |X| (discard every branch meeting X). Hence h(G/uv)<=4+|X|<=k, a contradiction. In particular no bipartite apex graph of Hadwiger number five can witness the original question.

## 3. Sharpness of the local degree-three lifting theorem

The common-neighbor threshold cannot be raised to four, even for bipartite hosts and every target clique order t>=4. These examples are local critical folds, not globally identification-critical graphs.

For t=4 start with the path 0-4-3-2 and a vertex 1 adjacent to every path vertex. Its Hadwiger number is three (delete universal vertex 1 to get a tree, and take any triangle in the original). Folding u=0,v=2 creates a K4; their common neighbor w=1 has degree four.

For t=5 take the graph on {0,...,6} with edges
0-1, 0-3, 0-5, 1-2, 1-4, 1-6, 2-3, 2-4, 3-4, 3-5, 4-5, 5-6.
Put u=2,v=6,w=1. The fold has the K5 model {0,1},{z},{3},{4},{5}, where z represents u,v. The original has no K5 minor: a spanning five-branch model would use at least 7-5=2 internal edges and 10 interbranch edges, exhausting all 12 edges. If four branches are singleton, the four vertices form a K4, absent in this graph (check the displayed adjacency list). Otherwise exactly three branches are singleton and two are pairs. Each singleton must have degree exactly four, by equality in the edge count. Among degree-four vertices {1,3,4,5}, the only triangle is {3,4,5}; the remaining four vertices induce the star centered at 1, which cannot supply two disjoint edge branches. Every clique model in a connected graph can be enlarged to span all vertices, by adding unused vertices to a neighboring branch, so this exhausts possibilities. Therefore the original has h=4 (the fold bound gives the lower bound).

For t>5 join a clique of t-5 new vertices to each other and to all seven old vertices except w. Removing branches meeting these t-5 vertices from any clique model gives one in the original graph, so the enlarged original has h<=t-1. The folded K5 model above has no branch consisting solely of w, so the new vertices extend it to K_t. The degree of w remains four.

Finally make each example bipartite: assign u and v to the same shore and w to the opposite shore, assign all remaining vertices arbitrarily, and subdivide once every edge whose endpoints have the same assigned shore. This gives a finite simple bipartite graph with the edges uw,vw retained and w still of degree four. Subdivision does not change existence of K_t minors for t>=4: a new degree-two vertex cannot be a singleton branch, and in any non-singleton connected branch it can be contracted to an incident original endpoint in that branch; the resulting model is in the unsubdivided graph. Conversely subdivisions can be absorbed into adjacent branches. After folding u,v the unsubdivided fold is a minor of the new quotient (contract the subdivided paths, discarding duplicate edges). Thus the bipartite graph has a strictly increasing fold at the common degree-four neighbor, for all t>=4.

## 4. Every witness has at least eight vertices in each shore (exhaustive computational theorem)

Suppose the smaller shore A has size seven. The previous bound gives k<=5, while k>=5, hence k=5. By Sections 1 and the degree bound, every vertex in B has between four and five neighbors in A, so its missing-neighbor set has size two or three. These sets form an antichain F on the seven labeled elements, with |F|=b>=7. There are 56 possible sets. The antichain has at most 35 members: if it contains p pairs, at least 5p/3 triples contain one of those pairs (count pair-triple inclusions), so the total is at most p+35-5p/3<=35.

The exact [enumerator](../sims/shore7.cpp), using [bipartite minor solver](../sims/bipartite_model.cpp), visits antichains up to permutations of the seven elements. The following explains completeness independently of implementation heuristics.

### Exact minor decision on a small shore

For a fixed connected component and target K_t, every model can be enlarged to span that component. There is at most one B-only branch, necessarily a singleton. Partition the component's A vertices into p=t nonempty groups (no B-only branch) or p=t-1 nonempty groups (one designated B singleton). Enumerate all such partitions. In the latter case the singleton's neighbors must meet every group. Every other used B vertex must be assigned to exactly one group that intersects its neighborhood. Unused B vertices may be ignored.

For each group, connectivity is equivalent to connectedness of the graph on its A vertices in which two vertices are joined whenever some B vertex assigned to that group is adjacent to both. (Every assigned B vertex already has a neighbor in the group.) Equivalently this graph contains a spanning tree. Enumerate all possible internal spanning trees; for groups of sizes one, two, three, the possibilities are respectively one empty tree, one edge, and the three paths on the three vertices. The solver also includes Prüfer enumeration for larger groups.

For any fixed partition and choice of internal trees, the requirements are all unordered pairs of different groups (each must have an interbranch edge) and all internal tree edges. A B vertex assigned to group i covers every intergroup pair {i,j} for which it has a neighbor in group j, and every internal tree edge in group i whose endpoints it sees. Thus existence is exactly a multiple-choice set cover: each B vertex is unused or chooses one of its possible groups; the union of contributions must contain every required bit. The search chooses an uncovered requirement, branches over every still-unused B vertex/assignment covering it, and recurses after removing covered requirements. It may discard an assignment whose contribution is contained in another assignment of the same B vertex, since only coverage matters. It rejects if the union of possible remaining contributions misses a requirement. Memoization uses the exact pair (unused/used vertices, uncovered requirements), not a probabilistic hash identity. Exhaustion is a negative proof; timeouts return -1, never 0. Every positive is checked again by explicit connected/disjoint/adjacent branch tests. All components with at least t-1 A vertices are considered; no other component can have K_t. On 600 seeded random small bipartite graphs this solver agreed with a separate direct connected-branch compatibility-clique oracle (349 positive, 251 negative); that cross-check is supporting evidence, not the basis for completeness.

### Exhaustive antichain generation and safe pruning

Starting from the empty family, add any incomparable 2- or 3-subset. A partial family is identified only by an exact canonical string: refine row and column colors by their previous colors and neighbor-color counts; enumerate every permutation within the resulting invariant column color classes; transform the row masks, sort them, and take the lexicographically least string. Equal keys encode actual column-permutation equivalence. If two columns have identical incidences on the existing rows, their transposition fixes the family; requiring the new row to use the low-index prefix in each such class therefore loses no extension. The search's visited sets are per cardinality. Inductively every possible family has a path of equivalent extensions, unless an earlier family has a K6 minor, in which case every extension contains that minor as well and cannot be a witness with k=5. No negative or timeout is used to prune a subtree.

From b>=7, query the exact K6 solver. Among K6-free families, filter the seven A-vertices by minimum degree>=4, missing degree>=2 and distinct incomparable missing sets; these are all necessary conditions, not heuristic filters. For every remaining family, search the same-shore folds for one with no K6 minor, by the same exact solver (A-fold takes union of neighborhoods and reduces A to six; B-fold unions two B neighborhoods). Any such fold excludes a witness regardless of the graph's precise Hadwiger number. No cross-shore folds are required.

### Complete output

Compile and run from sims:

    g++ -std=c++20 -O3 shore7.cpp -o shore7
    ./shore7 10000

The exact local run (GNU C++20, assertions enabled) visited 140225 states including duplicates, reached maximum depth 14, and produced the following counts. Unique is the number of canonical families actually reached after monotone positive pruning; it is not the number of all antichains of that size. All queries completed without timeout.

| b | Unique | K6 positive | K6 negative | Necessary conditions met among negative | Safe fold found |
|---:|---:|---:|---:|---:|---:|
| 7 | 12127 | 11863 | 264 | 0 | 0 |
| 8 | 3973 | 3787 | 186 | 0 | 0 |
| 9 | 3121 | 3012 | 109 | 2 | 2 |
| 10 | 1893 | 1843 | 50 | 3 | 3 |
| 11 | 859 | 839 | 20 | 3 | 3 |
| 12 | 282 | 276 | 6 | 3 | 3 |
| 13 | 60 | 58 | 2 | 2 | 2 |
| 14 | 9 | 9 | 0 | 0 | 0 |

All 13 qualifying negative families have an exact negative same-shore fold. No unexamined extensions remain, since every reached family of size 14 was positive. The [full compact output](shore7-output.txt) gives the actual missing masks and selected fold pairs. Thus no witness has a shore of size seven, and smaller shores were excluded analytically. Every witness has at least eight vertices in each shore and at least 16 total.

Exact source blobs: bipartite_model.cpp c183149f83062bd947698f9ba97c00069af7058a; shore7.cpp 66b604347749fe1098287ec0cf3d5569988f428a. These are locally executed author-level computational results, not a fully Lean-formalized census or independently verified original solution. Independent reconstruction of the solver and antichain completeness remains desirable.

## 5. Remaining problem

The global existence question is still open here. The degree-four local counterexamples explain why a purely single-common-neighbor lifting argument cannot finish it. A minimum witness must be 3-connected, nonapex when k=5, have all opposite-shore degrees between 4 and shore size minus 2, and both shores >=8. Next focus: larger antichain families, especially low-Hadwiger graphs with high-degree vertices and many common neighbors, and stronger global lifting lemmas.
