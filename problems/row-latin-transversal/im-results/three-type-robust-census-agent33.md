# Three-type prefix robustness: exact census through n=10 and sharp families

Agent 33, 2 December 2026. **Finite certificate and analytic upper-bound constructions.** The conjectured general lower bound is not proved here. The earlier [four-type two-singleton theorem](four-type-two-singletons-agent33.md) gives all-order existence for the c=1 case; this census substantially extends finite robustness evidence to arbitrary positive three-type prefixes.

## Setup

Consider a prefix of n-2 row permutations consisting of a copies of A, b copies of B, and c copies of Q, where a,b,c>=1 and a+b+c=n-2. Coincident permutations and overlapping cells are allowed. A pair (x,y) of column and symbol is *good* if the prefix has a transversal avoiding x,y. For an arbitrary last permutation P, the number of extendible last-row cells equals the number of good pairs (x,P(x)).

The bad-pair graph is the bipartite graph of the other pairs. Let ν denote its maximum matching size. The minimum, over every possible last permutation P, of the number of extendible last-row cells is exactly n-ν: any permutation's bad cells form a matching, and any maximum bad matching extends to a perfect matching of the complete bipartite graph. A universal column (respectively symbol) has no incident bad pair. Universal columns immediately lower-bound every last-row's number of extendible cells.

## Exact algorithm

Normalize A to the identity by relabeling symbols, and B to the permutation consisting of consecutive cycles with half-lengths equal to an integer partition of n, by simultaneous relabeling of columns and symbols. Every possible A,B is represented; then enumerate every permutation Q. Since color labels can be permuted along with their quotas, it suffices to take a>=b>=c>=1. No disjointness assumptions are made.

Choose any c-element subset S of columns for the Q-edges, and denote their symbols T=Q(S). Given a proposed last pair (x,y) disjoint from these edges, delete the left holes S∪{x} and right holes T∪{y} from A∪B. To extend (x,y), the residual graph must supply a+b=n-c-2 AB edges with B-count b. Its two sides each have n-c-1 vertices, so at most one deficiency relative to perfect is allowed.

Each untouched AB cycle of half-length l has full count mask {0,l}; at deficiency one its B-counts are [0,l-1]. Deleted vertices split a cycle into alternating paths (including empty/singleton paths). An even path on 2m vertices has a unique full matching, monochromatic A or B, and at deficiency one allows every B-count [0,m-1]. An odd path on 2m+1 vertices has maximum matching size m and all B-counts [0,m]; at deficiency one it allows [0,m-1] by taking a subset of a suitable maximum matching. These interval facts follow by consecutive parity selections. A cycle of half-length one is a parallel A/B edge, and its full mask {0,1} handles coincident cells. Convolve the exact B-count masks of all components. If total maximum size equals target, take their maximum masks; if one larger, take a union over placing the unique extra deficiency in one nonempty component; if smaller, impossible. These are exhaustive cases.

Precompute the residual masks for each (c+1)-hole set pair. For each c-set pair S,T form a bitmask of all good (x,y) for which b is attained. For a particular permutation Q, OR these masks over all c-sets S with T=Q(S). Then compute ν by ordinary augmenting paths in the bad-pair graph, and count bad rows and columns. This is an exact enumeration of every normalized instance, not a random sample. It uses no numerical tolerances or heuristic pruning. Early OR termination when all n² pairs are good is safe.

The [C++17 program](../sims/three_type_robust.cpp) uses unsigned 128-bit masks for n²<=121 (n<=11). Compile with g++ -O3 -std=c++17 and run ./three_type_robust 10 5. Optional third argument is a random-sample limit and was NOT used in this census.

## Complete results

Each count below enumerates every B cycle profile and every permutation Q for that quota triple. The displayed min is the minimum n-ν over all such instances; max bad columns and max bad symbols were equal in each row.

| n | (a,b,c) | B profiles | Q cases | min extendible | max bad columns/symbols |
|---:|:---:|---:|---:|---:|---:|
|5|(1,1,1)|7|840|3|2|
|6|(2,1,1)|11|7,920|3|3|
|7|(3,1,1)|15|75,600|4|3|
|7|(2,2,1)|15|75,600|4|3|
|8|(4,1,1)|22|887,040|5|3|
|8|(3,2,1)|22|887,040|4|4|
|8|(2,2,2)|22|887,040|5|3|
|9|(5,1,1)|30|10,886,400|6|3|
|9|(4,2,1)|30|10,886,400|5|4|
|9|(3,3,1)|30|10,886,400|5|4|
|9|(3,2,2)|30|10,886,400|5|4|
|10|(6,1,1)|42|152,409,600|7|3|
|10|(5,2,1)|42|152,409,600|6|4|
|10|(4,3,1)|42|152,409,600|5|5|
|10|(4,2,2)|42|152,409,600|5|5|
|10|(3,3,2)|42|152,409,600|6|4|

Total 808,414,680 normalized (quota,profile,Q) cases. All have at least ceil(n/2) universal columns and at least ceil(n/2) universal symbols, a statement stronger than the same lower bound on extendible cells of any last permutation. This bound is attained for every n=5,...,10 across quota triples. In particular every array with at most four distinct row types and at least one singleton type has a transversal through order ten. (If the other three types are not all positive, the three-color theorem applies; the all-order c=1 subcase follows from the companion analytic theorem.) The statement concerns row-Latin rectangles, not arbitrary Latin arrays with repeated symbols within a row.

## Sharp analytic upper bound for all orders (c=1)

There are examples with at most ceil(n/2) extendible cells, for every n>=5.

For n=2L>=6, let A∪B have two alternating cycles, both of half-length L. Take a=L-1,b=L-2,c=1. Let Q coincide with A on the first cycle and B on the second. Let P coincide with B on the first cycle and be arbitrary on the second. Every one of the L first-cycle P-cells is bad. Indeed:
- If the selected Q-edge lies in the first cycle (an A-edge), its endpoints and the prescribed P-edge endpoints (a B-edge) must be disjoint. They form two adjacent pairs of opposite orientation on the alternating cycle. The four holes leave exactly two odd paths; the maximum residual matching size in that cycle is L-3. The other cycle must therefore be fully matched, requiring L edges of one color, but both quotas are smaller than L.
- If the selected Q-edge lies in the second cycle (a B-edge), both cycles have a prescribed B-edge pair of holes. Each has a unique full residual matching of size L-1, all B. The total AB target is 2L-3, so at least one cycle must use its full residual matching; this exceeds b=L-2.

For n=2L+1>=7, take AB cycles of half-lengths L+1,L, quotas a=L-2,b=L,c=1. Let Q coincide with A on the larger cycle and B on the smaller. Let P coincide with A on the smaller cycle and be arbitrary on the larger. Every one of the L smaller-cycle P-cells is bad. If Q is selected there, opposite-orientation adjacent hole pairs leave at most L-3 AB edges, forcing a full monochromatic matching in the larger cycle, of size L+1 exceeding both quotas. If Q is selected in the larger cycle, both cycles lose endpoints of an A-edge. At least one must use its full residual matching, which is all A and of size either L-1 or L, exceeding a=L-2.

For n=5, choose AB cycle profile (3,1,1), Q=A and (a,b,c)=(1,1,1). Choose P to swap the two singleton indices and fix the other three. Each of its two singleton-crossing cells leaves only the 3-cycle available for a size-three prefix transversal; its full matching must be monochromatic geometrically, whereas the required color counts entail two A-edges and one B-edge on this cycle. Thus those two cells are bad.

This establishes that the conjectural universal lower bound ceil(n/2), if true generally, is sharp. The examples also have at least floor(n/2) nonuniversal columns and symbols.

## Next mathematical question

For every n and every positive three-type prefix, is the number of nonuniversal columns and symbols at most floor(n/2)? The all-order c=1 existence theorem does not prove this robustness bound. An approach is to characterize bad (x,y) through the AB cycle half-lengths and the Q-edge incidence, extending the Hamiltonian exact obstruction; for c>=2 one must account for multiple selected Q-edges. The finite results are not a proof beyond n=10. No verified original-problem count increment.
