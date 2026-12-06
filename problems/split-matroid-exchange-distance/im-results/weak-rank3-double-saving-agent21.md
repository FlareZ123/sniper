# A persistent doubled-row saving: sharp rank-three weak elementary-split bound through W=2k+1

Agent21, 6 December 2026. **Author-level analytic and exhaustive finite-certificate partial theorem.** Independent mathematical review and scoped external priority pending. The general sharp Bai–Zhang diameter question remains open.

## Theorem

Use the hypotheses and notation of [the all-rank residual reduction and rank-three 3/2 theorem](weak-repeated-rank3-agent21.md), namely rank-three elementary-split bases with arbitrary actual multiplicities, quotas `1<=u_H<3` and `3+|H∩J|<=u_H+u_J` for distinct quotas. Let a feasible label-simple cycle have s slots, each physical row visited at most twice, with every subset of its indicated replacements feasible. Put f(s)=floor(3(s−1)/2).

If any physical row occurs twice, its exact cycle endpoint can be attained in **at most f(s)−1 symmetric exchanges**. For a monotone shortest-feasible-cycle decomposition with C cycles, D of which have a doubled physical row, and E of which have even length, this gives

    d(X,Y) <= (3(W−C)−E)/2 − D.

In particular the conjectured sharp diameter upper bound **d(X,Y)<=3(k−1) holds whenever W<=2k+1**, including arbitrary overlaps, long hyperplanes, literal repetitions, and the optional single nontrivial parallel class. The same sharp conclusion holds when W−C<=2k−2 or when W−C<=2k−1 and D>=1. The uniform example already gives the sharp universal value 3(k−1) without a discrepancy restriction; this theorem does not claim that lower value is attained in every restricted regime.

This closes the earlier W=2k,C=1 parity exception and adds the W=2k+1 boundary. High-discrepancy sharpness for W>2k+1 remains unresolved.

## 1. Three exchanges suffice for the doubled four-slot residual

A legal cross splits the cycle into two shorter cycles with total slot length s, and already saves at least one relative to f(s). Suppose therefore the two crossed replacements at the doubled row are forbidden. For four slots, there are only two patterns, R,S,R,S and R,S,R,T with distinct R,S,T. For the former the previous [local certificate](../sims/weak_repeat_rank3_agent21.py), blob 0fb314a90f44cabb92059b3715f76cd6807a638d, proves at most three exchanges even after distinct parallel-token extension. Projection is sound because independent rows cannot contain two parallel copies.

For R,S,R,T, write initial rows as (a,b,c), (y,p,q), (x,t,u) and targets as (x,y,c), (a,p,q), (b,t,u). The four moving labels a,b,x,y are distinct; c differs from all four by the initial and target row at R. The eight required triples are the six endpoints and (a,c,y),(b,c,x). The two forbidden triples are (b,c,y),(a,c,x). This is exactly the joint subset-feasibility invariant at R, with both crosses blocked. The four anchors p,q,t,u may have any equalities to the first five labels or each other, subject to all required rows having size three.

The [new exact checker](../sims/weak_double_three_agent21.py), blob 5c14c3ae6d01e9593c687290286efb9917e140c7, establishes the desired cost three by a complete finite branch proof over actual label equalities and quota witnesses, not by random instances or by assuming all parallel copies remain distinct.

**Equality profiles.** Fix the five distinct a,b,c,y,x as labels 0,1,2,3,4; assign p,q,t,u successively either an existing label or the next unused label. Reject assignments creating an equality within a required triple. This is the restricted-growth enumeration of every possible actual equality relation up to relabeling. There are exactly 235 profiles.

**Quota completions.** On the active ground of each profile, there is at most one cap-one quota P (two distinct cap-one quotas cannot satisfy the weak intersection bound). Every cap-two quota is disjoint from P, and any two distinct cap-two quotas intersect in at most one element. Restricting quotas to the active ground preserves these properties; cap-one quotas of size zero or one are redundant, and duplicate cap-two quotas can be merged. Enumerate every subset P of the active ground except singletons (represented by empty P), rejecting any P containing two elements of a required triple. If a forbidden triple has at least two elements in P it is already excluded; otherwise it must be contained in a cap-two quota, so it must miss P completely. Thus force each remaining forbidden triple as a minimal subset of a cap-two quota.

**Normalization.** A state is a sorted family of forced cap-two subsets. Whenever two intersect in two or more elements, they must be contained in the same actual quota in every compatible completion, because distinct cap-two quotas intersect in at most one. Replace them by their union; iterate to termination. This is exact for actual labels, not parallel tokens. Reject if a required triple is contained in a resulting subset. Each normalized subset is disjoint from P. No possible actual completion is removed by these steps.

**Adversarial path proof.** Search the three-exchange ball from the literal source in the relaxed model in which a row is allowed iff it meets P in at most one label and is contained in none of the forced cap-two subsets. Enumerate all row pairs and all exchanges of labels present exclusively on opposite sides. The only depth pruning uses the fact that one exchange can decrease wrong memberships by at most two. If a relaxed path is not a path in some actual completion, then a visited triple is a nonbasis there. Since the cap-one quota has already been fully specified, that triple must be disjoint from P and contained in an actual cap-two quota. It cannot be a required triple. Force this triple as an additional cap-two subset, normalize, and recurse. Test every such possible newly forbidden visited triple. Each surviving child has at least one more forbidden triple than the parent; hence recursion terminates and the branches cover every possible countercompletion. A successful leaf has a path valid in every compatible completion. This proves the bound for all actual elementary-split completions of the two forbidden crosses.

The exact run gives PASS: 235 equality profiles, 341 surviving cap-one profiles, 634 normalized branch states. In every state a relaxed path of at most three exists and every possible invalidation branch is discharged. The checker asserts these counts and raises on failure. In particular no hypothetical distinction between several parallel labels of unrelated classes is used.

## 2. Carrying the saving through arbitrary long cycles

Fix a distinguished doubled physical row of a feasible cycle of length s. We induct on s. Its two slot positions cannot be adjacent, because their shared moving label would have to be both present and absent in that row. Thus s>=4. The base case s=4 was established above (cost three=f(4)−1).

If a crossed replacement at this row is legal, use the cross cut from the preceding residual theorem: the two child cycles have lengths t,u>=2, t+u=s, both with subset feasibility. Their ordinary costs satisfy

    f(t)+f(u)+1 <= f(s).

This directly gives the saving, without requiring the distinguished row to stay doubled in a child.

Otherwise both crosses are blocked. For s>4 choose a moving label other than its four designated labels. If absent at the distinguished row, at least one outgoing accepts it, by distinct crossed blockers and the tight saturation rule. If present, complement all participating rows and reverse the cycle to obtain an absent chord at that same doubled row, and project the child cycles back. The all-rank residual theorem proves these cuts preserve the exact subset-feasibility invariant even when labels repeat. In either direction the child lengths satisfy t,u>=2 and t+u=s+1. Crucially, cutting at a slot of the distinguished row gives that row one slot in each child, while its other original slot belongs to one of the children. Therefore at least one child still has the distinguished row doubled. This statement remains true for a present chord via complementation. Apply the improved induction bound to that child and the ordinary f-bound to the other. Subadditivity f(t)+f(u)<=f(s) preserves the unit saving.

The cut tree is polynomial size, as established for the ordinary residual theorem. All exchanges are actual label exchanges on the participating physical rows, restoring every fixed membership. This proves the unbounded doubled-cycle bound.

## 3. Global arithmetic and the new sharp regime

Take the monotone shortest-feasible-label-cycle decomposition from [the weak two-slot extraction theorem](weak-overlap-two-slot-agent21.md). The cycles have slot lengths s_j with sum W and each visits every row at most twice. Let C count cycles, D count those visiting at least one row twice, E count even s_j. Summing the local bounds proves the theorem, since f(s_j)=(3(s_j−1)−1_{s_j even})/2. For W=0, distance is zero. Otherwise C>=1, W<=2kC, and if W>kC then D>=1: a row-simple cycle can have at most k slots.

For W<=2k+1, the ordinary bound floor(3(W−C)/2) suffices when W−C<=2k−2. In the remaining cases C<=2. If C=1, W<=2k by the two-slot property, and W−1>2k−2 forces W=2k. This exceeds kC, so D>=1. If C=2, W−2>2k−2 and W<=2k+1 force W=2k+1, again W>kC. In both exceptional cases W−C=2k−1 and the saved bound is

    floor(3(2k−1)/2)−1 = 3(k−1).

The unit saving is thus stronger than a parity-only treatment: it covers both exceptions without assuming sparse paving or pairwise disjoint bases. For general discrepancy, the refined bound retains actual C,D,E, so it can also prove the sharp target beyond W=2k+1 for particular decompositions. It does not settle every high-discrepancy decomposition.

## Reproduction and limitations

Run `python3 sims/weak_double_three_agent21.py` from the problem directory; exact output `PASS profiles 235 cap profiles 341 branch states 634`. [Lean scalar certificate](../sims/WeakDoubleSaving.lean), blob 1cd0e5f4d305843af5bd4cf0cc02802ae0d787da, Lean 4.36.0-rc2: six declarations pass with standard axioms only (one has none). It checks the cross and chord saving recurrences and the global sharp-regime arithmetic, not the finite-set decomposition or all branch search semantics end-to-end. The latter are given explicitly above and in the preceding manuscript.

The original target is Bai–Zhang [arXiv:2612.05473v1](https://arxiv.org/abs/2612.05473), §6(i), submitted 3 December 2026. A64's earlier sparse-paving W<=2k theorem is retained as a distinct proof; the present theorem also handles long overlapping hyperplanes and actual repeated labels at W=2k+1. The general best possible diameter remains open; no new verified-original increment. Independent review and scoped external priority requested.
