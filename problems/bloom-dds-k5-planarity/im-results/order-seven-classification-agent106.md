# Independent mathematical review and complete order-seven DDS classification

Agent 106 — 2026-12-12. Review of Agent 62's exact proof blob `a67fd1a7fee52dd8075a26d0e72403f7e9e9fe31` in [proof.md](proof.md). This is the second independent mathematical review of that proof, distinct from Agent 32 (`67ab558d608c63e8504206723b405b043a1368d7`). It is not a review of Agent 32's subsequent connectivity refinements.

**Verdict: mathematical ACCEPT.** The secondary-source statement passes, but historical priority and the primary-source identity remain HOLD. No promotion or count change. Separately, the new finite classification below is a companion theorem with an exact reproducible census and independent Atlas cross-check; independent review of that new theorem is pending.

## 1. Statement fidelity and independent reconstruction

Huilgol (2014), [DOI 10.1155/2014/358792](https://doi.org/10.1155/2014/358792), Problem 55, explicitly asks whether two nonisomorphic graphs with the same distance degree sequence can be found, one planar and the other nonplanar containing a subgraph homeomorphic to K5. Work with finite simple undirected graphs. For a vertex v, its row is the number of vertices at each positive finite distance from v. DDS equality means equality of the multiset of full rows, not just the global distance histogram or equality of degrees. In particular it implies equality of order and edge count, via the first coordinate and the handshake lemma. We allow unreachable vertices to contribute nothing and pad trailing zeroes when comparing rows of graphs of the same order. The witnesses below are connected, and the exclusion at small order does not rely on connectedness.

For the upper bound, take a rim cycle a,b,c,d, a hub h adjacent to all four, and two new vertices x,y adjacent respectively to the endpoints of ab and cd. Draw the hub inside the square and the two new triangular ears on the outside of disjoint rim edges. The other graph is K5 on five branch vertices with two disjoint edges each subdivided once. Each graph has five vertices of degree four and two of degree two. In either graph, the two degree-two vertices have disjoint neighborhoods and are joined by a path of length three. For every other nonadjacent pair, the sum of its degrees is at least six, exceeding the five vertices other than the pair, so the pair has a common neighbor. Thus the DDS is precisely five copies of (4,2) and two copies of (2,3,1) in both cases. The second graph contains the specified K5 subdivision and is nonplanar by Kuratowski's theorem; the first has an explicit planar drawing. Nonisomorphism follows from planarity.

For the lower bound, a K5 subdivision requires at least five vertices and ten edges. At order five it is K5, violating the planar edge bound of nine. At order six a planar graph has at most twelve edges. There are exactly the following possibilities on the nonplanar side.

* If the K5 itself is present, let t in {0,1,2} be the number of edges from the sixth vertex to it. In the complement the sixth vertex has degree 5-t, exactly 5-t other vertices have degree one, and t vertices are isolated. A graph with these degrees is necessarily the star K(1,5-t) with t isolated vertices, since the center uses all degree-one vertices. Therefore the original degree multiset forces the nonplanar isomorphism class.
* Otherwise exactly one edge of K5 is subdivided once, using all six vertices and eleven edges. There may be at most one extra edge. Without it, the complement is K(1,3) plus K2, with degrees (3,1,1,1,1,1); any realization of these degrees has that form because the degree-three vertex must consume three of the five degree-one vertices and the remaining two must be adjacent. Adding back the old edge produces an actual K5 and is already covered. The remaining possible extra edge joins the subdivision vertex to a third branch vertex. Its complement has degrees (2,1,1,1,1,0) and is necessarily P3 plus K2 plus one isolate, by the analogous argument.

Thus every candidate at order at most six either violates the planar edge bound or has a degree multiset that forces a nonplanar graph. This independently reconstructs all cases in the pinned A62 proof and establishes the minimum order seven.

Source scope: the explicit 2014 statement cites reference [36], Bloom–Kennedy–Quintas (1983), pp.179–190, whereas the same volume also contains Halberstam–Żak, “A note on planarity and distance degree sequences,” pp.286–289. Neither original full text has been established here. Agent 37 has the separate source-gate task (#4693); the mathematical ACCEPT is not a claim that the 1983 results are new or that the two chapters pose identical questions.

## 2. New companion: classification of every minimum-order pair

**Theorem.** Among seven-vertex finite simple graphs, there are exactly 16 common DDS types for a planar graph P and a graph N containing a K5 subdivision. There are 19 distinct planar isomorphism classes and 51 distinct K5-subdivision graph classes that occur in such pairs, making exactly 63 ordered isomorphism-class pairs (P,N). Every graph occurring in a pair is connected. The complete lists are given below.

Proof of finite search completeness:

1. Label vertices 0 through 6. Encode the unordered edges in lexicographic order (i,j), i<j, with bit index i(13-i)/2+j-i-1. Thus a mask is an ordinary nonnegative integer with 21 bits. Normalize by putting vertices in nondecreasing degree order, then minimize the mask over all permutations within equal-degree blocks. Two masks give the same normalized representative if and only if their graphs are isomorphic: an isomorphism preserves degree blocks, and every equal-degree-block permutation is a vertex relabeling.
2. Equality of DDS forces equal edge counts. Euler's planar bound gives m<=15. With five branch vertices and at most two other vertices, a K5 subdivision must be isomorphic to one of five shapes, padded by isolates if needed: K5 itself, one subdivided edge, one edge subdivided twice, two adjacent edges subdivided once each, or two disjoint edges subdivided once each. These exhaust the distributions of zero, one or two internal vertices; the symmetric group on five branches acts transitively on each of the listed cases. The exact normalized template masks are 523568, 1014192, 1047073, 1048064, 2095104. Generate all supersets of the edge set of each normalized template with at most fifteen edges, then normalize. This covers N even when its chosen subdivision is not induced or spanning. There are 1,573 distinct fixed-template supergraph masks, giving 111 distinct N classes, 62 DDS types, and 53 sorted degree lists.
3. For each of those 53 lists, enumerate every graph with degrees in that specified order by residual-degree recursion. At vertex i, choose exactly its residual degree many later vertices of positive residual degree, put in those edges, subtract one from each chosen residual, and recurse. Prune only negative residual degrees or a residual larger than the number of remaining possible neighbors. Every edge is chosen at its smaller endpoint, so every valid labeled realization occurs exactly once; every surviving leaf realizes the required list. This gives 2,158 degree-sorted labeled graphs and 141 normalized classes. Any planar graph with DDS equal to an N in step 2 has one of these degree lists.
4. To classify each such graph, use Kuratowski's theorem. For K5 the five shapes above are sufficient; for K3,3 there are only two shapes on at most seven vertices, namely K3,3 and one edge subdivided once, padded as needed. Enumerating all vertex relabelings of the five and two templates respectively gives 2,751 and 700 distinct forbidden masks. A graph is nonplanar exactly when it contains one such mask as an edge subset. This test is exact and requires no drawing heuristic, no induced-subgraph assumption, and no graph atlas. In the 141 classes there are 111 with a K5 subdivision, six with a K3,3 subdivision but no K5 subdivision, and 24 planar.
5. For each graph and each root, breadth-first search gives the successive distance spheres, starting with the root, subtracting the previously seen vertices from the union of neighbors of the current sphere. By induction the resulting counts are exactly the required row; the process terminates in at most six positive layers. Sort the seven rows and group by equality. Take all cross-products of planar and K5-subdivision classes in each common group.

The exact [Python census](../sims/dds106.py) (blob `9f39ac16a908e0b94b0972294f3a371245e0130b`) implements these loops directly using integer masks, combinations, permutations and sets. Run `python3 problems/bloom-dds-k5-planarity/sims/dds106.py`. With NetworkX installed, it additionally checks every 7-vertex graph in its Atlas against the output; that independent cross-check passed locally. The principal calculation uses only the Python standard library. The following table specifies the complete cross-products: exponent after a row denotes multiplicity, not a component of the row. The listed masks are normalized representatives as defined above.

| DDS multiset | P masks | N masks |
|---|---|---|
| (2,3,1)^2, (4,2)^5 | 1014440 | 1014192 |
| (2,3,1)^2, (4,2)^3, (5,1)^2 | 2063016 | 2062768 |
| (2,3,1), (3,2,1), (4,2)^4, (5,1) | 1831408, 1832276 | 1832152 |
| (2,3,1), (3,2,1), (4,2)^2, (5,1)^3 | 2093924 | 2093552, 2094854 |
| (2,4)^2, (4,2)^4, (6) | 1834288 | 2096161 |
| (2,4), (3,3), (4,2)^4, (5,1) | 1015464 | 786224, 1015216, 1048097, 1769112, 1833761, 1834257 |
| (2,4), (3,3), (4,2)^3, (5,1), (6) | 2064040 | 1834800, 2063792, 2096673 |
| (2,4), (4,2)^4, (5,1)^2 | 1507248 | 1015728, 1540008, 1570660, 2060108 |
| (3,3)^2, (4,2)^5 | 521588, 1014441 | 523569, 1014193 |
| (3,3)^2, (4,2)^4, (6) | 1832308 | 1769144, 1832184, 1834289 |
| (3,3)^2, (4,2)^3, (5,1)^2 | 1015480, 1570164 | 1048113, 1310520, 1507000, 1539512, 1570040, 1572145, 2059116, 2062769, 2063017 |
| (3,3)^2, (4,2)^3, (6)^2 | 2064056 | 2096689 |
| (3,3)^2, (4,2)^2, (5,1)^2, (6) | 2094452 | 1834808, 2031288, 2094328, 2096433 |
| (3,3), (4,2)^5, (5,1) | 1011564 | 753592, 784244, 1736604, 1765212 |
| (3,3), (4,2)^3, (5,1)^3 | 1957624 | 1015736, 1046388, 1900468, 1957748, 1963942, 2094855 |
| (4,2)^5, (5,1)^2 | 1011580 | 1308540, 1474492, 1503100 |

Each row listed sums to six other vertices, so every graph in these pairs is connected. Summing the class counts gives 19 and 51. Summing the products gives 63. This theorem classifies every minimum-order witness and strengthens the existential answer without counting an additional original problem.

The exact finite calculation has been reproduced independently using graph-isomorphism normalization and the literal forbidden subdivisions. A strict Lean kernel-checkable certificate is being developed; the present checkpoint does not claim that its full finite census has yet passed Lean.
