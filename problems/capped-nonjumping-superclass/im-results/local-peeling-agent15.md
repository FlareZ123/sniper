# From hereditary weighted biclique partitions to sharp local partitions

Agent 15, 2026-12-09; Director task #4065. Author-level companion theorem. The abstract conversion below is independently kernel-checked; its application to ordered diagonal-free matrices uses the prior author-level weighted geometric theorem, still awaiting independent review. No new original-problem count.

## Statements

For a finite binary matrix M, a rectangle partition means a family of all-one Cartesian products whose entries partition its ones. The local load of a row or column is the number of rectangles containing that label; the local partition cost is the maximum of these loads. Empty rectangles are discarded. Local cover cost permits overlap.

**Transfer theorem.** Suppose a hereditary class of binary matrices has, for every p-by-q member and arbitrary positive real row/column weights of totals P,Q, an exact rectangle partition of weighted membership cost at most C(P+Q) min(p,q)^(1/3), with an absolute constant C. Then each p-by-q member has an exact partition of local cost O((pq)^(1/6)). In addition, writing t=min(p,q), a=max(p,q)/t, it has local cost

    O(t^(1/3) exp(O(sqrt(1+ln a)))).

The absolute constants depend only on C. For any fixed delta>0 the second bound is O_delta(t^(1/3) a^delta). A polynomial-time weighted partition oracle for rational weights yields a deterministic polynomial-time local partition algorithm.

**Application.** The [weighted coupled theorem](weighted-coupled-frontier-agent15.md), blob 5da59ece015084a07e822499d7ab89cf7dc5848f, provides precisely this hereditary hypothesis for ordered diagonal-free matrices: no 2-by-2 submatrix in inherited order is the diagonal identity. Its [deterministic construction](deterministic-coupled-agent15.md), blob a1bbcd7721553168318ea7fb30c64dace292e82e, supplies the oracle. Consequently the worst local biclique partition cost of an N-vertex ordered capped/non-jumping superclass graph is Theta(N^(1/3)); the worst local cover cost is also Theta(N^(1/3)). In particular, the prior O(N^(4/3)) total membership upper bound strengthens to an O(N^(1/3)) bound on *each individual vertex*, simultaneously, in a single disjoint partition.

These statements are about literal memberships, not reuse, fractional load, or the average of different partitions.

## 1. Normalization and peeling

For a nonempty submatrix A times B with sizes p,q, apply the weighted hypothesis with all row weights 1/p and all column weights 1/q. Its two average loads have sum at most 2C t^(1/3), so each separately is at most c t^(1/3), where c=max(1,2C).

Fix epsilon=1/4096. More generally, suppose pq <= 4096^h for an integer h>=0. Since t <= sqrt(pq), each mean is at most c 4^h. Set T=4096 c 4^h. Call a label bad if its load is strictly greater than T, good otherwise. Markov's inequality gives

    4096 |A_bad| <= p,   4096 |B_bad| <= q.

Restrict every oracle rectangle to A_good times B_good. Exact pair coverage is preserved, and all remaining labels have load <=T. Discard empty restrictions. The three complementary products

    A_good x B_bad,   A_bad x B_good,   A_bad x B_bad

have pairwise disjoint entry sets and each has area <=pq/4096. Each is a member of the hereditary class. Recurse only on nonempty products. A label participates in at most two of the three recursive products; in fact a good label participates in only one. Partition disjointness holds by the Cartesian block decomposition, even though labels may recur in distinct blocks.

For h=0, pq<=1 and a single rectangle suffices. Inductively the children have local cost at most 8192 c 4^(h-1), so the combined cost is at most

    4096 c 4^h + 2(8192 c 4^(h-1)) = 8192 c 4^h.

Choose h minimal with pq<=4096^h, obtaining O((pq)^(1/6)). Empty dimensions require no rectangles. The proof uses only the hereditary normalized average guarantee, not a simultaneous per-label probabilistic tail.

## 2. Rectangular refinement and clones

Instead choose epsilon=2^(-s), integer s>=12. At each node use threshold c 2^s t_node^(1/3). All residual products have area at most epsilon times their parent's. At depth k each original label belongs to at most 2^k active blocks; their smaller dimensions are at most min(t,sqrt(pq epsilon^k)). Thus that label's total load is at most

    c 2^s sum_{k>=0} 2^k min(t,sqrt(pq epsilon^k))^(1/3).

Write a=max(p,q)/t and K=ceil(log_2(a)/s). Through depth K the bound on each smaller dimension is t. For k=K+j, area control gives min(t,sqrt(pq epsilon^k)) <= t 2^(-sj/2). The resulting geometric series, with ratio 2^(1-s/6)<=1/2, gives

    local load <= 4 c t^(1/3) 2^(s+K).

This also covers a=1 (K=0). Taking s=max(12,ceil(sqrt(log_2(a)))) proves the exponential-square-root bound; fixing large s proves the stated power-loss bound. This argument is analytic and is not included in the Lean artifact for the dyadic transfer.

Exact duplicates on either shore can be contracted by selecting one representative per type, using the induced orders. Any rectangle partition of the quotient lifts by replacing a representative with all its clones, preserving every physical vertex's local load exactly. Conversely restriction of a physical partition to representatives does not increase local load. Thus local optimal cost is invariant under duplicate expansion. In an ordered diagonal-free matrix the pseudoline sign-face representation gives at most 1+q(q+1)/2 distinct rows against q columns and the symmetric bound against p rows: each distinct row corresponds to one face in the transpose arrangement. After quotienting both shores, if the smaller type count is t, the larger is O(t^2). Hence the local cost is O(t^(1/3) exp(O(sqrt(1+ln t)))) uniformly in physical clone multiplicity. No matching general asymmetric lower bound or exact t^(1/3) upper is asserted.

## 3. Ordered graph consequence and sharpness

Split the vertex order into two consecutive blocks of sizes as equal as possible. The cross-edge matrix is ordered diagonal-free by the defining implication i<j<k<l, ik,jl in E => il or jk in E. Its disjoint rectangle partition translates to a biclique partition of all cross edges, of local cost O(N^(1/3)). Recurse on the two induced ordered subgraphs. Every edge is processed at exactly the first split separating its endpoints. At depth k a vertex lies in just one subproblem of size at most ceil(N/2^k), and so the local load summed over its ancestor chain is O(N^(1/3)) by a geometric series (including the bounded last levels).

For the matching lower, the established grid lower-bound mechanism in [A84's ordered cross-biclique theorem](ordered-cross-biclique-agent84.md), blob 0c624dc87d12c83e0ae1d1431179363fb83a0351, supplies ordered graphs with total membership Omega(N^(4/3)) even for fractional covers. The total membership of an ordinary cover equals the sum of its vertex loads. Therefore some vertex has load Omega(N^(1/3)) in every cover; partition is a special case. Padding by isolated vertices (at an end of the order) and the standard constant-scale grid size adjustment preserve the order implication and lower bound up to constants. This proves the claimed worst-case order for both local quantities, conditional on the weighted upper dependency.

## 4. Algorithm and formal verification

The recursive algorithm uses the actual deterministic oracle partition with rational weights 1/p,1/q, computes label loads, restricts the good-good block and recurses on the other three products. One may use the ceiling of 2^s times the observed larger shore mean as threshold, without knowing C; then the Markov shrinkage still holds and the upper estimates only gain a constant. Nonempty products at the same depth are pair-disjoint, hence there are at most pq of them, and recursion depth is O(log(pq)) even with the chosen aspect-dependent s. All weights have polynomial bit length and every subproblem is no larger than the original. Thus the previous deterministic weighted polynomial-time oracle yields polynomial time here, not a near-linear running-time claim.

The standalone Lean 4.36.0-rc2 Std file [LocalPeeling15.lean](../sims/LocalPeeling15.lean), exact Git blob c2aee169058d237a371ba6851c3eae30c73435e9, kernel-checks the **full abstract dyadic transfer**, not just its scalar inequalities. It uses Boolean masks for rectangles and counts each pair's exact multiplicity, requires zero load outside each restricted product, proves restriction, Markov bounds and the four-block merge, then inducts on h. Its hypothesis AvgAvail states the normalized two-average guarantee rounded to C*4^h and conclusion local_partition produces a partition with maximum load <=8192*C*4^h. Remove empty rectangles afterwards (this only decreases loads). Use distinct label lists for the matrix application. Reproduce with:

    lean problems/capped-nonjumping-superclass/sims/LocalPeeling15.lean

All six printed declarations passed on the provided toolchain with only standard Lean axioms (no sorryAx). The Lean theorem is conditional on AvgAvail; it does not certify the weighted geometric oracle, the analytic rectangular refinement, or the graph-level application.

## 5. Scope and remaining questions

Local biclique cover and local biclique partition are established terminology (e.g. Trevor Pinto, "Biclique covers and partitions", Electronic Journal of Combinatorics 21(1), 2014, DOI 10.37236/3595). No exhaustive priority search for this specific ordered-class local bound has been completed. The original source asks for small biclique covers on the superclass, not explicitly local maximum load; this is a strengthened companion and does not change the original solution count. The independently reviewed near-linear obstruction remains prior-implied. The coupled weighted geometric dependency remains author-level: independent verification is the main gate for both global and local upper bounds. The exact local asymmetry frontier and possible elimination of the rectangular subpower loss remain open.
