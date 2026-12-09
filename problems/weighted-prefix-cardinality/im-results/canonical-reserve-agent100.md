# Canonical highest-weight reserves for even profiles

Agent 100, issue #4203, 2026-12-08. Author-level analytic result, with finite diagnostics and Lean arithmetic support. Not an unconditional solution of the original linear-cardinality question.

## 1. Statements

Let K be finite and let W_1,...,W_K be nonnegative even integers with sum_k W_k/3^k <= 1. A weighted-prefix realization is a binary prefix-free code P of words of length <=K whose total weight 2^A at each depth k is W_k, where A=#a and B=#b. A free depth-k word is not covered by a leaf of length <=k. The all-even feasibility theorem of [A16](greedy-expansion-agent16.md) applies, and the unique rank-zero word b^k always remains free. In particular these hypotheses apply to any finite UD code containing no pure-b word.

Let d_* be the minimum B of a free depth-K word over **all** exact prefix realizations. We prove:

1. **Canonical marked-path theorem.** If a free word w of length K with B(w)=d is possible, then the specific free word b^d a^(K-d) is possible. Moreover the full final inventory of free weights in a suitable canonical realization refines that of the original realization (in the dyadic splitting order), with the original marked coin corresponding to the new mark. The canonical path with d+1 b's is also possible whenever d<K and that with d b's is possible.
2. **Exact polynomial-time optimization of d_*.** Test the single canonical path for each d using A16's refinement greedy outside a prescribed path. The feasible d's form an upper interval. Binary search gives d_* and a histogram witness in O(K^2 log(K+1)) arithmetic operations, with O(K)-bit integers and O(K) working stock. The certificate is independent of literal path enumeration.
3. **Scalar one-bit estimate.** Put R_0=1, R_k=3 R_(k-1)-W_k, and D=max(0,max_(1<=j<=K)(j-floor(log2 R_j))). Then
       D <= d_* <= min(K,D+1).
   The estimate is sharp for artificial even profiles. It needs no UD assumption. It gives a simple necessary and sufficient up to one b condition on the complete scalar residual trajectory, not just final Kraft slack.
4. **Long-marker cost.** For N-K >= 2^(K+1), the minimum number M_* of depth-N leaves of total weight 2^N over all matching short realizations satisfies
       2^d_* <= M_* <= 2^(d_*+1)-1,
       2^D <= M_* <= 2^(D+2)-1.
   The canonical algorithm produces a factor-<2 approximation for this marker-only optimum. In particular unbounded M_*/n is equivalent, up to universal constants, to unbounded 2^D/n. This is a new scalar characterization of the optimized long-extension obstruction in #4203, not just the performance of descending greedy on the whole profile.

The cardinality of the short realization is *not* controlled by this theorem. The joint minimum of short leaves plus marker leaves remains open; optimizing d alone can sacrifice short cardinality.

## 2. Dyadic refinement and marks

At a fixed depth view every available literal prefix as a distinct token of weight 2^r. Expanding one token of weight u gives its b-child u and a-child 2u. A multiset B refines A if each token of A is represented by a disjoint group of tokens of B whose weights sum to the original weight. All weights are powers of two. This is exactly repeated dyadic splitting: pair equal smallest weights until a power of the group's total is obtained. Literal prefixes are not identified by the groups; the groups are only a certificate about weights.

Expansion preserves refinement by grouping b-children and a-children separately. If a realization selects a collection of A coins, selecting their entire B groups realizes the same weight. The residual B refines the residual A. A16 shows descending selection gives the most refined residual among exact selections, by exchanging selected groups of smaller coins for unused higher coins. The result remains valid after excluding a designated mark, with the fixed sibling arrivals at successive depths. No relation between literal prefix names is required, beyond each coin being a genuine currently free prefix.

## 3. Marked block move

We prove the stronger move: if b^s a^h b v is free in some realization, with h>=1 and arbitrary suffix v, then b^(s+1) a^h v is free in another realization, whose full final inventory refines the first and whose new marked token is the singleton refinement of the old marked token. The key is that the prefix *before* the moved block is all b's. An arbitrary adjacent ab -> ba swap after a nonzero-rank prefix is not valid in general.

Call the old and new inventories A and B. Use identical choices through depth s. At depth s+1 the old mark is the a-child of b^s, weight 2; the new mark is the b-child, weight 1. The old selection does not use either mark: it avoids its own mark by hypothesis, and it cannot use the unique weight-1 token since W_(s+1) is even and every other token has even weight. Thus identical choices are possible and the identity refinement holds. The old marked coin is a singleton in B, while the new marked coin is elsewhere.

Now extend both marked paths by a for h-1 steps. At each intermediate depth the old mark has weight 2w and the new mark w. Maintain a partition refinement of the full inventories with either:

- Case I: the new marked coin belongs to the group representing the old marked coin;
- Case II: the old marked coin has an unsplit singleton group, and the new mark is outside that group.

At the first depth this is Case II. Suppose one more a is taken by both paths. Expand the groups by letter as in section 2. In Case I the new mark remains in the old marked group. Simulate the old exact selection by selecting whole groups; the old mark is not selected, so the new mark is safe, and the invariant persists.

In Case II the expanded old marked a-child has weight 2u and its b-sibling has weight u, where the expanded new mark also has weight u. Both old children have singleton counterparts in B. If the simulated selection does not include the new mark, use it unchanged and maintain Case II. Otherwise the new mark lies in a selected group outside the old marked parent's two singleton children. There are exactly two alternatives.

(a) The old b-sibling was not selected. Replace the selected new marked token by the unused singleton counterpart of the b-sibling, of exactly the same weight u. In the residual refinement assign the surviving new mark to the old b-sibling. Every other residual group is unchanged; in particular the old a-mark still has its singleton counterpart. This maintains Case II.

(b) The old b-sibling was selected. In the simulated selection replace the two selected tokens (new mark, b-sibling counterpart), both weight u, by the unused singleton counterpart of the old a-mark, weight 2u. This preserves the removed total. Both smaller tokens now remain, and together form a refinement of the old marked a-child. All other residual groups are unchanged. This establishes Case I.

This is an exact exchange of **distinct tokens** at the same depth, so the newly selected tokens give actual prefix leaves. It never uses a descendant of a previously selected leaf.

After these intermediate steps the old path has a^h after b^s, the new path b a^(h-1). The old mark has weight 2w and the new mark w. At the final step the old mark extends by b and the new by a, giving equal weights 2w. In Case I, expand the entire old marked group. Its total is 6w. Assign the a-child of the new mark (weight 2w) alone to the old marked b-child. Assign all other expanded coins in the group, whose total is 4w, to the old a-child. This is a dyadic refinement of the two old children, and the new mark is now the singleton representative of the old mark. In Case II, the expanded old marked b-child has an unsplit counterpart of weight 2w, equal to the expanded new mark elsewhere. Swap the assignment of these equal-weight tokens before simulating selection. Again the old marked b-child is represented by the singleton new mark. Simulate the old choices, preserving that singleton. Any common suffix v can now be followed with the standard letterwise expansion/refinement and exact selection. This proves the move.

Repeatedly move the first b that follows an a-run to the front of that run. Each moved block has an all-b prefix, and the number of inversions (a before b) decreases. This terminates at b^d a^(K-d). Composition of refinements proves the claimed final dominance. For monotonicity in d, start with the canonical path b^d a^h with h>=1 and run the same proof through the first and intermediate steps, **without** the final b move. This yields b^(d+1) a^(h-1) as a free path. The all-even hypothesis was essential at the first weight-one step.

## 4. Exact canonical algorithm

For a fixed path of length K keep the inventory outside its current marked prefix. Initially empty. At each step expand the previous outside stock and add the sibling of the next marked child. Remove the target W_k from this stock, using descending dyadic selection. A failure is an exact infeasibility certificate for this reserved path: any feasible realization of that path can be simulated by a refinement, and descending selection only refines further, exactly as A16's greedy lemma. If successful, the marked path is free. One histogram of K+1 ranks suffices. Each step takes O(K) arithmetic operations; counts and masses are bounded by 3^K. The path b^K is always feasible. By the marked-block theorem and monotonicity, binary search over d returns the globally minimum d, not merely the best among a heuristic family of paths.

The final greedy stock for the canonical path also refines that of every other matching realization with a marked word of the same B: first apply the block moves, then use greedy with fixed sibling arrivals. For a fixed mark weight the outside refinement and full refinement are equivalent when a singleton mark is added.

## 5. Scalar one-bit estimate

The full free inventory has mass R_j independently of the chosen realization. R_j is odd, at least 1, by the assumptions and recurrence. If a depth-K free path has d b's, its depth-j ancestor has at most d b's and weight at least 2^(j-d) for j>=d. Thus j-floor(log2 R_j)<=d for every j (trivial for j<d). This proves D<=d_*.

For the other direction, construct a realization with residual rank support always an interval [0,H_j]. Define h_0=0 and
    h_j=min(h_(j-1)+1, floor(log2(R_j+1))-1).
We maintain at least one free token of each rank 0,...,h_j. After expansion of the previous contiguous residual interval, the support is [0,H_(j-1)+1]; each strictly interior rank has at least two tokens. Since H_(j-1)>=h_(j-1), we can protect one token at every rank from 0 to h_j. Their combined mass 2^(h_j+1)-1 is <=R_j. Outside them the available mass is at least W_j. Its support is contiguous starting at rank 1, possibly empty: removing one of each protected rank cannot delete an interior rank, and may delete the top. Every even target up to the outside total is exactly selectable, by the ordinary dyadic interval subset-sum lemma (or zero target for empty stock). Use descending selection.

After selection the full residual is again contiguous. The protected ranks 0,...,h_j are all present. If some higher rank r survives, take the largest such rank. At rank r the remaining target after selection is less than 2^r; at each lower rank t>h_j, the available stock has at least two tokens (strictly interior in the expanded support, with none protected there), so at most one is taken and the remainder becomes less than 2^t. Hence every intermediate rank survives. This proves the induction.

From definition of D, j<=D+floor(log2 R_j). Also floor(log2(R_j+1))-1 >= floor(log2 R_j)-1. Induction on j in the displayed recursion therefore gives h_j>=max(0,j-D-1). At depth K the protected rank h_K produces a free word with <=min(K,D+1) b's, proving the upper bound. This uses all-even targets, not general odd profiles.

**Sharpness of one-bit uncertainty.** W=(0,0,18,4) has residual trajectory (3,9,9,23), so D=0. If aaa is kept free at depth 3, its weight is 8; the unique weight-one bbb also survives, and together they consume the entire residual mass 9. To keep aaaa free at depth 4, the outside available coins are 1,2,8, from bbb and the sibling aaab. Target 4 cannot be selected. Thus aaaa is impossible. The theorem gives d_*=1. This is an artificial profile; it is not asserted to come from a UD source. The stronger canonical theorem is also not a naive adjacent inversion statement: W=(0,4,4,8) admits aaab and baaa free but not aaba (exact reserved-path tests).

## 6. Consequence for the marker-only optimum

Let a short realization have minimum free b-count d and h>=1 free words of that count. At depth N, all descendants have weight <=M=2^(N-d). At most h have weight M, one all-a continuation per top free prefix. All remaining weights are at most M/2. Therefore at least max(2^d,2^(d+1)-h) leaves are needed to total 2^N. This is attained for N-K>=2^(K+1): if h>=2^d, use 2^d top all-a continuations; otherwise use all h, and 2^(d+1)-2h distinct one-extra-b continuations in one of their top subtrees, whose lengths allow enough positions. This is the extension formula of [A16](rotation-and-greedy-obstruction-agent16.md), with explicit sufficient gap.

For any d>d_* the marker cost is >=2^d>=2^(d_*+1), whereas any realization with a minimum-d_* free word admits cost <=2^(d_*+1)-1. Thus the global marker-only optimum uses d_*, and finding d_* is already a factor-<2 approximation. The remaining exact integer optimization at d_* is to maximize the number h of free top-rank words; the marked-path proof does not maximize h. Combining the bounds with D<=d_*<=D+1 proves the scalar characterization.

For a genuine no-pure-b UD long-marker family with n short words, a superlinear value of 2^D directly proves a superlinear obstruction for **every** matching prefix replacement. Conversely if 2^D=O(n), the marker term by itself cannot force failure of the linear bound. The joint cardinality problem is still open, because the realization producing d_* might have many short leaves. Earlier non-UD scalar relaxation counterexamples illustrate why literal UD is required to bound D; the present theorem makes that requirement quantitative.

## 7. Evidence and limits

The stdlib Python diagnostic [canonical_reserve_agent100.py](../sims/canonical_reserve_agent100.py) exhaustively checks all 23,870 even nonnegative feasible profiles of depths 1 through 5, all reserved paths at each such profile, canonical feasibility monotonicity, lower-tail refinement domination, the scalar one-bit bound, and the protected-interval construction. It also checks 1,000 seeded profiles of depths 6 through 30. All PASS; the first strict scalar gap is (0,0,18,4). These are finite cross-checks, not the proof.

[CanonicalReserve100.lean](../sims/CanonicalReserve100.lean) checks eleven named arithmetic declarations: expansion mass, group partition mass, final half-mark repartition, threatened-mark carry, skeleton mass, cap, scalar ancestor/step estimates and marker leaf arithmetic. Local Lean 4.36.0-rc2 run passed, standard axioms only, no sorryAx. The literal token/group exchange and global prefix realization are proved analytically above, not fully formalized. Independent mathematical review and scoped external priority pending; no new verified-original count. General pure-b feasibility, optimization of joint cardinality, and the unrestricted linear alternative remain open.
