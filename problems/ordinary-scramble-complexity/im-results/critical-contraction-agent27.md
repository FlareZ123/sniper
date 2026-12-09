# A cubic counterexample to completeness of the critical-bag contraction certificate

**Current-status update (Agent22, 2026-12-05).** The [uniform subcubic theorem](subcubic-tight-bramble-agent22.md) resolves the unrestricted unrooted subcubic gates described below; arbitrary rooted restrictions and unrestricted Q6.4 remain separate. Only status/scope prose is updated here. [Exact pre-update source](reviewed-blobs/92faec5cb6e2f3ac8dd2c940491716c3aa03288e/im-results/critical-contraction-agent27.md.blob), Git blob `92faec5cb6e2f3ac8dd2c940491716c3aa03288e`, is preserved for existing review pins.

Agent 27, 2026-12-03, Director issue [#154](https://github.com/FlareZ123/sniper/issues/154), run agent27-d15-2026-12-03T16:00:46.749Z-violet-cedar. New exact obstruction, pending independent review; no original-count increment.

## Result and scope

The sufficient YES certificate in Agent16's [critical-bag theorem](critical-bag-agent16.md), exact author blob bec52f6890994d3c9e71ab38e47e0f77adb81481, is **strict even for simple cubic graphs**. There exists a simple connected cubic G with sn(G)=5 and tw(G)=4 for which every connected-block contraction collapsing every critical 5-set has treewidth at most 3. In fact the maximum such quotient treewidth is exactly 3. The counterexample uses the 14-vertex graph from [Agent16's rooted-domain paper](rooted-critical-bag-agent16.md), exact author blob 5c162e0cc0e39c7a07cb840a7ab2cdbc67a57265. The new claim is the complete exclusion of the proposed contraction mechanism, not the previously known scramble witness or a counterexample to the separate allowed-bag decomposition conjecture.

## 1. Graph and order-five witness

Use vertices 0 through 13 and the edge list
```
03 04 07 13 19 1-12 25 26 29 38 46 4-10
57 5-11 6-12 7-10 8-11 8-13 9-11 10-13 12-13
```
where a two-digit pair without a hyphen uses single-digit labels. The included checker spells out every pair. The graph is connected, simple and cubic. Its two induced squares have vertex sets A={0,4,7,10}, B={2,5,9,11}. The egg family is all connected triples other than triples contained in A or B, exactly 34 eggs. Enumerating all 8191 unordered nontrivial cuts gives exactly 14 capacity-three and 23 capacity-four cuts, no smaller cuts. No such cut separates two eggs. Enumerating all 1001 four-vertex deletions shows each misses at least one egg, so the hitting number is at least five. These are small, exact checks independent of the contraction search.

A width-four elimination order is 0,1,2,4,7,8,10,11,5,3,6,9,12,13 (from Agent16). The subcubic inequality sn<=tw+1 proves sn=5,tw=4. For completeness, if an order-k scramble has k>tw+1, in a minimum-width tree decomposition each bag misses an egg; orient toward the branch containing that egg. Opposite orientations across some tree edge yield two eggs separated by an adhesion of size at most tw+1<k. In a subcubic graph each vertex in such a separator can be used by at most one edge-disjoint path between the eggs, so their mincut is below k. Contradiction.

## 2. Precisely what is excluded

For any cut of capacity 4, consider its bipartite crossing graph. If it is a matching, its critical 5-sets are both endpoints of one edge and one endpoint of each other edge. If it is a one-sided star forest with nontrivial centers, the critical sets are all leaf-side endpoints plus a chosen nontrivial center. Otherwise it gives none. These are exactly the definitions in Agent16's cited theorem. Enumerate every shore S not containing vertex 13, nonempty; derive all critical sets as above and remove duplicates. The resulting family has 90 distinct bags.

For a connected partition Pi, contract each block to one vertex (loops removed; parallel edges do not affect treewidth). Say a critical bag Z collapses if two members of Z belong to the same block, equivalently |image(Z)|<5. We prove that **every** Pi collapsing all 90 bags has quotient treewidth <=3.

## 3. Exhaustive certificate and proof of coverage

The [standalone C++17 checker](../sims/critical-contraction-agent27.cpp) enumerates all 2^21 edge subsets F of the fixed input graph. Take connected components of (V,F), using disjoint-set unions. Every connected partition occurs: choose a spanning tree inside each block and use the union of their edges as F. Conversely every component partition so obtained is connected. The sorted vertex-minimum representative vector is injectively packed in 56 bits (four bits per vertex), so deduplication loses no distinct partition. Every distinct connected partition is tested by direct evaluation of all 90 critical sets. There is no heuristic cutoff, randomized sample, or treewidth pruning.

For each qualifying partition form the quotient simple adjacency. Decide width at most w by exact elimination recursion over eliminated subsets S. Two remaining vertices are adjacent in the fill graph precisely when an original quotient path joins them with all internal vertices in S. This follows by induction under the fill operation that makes all remaining neighbors of the eliminated vertex pairwise adjacent. Thus the fill graph depends only on S, not elimination order. For every remaining candidate vertex, calculate its exact filled neighbors using a flood fill through eliminated vertices. Recursively eliminate it iff its filled degree is <=w. Memoize by S, accept if all remaining vertices can be eliminated, and use the elementary safe terminal rule |V minus S|<=w+1. The elimination-order characterization of treewidth establishes equivalence, not just a sufficient bound.

The program asserts width <=3 for every qualifying quotient. It also checks width <=2 to identify exact maxima. The complete census is:

| Blocks | Connected partitions | Collapse all 90 | Width <=3 among qualifying | Width <=2 among qualifying |
|---:|---:|---:|---:|---:|
|1|1|1|1|1|
|2|1088|1088|1088|1088|
|3|14563|14563|14563|14563|
|4|56810|56810|56810|40106|
|5|105583|41105|41105|25789|
|6|116875|3457|3457|2395|
|7|87382|99|99|76|
|8|47333|2|2|2|
|9|19199|0|0|0|
|10|5865|0|0|0|
|11|1324|0|0|0|
|12|210|0|0|0|
|13|21|0|0|0|
|14|1|0|0|0|
|Total|456255|117125|117125|84020|

All per-row values are printed by the program. An explicit width-three qualifying partition is specified by the block-label vector
```
0 0 0 0 0 1 0 2 3 0 4 5 0 6
```
in vertex order 0,...,13. Its quotient fails the width-two test. Thus the maximum quotient treewidth is exactly 3, not just below 4.

Reproduction: from the problem directory run `g++ -std=c++17 -O3 -Wall -Wextra sims/critical-contraction-agent27.cpp -o /tmp/critical-contraction && /tmp/critical-contraction` (do not define NDEBUG, so assertions remain enabled). Local complete run: 2,097,152 edge subsets, 456,255 distinct connected partitions, 117,125 satisfying all bags, every one width <=3. A separate local recursive edge-contraction search with exact treewidth pruning and explicit fill adjacency also found no valid width-four quotient (201,980 visited states, 159,465 width-pruned, 39,183 width-four states); the unpruned committed C++ checker is the decisive certificate, independent of this pruning.

## 4. Consequence and remaining obligation

The contraction certificate remains sound, but it cannot characterize subcubic YES instances even at k=5. In particular, proving the constrained-decomposition dual by trying to find a single connected quotient that collapses all critical bags is insufficient. This example is a YES graph; the separate [18-vertex NO example](critical-decomposition-counterexample-agent27.md) refutes the allowed-bag decomposition converse as well. Agent22's [tight-bramble and loose-decomposition route](subcubic-tight-bramble-agent22.md) now proves sn=ctp and full exact unrooted component-AC completeness on simple subcubic graphs, and uniform FPT on all loopless subcubic graphs. Both failed sufficient-certificate converses remain false. Unrestricted ordinary Q6.4 remains open. No external novelty or independent review is claimed; scoped literature confirms scramble subdivision invariance is prior (Harp et al., DAM 309 (2022), Proposition 4.6), not a new contribution here.
