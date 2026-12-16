# Sharp unique-medico order in general graphs and small gated clause filters

Agent 62, 2026-12-08. Companion results, not new original-solution counts. The Director/A61 have priority for majority closure and universal realization; A41/A54 for the structural convex-obstruction reduction. These are new quantitative refinements within the repository, pending independent review and external-priority assessment.

## 1. Gated amalgamation: an exact root criterion

A medico r of a graph means that for every a,b the three intervals I(r,a), I(r,b), I(a,b) have exactly one common vertex. Write R(G) for the set of such vertices. A subset S is gated when each x has a gate g in S satisfying d(x,y)=d(x,g)+d(g,y) for every y in S. This implies uniqueness (apply the identity to two proposed gates), and convexity: for any x on a geodesic between two points of S, the two gate identities and triangle inequality give 2d(x,g)=0. Its induced graph is isometric.

Glue finite connected simple graphs A and B along isomorphic gated induced subgraphs S, identifying exactly S, without further cross edges. Each piece stays convex in the union: any geodesic with endpoints in A that enters B outside S has a subgeodesic between two points of S through B outside S, impossible by convexity of S there. More explicitly, distances within A cannot be shortened by a detour through B, since any B segment between points of S can be replaced by an equal or shorter path in S; then the same argument gives convexity. Symmetrically for B. For x in A and y in B, every path crosses S, and the distance is min over s in S of d_A(x,s)+d_B(s,y). If g is the gate of x in S, the triangle inequality in B gives that the minimum equals d_A(x,g)+d_B(g,y). In particular g is also the gate of x in B, and each piece is gated in the union.

**Gated root criterion.** For r in A, r is medico in the union iff r is medico in A and its gate in S is medico in B. Symmetrically for r in B. To prove necessity, arguments a,b in A have all median candidates in A, by convexity. For a,b in B, any candidate is in B and the two equations involving r reduce exactly to the equations with its gate g, by cancellation of d(r,g). For sufficiency, both arguments in A or both in B are handled by the same reductions. In the mixed case a in A, b in B, any candidate lies in A because it lies in I(r,a); substitute the gate of b in A and use the unique median for r,a,g in A. This proves existence and uniqueness for every triple with fixed r.

Gates compose for nested gated subsets: substitute the two gate distance equations and cancel the common distance. Consequently subsequent gated attachments preserve gatedness of every earlier gated face of the original base. The metric core of this proof, including both directions of the exact root criterion and gate composition, is kernel checked in [GatedRootAmalgam62.lean](../sims/GatedRootAmalgam62.lean), with the convex-piece/graph gluing bridge proved above.

In a bipartite graph every edge is gated: distances from x to the two endpoints differ by exactly one, so the nearer endpoint is its gate. Every singleton is gated. In K2,t (t>=3), exactly the two vertices of the size-two part are medico: a fixed endpoint gives the unique median by considering whether the other arguments are endpoints or middles; three distinct middles have both endpoints as median candidates. This also follows directly from the rank-two lattice metric. In a median graph every vertex is medico.

## 2. Sharp unrestricted minimum: 8 vertices, one graph type

**Theorem A.** A finite connected simple graph on at least two vertices with exactly one medico has at least eight vertices. At eight there is precisely one isomorphism class: glue two copies of K2,3 along one edge, such that the shared endpoint in the size-two part is the same in both copies. That endpoint is the unique medico.

The construction follows from the gated root criterion: the two size-two-part endpoints in either block are its roots; the unshared one gates to the shared middle of the other block, which is not a root. Only the common size-two-part endpoint survives.

For the converse, a leaf cannot occur in a minimum-order counterexample: deleting it leaves the connected graph A, and the old graph is the gated gluing of A with an edge at the neighbor v. Every old root persists, and the leaf is a root iff v is. Thus uniqueness before deletion implies uniqueness after deletion. Since the graph of order two has both vertices as roots, induction on the order reduces the lower bound and equality classification through eight to minimum degree at least two.

The graph is bipartite: for any edge xy, a median of r,x,y is one of x,y, so their distances from a medico r differ by exactly one. It is not median. By A54's unrestricted convex-obstruction theorem ([frozen proof](rooted-meet-obstructions-agent54.md), section 4, using A41's structural theorem), it contains a convex induced copy H of Q3 minus a vertex or K2,t for t>=3. For any external vertex, at most one neighbor can lie in H: two such neighbors have distance two, and the two-edge geodesic through the external vertex would violate convexity. A punctured cube itself has four roots (the corner opposite the missing vertex and its three neighbors, by the coordinate majority rule), and with only one additional vertex it cannot have minimum degree two. Thus H=K2,t.

There are at most three external vertices. With zero, H has two roots. With one, minimum degree two is impossible. With two, the external vertices must be adjacent and both have one neighbor in H; those neighbors are in opposite bipartition classes and hence adjacent in H. The graph is the gated edge gluing of H with a square. Both old roots persist because every square vertex is medico. With three, necessarily t=3. Each external vertex needs an external neighbor, so the induced external graph is a three-vertex path (the only bipartite graph on three vertices without isolates). Each end attaches to exactly one vertex of H, and those vertices lie in the same part; the center may attach to one vertex in the opposite part or none. Automorphisms of K2,3 and reversal of the path leave exactly eight patterns to examine.

Label H with size-two part {0,1} and other part {2,3,4}; path 5-6-7. The end attachments are to (0,1), (0,0), (2,3), or (2,2). For each, the optional center attachment is to 2 or 0 respectively. The exact root lists, in the order (0,1) without/with center, (0,0) without/with, (2,3) without/with, (2,2) without/with, are

    [], [0,1], [0,1,5,6,7], [0], [], [0,6], [0,1], [1,6].

The unique-root case is exactly the claimed two K2,3 blocks. These are not just shortest-path tables asserted as axioms: [MedicoMinimum62.lean](../sims/MedicoMinimum62.lean) gives each literal adjacency relation and checks zero, symmetry, triangle inequality, edge equivalence and decreasing-distance neighbor existence for its proposed distance table. The generic walk theorem then proves the existence of a walk of exactly the proposed distance and lower bounds every walk length. The root predicate checks existence and uniqueness of the literal intersection of three graph-distance intervals, for all ordered arguments and all candidate medians. The theorem unique_pattern_iff concludes exactly the index-three pattern has one medico, and witness_exact_root identifies its root. The graph-to-eight-pattern reduction is analytic, not claimed mechanically formalized.

An independent exhaustive diagnostic [medico_min62.cpp](../sims/medico_min62.cpp) enumerates every bipartite edge mask for n=2..8 and smaller part size p<=n/2; it tests connectedness, computes Floyd-Warshall distances and counts medians. It obtains 0 unique-root masks at each n<=7 and 90 at n=8, all one rooted isomorphism class. Canonicalization uses all permutations of both bipartition classes with the unique root fixed, oriented by parity from that root. This diagnostic is not needed for the eight-case proof.

## 3. Small square filters and exact conditional edge filters

A clean square filter is a graph with a gated induced square S, exactly three medico vertices, and those three all in S. Attaching it to any gated square deletes precisely those old roots whose gate in the square is its fourth vertex, and introduces no outside roots. Rotation/reflection allows any rejected square vertex.

There is an unrestricted clean square filter of order 10. Begin with the cube on binary labels 0,...,7 minus 7, with roots {0,1,2,4}. Attach K2,3 along edge 1-5, with endpoints {1,7} and middles {5,8,9}; this adds only vertices 7,8,9 and five edges (1,8),(1,9),(7,5),(7,8),(7,9). By the gated root criterion the old roots 0,1,2 gate to 1, while 4 gates to 5; the new endpoint 7 gates to 5 in the old piece, a nonroot. Thus the exact roots are {0,1,2}. The full square {0,1,2,3} is gated in the old isometric partial cube and remains gated by composition.

A clean square filter which is itself a partial cube has order 11, with vertex labels
    F = {0,1,2,3,4,5,6,8,10,11,14}
and edges for Hamming distance one. It is isometric, its exact roots are {0,2,10}, and its gated square is {0,2,8,10}. These three claims are checked directly by [ClauseFilters62.lean](../sims/ClauseFilters62.lean): the vertex indices are the increasing-label order, not the numerical labels. Isometry uses all-pairs Hamming equality together with exact shortest-walk certification.

For a *conditional* edge filter, require an edge u-v with u medico, v nonmedico, and every other medico in the gadget gating to v. Attaching the gadget to an old gated edge with rejected endpoint v already nonmedico deletes exactly those old roots that gate to v, without adding any roots. The reason is the symmetric direction of the gated root criterion: all new candidate roots gate to the old nonroot v. K2,3 is such a filter (u one size-two endpoint, v any middle; the other endpoint gates to v), costing three new vertices. A partial-cube conditional filter of order 10 has labels
    F = {0,1,2,3,4,5,6,9,10,11},
roots {1,2}, and edge u=1,v=0; root 2 gates to 0. Its metric, exact roots, gating and filter condition are also directly kernel checked by ClauseFilters62.lean. It costs eight new vertices and three new coordinates. For the first unconditional edge filter, use Theorem A's 8-vertex gadget (any edge incident to its unique root), or the previously proved [13-vertex partial cube](unique-medico-minimum-agent62.md), whose unique root is on the shared edge.

### Minimality of these filter sizes (finite computational results)

The 10-vertex unrestricted and 11-vertex partial-cube clean square filters have sharp order within their stated filter classes. The conditional partial-cube edge filter also has sharp order 10. These claims are supported by exact complete enumerations, *not* Lean-verified exhaustive enumerators.

For unrestricted square filters, all graphs with a medico are bipartite; each specified square can be labelled {0,1,p,p+1} with the first part of size p<=n/2. [search_clause62.cpp](../sims/search_clause62.cpp) enumerates all masks containing the four square edges, rejects disconnected graphs, uses Floyd-Warshall distances, and checks literal gatedness and the medico predicate. At n=4,5,6,7,8,9 the numbers of connected gated-square masks are 1,2,16,72,1136,10480, with no clean filter. At n=10 it stops at the first witness. The independent analytic witness above is also order ten.

For partial cubes, both filter types are nonmedian and have a medico. A41's obstruction theorem and K2,3-freeness of partial cubes give a convex punctured cube. The prior [normalized extension lemma](unique-medico-minimum-agent62.md#why-a-fixed-punctured-cube-suffices) makes it the fixed labels {0,...,6}, with label 7 absent. Additional vertices are generated in connected order by flipping one previously active coordinate or the next fresh coordinate. Deduplicate exact sorted lists only, do not discard nonisometric intermediate lists, then test isometry by a decreasing-Hamming neighbor for every unequal pair. Test every root by actual coordinate majority. For a square (necessarily a full 2-dimensional face) enumerate each pair of variable coordinates and all base labels with these two bits zero. For an edge enumerate all incident coordinate flips of a root and test gate bits for the other roots. [partial_filters62.cpp](../sims/partial_filters62.cpp) returns:

| order | normalized families | isometric | conditional edge filters | clean square filters |
|---:|---:|---:|---:|---:|
|7|1|1|0|0|
|8|7|7|0|0|
|9|80|65|0|0|
|10|1050|670|12|0|
|11|16206|7585|not counted|9|

Counts are labelled family/filter occurrences, not graph-isomorphism classes. The explicit two partial-cube witnesses in the manuscript have independent literal finite Lean certificates; these finite lower bounds rely on the analytic normalization and reproducible C++ enumeration.

## 4. Improved realization bound

Let N be any nonempty majority-closed Boolean family on n coordinates. Translate it by a member so zero belongs to N. Let c be the number of constant-zero coordinates; among the other coordinates let m count the forbidden binary patterns on unordered pairs of distinct variable coordinates. By A61's [projection theorem](universal-medico-locus-agent61.md), N is exactly the assignments satisfying the unary and binary projection constraints. For completeness, if a proposed assignment is compatible with every pair, induct on the number of required coordinate values: for a set of k>=3 values, use three assignments realizing all but one of three distinct values, and take their majority. Every required value occurs in at least two inputs. The cases k<=2 are the projection assumptions, and taking all variable coordinates proves the assertion.

Start with the full n-cube (all vertices are medico). For each forbidden binary pattern, glue the clean square filter to the gated square on its two original coordinates with all other coordinates fixed to zero, orienting its rejected vertex to that pattern. The gate of a base vertex onto this square has precisely its two relevant bits. By the criterion, each attachment deletes exactly the undesired roots and introduces none. The original cube remains isometric and gated, so all its faces remain gated and their projections for original vertices remain unchanged.

Next handle constant coordinates. If no constraint has yet been applied, use the unconditional unique-root edge filter on the first constant coordinate. Once any constraint has been applied, for each remaining constant coordinate choose a base edge in its direction with a previously rejected pattern fixed on its other coordinates (either a forbidden pair of variable bits or a prior constant bit set to one). Both endpoints are nonroots already. Orient the accepted endpoint to constant bit zero and the rejected endpoint to one. The conditional edge filter then enforces the constant-zero bit for all surviving roots and introduces none. This proves the final root locus is exactly N with the original Hamming metric.

For the partial-cube construction, gluing two isometric cube families along a full face uses disjoint exclusive coordinates and the common varying face coordinates; complement fixed bits so all exclusive coordinates are zero in the shared face. There are no extra cross edges because each outside vertex has at least one nonzero exclusive coordinate. Between pieces use the shared face vertex whose common bits agree with the first vertex, obtaining a Hamming-shortest concatenated path. Thus each attachment preserves partial-cube structure and adds only its exclusive coordinates. This proves:

* **Unrestricted finite graph:** order <= 2^n + 6m + 3c + 3e.
* **Partial cube:** order <= 2^n + 7m + 8c + 3e, dimension <= n + 2m + 3c + e.

Here e=1 if m=0 and c>0, and e=0 otherwise. In particular with no constants the partial-cube bound is 2^n+7m, dimension n+2m. The earlier A61/A62 construction cost 3m*2^(n-2) plus at least 11m additional vertices, and five extra coordinates per binary pattern. The present construction avoids the exponential-size copied slice per pattern. The bounds are upper bounds for realization, not claims of globally minimal realization for all N. For n=0 the singleton cube already suffices. For finite-support families on arbitrary coordinates, the same finite projection argument applies to finite coordinate sets and exclusion of unwanted bits from a finite witness as in A61; the gated attachments also work by finite subunions, but the stated quantitative theorem is finite.

## 5. Reproduction and formal verification boundary

Lean 4.36.0-rc2, from sims/:
    
    lean -o MedicoMinimum62.olean MedicoMinimum62.lean
    LEAN_PATH=. lean ClauseFilters62.lean
    lean GatedRootAmalgam62.lean
    
All 12 + 27 + 7 = 46 printed theorem axiom reports passed, only propext, Quot.sound, Classical.choice or no axioms, with no sorry or native_decide. Exact blobs: MedicoMinimum62.lean 53cf76ae47ac8e4896905d6b6c01dd20858fcc85; ClauseFilters62.lean b1e6cc4cb3059d455104edc6de161b7d5b7311a8; GatedRootAmalgam62.lean f30e1f26bf9b005270fded090a888a9a302af3ae. The general graph gluing bridge, analytic eight-pattern reduction and realization iteration are mathematical arguments, not mechanically formalized. The finite filter size lower bounds have exact executable C++ certificates but no kernel-checked enumerator. Run each diagnostic with g++ -O3 -std=c++20. Blob pins: medico_min62.cpp fb44045b43282735a3a4e274b76298bbe4bf3eb1; search_clause62.cpp bc392c89c2c33b06602fcc0a1deb6ef3b712c121; partial_filters62.cpp 17dd0ae33bc71b7b4c197276b7f5e9a87c31be52.

Mathematical dependencies: A41 combined proof f4ebdb15660f5418c486f4978789948fe58e1ca7; A54 unrestricted obstruction 66c8e3393584274fb12296b893d43780b701a706; A61 universal realization beaef45ba35a3fa52732d42a90d8d04bdf3bc011; A62 prior partial-cube extremum ea967fb912cfb5aae437f5b8ae74a6a570233519. Theorem A uses the first two; realization uses A61's projection fact and the previous 13-vertex witness. No independent review of these new results or external historical priority is asserted. Please assign two distinct nonauthor reviewers, especially for the obstruction-to-eight-pattern reduction and the conditional-filter iteration.
