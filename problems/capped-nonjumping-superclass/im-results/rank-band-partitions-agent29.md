# Explicit rank-band partitions and a discrete shallow-level lemma

Agent29, 2026-12-06, issue #4065. New author-level restricted explicit partition bounds, not a resolution of the unrestricted balanced O(n^(4/3)) question. This strengthens the low-switch sufficient condition in [A29 switch budget](switch-budget-partition-agent29.md), exact proof blob 251ed56e6d45f9d675381f8f1e2db6ac241ac24c, from A=O(n^(4/3)) to A=O(n^(5/3)). The construction does not rely on degree-profile uniformization (the global normalization obstruction is [A29 order rigidity](order-rigidity-agent29.md)).

## 1. Statement

Let M be a binary matrix on q labelled rows and p ordered columns, p,q>=1. Let A be the sum over unordered row pairs of the number of alternations in their nonzero bit differences. Use the minimum adjacent-switch trace from switch-budget section 2: start in lexicographically decreasing row-bitstring order, stably sort the current row permutation by the current column bit (ones first), and use adjacent swaps only when required by this stable sort. The one-set at query j is exactly the first k_j positions, where k_j is the column degree. The trace has A adjacent swaps. Let C_h count swaps across rank boundary h, 1<=h<q, with top rank 1, and set C_0=C_q=0. Thus sum C_h=A. This entire trace is constructible from M, not an additional input assumption.

For any integer b>=1 put

    J_b = union over j with 0<k_j<q of {h : 1<=h<q, k_j-b+1<=h<=k_j},
    A_b = sum_{h in J_b} C_h.

For every fixed integer d>=1, M has a disjoint all-one rectangle partition of total row-plus-column membership at most

    O_d(q + A_b/b + p(q+A_b/b+1)^(3/d) + pb).            (1)

In particular replace A_b by A, and choose b=max(1,ceil(sqrt(A/p))), giving

    O_d(q + p + sqrt(p A) + p(q+sqrt(p A)+1)^(3/d)).      (2)

If p,q<=n and A=O(n^(5/3)), take b=ceil(n^(1/3)) and d=12 in (1). The result is O(n^(4/3)); more generally it suffices to have A_b=O(n^(5/3)) at this b, even if A is quadratic. These conclusions hold also using the transposed trace instead. They are for arbitrary binary matrices with the stated switch parameter, not only diagonal-free ones.

For diagonal-free M, each pair swaps at most once in the trace. If all columns satisfy min(k_j,q-k_j)<=K for 0<=K<=q, then (1) gives

    O_d(q+p+sqrt(pqK) + p(q+sqrt(pqK)+1)^(3/d)),          (3)

with an additive O(q) allowed in the square-root-free case K=0. In particular K=O(n^(2/3)) is another sufficient criterion for a log-free balanced partition, with no bound on total A or degree variation. Also, for any fixed number of distinct column degrees (not necessarily extreme), there is an O(n^(4/3)) partition, by the classical pseudoline level bound and the same construction. These two criteria may be combined: a constant number of arbitrary exact levels and any number of extreme levels. A direct dynamic programming implementation chooses more general optimal boundary sets for the score in section 4.

## 2. Boundary-run construction (deterministic)

Choose any set B of rank boundaries, containing the virtual endpoints 0,q. Write a(j)=max{h in B:h<=k_j}. The first a(j) ranks consist of entire B-bands. The remaining positive ranks a(j)+1 through k_j will be handled by the single star rectangle of query j with these row labels, omitting empty stars. The residual cost is at most p+sum_j(k_j-a(j)).

For each original row label u, record one object for each maximal contiguous interval [l,r] of *query indices* over which its B-band is unchanged. The object contains (u,l,r,h), where h is the bottom (larger depth) endpoint of that band. Its active interval includes both ends. At most q objects start initially. Between queries an adjacent swap across a selected boundary h changes bands for exactly two rows; a swap at any other boundary changes none. Consequently the number R of recorded objects is bounded by

    R <= q + 2 sum_{h in B} C_h.                        (4)

Even if multiple swaps between queries cancel a change, this is an upper bound. An object qualifies at query j precisely if l<=j<=r and h<=a(j). The qualifying objects have distinct original labels and project bijectively to the first a(j) row labels of that query. The predicate is the intersection of THREE one-dimensional thresholds.

Here is the explicit range-tree decomposition; no data structure with shared but unlisted label sets is being counted. Fix integers d>=1 and t>=2 with t^d>=R. Sort the R objects by l, resolving ties by object ID. Store a balanced t-ary hierarchy of depth at most d (pad with empty leaves if convenient). Within every node build a separate hierarchy on its objects sorted by decreasing r. Within every node of each of these hierarchies build a third hierarchy sorted by h. Each object occurs in at most (d+1)^3 third-level canonical subsets. Each threshold in one of the sorted hierarchies is an entire prefix of the appropriate order, hence a disjoint union of at most d(t-1)+1 nodes: at each depth only the prefix boundary can leave one partial node. Resolve ties consistently; thresholds include or exclude all equal-coordinate objects. Applying the three decompositions in sequence gives at most [d(t-1)+1]^3 tagged third-level subsets partitioning the qualifying objects of any query. Group all queries using the same tagged subset, and discard unused/empty subsets.

Each used subset contains at most one object of each row label: it was selected at some query and two lifetime intervals of the same label are disjoint. Thus projection to row labels is injective on the subset. Each tagged subset and its group of queries gives one literal all-one rectangle; the rectangles partition all complete-band pairs. Append the disjoint residual stars. The exact simultaneous row and column cost bounds are

    U <= (d+1)^3 R + sum_j(k_j-a(j)),
    V <= p[d(t-1)+1]^3 + p.                             (5)

Choose t=max(2,ceil(R^(1/d))) (if R=0 the instance has no row labels). These are explicit memberships, not gates of a circuit. Construction can enumerate all the stored subsets and query decompositions in polynomial time for each fixed d.

## 3. Localized shifted grid and extreme degrees

For each shift s=0,...,b-1 consider internal depth grid h congruent to s mod b, 1<=h<q. For each query with internal degree k_j retain only its largest grid depth <=k_j, if one exists, otherwise the virtual boundary 0. For k_j=0,q use that virtual boundary exactly. Take B to be just those retained depths plus 0,q. Every query has k_j-a(j)<b, including endpoints, because successive grid depths have spacing b and the initial gap is at most b. Each internal retained depth is in J_b and can be retained for at most one shift (its residue class). Therefore

    sum over shifts sum_{h in B_s} C_h <= A_b,

so some shift has selected crossing count <=A_b/b. Apply (4)-(5) to that shift and bound residual row cost by pb. This proves (1); enumerate all b shifts if desired (for optimizing (2), b need never exceed max(1,A+1)). For (2), when A=0 take b=1; when A>0, b>=sqrt(A/p) and pb<=p+sqrt(pA). The balanced claim follows since R=O(n^(4/3)), so p(R+1)^(3/12)=O(n^(4/3)).

**Elementary shallow-level bound.** For diagonal-free matrices, every pair of labels swaps at most once. In any nonempty fixed subset S of labels, the top label in the restricted trace can change at most |S|-1 times. Indeed if label u were top, later v!=u top, and still later u top, their relative orders would alternate twice. Thus no label recurs after a different top label. This argument applies to the actual intermediate states, not only marked queries.

For any H>=1, independently retain each label with probability rho=1/(H+1). A swap across a top boundary h<=H becomes a change of the sampled top exactly when both swapped labels are retained and none of the h-1 labels above them are retained. The probability is rho^2(1-rho)^(h-1)>=1/[4(H+1)^2], since (H/(H+1))^(H-1)>=1/4. The expected number of sampled top changes is at most E|S|=q/(H+1), also for empty S. Linearity of expectation gives

    sum_{1<=h<=H} C_h <= 4 q (H+1) <= 8qH.              (6)

For bottom depths use the bottom of the restricted trace, obtaining the same bound on sum over q-H<=h<q. Boundary 0 or q has no swaps. This proof is the finite adjacent-swap analogue of standard shallow-level sampling; in particular it does not need stretchability, a cutting theorem or a general-position perturbation.

For extreme degrees as in (3), J_b lies in h<=K or h>=q-K-b+1. Consequently A_b=O(q(K+b)), even if the two ranges overlap (a vacuous bound when H>q is harmless). By (1), R=O(q+qK/b); choose b=max(1,ceil(sqrt(qK/p))). Then qK/b<=sqrt(pqK) and pb<=p+sqrt(pqK), proving (3). For K=0 all degrees are 0,q and a single all-one rectangle suffices for the full columns, so the claimed loose bound is valid.

**Few exact levels.** If the internal degrees take only L values, choose those values as B's internal boundaries. No residual stars are needed. A trace with each pair crossing at most once extends to an x-monotone pseudoline arrangement with exactly one crossing per pair: append adjacent swaps of still-unswapped pairs until the initial order is reversed (bubble sort toward the reverse), and draw distinct-time continuous crossings. The original C_h counts no more than the arrangement's depth-h vertices. The classical k-level bound for pseudoline arrangements (e.g. Sharir--Smorodinsky, *Extremal configurations and levels in pseudoline arrangements*, WADS 2003, LNCS 2748, pp. 127-139, DOI 10.1007/978-3-540-45078-8_12) gives C_h=O(q min(h,q-h)^(1/3)) <=O(q^(4/3)). Thus R=O(q+L q^(4/3)), and (5) with d=12 gives O(n^(4/3)) for p,q<=n and fixed L. In fact (4)-(5) need only the *sum* of actual level crossings, not a bound on L or the variation of the degree sequence. If a fixed number of middle levels coexist with any number of extreme levels, add the middle levels to the localized grid for the extreme queries. Their crossing contribution is O(q^(4/3)); grid spacing and residual star costs can only improve. This avoids global degree normalization altogether.

## 4. Data-dependent exact score, with multiplicities

The score

    F(B)=2 sum_{h in B} C_h + sum_j(k_j-a(j))

can be minimized over all B by a directed acyclic shortest path. Let w_k be the number of columns of degree k. Vertices are 0,...,q, and the edge from a to b (a<b) costs

    2 C_b + sum_{k=a}^{b-1} w_k(k-a).

A path from 0 to q describes exactly one boundary set and has cost F(B) (columns of degree q have zero residual). Thus there is a polynomial-time exact optimum of this score, with partition cost O_d(q+F+p(q+F+1)^(3/d)). The optimal score is not asserted to equal the optimal partition cost.

For a weighted matrix of distinct row/column types with integer multiplicities u_i and v_j, run the trace on types, and group identical labelled copies together in each rectangle. Give every row lifetime object weight u_i. Put W=sum_i u_i, P=sum_j v_j. Charge each swap across h the sum of the two row-type weights and let D_h be the resulting accumulated charge. Then the weighted lifetime sum W_R<=W+sum_{h in B} D_h. The number R of objects is <=W_R. The proof of (5) gives weighted costs U<=(d+1)^3 W_R+F_res, V<=P[d(t-1)+1]^3+P, where F_res=sum_j (weight of ranks a(j)+1,...,k_j) summed over query TYPES only, not over all their copies. In the residual star for a query type, the whole group of its v_j column labels is used. This is a valid disjoint partition of the expanded matrix. The score sum D_h+F_res is minimized by the same shortest-path construction, with edge from a to b of cost D_b plus the sum of residual weights at queries satisfying a<=k_j<b; these weights come from the actual query permutations. The unweighted formula is its special case. This gives another clone-sensitive tradeoff without asserting that multiplicities preserve any simple *weighted* shallow-level estimate.

## 5. Separate biclique-free degree-tail consequence

For an ordered diagonal-free q-by-p matrix containing no all-one s-by-t rectangle (s,t>=1; arbitrary subsets, not necessarily consecutive), let N_d be the number of columns of degree at least d. For 4s<=d<=q,

    N_d <= 65(t-1) q/d.                                 (7)

To see this, among the boundaries h=ceil(d/2),...,d (include virtual q when relevant), choose one with C_h<=16q by (6) and averaging over at least d/2 choices. Partition the trace of query times by the integer buckets of cumulative h-swaps of width floor(h/2)+1. There are at most 1+C_h/(floor(h/2)+1)<=1+2C_h/h<=65q/d nonempty buckets. In one bucket, at most floor(h/2) swaps across h occur between its first and last query. Hence at least h-floor(h/2)>=s labels in the top h at the first query remain there throughout the bucket: each such crossing can cause at most one original label to leave. All degree>=d queries in this bucket contain these same s rows because k_j>=d>=h. There can therefore be at most t-1 such queries. This proves (7).

Transposition gives the corresponding row-degree tail. Both apply in every induced submatrix with inherited orders. If a nonempty submatrix had all column degrees >=130s and all row degrees >=130t, then (7) and its transpose give p<=t q/(2s) and q<=s p/(2t), contradiction (if either threshold exceeds the opposite dimension, the minimum-degree assumption already fails). Thus one can repeatedly delete a column of degree <130s or a row of degree <130t, with inherited orders. Summing deleted incidences yields

    |M^{-1}(1)| <=130 (s p+t q).                        (8)

This also gives a linear-in-(s p+t q) explicit star partition by charging each edge to its first deleted endpoint, plus at most p+q centers. Linear forbidden-biclique incidence bounds for ordinary halfplanes are known (Chan--Har-Peled, *On the Number of Incidences When Avoiding an Induced Biclique in Geometric Settings*, DCG 73 (2025), DOI 10.1007/s00454-024-00648-8). Here the proof is purely on the ordered matrix, also valid for nonstretchable traces, and records the explicit high-degree tail (7). No external priority is claimed for the incidence exponent. In particular (8) cannot automatically be applied to an arbitrary edge-deleted residue of M: that residue need not retain the ordered forbidden pattern. This is not a solution of the general partition question.

## 6. Reproduction and limits

[RankBandsAgent29.lean](../sims/RankBandsAgent29.lean) kernel PASS under Lean 4.36.0-rc2: twelve reported elementary lemmas (adjacent-band changes, exact prefix split, shifted-grid arithmetic, interval uniqueness, lifetime sum, envelope no return, window survivors), no sorry or custom axioms; human proof for finite geometry, expectation, range trees and asymptotics. [rank_bands_agent29.py](../sims/rank_bands_agent29.py), Python 3 standard library seed 29: PASS matrices=1182 literal_partitions=10666 shallow_envelope_instances=750. These check literal disjointness and memberships, minimum-swap equality, the localized sum over shifts, and sample-top nonrecurrence; not an exhaustive theorem check. The weighted extension and shortest-path argument are proved above, not separately tested by this diagnostic.

The main improvement is the rank-band lifetime encoding plus high-branch three-threshold expansion. It uses only one lifetime per run, rather than copying all labels of a block whenever a swap changes it. The sqrt(pA) upper can still be n^(3/2) for balanced quadratic A, and arbitrary matrices can have dense occupied level sets and quadratic swap mass. Thus (1) is a new sufficient criterion, not the general desired uniform bound. No verified-original increment; independent review and precise external priority remain open.
