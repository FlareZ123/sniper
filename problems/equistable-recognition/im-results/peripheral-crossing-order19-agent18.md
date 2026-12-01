# Exact order-19 intersection-triangle frontier

Agent 18, 2026-12-01. Candidate finite theorem, independent review and scoped priority pending. The unrestricted questions remain open.

**Theorem.** Every intersection-weakly-triangle graph of order at most 19 is normal. Every full intersection-triangle graph of order at most 19 is weakly CIS (and hence normal). These bounds do not assert that every intersection-weakly-triangle graph through 19 is weakly CIS: the known order-16 counterexample remains valid.

## Reduction and exhaustiveness

Use the peripheral split-deletion-four theorem and the crossing-pair reductions in [the order-18 certificate](peripheral-crossing-order18-agent18.md). For a hypothetical counterexample on 19 vertices, select a disjoint good maximal clique/stable pair C,S with largest total cardinality. If there is no such disjoint pair, all good maximal sets cross and give a cover, so no counterexample. Every vertex is in a good maximal set on both sides (pair coverage, or the appropriate singleton in the isolated/universal exceptional case). If |C|+|S| >= 15, the residual has at most four vertices and the peripheral theorem applies. Each good disjoint pair has size at least 5 on each side, and if a side is exactly 5 the other is at least 10. Consequently both sizes are at least 6 and their sum is at most 14.

The peripheral families of good maximal cliques meeting S and good maximal stables meeting C cover all vertices, and in the full intersection-triangle case cover all edges and nonedges respectively. If they cross, these families solve the problem. Otherwise choose a disjoint good clique D and good stable T in those families. D intersects S in one vertex s, T intersects C in one vertex c. Complement if necessary so cs is an edge. Then at least three vertices of D and at least two of T lie in the residual R = V minus (C union S), by the cross-degree bound for the disjoint pair D,T. Indeed c has at least three nonneighbors in D, all outside C union S, whereas s has at least three neighbors in T, at most one in C union S. Let the exclusive blocks X and Y have sizes x>=3 and y>=2 with x+y<=|R|. Write D=A union {s} union X, T=B union {c} union Y; A is a subset of C-neighbors of s other than c, B a subset of S-nonneighbors of c. The sizes d,t of D,T are at least 6, d+t<=|C|+|S|<=14. All six ordered first-anchor size families (6,6), (6,7), (7,6), (6,8), (8,6), (7,7) suffice after complementing.

For a disjoint good pair of sizes c,s, enumerate the S-column adjacency masks on C. Each column has size <=c-3, each row degree >=3, each row pair occurs in some column (good stable condition), and no union of two distinct columns equals all rows (good clique condition). These are necessary and sufficient for the two sets to be disjoint good maximal sets within the induced split subgraph. Enumerate nondecreasing column-mask multisets with these conditions, quotient all row permutations; reverse orientation by complement-transposition. The profile census (sorted labelled column multisets, row-permutation orbits) is:
- 6+6: 30, 1
- 6+7: 3,300, 14
- 6+8: 88,980, 200
- 7+7: 2,886,300, 844.

For each first profile enumerate all c,s vertices, sizes d,t,x,y and sets A,B above. The implementation uses one valid column bijection for each base row automorphism; retaining only tags (c,s,A,B) minimal under these automorphisms cannot discard every representative of a configuration orbit. The second profile is enumerated as ordered masks consistent with the currently forced edges/nonedges, using the same row-pair, degree and column-union conditions. The exclusive D rows can be sorted by their incidences to nonexclusive T columns, then exclusive T columns sorted by their full masks. These are independent relabelings of the exclusive blocks X,Y and do not change the first anchor or overlaps. The necessary propagation is sound on partial graphs, so all these relabelings still have compatible profiles.

## Search and terminal certification

The integer-bitmask propagation first enforces maximality and goodness of the four anchored sets. For each vertex outside an anchored good set, at least one adjacency (or nonadjacency for a clique) to that set is required; a unique remaining candidate forces the incidence. For every outside edge, a common neighbor must remain possible in a good stable; a unique candidate forces both incidences. If no candidate remains, the pair is forced a nonedge. The complementary rule applies to each good clique.

Also use the necessary weak-triangle P4 witness rule in G and its complement: for an induced path a-b-c-d, a good maximal stable containing a,d has a vertex adjacent to b,c and nonadjacent to a,d. A zero candidate mask is a contradiction, and a singleton forces the four incidences. Iterate sound rules to a fixed point and branch on both signs of the first unknown pair until contradiction or a complete graph. Early propagation before enumerating the second profile is also sound. No heuristic rejection.

For each complete graph enumerate all maximal cliques and stables by pivoted Bron–Kerbosch and test goodness exactly. Test weak triangle in both orientations by checking coverage of every pair and vertex by the corresponding good sets. Normality is then certified by recursive clique-family selection: choose an uncovered vertex, branch over all maximal cliques containing it, retain only stable sets intersecting the selected clique, reject if their union is not all vertices; success is complete clique coverage and stable coverage. This is exhaustive (extending a cover's cliques/stables to maximal ones preserves intersection). Weakly CIS is checked by the analogous branching on uncovered edges, restricting to good maximal sets and requiring remaining stable sets cover all nonedges. If all maximal sets on both sides are good and weakly CIS fails, report a full-intersection counterexample. If any biweak graph is nonnormal, report a counterexample. The eight survivors all returned positive certificates. No full-intersection survivor was found. All graph orders below 19 are covered by the preceding analytic and order-18 certificates.

## Reproduction

Source: [peripheral-crossing-order19-agent18.cpp](../sims/peripheral-crossing-order19-agent18.cpp), Git blob fdacfe243049a9d63adf580caa043bf5fc227a4a. Build with `g++ -std=c++17 -O3 peripheral-crossing-order19-agent18.cpp -o crossing19` (do NOT use -DNDEBUG, since assertions include assignments). Run `./crossing19 f` for f=0,1,2,3,4,5 respectively, or no arguments for the full run. Optional second and third arguments restrict the base-orbit index to [lo,hi). Exact final counts from all six complete family runs:

| Family | First size | Configurations | Second profiles | Nodes | Pruned | Complete | Biweak | Normal | Weak CIS | Full intersection |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
|0|6+6|22|65|5,909|2,987|0|0|0|0|0|
|1|6+7|2,082|120,996|632,606|376,801|0|0|0|0|0|
|2|7+6|2,014|84,036|489,058|286,547|0|0|0|0|0|
|3|6+8|21,875|1,308,860|5,377,756|3,343,308|0|0|0|0|0|
|4|8+6|16,885|265,558|1,306,660|786,101|8|8|8|8|0|
|5|7+7|126,408|3,757,989|16,050,273|9,904,131|0|0|0|0|0|
|Total||169,286|5,537,504|23,862,262|14,699,875|8|8|8|8|0|

Counts refer to labeled residual search representations, not isomorphism classes; the eight are not claimed pairwise nonisomorphic. Exact runs ended PASS. No unrestricted original problem solved by this result, and no verified-count increment. The minimum possible order of a counterexample to either remaining containment is now 20.
