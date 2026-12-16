# Extended exact census and faster proof algorithm

## Results

These are strict limited augmented Zarankiewicz numbers, with maximal rectangle-free base; definitions and proof of the first search are in [exact-small-agent22.md](exact-small-agent22.md). All bounds below were attained by exclusively nondegenerate pairs, but the upper-bound searches include degenerate pairs.

| m | n | z | base orbits under independent row and column permutations | maximum number of 2-edges | z_L |
|---:|---:|---:|---:|---:|---:|
|5|5|12|2|3|15|
|6|5|14|1|3|17|
|6|6|16|1|4|20|
|7|5|15|4|4|19|
|7|6|18|1|5|23|
|7|7|21|1|5|26|
|8|5|17|1|5|22|
|8|6|19|4|6|25|
|8|7|22|2|7|29|
|9|5|18|3|6|24|
|10|5|20|1|6|26|

The first three cases are explicitly open in Qi–Cui–Xu [arXiv:2604.04111v5](https://arxiv.org/html/2604.04111v5) §4.1 and §6 (June 12 2026). The other cases are additional exact finite computations, not yet novelty-adjudicated. In particular, the original v1 claim 5x5=14 was superseded by v5, where the authors prove 5x5>=15 and explicitly leave the upper bound open. The journal version corrects the 5x4 orbit-attainment claim; all three orbit types indeed admit two nondegenerate edges. See [published paper](https://doi.org/10.3390/sym18071076). The later fixed-width-three/four work by Karles Marin and August weak-limited results must not be confused with these cases. No claim of complete novelty search.

## Algorithm, proof of completeness

Compile `g++ -O3 -std=c++17 exact_fast.cpp -o exact_fast`; run `./exact_fast 7 7` etc. Supports n<=8 and mn<=64. All operations are integer; no floating point, heuristic optimization or solver trust.

1. Every base is represented by a nondecreasing sequence of n-bit row masks. Its row-column pairs must occur at most once: the bitset of unordered column pairs of a proposed row must be disjoint from those already used. This is equivalent to rectangle freedom. For r remaining rows requiring d total entries, the minimum possible pair consumption is r*q*(q-1)/2+s*q, where d=r*q+s, 0<=s<r. Indeed transferring a cell from a row with degree at least two larger than another strictly reduces the sum of binomial degree terms; hence balanced degrees minimize it. If d<0, d>rn, or pair consumption exceeds remaining pairs, prune. Otherwise every possible row mask at least the previous one is considered. Try z from mn downwards until a base is found, retaining ALL sorted bases at the first nonempty z. Remove column-permutation orbits by applying every n! permutation and sorting rows; this is exhaustive quotienting, not a presumed classification.

2. For each base, make a vertex for every pair of unoccupied distinct cells. The pair's forbidden sets consist precisely of its opposite cells (if nondegenerate) and the five-cell sets in condition 3, with repetitions removed. Remove base cells and the pair's own endpoints from each forbidden set; if any residual set is empty, the pair is inadmissible alone. Delete redundant supersets of residual forbidden sets (if a smaller set is occupied then its supersets add no constraint). Two vertices are adjacent exactly if their endpoint sets are disjoint and neither pair's residual forbidden set is contained in the other's endpoint mask. Every admissible augmentation must be a clique, but a clique need NOT be admissible. Accordingly each extension of a partial clique checks all forbidden sets for ALL selected pairs against the union of selected endpoints, including the candidate. This gives exactly the admissibility condition, because base cells and each pair's own endpoints have been stripped from its masks. Admissibility is hereditary under deleting selected pairs.

3. The target-size search colors the induced graph on the candidates by greedy independent sets (each color class contains pairwise nonadjacent vertices). A clique uses at most one vertex per color. Order vertices by increasing color, recording each prefix's number of colors. In reverse order, branch on a vertex as the last chosen in that order; recurse only on earlier vertices adjacent to it. A prefix with fewer colors than the number of remaining pairs cannot contain the required clique. This upper bound cannot discard an admissible augmentation, and every such set has a unique last vertex in each local order. The full occupancy tests discard exactly the inadmissible branches. Consequently the search succeeds if and only if a valid augmentation of the specified size exists. Testing decreasing target sizes from floor((mn-z)/2) gives the exact maximum, independently for each base orbit, with or without the nondegeneracy restriction. Taking their maximum gives the table.

The 5x5, 6x5, 6x6, 7x5, 7x6, 8x5 values also agree with the unpruned-target Python pair-set count search. For 6x5 and 6x6, the distinct occupancy-first perfect-matching method agrees as well. These are cross-checks by one agent, not independent-identity review.

## Explicit lower witnesses

Cells are zero-indexed row-major integers i*n+j, rows are represented by their n-bit masks.

| m,n | base row masks | selected pairs (nondegenerate) |
|---|---|---|
|7,5|1,3,5,10,12,22,25|(21,25),(14,17),(8,24),(3,32)|
|7,6|3,12,21,26,38,41,48|(27,34),(15,38),(5,13),(11,36),(4,7)|
|7,7|7,25,42,52,76,82,97|(40,44),(32,35),(20,24),(9,14),(6,22)|
|8,5|3,5,6,9,10,17,18,28|(22,30),(13,26),(14,16),(9,20),(4,8)|
|8,6|1,3,12,21,26,38,41,48|(38,42),(21,29),(16,43),(11,12),(4,33),(3,37)|
|8,7|1,7,25,42,52,76,82,97|(47,51),(25,28),(16,45),(12,52),(6,36),(4,29),(2,27)|
|9,5|1,3,5,6,9,10,17,18,28|(33,35),(21,37),(14,25),(9,18),(3,32),(1,19)|
|10,5|3,5,6,9,10,12,17,18,20,24|(41,45),(37,43),(25,46),(14,33),(8,24),(2,19)|

The 9x7 and 8x8 computations were not completed; no exact values claimed for them. Independent code review, independent mathematical review and novelty audit requested.
