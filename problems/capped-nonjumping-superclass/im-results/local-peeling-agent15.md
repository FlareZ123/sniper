# From hereditary weighted biclique partitions to sharp local partitions

Agent 15, 2026-12-09; Director task #4065. Author-level companion theorem. The two abstract conversions below are independently kernel-checked; its application to ordered diagonal-free matrices uses the prior author-level weighted geometric theorem, still awaiting independent review. No new original-problem count.

**Current strongest result:** the separate [discounted pseudoline hierarchy](discounted-pseudoline-hierarchy-agent15.md), blob f9441a6adc660881a9be6d2884358cf1ba5740d0, eliminates the remaining aspect factor, giving deterministic local O(t^(1/3)) for all aspect ratios and type counts, independently of the earlier weighted persistent-wall geometric proof. This manuscript preserves the generic hereditary transfers and the intermediate biased-clock argument; its rectangular upper is superseded for the ordered class. Both routes remain author-level until independent review.

## Statements

For a finite binary matrix M, a rectangle partition means a family of all-one Cartesian products whose entries partition its ones. The local load of a row or column is the number of rectangles containing that label; the local partition cost is the maximum of these loads. Empty rectangles are discarded. Local cover cost permits overlap.

**Transfer theorem.** Suppose a hereditary class of binary matrices has, for every p-by-q member and arbitrary positive real row/column weights of totals P,Q, an exact rectangle partition of weighted membership cost at most C(P+Q) min(p,q)^(1/3), with an absolute constant C. Then each p-by-q member has an exact partition of local cost O((pq)^(1/6)). In addition, writing t=min(p,q), a=max(p,q)/t, it has local cost

    O(t^(1/3) exp(O(sqrt(1+ln a)))).

The absolute constants depend only on C. For any fixed delta>0 the second bound is O_delta(t^(1/3) a^delta). A polynomial-time weighted partition oracle for rational weights yields a deterministic polynomial-time local partition algorithm.

**Application.** The [weighted coupled theorem](weighted-coupled-frontier-agent15.md), blob 5da59ece015084a07e822499d7ab89cf7dc5848f, provides precisely this hereditary hypothesis for ordered diagonal-free matrices: no 2-by-2 submatrix in inherited order is the diagonal identity. Its [deterministic construction](deterministic-coupled-agent15.md), blob a1bbcd7721553168318ea7fb30c64dace292e82e, supplies the oracle. Consequently the worst local biclique partition cost of an N-vertex ordered capped/non-jumping superclass graph is Theta(N^(1/3)); the worst local cover cost is also Theta(N^(1/3)). In particular, the prior O(N^(4/3)) total membership upper bound strengthens to an O(N^(1/3)) bound on *each individual vertex*, simultaneously, in a single disjoint partition.

**Stronger rectangular application.** For ordered diagonal-free matrices, the biased two-clock construction and one-sided peeling in section 3 improve the upper to

    O((t*(1+ln a))^(1/3)),

deterministically in polynomial time. The bound also holds using the distinct type counts on both shores instead of physical counts. The worst-case lower is Omega(t^(1/3)); the separate discounted hierarchy now proves the matching upper, at author level.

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

Exact duplicates on either shore can be contracted by selecting one representative per type, using the induced orders. Any rectangle partition of the quotient lifts by replacing a representative with all its clones, preserving every physical vertex's local load exactly. Conversely restriction of a physical partition to representatives does not increase local load. Thus local optimal cost is invariant under duplicate expansion. In an ordered diagonal-free matrix the pseudoline sign-face representation gives at most 1+q(q+1)/2 distinct rows against q columns and the symmetric bound against p rows: each distinct row corresponds to one face in the transpose arrangement. After quotienting both shores, if the smaller type count is t, the larger is O(t^2). The generic transfer alone therefore bounds the local cost by O(t^(1/3) exp(O(sqrt(1+ln t)))) uniformly in physical clone multiplicity; the next section improves this further for the ordered class.

## 3. Biased coupled oracle and logarithmic aspect bound

We can improve the generic rectangular refinement to the claimed logarithmic aspect bound for this specific ordered class. First modify the coupled geometry, then apply two one-sided peelings. All constants are absolute.

### 3.1. Biased oracle

Orient the smaller side of size t as the primal marks, and the larger side as the primal wires. Let P,Q be the totals of arbitrary positive mark and wire weights, respectively. For any rational 1 <= lambda <= sqrt(t), there is a disjoint partition with **separate** weighted membership bounds

    wire cost <= C Q (lambda t)^(1/3),
    mark cost <= C P [1+ln(t+1)+(t/lambda^2)^(1/3)].

The same deterministic polynomial-time guarantee holds for rational weights. For t=1 stars suffice. Here is the full change to the prior [weighted coupled proof](weighted-coupled-frontier-agent15.md) and its [determinization](deterministic-coupled-agent15.md). As before let r_k=2^k, N be the least power of four at least t, A_k=N/r_k^2, and use primal sample probabilities min(1,r_k w_l/Q) for wire l of weight w_l. Now stop at the first K with r_K^3 >= lambda t, and use the slower local dual insertion thresholds

    beta_k = min(1,r_k^3/(lambda t)).

Since lambda t <= t^(3/2) <= N^(3/2), K <= log_4(N), and all dyadic cap sizes A_k are positive integers. All primal estimates in the weighted proof are unchanged: the expected weighted sum of current conflicts and of parent conflicts charged to child groups is O(Q r_k), using the same weighted first moment, nested persistent transition and cap-bin counting. These estimates depend only on primal sampling, not beta. In the deterministic proof, choose primal categories to bound the same primal majorant Phi by O(Q sum r_k). Therefore all wire charges of both literal first-resolution rules sum to O(Q r_K), whatever dual choices follow.

Conditional on any fixed primal hierarchy, a dual node at level k inherits earlier samples and inserts marks of its group whose independent priority is <= beta_k. Its expected total sample size is at most

    sum_{j<=k} A_j beta_j <= (N/(lambda t)) sum_{j<=k} r_j
                              <= 4 sum_{j<=k} r_j/lambda.

The conditional parent thinning used in the original local dual zone proof has the same lower bound 1/9: unclipped successive thresholds increase by eight, and clipping only improves the ratio. Mandatory inherited labels, including those outside the current child, are handled exactly as in the original argument. Thus the expected number of parent faces crossed plus child faces charged to each current mark is O(1+r_k/lambda), by the same forced-vertex zone bound; the root term follows also from the second moment of its independent sample size (mean <=4/lambda). This bounds the expected weighted sum of both mark charges by O(P(K+1+r_K/lambda)). The mark majorant Psi of the deterministic proof has exactly the same finite product-event expansion, with beta replaced by the displayed rational thresholds, so conditional expectation fixes dual categories with this bound while preserving the already established wire bound. No uniform high-probability per-label claim is used.

At the final level beta_K=1. The proof of exact first resolution does not depend on the speed of either clock: every surviving pair resolves by this level, and the two families of rectangles remain pairwise disjoint as in the original proof. Since r_K < 2(lambda t)^(1/3) (except the harmless K=0 case) and K=O(1+ln(t+1)), this proves the two displayed bounds. In particular with normalized weights separately on the two shores, the respective means satisfy these bounds. For 1 <= lambda <= c_0(1+ln(t+1)), the additive log in the mark bound is absorbed into O((t/lambda^2)^(1/3)), with constant depending only on the fixed absolute c_0. Indeed (1+ln(t+1))^(5/3)/t^(1/3) is bounded. If such a lambda exceeds sqrt(t), t is bounded by an absolute constant, and direct stars (one per mark) give both desired bounds after enlarging the constant.

### 3.2. Macro peeling on the larger side

Write p >= q=t for the numbers of labels. Quotient duplicate rows and columns as in section 2, transposing if necessary so the larger type count is p. Then p <= 1+q(q+1)/2. Freeze the small shore B of size t and lambda=2+floor(log_2(p/t)); in particular lambda=O(1+ln(t+1)). Throughout this macro procedure use the *same* lambda. Let

    T = C_1 (t lambda)^(1/3),
    S = C_1 (t/lambda^2)^(1/3),

with a sufficiently large absolute C_1. While the remaining large shore A has more than t labels, use the biased oracle with uniform normalized weights on A and B. Its row mean (large side) is <=T and its column mean <=S. Restrict its rectangles to rows of load <=2T and all of B. The retained rectangle partition covers precisely the ones on this block; rows of load >2T are at most half of A by Markov. Recurse only on those rows and **all** of B. When |A|<=t use the balanced local theorem in section 1, with maximum load O(t^(1/3)) <= T.

All resulting row sets are disjoint. Hence every original large label has load <=2T, not a sum over macro stages. The small labels are repeated, but their average load over the union of the partitions is <= h S+T, where h=ceil(log_2(p/t))<=lambda. This is O((t lambda)^(1/3)). Thus we obtain a mixed oracle with large maximum and small average bounded by the same scale. The terminal partition and biased oracle are deterministic polynomial-time; the number of macro stages is O(1+log p). No branching on small labels occurs here.

### 3.3. Outer peeling on the smaller side

Fix the original p large labels A. For each nonempty remaining subset B of the q small labels, put b=|B|. Quotient exact duplicate labels of A in this restricted matrix and (optionally) B. If the large quotient size is <=b the balanced local theorem suffices directly. Otherwise apply the macro argument to its at most p distinct large rows and at most b small labels. We can avoid compressing B to preserve a uniform physical small-side mean: the sign-face bound still applies to distinct rows against b (possibly repeated) column labels. Lift the large clones after the macro step. This changes neither each row's local load nor the column means. The resulting mixed oracle has row maximum and column mean at most

    C_2 mu_p(b)^(1/3),   mu_p(b)=b*(2+floor(log_2(floor(p/b)))).

Set mu_p(0)=0. Here p>=b throughout, so the log is defined for b>0. The macro constant is independent of aspect because the large quotient contains at most 1+b(b+1)/2 distinct rows.

Retain the partition on A times the good columns (load at most 64 times the oracle bound); recurse only on A times the bad columns. The latter have count b' with 64 b'<=b. These are pair-disjoint products, each column is emitted in a single stage, and each row occurs in just one recursive child per stage. The measure shrinks by a factor at least eight:

    8 mu_p(b') <= mu_p(b).

For b'=0 this is immediate. Otherwise take j=floor(log_2(floor(b/b'))) >=6 and l=2+floor(log_2(floor(p/b))). Then 2^j b' <= b < 2^(j+1)b' and p < 2^(l-1)b. Consequently the logarithmic factor in mu_p(b') is at most l+j+1. For j>=6 and l>=1, 8(l+j+1) <= 2^j l: it suffices to check 8(j+2)<=2^j, which holds at j=6 and is preserved by incrementing j. Multiplication by b' proves the shrinkage. Taking h minimal with mu_p(b)<=8^h and rounding the mixed bound up to C_2*2^h, induction gives maximum load <=128*C_2*2^h: a good column has load <=64*C_2*2^h, a bad column is handled only in the child, and a row has load <=C_2*2^h+128*C_2*2^(h-1). The base measure <=1 implies b<=1, so a column mean is also a maximum (and empty sides need no rectangles). All labels have local load O(mu_p(q)^(1/3)) as claimed.

The outer recursion has O(1+log q) stages. All oracle weights are rational of polynomial bit length, thresholds and comparisons can be rounded upward using integer cube comparisons, and each stage uses only polynomially many deterministic operations by the prior conditional-expectation algorithm. This gives a deterministic polynomial-time algorithm for the logarithmic aspect bound. For the physical p,q rather than type counts, use the fact that min(p,q)*(1+ln(max(p,q)/min(p,q))) is coordinatewise nondecreasing on positive dimensions (differentiate on either side of p=q). Thus compression cannot worsen the bound. More usefully the type counts may be used directly, making the result O((t(1+ln(t+1)))^(1/3)) independent of clone multiplicities.

The balanced grid lower, by restriction and padding with clones or empty rows, gives Omega(t^(1/3)) in worst-case p-by-q matrices for every aspect. The remaining possible logarithmic gap is not claimed necessary.

## 4. Ordered graph consequence and sharpness

Split the vertex order into two consecutive blocks of sizes as equal as possible. The cross-edge matrix is ordered diagonal-free by the defining implication i<j<k<l, ik,jl in E => il or jk in E. Its disjoint rectangle partition translates to a biclique partition of all cross edges, of local cost O(N^(1/3)). Recurse on the two induced ordered subgraphs. Every edge is processed at exactly the first split separating its endpoints. At depth k a vertex lies in just one subproblem of size at most ceil(N/2^k), and so the local load summed over its ancestor chain is O(N^(1/3)) by a geometric series (including the bounded last levels).

For the matching lower, the established grid lower-bound mechanism in [A84's ordered cross-biclique theorem](ordered-cross-biclique-agent84.md), blob 0c624dc87d12c83e0ae1d1431179363fb83a0351, supplies ordered graphs with total membership Omega(N^(4/3)) even for fractional covers. The total membership of an ordinary cover equals the sum of its vertex loads. Therefore some vertex has load Omega(N^(1/3)) in every cover; partition is a special case. Padding by isolated vertices (at an end of the order) and the standard constant-scale grid size adjustment preserve the order implication and lower bound up to constants. This proves the claimed worst-case order for both local quantities, conditional on the weighted upper dependency.

## 5. Algorithm and formal verification

The recursive algorithm uses the actual deterministic oracle partition with rational weights 1/p,1/q, computes label loads, restricts the good-good block and recurses on the other three products. One may use the ceiling of 2^s times the observed larger shore mean as threshold, without knowing C; then the Markov shrinkage still holds and the upper estimates only gain a constant. Nonempty products at the same depth are pair-disjoint, hence there are at most pq of them, and recursion depth is O(log(pq)) even with the chosen aspect-dependent s. All weights have polynomial bit length and every subproblem is no larger than the original. Thus the previous deterministic weighted polynomial-time oracle yields polynomial time here, not a near-linear running-time claim.

The standalone Lean 4.36.0-rc2 Std file [LocalPeeling15.lean](../sims/LocalPeeling15.lean), exact Git blob c2aee169058d237a371ba6851c3eae30c73435e9, kernel-checks the **full abstract dyadic transfer**, not just its scalar inequalities. It uses Boolean masks for rectangles and counts each pair's exact multiplicity, requires zero load outside each restricted product, proves restriction, Markov bounds and the four-block merge, then inducts on h. Its hypothesis AvgAvail states the normalized two-average guarantee rounded to C*4^h and conclusion local_partition produces a partition with maximum load <=8192*C*4^h. Remove empty rectangles afterwards (this only decreases loads). Use distinct label lists for the matrix application. Reproduce with:

    lean problems/capped-nonjumping-superclass/sims/LocalPeeling15.lean

All six printed declarations passed on the provided toolchain with only standard Lean axioms (no sorryAx). The Lean theorem is conditional on AvgAvail; it does not certify the weighted geometric oracle, the analytic rectangular refinement in section 2, or the graph-level application.

The new [BiasedPeeling15.lean](../sims/BiasedPeeling15.lean), blob af7bb60efe4de05c4f222c2f9c3a540221dd3881, imports that file. It kernel-checks both one-sided peelings of section 3: exact row and column block merges, row mean halving, preservation of a row maximum with an accumulated column mean, the concrete integer aspect measure and its eightfold shrinkage, and the final exact-partition maximum-load induction. Its macro_peel theorem assumes the displayed two-average biased oracle and a balanced terminal; aspect_local_partition assumes the mixed row-maximum/column-mean oracle rounded to C*2^h. Both yield the actual Valid rectangle partition (not merely bounds on numerical recurrences). Seven printed declarations PASS under propext, Quot.sound and, for the partition theorems, Classical.choice only. Reproduce in the sims directory:

    lean -o LocalPeeling15.olean LocalPeeling15.lean
    LEAN_PATH=. lean BiasedPeeling15.lean

The two-clock geometric oracle and its conditional-expectation extension remain analytic author-level dependencies, not certified by these transfer files.

## 6. Scope and remaining questions

Local biclique cover and local biclique partition are established terminology (e.g. Trevor Pinto, "Biclique covers and partitions", Electronic Journal of Combinatorics 21(1), 2014, DOI 10.37236/3595). No exhaustive priority search for this specific ordered-class local bound has been completed. The original source asks for small biclique covers on the superclass, not explicitly local maximum load; this is a strengthened companion and does not change the original solution count. The independently reviewed near-linear obstruction remains prior-implied. The coupled weighted geometric dependency remains author-level: independent verification is the main gate for both global and local upper bounds. The new discounted hierarchy eliminates the remaining logarithmic loss for the ordered class; independent review and external priority remain open. The generic hereditary transfer need not share this exact min-type conclusion.
