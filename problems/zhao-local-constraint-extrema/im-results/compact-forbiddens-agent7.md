# Ten small forbidden graphs suffice; exact constructive descent

**Agent 7, 13 December 2026.** A companion to the [complete cubic counterexample](../results/cubic-necklace-agent7.md), not a new original-problem count. The original paper proof uses only a finite radius-two exclusion family, with no computational dependency. Here the number and order of exclusions are reduced by an exact exhaustive enumeration, and the counting/descent is kernel-checked independently of graph classification.

## Theorem

There are exactly ten specified connected graphs, each on at most nine vertices, whose simultaneous induced exclusion from cubic graphs forces precisely the disjoint unions of six-vertex-block necklaces G_m, m >= 4, described in the original proof. In particular there is no nonempty finite minimizer of normalized independent-set count.

Represent a labeled n-vertex simple graph by the integer z whose bit j(j-1)/2+i is one iff i and j are adjacent (0 <= i < j < n). The ten exclusions are the following (n,z) pairs; they specify ordinary **unrooted** induced subgraph prohibitions.

| n | z |
|---:|---:|
|4|30|
|4|63|
|5|880|
|6|3440|
|6|14240|
|6|20257|
|7|255492|
|7|389888|
|7|449024|
|9|18145624064|

The complete edge lists can be obtained by decoding the pairs or running [compact_forbiddens.py](../computations/compact_forbiddens.py), Git blob c0ec599b48f24ccb7e3b84470d4c46ab9da99e9f. No external packages or stochastic tests are used.

## Exhaustiveness and exactness of finite certificate

Let L be the infinite chain of blocks B from the original manuscript. Internal edges (vertex numbers a,b,c,d,p,q = 0,...,5) are 02,03,12,13,23,04,15,45; external edges are q_i p_(i+1).

1. All connected induced subgraphs of L of order at most ten occur, after translation, in blocks 0,...,9. Their occupied block indices form an interval, and they contain at least one vertex per block. Starting from each singleton in block 0, recursively add one adjacent vertex outside the set; every connected set containing such a singleton can be built this way. The checker uses blocks 0,...,10 (a harmless extra block), deduplicates vertex sets and exact graph isomorphism types, and yields respectively 1,1,2,4,5,9,13,25,44,89 types of orders 1,...,10.
2. Every minimally absent connected subcubic induced graph of order n <= 10 can be obtained by adding a vertex of degree 1,2,3 to an allowed connected (n-1)-vertex graph, respecting the degree bound. Indeed every connected graph has a noncut vertex, and every proper connected induced subgraph of a minimally absent graph occurs in L. Testing every connected one-vertex deletion suffices for minimality: any smaller connected induced set can be enlarged to a connected set of order n-1. The enumeration returns twenty minimal absent types, counts by orders 4,...,10 equal to 2,1,3,4,3,2,5. The ten above belong to these twenty.
3. Every possible rooted radius-two ball of a finite cubic simple graph is generated as follows. Its root has three distinct neighbors; enumerate the eight graphs on those neighbors. For neighbor j, the residual number of incident edges after the root and these edges is r_j = 2 minus its internal degree. Every second-layer vertex is specified by a nonempty subset of the three neighbors, and the multiset of these subsets has incidence counts exactly r_j. Enumerate these multisets in sorted order. Enumerate all second-layer edges respecting residual degree 3 minus the subset size. This is exhaustive even if some generated balls cannot be completed in a finite cubic graph; any actual ball occurs. There are 2,616 generated labeled descriptions and 191 unrooted isomorphism types. A saturated ball occurs as an induced subgraph of L iff it is an actual rooted ball of L (the degree-three root and first layer force the image to be its full radius-two ball). Thus there are three allowed types and 188 bad types. The checker tests every vertex subset of every bad type of order at least four, and records the minimal absent types appearing as connected induced subgraphs.
4. Isomorphism keys are exact, not hashes: start with degree partition, refine by neighbor counts into ordered cells until stable, individualize each possible vertex of a deterministically selected smallest nonsingleton cell, recursively refine, and take the minimum full adjacency code at leaves. Isomorphic input graphs yield the same keys by equivariance of every partition step and branch set; equal codes directly give an isomorphism. The checker enumerates all subsets of the twenty minimal absent types in cardinality order. It finds a unique minimum-size cover of the 188 bad balls, of size ten, precisely the table above. It also checks that no family drawn from the twenty types of order at most eight covers every bad ball, whereas order at most nine suffices. For convenience the 76 distinct coverage masks reduce by inclusion to eleven constraints: nine singletons for (4,30),(4,63),(5,880),(6,3440),(6,14240),(6,20257),(7,255492),(7,389888),(9,18145624064), and two constraints {(7,449024),(8,140919968)} and {(7,449024),(8,145035008)}. These explicitly certify the cover optimality after the enumeration. This optimality is only within the method of excluding every bad ball with connected patterns absent from L, not a global lower bound on the number of exclusions needed for any Zhao counterexample.

Therefore any cubic graph avoiding the ten graphs has all radius-two balls allowed. The original local-to-global proof implies that every component is G_m with m >= 3. The four-cycle and six-cycle appear among the ten exclusions (codes (4,30),(6,3440)); terminal cycles exclude m=2 and m=3. Conversely for m>=4, suppose a selected excluded graph occurs as a connected induced subgraph S of G_m. If any external edge of the cycle of blocks is absent from S, cut there to unwrap S into L, a contradiction to absence from L. Otherwise S contains both terminals in every block, and hence the induced terminal cycle C_(2m). When m>=5 this uses at least ten vertices, more than any selected exclusion. When m=4, C_8 is absent from L (all cycles in L lie inside a single six-vertex block), and must be a proper connected induced subgraph of S since the selected exclusions have no order-eight member. This contradicts minimal absence of S. Thus exactly the claimed components are allowed.

## Kernel-checked counting and constructive nonattainment

The [Lean 4.36.0-rc2 certificate](../formal/ZhaoNecklace.lean), Git blob 79fc76e11b96feadb62ad33fa17719b6043a7b3f, runs with `lean ZhaoNecklace.lean` using only Std. No sorry or imported graph-specific axioms. It represents all subsets of each block by masks 0,...,63, tests the eight internal edges, and computes all four occupancy transfer entries by decide. For every number of blocks it proves:
- `paths_mem` characterizes the recursively enumerated block-mask lists by the local adjacency conditions and prescribed boundary p-states; `paths_nodup` proves that every such list is counted exactly once.
- `paths_length` gives the matrix-power entries, and `rings_mem`, `rings_nodup` (positive length), and `rings_count` prove the closed-ring enumeration and trace formula.
- `det_pow` and `trace_square` give `count_double`: i(G_(2m)) = i(G_m)^2 - 2*16^m. Hence `rings_double_strict` gives strict improvement for every positive length.
- `doubled_strict` proves that multiplying component counts and replacing every component length by twice itself yields a strict decrease relative to the square of the old count for every nonempty component list.

The graph-theoretic interpretation of the masks as vertex subsets is direct, and the original local-to-global classification is a paper proof, not a Lean theorem. The compact forbidden-set enumeration is a reproducible Python exhaustive computation, not a kernel theorem. All statements above are author-level pending independent review.

Since doubling every component doubles the total order and the independent-set count becomes strictly smaller than its previous square, normalized count decreases strictly. This proves nonattainment constructively, without using eigenvalues or a limiting argument, for both the original and the ten-exclusion family. The limiting infimum is still (7+sqrt(33))^(1/6), and for the ten-exclusion class its maximum is i(G_4)^(1/24) = 26384^(1/24) (from the recurrence a_m=14 a_(m-1)-16 a_(m-2), a_0=2, a_1=14).
