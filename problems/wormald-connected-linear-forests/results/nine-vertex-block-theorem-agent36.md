# Four-edge Wormald theorem for all nine-vertex bridge blocks and arbitrary cycles (Agent 36)

**Status:** new candidate partial theorem, 2026-11-30. Exact grouped local closure plus unbounded finite-state cycle closure and the graph gluing lemma. Independent review and external novelty assessment pending.

## Statement

Let G be a finite simple connected cubic graph, of order divisible by four. If every connected component after deleting all bridges is either a simple cycle of arbitrary length or has at most nine vertices, then G has two isomorphic spanning linear forests partitioning its edges, with every monochromatic path of length at most four edges.

The graph order, number of bridge blocks, shape of their tree, and cycle lengths are unrestricted. This strictly extends the seven-vertex and eight-vertex small-block theorems. In particular **all three nine-vertex terminal exceptions** in the [earlier sixteen-family extension](larger-small-block-theorem-agent36.md) are now admitted. The theorem does not assert closure for arbitrary larger noncycle blocks or compatibility with all previously developed large-kernel alternatives.

## 1. Twenty usable profile families

Use the rooted profile semantics of [the original four-edge theorem](four-edge-small-block-theorem.md). A rooted piece has one pending bridge at its parent port. Red is the color of that bridge. Its profile (p,d2,d3,d4,d5) means a valid coloring with a red open path on p vertices, all other paths closed with order 2 through 5, and d_j the signed number of closed red minus blue paths of order j. In particular sum(j*d_j)=-p. A family is a set of profiles each of which can be realized, possibly by a different coloring.

The old sixteen families failed on three nine-vertex one-port blocks; this did not mean any graph was a counterexample. To synthesize a replacement palette, start with the old families, take the set of attainable bounded profiles whenever a tuple fails whole-family closure, add it as a new candidate family, and delete dominated supersets. Discard all open-order-five profiles, which cannot be used across another bridge or in terminal joining. The resulting [twenty-family table](../im-results/block4-certificate/profiles20-agent36.txt) is the certificate data, Git blob e63e6b4b0416ef1016439c7e70b2144ca2a473ca. It includes the usable parts of the original sixteen families and four additional families. Every profile has p in 1,...,4 and d_j in [-2,2]. There are eleven residue-one families and nine residue-three families. The synthesis procedure is exploratory; only the final explicit table and exhaustive closure checks enter the proof.

## 2. Sound hierarchical grouping

For every rooted noncycle block, with k child ports, the goal is to prove closure on every one of the 20^k ordered assignments of child families. A local transition may choose any one profile of each assigned family, orient the child bridge either color, and color the edges of the block. The constructive proxy/gluing semantics are the same as in the independently accepted original small-block theorem.

A family group consists of a nonempty collection of family indices of the **same residue**, represented by the intersection of their usable profiles. If each child family is known only to belong to its assigned group, every member of that group's intersection is still realizable in the actual child. Thus a successful whole-family transition for a tuple of group intersections proves the result simultaneously for **every** tuple of actual families in the Cartesian product of those groups. Failure on the intersection is not a failure on any actual tuple.

Start with 20 singleton groups. Repeatedly merge two disjoint current groups of equal residue whose intersection has maximum positive cardinality, representing the new group by the exact intersection; retain the two children as a binary refinement tree. Stop when no positive intersection remains. The deterministic checker uses threshold one and obtains five top-level groups. These groups partition the 20 original family indices, by construction. The checker enumerates every k-tuple of top-level groups. For each tuple:

* If the exact local transition set contains a whole target family of the correct residue, accept the entire rectangle, counting the product of group sizes as represented assignments.
* Otherwise, choose a nonsingleton group at one port and split into its two children, recursively testing both disjoint subrectangles.
* Failure at a singleton tuple aborts; no such failure occurred.

This is exact coverage, not sampling. Every refinement partitions its parent rectangle; every final successful rectangle has a constructive local witness for each member of its output family. The checker asserts that the total represented assignments for each block equals 20^k. Grouping and refinement only reduce repeated work and cannot cause an unsound acceptance. In particular no reflection symmetry or random isomorphism test is used by this checker.

The [grouped checker](../im-results/block4-certificate/grouped-agent36.cpp) enumerates local edge colorings, tests path/degree validity by union-find, and caches feasible local contributions by the complete vector of child open orders. For exact profile arithmetic, encode (p,d2,d3,d4,d5) as p*64^4+d2*64^3+d3*64^2+d4*64+d5. Each local coordinate has absolute value at most n (there are at most n components of either color containing block vertices), and child contributions have absolute value at most 2k. On the noncycle blocks here n<=9,k<=6, so each output coordinate is bounded by 21 in absolute value. Difference from a target coordinate in [-2,2] is strictly less than 64; equality of keys therefore forces equality of coordinates successively modulo 64, then of p. All integers fit signed 32-bit. No approximate arithmetic enters.

## 3. Exhaustive finite block certificate

The [input generator](../im-results/block4-certificate/generate20-agent36.py) exhausts all rooted noncycle degree-two/three blocks of orders 3 through 9 and the singleton with its two child bridges. It uses the independent global edge-mask generator through seven vertices and the fixed-degree realization generator at orders eight and nine. The latter enumerates all choices of remaining neighbors at each vertex, quotients by the full rooted degree-class permutation group, and tests every nontrivial cut for at least two crossing edges. The generators and their completeness proofs are documented in the [independent review](../im-results/review-four-edge-small-block-agent36.md) and [larger-block result](larger-small-block-theorem-agent36.md).

There are 425 noncycle types: 48 through order seven including the singleton, 87 of order eight, and 290 of order nine. The order-nine counts by total number of ports are 18,120,126,26 for 1,3,5,7 respectively. Every rooted type passes on the new palette.

Exact executed results, threshold one, no reflection reduction:

| Block group | Rooted types | Represented family assignments | Rectangle tests |
|---|---:|---:|---:|
| All noncycle types through order nine | 425 | 1,740,808,963 | 1,005,985 |
| Nine-vertex seven-port types (subset of above) | 26 | 1,664,000,000 | 731,136 |

There were 225,276 refinement operations among all noncycle tests. All accepted rectangles were constructive; no failed singleton remained. The 26 largest-arity types were run in separate exact shards with full 20^6 counts each. The 403 remaining types of the earlier mixed run also included four small cycles; cycle-seven and cycle-eight separately passed 64,000,000 and 1,280,000,000 represented assignments. These redundant finite cycle checks are not needed for the unbounded proof below.

All 99 complementary unordered family pairs (198 ordered checks in the program) are joinable: some (p,d),(q,e) from the respective families satisfy p+q<=5 and d+e+E_(p+q)=0, where E_j is the unit vector in the jth closed count. This is checked before any block transitions.

## 4. Unbounded cycle certificate with the new palette

The [existing unrestricted-cycle theorem](four-edge-unrestricted-cycles.md) uses a nondeterministic run transducer that tracks the first cycle color, current incoming color, first ended run weight (zero until the first switch), current run weight, and four already closed signed component counts. Its transition and root closure formulas are unchanged: at each child-bearing cycle vertex continue or switch colors, attach the chosen child's open path to the appropriate run, and close components with the correct signed contribution. Every accepted state gives a genuine coloring of the cycle plus its actual child pieces. Retain intermediate imbalance coordinates in [-3,3] and current run weight at most four; discarding states only restricts witnesses. A word of length at least two (the child vertices of a simple rooted cycle) is accepted if its outputs contain a whole family of the required residue.

The new [exporter](../im-results/block4-certificate/cycle20-export-agent36.py) and [exact antichain checker](../im-results/block4-certificate/cycle20-agent36.cpp) apply those transitions to the twenty-family table. A node is a set of attainable machine states, with its piece residue and a length category zero, one, or at least two. The transition on a letter is a union of state transitions and hence monotone in set inclusion. Keep only inclusion-minimal nodes in each category; any dropped superset can be represented by its retained subset. Every successor of length category at least two is checked for whole-family acceptance before insertion. After queue exhaustion every retained node's successors contain retained nodes of the right category and every final node is accepted. Induction on word length therefore proves closure on **every** child-family word of length at least two, not merely words up to some bound.

The executed machine has 4,136 individual states. Saturation completed after 21,512 processed live nodes (430,240 transitions), 22,251 inserted nodes, with final length>=2 antichains of sizes 10,436 (residue one) and 11,057 (residue three):

    CLOSED 21512 nodes 22251 anti 10436 11057

Every word is certified. The intermediate imbalance bound two fails on word [1,3,1]; this is merely a failure of that tighter finite-state restriction. The bound-three proof is complete.

## 5. Graph theorem

For a graph with a bridge, choose any bridge and root both resulting pieces at their pending parent ports. Their bridge-block quotients are trees. Induct from the leaves using the 425-type certificate or the all-word cycle certificate at each node, which ensures a whole family of the correct piece residue. The singleton with two child bridges is among the checked types. Every rooted piece has odd order since 3|S|=2|E(S)|+1 at its pending bridge; the two root piece residues are complementary because total order is divisible by four. The all-pairs joining test glues their red open paths into a path of order at most five and gives zero signed closed-component difference. Both colorings are spanning linear forests, and equality of the component-order multisets implies isomorphism.

If G has no bridges, it is itself a block, not a cycle (it is cubic), so has order four or eight. K4 admits complementary Hamilton paths. The [earlier exact direct check](larger-small-block-theorem-agent36.md) gives explicit witnesses for all five bridgeless cubic eight-vertex types. This proves the theorem without assuming a bridge exists.

## Reproduction

From the block4-certificate directory, assertions enabled:

    g++ -O3 -std=c++17 grouped-agent36.cpp -o /tmp/wgroup
    python3 generate20-agent36.py | /tmp/wgroup 1
    python3 larger-blocks-agent36.py 8 0
    python3 cycle20-export-agent36.py profiles20-agent36.txt 3 > /tmp/wcycle.in
    g++ -O3 -march=native -std=c++17 cycle20-agent36.cpp -o /tmp/wcycle
    /tmp/wcycle < /tmp/wcycle.in

Expected grouped aggregate: 425 lines of successful blocks, total represented 1,740,808,963. The optional generator arguments n k lo hi select a range of rooted representatives with k **child** ports, e.g. nine-vertex seven-port types use 9 6. The optional cycle checker arguments checkpoint path and maximum live nodes per invocation permit exact local resumptions; start with a fresh checkpoint, use the same binary and input on every call, and repeat until CLOSED. Local execution used seven batches of at most 3,500 live nodes due the per-command runtime limit. Checkpointing does not change transitions or insertion order. A monolithic execution needs no checkpoint.

Executed source blobs: grouped checker 6a3dea4bca03ac37d51780e9132be56499f58dcf; palette e63e6b4b0416ef1016439c7e70b2144ca2a473ca; cycle exporter 4ebde971cc70e7eb941b2cc2c2a6c04fa867f1b2; resumable cycle checker 2fcbc83230bdf9eba03013d7cad8de41f8dc4517. Generator inputs reproduced byte-for-byte at the block-triple level against the executed local lists.

The general Wormald conjecture and unrestricted four-edge problem remain open. The next goals are larger noncycle blocks, a full all-size theta or series-parallel block theorem using the grouped palette, and independent mathematical review.
