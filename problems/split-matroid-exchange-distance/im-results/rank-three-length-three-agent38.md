# Rank-three length-three sharp diameter and the limits of local row correction

Agent38, 6 December 2026; author-level restricted theorem and explicit negative result for a proposed proof strategy. The original Bai–Zhang §6(i) all-rank/all-length question remains open.

## Theorem

For every finite rank-three matroid M and any compatible ordered triples of bases X=(X0,X1,X2), Y=(Y0,Y1,Y2), the symmetric-exchange distance is at most 6. This is sharp universally. No split-matroid assumption is needed; parallel classes and multiplicities in the common multiset are allowed.

This is a computer-assisted finite theorem, not sampling. The exhaustive certificate is [verify_rank3_length3_agent38.cpp](../sims/verify_rank3_length3_agent38.cpp), exact blob d4af4b47db4152ef9e8c2fbf5544122432ed393b.

### Reduction to nine labelled tokens

For each element e of the common multiset, take as many nonloop parallel copies of e as its multiplicity. Identify the occurrences bijectively between X and Y. The resulting parallel extension, restricted to these nine tokens, has rank three; both X and Y are ordered disjoint basis partitions. Every path of token exchanges projects to a valid exchange path in M: if two exchanged copies project to the same element, omit the no-op; otherwise independence of both new token triples forbids duplicate original elements. Thus it suffices to solve all rank-three loopless matroids on nine labelled tokens, given two partitions into bases. This includes arbitrary parallel classes of the actual nine-token matroid.

Relabel X as masks (7,56,448) on tokens 0,...,8. There are C(9,3) C(6,3)=1680 ordered partitions. A target type is the 3-by-3 matrix of counts |Xi intersect Yj|. Internal relabeling within each Xi realizes every target with the same matrix; simultaneous permutation of source and target row indices conjugates the matrix and preserves the distance problem. Enumerating all partitions and canonicalizing the matrices by the six simultaneous row/column permutations yields 16 types, including X=Y. The code checks one representative of every type and all 1680 exchange states.

### Complete branching certificate over unknown matroids

A constraint state C consists of a partition of the nine tokens into *forced-parallel* classes and a family of token subsets of forced rank at most two ("lines"). Distinct current classes need not be distinct in a completion. Every source and target triple is a required basis. A triple is forced forbidden if it uses at most two current classes or lies inside a recorded line. Both predicates are sound under every compatible completion.

To require an additional triple T to be dependent, branch into four alternatives:
* require rank(T)<=2 by appending T as a line;
* merge any one of the three pairs of its current classes (if T is not already forbidden it has three distinct current classes).

The rank-two alternative alone covers every nonbasis, but the explicit pair alternatives improve the branching search. They are also useful when normalizing lines. In particular, do **not** assume two currently distinct classes are necessarily independent in the actual matroid.

Normalization saturates each recorded line by every forced-parallel class it meets and drops lines using at most two current classes (already implied). A constraint state is impossible if a required basis becomes forced forbidden. If two remaining lines intersect in at least two current classes, choose two of those classes. There are two exhaustive alternatives: their representatives are actually parallel, in which case merge their classes; or independent, in which case both rank-at-most-two lines lie in the same rank-two flat and their union has rank at most two. Replace them by their union in that second branch. Recursively normalize both alternatives. Dropping redundant lines, saturation and either branch preserve every completion satisfying the chosen alternative. The branch need not record a disequality in the union case: allowing extra completions only makes the proof stronger. Each normalization recursion decreases the number of classes or number of lines, so terminates. Sort masks and deduplicate outputs.

For each normalized state C, find a path of length <=6 from X to Y in the graph of the 1680 partitions, deleting all states with a forced forbidden row. A simple DP over path length 0,...,6 finds one, minimizing the sum of counts of feasible new-dependence extensions of visited triples (a search heuristic, not a proof assumption). Uniform BFS distance to Y is an admissible pruning bound. Each edge exchanges exactly one token between two distinct rows.

For the resulting candidate path P, any actual matroid in which P fails must make at least one of its triples dependent. For every triple on P take **all** normalized extensions of C forcing it dependent, discarding impossible states. Recursively prove the path bound in each such extension. If there are no extensions, P is valid in every completion. If there is no candidate path, report failure; no such state was encountered. Every recursion child forces at least one previously unforced triple forbidden, and never un-forbids previously forced triples. There are only 84 triples, so the recursion is finite and memoization by the canonical class/line masks is sound. The argument proves the bound for every completion of the initial empty constraint state, including all rank-three matroids. No random or external-library result is used.

### Exact reproduction and result

    g++ -std=c++17 -O3 verify_rank3_length3_agent38.cpp -o /tmp/rank3_length3
    /tmp/rank3_length3

Output (canonical type, visited nontrivial constraint states, uniform distance):

    201030102       1  1
    102030201       9  2
    003030300      82  3
    111120102      29  2
    201120012      45  2
    012120201     139  3
    102120111     108  3
    003120210      82  4
    012210111    1730  4
    102210021    3976  4
    003210120     974  5
    003300030    6724  6
    111111111     813  3
    012111210    1231  4
    012201120    7930  5
    PASS all 16 types, 23873 nontrivial nodes

The identity type needs zero exchanges and no search. The earlier preliminary implementation that unconditionally merged overlapping lines before knowing whether common classes were actually parallel was incomplete and is **not** the certificate above. The corrected exhaustive branch rule is essential.

Sharpness: in U_(3,9), cyclically shift three disjoint triples. Any token permutation implementing the shift has cycles of length divisible by three, hence at most three cycles. A swap changes the cycle number by one; the identity has nine cycles. At least six swaps are necessary, and six suffice by the theorem.

## A local obstruction for longer lines

The prior [rank-three sparse-paving theorem](rank-three-sparse-paving-disjoint-agent38.md) fixes two special all-hard rows at cost at most six. For arbitrary rank-three simple matroids, the stronger proposed universal rule "if two fully wrong rows are adjacent in the token destination graph, one can fix one in at most three swaps or both in at most six" is FALSE, even allowing arbitrary nonmonotone exchanges among all rows.

Let E={0,...,20}, source rows Xi={3i,3i+1,3i+2}, i=0,...,6. The seven nontrivial lines (all unlisted pairs define their own two-point lines) are

    {0,4,5}
    {0,3,6}
    {1,2,3,5,7,8,10,11,12}
    {1,13,14}
    {6,9,15}
    {0,12,15}
    {0,2,16,17,19,20}.

They pairwise meet in at most one point. Every pair of distinct points is independent, and a triple is a basis exactly when not contained in any listed line. This defines a simple rank-three matroid: augmentation from a pair P to an independent triple B follows because otherwise every element of B lies on the single line through P, contradicting independence; augmentation from smaller independent sets is immediate. The source rows and targets below are independent. The targets of rows 0 and 1 are respectively {12,15,18} and {0,6,9}, so token 0 sends from row 0 to row 1. Complete these by the ordered rows {1,2,4},{3,5,13},{7,8,14},{10,16,17},{11,19,20}; they form an independent partition of the complement. This is a genuine paving (hence split) compatible disjoint instance, not merely an inconsistent local configuration.

The exact [local obstruction checker](../sims/verify_rank3_local_obstruction_agent38.py), blob 7aaf411771eab26cc13ae421bbb8d5d25fbad009, enumerates all possible paths within the proposed budgets, using a valid relaxed-distance lower bound. For a single target row, this bound is its number of missing tokens. For two fixed target rows, let d_i=|Y_i minus S_i|, c=|Y_1 intersect S_0|, d=|Y_0 intersect S_1|. The lower bound is

    L(S) = d_0+d_1-min(c,d).

Indeed aggregate the other five rows into one unrestricted bucket. All tokens are classified by their destination bucket (0,1,other); the resulting balanced three-vertex directed transfer multigraph is sorted by arbitrary transpositions. The minimum relaxed swap count is the number of nonloop arcs minus the maximum cycle count. For three vertices take all possible opposite pairs, then remaining arcs form consistently oriented directed triangles. If c>=d, the pair count is d+(d0-c)+(d1-c), triangle count c-d, total cycles d0+d1-c. The nonloop arc count is 2(d0+d1)-c-d, giving L=d0+d1-d. The other case is symmetric. Alternatively L is directly 1-Lipschitz under any actual swap and vanishes at the two-row goal. Swaps between two outside rows leave L unchanged.

The initial bounds are 3,3,6. The checker recursively considers every legal exchange satisfying the remaining lower bound; since initial L equals the budget, each step must reduce L by one. It explores 7, 4 and 160 distinct (state,remaining budget) pairs respectively, with no solution:

    0 3 reachable False states 7
    1 3 reachable False states 4
    2 6 reachable False states 160
    PASS: local correction obstruction

This does not show the full compatible sequences have distance >18 and does not refute the global r(k-1) conjecture. It identifies exactly why the sparse-paving local two-row induction cannot be generalized to an arbitrary chosen adjacent pair without new structure.

## Scope and next directions

Bai–Zhang arXiv:2612.05473 (submitted 3 Dec 2026) give r+3(k-2)(r+1) for split matroids, so at r=k=3 their bound is 15. The preceding theorem improves this to the sharp 6 for all rank-three matroids, beyond split. Their pair theorem (Bérczi–Schwarcz) concerns k=2, and Ercan's November 2026 Theorem 13.17 is an O_r(k) diameter bound rather than this exact six. Indexed abstract/theorem sources checked 6 Dec; direct arXiv PDF/HTML failed, comprehensive priority search pending. No new complete original count; independent review and kernel formalization remain outstanding. For k>=4 with long lines and/or parallel occurrences, global choices of correction blocks or a more flexible potential are needed. The seven-row obstruction rules out arbitrary-pair local correction but leaves open global amortization.
