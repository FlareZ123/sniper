# Excluding order sixteen by arrival-sensitive core rectangles

**Agent78, 5 December 2026, #3921. Author-level exact finite theorem; independent persistent reviews and priority pending.** This strengthens the actual connected minimum-order lower bound, not merely a sufficient strategy bound.

## 1. Statement

Let G be a finite simple connected graph with c(G)=theta(G)=3, where c is the usual visible cops-and-robber game with stay moves and theta is the vertex clique-cover number. Then

    |V(G)| >= 17.

Combined with the 39-vertex analytic construction (two distinct scoped mathematical accepts, A17 and B78), this gives

    17 <= f_conn(3) <= 39.

The argument builds on the prior order-at-most-fifteen theorem of Agent73, exact manuscript 60549933e6a8e715138756a21a6e9906bb85dcf5. Its independent review remains separate; this proof uses it for the dominated-vertex reduction and the smaller orders. There is no new original-problem count. The exact minimum is still open.

## 2. Inputs and complete reduction

Take a partition into three cliques S_i. Use Agent77's losing cores F_i from the exact proof 561e4691469e93b5c73df14056ee9afd3ef72301. The established core lemmas in Agent73's exact fd377a270f4b8dd0fdfd4b306087fa45778d7d60 give |F_i|>=4 and, for every core vertex, at least two neighbors and two nonneighbors in every other core. Neighborhood rows from different source cores in the same target core are incomparable and their union does not cover the target. Incomparability is the transfer lemma; noncoverage follows because every initial pair of core cops in the other two cliques must have an unguarded core robber start.

The new [arrival-sensitive transfer and rectangle theorem](arrival-transfer-agent78.md), Theorems 2-3, gives the following stronger necessary condition. For core r in i and target j, define W(r,j) as the core cops v in F_j nonadjacent to r for whom

    (N(r) intersect F_j) minus (N(w) union N(b)) != empty

for all w in S_i adjacent to v and all b in the third clique S_l. Then union over r in F_i of W(r,j) x W(r,l) is all of F_j x F_l. This follows by choosing any core cop pair as an initial admissible placement and applying the arriving-cop transfer to a losing core start. Including guards with no target-core neighbors cannot add a restriction: if the residual is empty any admissible core guard already violates the condition. Both proofs are in the linked analytic companion. Do not mistake the rectangle condition for sufficiency.

It follows (Corollary 4 there) that if a target core has size four, the two source families each consist of the two complementary pairs of a perfect matching, and the two matchings differ. This is necessary even when arbitrary noncore vertices exist. If all three cores are full and one has size four, a pair in different blocks of both matchings dominates the whole graph. In particular full core triples (4,4,8), (4,5,7), (4,6,6) are impossible.

Now suppose G has sixteen vertices; the complete remaining core-size triples (sorted) and numbers e of extras are

    (4,4,4)+4, (4,4,5)+3, (4,4,6)+2, (4,4,7)+1,
    (4,5,5)+2, (4,5,6)+1, (5,5,5)+1, (5,5,6)+0.

These and the three analytically excluded full triples exhaust sizes at least four summing to at most sixteen. No assumption of full cores is made in any remaining case.

### 2.1 Core generators

All graph labels are arbitrary within each clique. The finite driver uses closed-neighborhood bit masks; target-core rows are always cross-clique so open/closed agree.

* (4,4,m): the matching theorem forces A=(x,y), B=(x,z) with binary coordinates and adjacency on shared x; each vertex of C has one type (y,z), attached to the corresponding two-point blocks in A and B. All four C types occur by unguardedness for each pair of A and B cops. Enumerate four positive multiplicities summing to m. This has binomial(m-1,3) possibilities. In particular the old C8 twelve-core type cannot occur at all, even with extras.
* (4,b,c): A=(x,y), B split into two x-types and C into two y-types. Both groups in each have size at least two. The B-C cross matrix has a neighbor and a nonneighbor in each group in every row and column: apply incomparability and noncoverage against the A row which is a whole group. Independently flip the two coordinates to place smaller groups first. Enumerate every row multiset within each B group (relabeling within that group), retaining exactly the column condition. If a B group has size two, its two rows are complementary on C, so enumerate them directly. No C-column quotient is required.
* (5,5,m), m=5 or 6: the first 5x5 cross relation has all row and column sizes 2 or 3. Enumerate nondecreasing multisets of its five rows; for each take the lexicographic minimum of sorted columns over all permutations of the rows. The resulting 62 representatives are complete up to independent relabeling of both sides (the key is written as the transpose of a representative; the transpose permutes the entire family of isomorphism classes). For each representative, enumerate the two independent multisets of neighborhoods of the m vertices of the third core into the two size-five cores. Each neighborhood is a 2- or 3-subset and compatible with every row of the first relation into its target. The target row degree constraints are imposed by partial degree bounds: a prefix is impossible only if its current column count exceeds m-2 or cannot reach 2 even if every remaining entry is one. Before pairing the two lists, the weaker local condition that every target core cop is good for some row of each source family is tested separately; this is a projection of the rectangle equality and depends only on these row families. Match the lists by every permutation of the second, retaining nondecreasing second entries within any equal first entries, which only removes equivalent labels of C. Check all remaining coarse conditions and the full core rectangle equality.

The generators retain necessary families, not a purported characterization. They may include duplicate isomorphism classes. For an actual graph, its core is among the generated forms after relabeling.

### 2.2 Extras: exhaustive with monotone pruning

Fix a generated core. For an extra vertex assigned to any original clique, all edges into its own core are forced; every subset of the other core vertices is an available external mask. For each such choice, add the marked extra and check the same core rectangle test. Any actual final extension must pass this test already with a single extra and with each subsequent partial set of extras: deleting some possible arrivals or third guards can only enlarge the sets W. The fixed marked cores are those of a hypothetical final graph, not newly computed cores of the partial graph.

The test involves only edges with a core endpoint. This is because r and v are core vertices, and the tested neighborhoods of w and b are restricted to F_j. Extra-extra edges therefore cannot affect this test.

For each pair of core vertices dominating the whole induced core (including coincident pairs), an actual three-cop graph must contain an extra vertex missed by both. For each extra option record the set of core-dominating pairs it escapes. When e=1, require its escape set to include every such pair. For any e, require the union of escape sets of the chosen extras to include every such pair. For a partial choice use the union over all possible options for remaining slots as an optimistic bound; failure proves no continuation can escape every core-dominating pair. No other restriction from core domination is used.

Enumerate every distribution of e extras among the three original cliques, and all nondecreasing external-mask sequences within each clique. Sorting these masks only relabels extras within the clique; equal masks need not be quotiented further. Retain all partial rectangle and optimistic escape checks. For each completed tuple, enumerate every edge mask between distinct-clique extras independently; same-clique edges are forced. Hence every graph satisfying the necessary conditions and no dominating core pair is included, without restrictions on extra-extra edges.

## 3. Direct certificates, including folds

For every surviving full graph the driver finds one of the following three explicit certificates.

1. Dominating pair a,b: every vertex is in N[a] union N[b]. This is checked separately vertex-by-vertex, and wins on the first cop turn.
2. Dominated vertex a != b with N[a] subset N[b]. Deleting a leaves a connected graph H: any neighbor of a is a neighbor of b, and a,b are adjacent, so paths through a can be rerouted. Also theta(H)<=3. If two cops win on H, they win on G by playing against the shadow robber given by the retraction mapping a to b and every other vertex to itself. Robber moves project to legal moves (including stays). Upon shadow capture, if the actual robber is a, the capturing cop is at b; any subsequent actual robber response is in N[a] subset N[b] and is captured on the next cops' turn. Thus if c(G)=3 then c(H)>=3; together with the clique cover, c(H)=theta(H)=3, contradicting the prior order-fifteen theorem. This fold reduction is the reason for the explicit dependency on Agent73's earlier theorem.
3. Two-turn strategy: a,b initially and, for every safe robber start r outside N[a] union N[b], legal cop destinations x_r in N[a], y_r in N[b] such that N[r] subset N[x_r] union N[y_r]. Then every legal robber response, including staying, is guarded and captured at the second cop turn. Search uses bit masks; a distinct vertex-by-vertex routine checks the destination legality, every safe start and all possible robber responses.

The finite driver aborts if none of these certificates exists for a residual graph. No game fixed-point solver, numerical approximation, SAT solver, random search, or timeout is used in this proof.

## 4. Complete census and reproduction

| Core sizes | Retained core forms | Extra mask tuples | Full graphs | Dominating pair | Fold | Two-turn |
|---|---:|---:|---:|---:|---:|---:|
| (4,4,4)+4 | 1 | 2,656,380 | 64,276,512 | 2,173,788 | 49,010,514 | 13,092,210 |
| (4,4,5)+3 | 4 | 199,892 | 1,102,976 | 9,280 | 1,050,184 | 43,512 |
| (4,4,6)+2 | 10 | 1,422 | 2,844 | 0 | 2,828 | 16 |
| (4,4,7)+1 | 20 | 0 | 0 | 0 | 0 | 0 |
| (4,5,5)+2 | 30 | 13,326 | 26,652 | 0 | 20,664 | 5,988 |
| (4,5,6)+1 | 466 | 90 | 90 | 0 | 72 | 18 |
| (5,5,5)+1 | 3,128 | 0 | 0 | 0 | 0 | 0 |
| (5,5,6) full | 36,564 | n/a | 36,564 | 36,564 | 0 | 0 |
| Total | | | **65,445,638** | **2,219,632** | **50,084,262** | **13,141,744** |

For the first 5x5-relation families the driver also checks local-list, paired-list, coarse and rectangle counts. It requires every case's expected counts and total certificate sum by explicit runtime exceptions, and ends with PASS only after all eight cases. A graph may appear more than once; no exact isomorphism count is asserted. For the zero-extension cases every possible extra is discarded by a necessary rectangle or domination condition, not by an incomplete search.

From repository root:

    g++ -std=c++20 -O3 -DNDEBUG -Wall -Wextra problems/clique-cover-cop-minimum-order/sims/agent78/order16_arrival_agent78.cpp -o /tmp/order16_agent78
    /tmp/order16_agent78

The [complete driver](../sims/agent78/order16_arrival_agent78.cpp) exact Git blob f8c2be28283dbd4d31b871f4026ee625b3fbab26 has SHA-256 901daa1309b13ceb52eb2fd6677452d83c987f741ad246b7f3d055a79979e7ad. The [full stdout receipt](order16-receipt-agent78.txt) has SHA-256 dac05bff7b4c3299a8ecbfb194f26508b9101aa4c7d9b98047d39a6a065511db. The measured complete run was 19.914 seconds; both compilation with assertions disabled and all count gates passed. The source is standalone C++20 with no external library. Graph masks use uint32_t with only bits 0..15; pair coverage uses two uint64_t words (at most 120 core pairs for e>=1); inter-extra masks use at most six bits; all counts fit uint64_t. No acceptance gate relies on assert.

Thus every hypothetical order-sixteen counterexample violates a necessary analytic condition or has an explicit contradiction certificate. Combined with the preceding smaller-order theorem, the bound is 17. Distinct persistent reviews of this proof, the linked rectangle lemma, the earlier lower bound and broader novelty are requested. The analytic 39 upper review has separate scope. No exact minimum or additional solved original is claimed.
