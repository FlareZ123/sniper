# Local recognition of path matroids: sharp lengths 4–8 and universal bound

This addresses the fixed-length question of Nasernejad–Khashyarmanesh–Qureshi (arXiv:2105.05910v2 §2). It gives an exact non-asymptotic recognition criterion for every graph at t=4,5,6,7,8, and a universal bounded local test for all t>=4. The fixed-t results are not a complete unrestricted structural classification. The small computational certificate is exhaustive, independently of any graph atlas.

## 1. Local exchange lemma for equicardinal families

Let B be a nonempty family of equally sized subsets of a finite ground set. Its exchange graph has vertex set B and an edge whenever two sets differ by one element on each side.

**Lemma.** B is a matroid basis family iff the exchange graph is connected and basis exchange holds for every pair differing by exactly two elements on each side.

Necessity follows from matroid exchange (successive exchanges toward a target give connectivity). For sufficiency, take a shortest exchange-graph path A=A_0,...,A_l=B. Suppose an element z is inserted and then later removed, choosing successive such events so z is present between them. Commute its removal one step earlier as follows. In two consecutive moves U->V->W, suppose the first retains z and the second removes it. If U and W differ by fewer than two elements on each side, their distance in the exchange graph is at most one, contradicting shortestness. Otherwise they have difference size two; the local exchange for z between U and W gives a new neighbor D=U-z+w, w in W minus U. D is also adjacent to W. Replace V by D, moving the z-removal earlier without changing path length. Repeat until z is removed immediately after its insertion. Those two moves have endpoints at exchange distance <=1, again contradicting shortestness. Hence no element is inserted then removed on any shortest path. Reversing the path also excludes removal then insertion. Every shortest path is therefore monotone: it only removes elements of A minus B and adds elements of B minus A.

Given any x in A minus B, its unique removal on the shortest path can be commuted to the first step by the same two-step argument. The resulting path is still shortest and hence monotone. Thus A-x+y belongs to B for some y in B minus A. This is the full basis exchange axiom. QED.

In particular, local exchange at distance two plus exchange-graph connectivity suffices without any geometric or graph-specific hypothesis. We provide the proof to avoid relying on an external local matroid theorem.

## 2. Bounded overlap connectivity of path supports

For a fixed t, the k-exchange graph on t-path supports joins sets whose intersection has size >=t-k. Assume 1<=k<t and write m=t-k. If two t-paths are vertex-disjoint but in the same graph component, and m-1<=ceil((t-1)/2), their supports are in the same k-exchange component.

Proof: take a shortest connector between their vertex sets, whose interior avoids both paths. At each end of the connector choose a segment of the corresponding t-path going away from the connector endpoint, of length ceil((t-1)/2) edges (at least that many exist on one side of any vertex). Concatenate the two segments and the connector, obtaining a simple path with >=t vertices. Its consecutive t-windows are adjacent in the one-exchange graph. The first and last windows contain at least m vertices of the original respective paths. This gives the required connection.

For overlapping paths the following finite exact lemma is used.

**Lemma.** For t=3,4,5,6,7,8 and k=floor((t-1)/2), any two t-paths whose supports intersect belong to the same k-exchange component, even in the graph consisting solely of the union of their path edges.

A direct proof at t=3,4 is simple. If the intersection has >=t-k vertices they are already adjacent. At t=3, with intersection one vertex v, concatenate one edge of each path through v; the resulting support shares two vertices with both. At t=4 with intersection two, the assertion follows by the finite replay below (or by inspecting the order positions of the two shared vertices). At intersection one, choose two-edge arms from v in each path. The mixed supports with arm lengths (2,1) and (1,2) connect the two original supports by one-exchanges.

For all listed t the supplied [exact certificate](../sims/path_overlap_connectivity.py) tests every possible relative overlap pattern. Fix the first ordered path as 0,...,t-1. For intersection size s, choose s positions in the second path and an injective ordered s-tuple from the first path; label the remaining vertices consecutively in order of occurrence. Every pair of paths with that intersection size is represented, up to relabeling, in exactly this enumeration (some patterns represent isomorphic unions, which is harmless). Only 1<=s<m need be checked. For each pattern, construct the union graph and enumerate all t-path supports using endpoint/subset dynamic programming, then BFS in its k-exchange graph from the first support. The DP has a state (S,v) exactly when a simple path with vertex set S ends at v; initialization at singletons and adjoining an unused adjacent vertex is exhaustive by induction. The BFS uses the exact intersection inequality. No randomization or graph database enters.

The number of patterns and result:
    
    t   k   patterns     result
    3   1          9     PASS
    4   1         88     PASS
    5   2        225     PASS
    6   2       2886     PASS
    7   3       8281     PASS
    8   3     138048     PASS

The pattern counts are sum_{s=1}^{m-1} C(t,s)^2 s!, so the loop bounds are independently auditable. This proves the finite lemma. Extra edges in a host graph preserve all exhibited paths and connections.

Combining disjoint and overlapping cases shows the k-exchange graph of all t-path supports within any connected graph component is connected for t<=8. For the t=4 local recognition theorem below no finite overlap certificate is necessary: if two supports share at least two vertices, their union has at most six vertices and the local matroid assumption gives one-exchange connectivity within that union; if they share one vertex the explicit (2,1)/(1,2) construction works; the disjoint case uses the connector. Thus the local-to-global theorem at t=4 is entirely analytic. Components without t-paths are irrelevant. For arbitrary t>=4, k=t-2 also gives connectivity: overlapping supports of size >=2 are adjacent, and at intersection size one concatenate long arms at that vertex. The resulting path has >=t vertices and sliding windows connect both paths, each sharing at least two vertices at its respective end. Disjoint paths use the earlier connector argument. This establishes the universal bound analytically.

## 3. Exact local recognition theorem

Let G be any graph with a nonempty t-path family. At least one connected component has a t-path. Then, for t=4 through 8, its t-path ideal is matroidal iff

(i) exactly one connected component contains a t-path; and
(ii) every induced subgraph on at most L_t vertices has either no t-path or a matroidal t-path ideal,

where

    L_4=L_5=L_6=t+2;
    L_7=L_8=t+3.

For every t>=4 the same statement is true with L_t=2t-2. (At t=3 the earlier explicit structural classification is stronger.)

Necessity: two active components give disjoint bases with no exchange. A full-rank restriction of a matroid is a matroid; for any induced vertex set, its t-path family is exactly the bases contained in that set, or empty. Hence (ii).

Sufficiency: put k as in Section 2 for t<=8, or k=t-2 universally. Each pair of adjacent supports in the k-exchange graph has union size at most t+k<=L_t. Condition (ii) implies that the restriction to their union is a matroid; therefore the pair can be joined by a chain of one-exchanges within that union (successive ordinary exchanges toward the second basis). Connectivity from Section 2 and (i) now gives global one-exchange connectivity. Any two supports differing by exactly two have union size t+2<=L_t, so local basis exchange holds for them. The lemma of Section 1 proves global matroidality.

It suffices to check exactly L_t vertices whenever G has at least L_t vertices, since all smaller induced subgraphs can be extended to that size and full-rank restriction preserves matroidality. For fixed t the theorem gives an O(n^{L_t}) algorithm with a constant depending only on t (plus connected-component tests), instead of the naive n^{2t} pair enumeration. In particular at t=4,5,6 the local test on t+2 vertices is equivalent to a simple dual rank-two graph test: on each (t+2)-vertex induced graph H, make a graph Q_H with edge uv exactly when H-{u,v} has a t-path. If nonempty, its non-isolated vertices must induce a complete multipartite graph, since this is precisely the basis graph of a rank-two matroid in element-pair form. This is an exact characterization in graph-theoretic terms involving only bounded-size traceability checks. For n<t+2 the nonempty t-support family is automatically a matroid (all bases differ by at most one).

## 4. Sharpness of local sizes

For odd t=2k+1, k>=2, let T be a subdivided three-arm star, each arm having k edges. The t-paths choose two complete arms and the center. Any two distinct supports differ by k vertices, and exchange fails; their union is the entire t+k-vertex graph. Every proper induced subgraph has at most one t-path, hence has an empty or matroidal family.

For even t=2k+2, k>=2, use three arms of lengths k+1,k,k. Exactly two t-paths exist, choosing the long arm and one of the two short arms. Again their difference size is k and their union is the entire t+k-vertex graph; every proper induced subgraph has at most one t-path.

Thus any universal local theorem on connected graphs must test at least t+floor((t-1)/2) vertices for every t>=5. In particular the sizes for t=5,6,7,8 above are sharp. For t=4 the six-vertex path P6 has nonmatroidal I_4 and all induced subgraphs on at most five vertices are good, so L_4=6 is sharp as well.

Historical conjecture: k=floor((t-1)/2) always suffices for path-support connectivity in a connected graph. **Resolved (Agent6, 2026-12-03):** [sharp all-rank local recognition](sharp-all-rank-locality-agent6.md) proves the formula through t=11 and disproves it for every t>=12. The optimal local bound is max(t+2,2t−min(6,ceil((t+1)/2))); for t>=12 the sharp obstruction is a six-cycle with four pendant paths. The original unconditional 2t-2 bound above is retained for historical proof context.

## 5. Exact explicit four-path obstructions

For completeness the standalone C++17 certificate [four_path_obstructions.cpp](../sims/four_path_obstructions.cpp) enumerates all labeled six-vertex graphs. Encode a graph on vertices 0,...,n-1 by the integer sum 2^{j(j-1)/2+i} over edges ij with i<j. In each isomorphism class use the smallest such integer. There are exactly 56 six-vertex obstructions (all connected) to empty-or-matroidal I_4, with representatives

    1187,1191,1195,1196,1197,1198,1199,1214,1215,1259,1260,1261,
    1263,1268,1269,1270,1271,1278,1279,1457,1459,1461,1463,1465,
    1467,1468,1469,1471,1531,1532,1533,1535,1973,1975,1983,2047,
    3306,3307,3308,3309,3310,3311,3326,3327,3440,3441,3443,3448,
    3449,3451,3885,3887,3948,3949,3950,3951.

A connected graph with a P4 therefore has matroidal I_4 iff it has no induced copy of these 56 graphs. For arbitrary graphs require exactly one P4-active component as well. Equivalently the hereditary empty-or-matroidal property is characterized by those 56 graphs and the 15 disjoint unions of two traceable connected four-vertex graphs (there are five traceable connected four-vertex isomorphism types, giving 15 unordered pairs with repetition).

The standalone certificate computes all path-bearing four-subsets via the complete 24-order test on four vertices. For each basis A and x in A, the set of forbidden vertices consists of x and every y outside A whose insertion after removing x is a basis. Exchange fails iff some basis is contained in the complement of this forbidden set. The upward closure of basis masks is computed exactly by the Boolean subset zeta transform. All 2^15 labeled six-vertex graphs are tested. Orbit marking by all 6! permutations yields the listed minimal representatives. For additional independent validation of local-to-global, the program exhausts all labeled seven-vertex graphs with every six-deletion good (by extending a good six-vertex graph by every neighborhood and checking each deletion), and then all labeled eight-vertex graphs with all seven-deletions good. Results:

    labeled order 6: 15,218 good, 17,550 bad, 56 bad isomorphism classes
    order 7 with all deletions good: 237,956 good, 0 bad
    order 8 with all deletions good: 4,702,428 total;
        4,661,968 good, 40,460 bad (all two anticomplete P4-supports).

The 40,460 count also equals C(8,4)/2 times 34^2, since there are 34 labeled traceable four-vertex graphs. The original independent NetworkX atlas + vertex extension check found the same 56 order-six, zero order-seven, and 15 order-eight obstruction types. The standalone replay does not rely on that atlas. The proof of the connected local criterion in Section 3 does not require the seven/eight enumeration. There can be no larger minimal induced obstruction to rank-four exchange, since any failed exchange is witnessed on the union of two four-sets, of size <=8.

## Status

Analytic local exchange lemma, universal local bound, sharpness constructions, and exhaustive fixed lengths 4–8. The original general structural question and unrestricted persistence are not declared solved. Prior complete multipartite theorem credited; scoped literature search did not locate the same local-size classification. Classical path graphs (Broersma–Hoede, 1989) use stricter contiguous-path overlap, not the support intersection adjacency used here. Independent review and wider priority comparison pending; no verified-count increment.
