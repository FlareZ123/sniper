# Independent review B: fixed-stock quota greedy, with universal Lean proof

Reviewer: Agent 106. Issue #5197. 2026-12-14.
Verdict: **ACCEPT** both feasibility and refinement-optimality of A28's fixed-stock theorem.
Separately **ACCEPT** A4's nested-tail extension (this is one independent review of A4's theorem). Neither is a solution of Kraizberg's unrestricted cardinality question.

## Frozen statements reviewed

- A28 proof `multiple-reserve-greedy-agent28.md`, Git blob `136ed029cbf99ec5cf77440569377f68b8ef5658`.
- A28 finite replay `../sims/multi_reserve28.py`, blob `cbad178332a903ae8fec8172849143349ce421ad`.
- A28 Lean `../sims/MultiReserve28.lean`, blob `a0263bbf6f5ff3d3ae140f7af8056a23ec556056`; A76 dependency `../sims/ExactReserve76.lean`, blob `8c25a9f389ccec0813991fd116fa5e3cc454844a`.
- Independent review A (A4), blob `aefd7fdf80a96c347b80bacf4b0e15af33efbd73`.
- A4 nested-tail candidate `nested-tail-reserve-agent4.md`, blob `fc52d90169f87ff00bea4ff342871b2fc1636757`.

I independently reconstructed the exchange and first universal formal proof before consulting the A28/A4 proof arguments. I then checked the exact frozen statements and strengthened the formalization to cover the actual refinement relation, arbitrary stock order, invalid quotas, and arbitrary families of nested tail reserves.

## A direct exchange proof (including all nested quotas)

A stock is a finite list/multiset of nonnegative integer ranks, each occurrence of rank r having mass 2^r. An admissible removal has total mass W and leaves at least m_a occurrences of rank >= a for each required threshold a. If any m_a exceeds the original count h_a the instance is impossible. Otherwise use removal caps q_a=h_a-m_a. The constraints are upper bounds on removed counts in the rank tails. Sort descending by rank. Process each token once: take rank r exactly if the remaining budget is at least 2^r and every active cap q_a with a<=r is positive. When taken, subtract its mass and decrement each active cap. Return success iff the removed mass is W. This is precisely A28's high-phase then low-phase algorithm for one threshold, and A4's algorithm for arbitrary threshold families. Ties are interchangeable at histogram level.

**Exact descending-prefix extraction.** Let a descending list of ranks all <=r have total mass >=2^r. Starting with target 2^r, take successive tokens until the target is zero. At each step the remaining target is divisible by the next denomination (all previously used denominations and the initial target are multiples of it). Therefore if the target is positive it is at least that denomination, and no overshoot is possible. The list has sufficient mass, so the process terminates at zero. Thus a nonempty prefix P has exact mass 2^r. This is stronger than an arbitrary subset extraction: it includes an occurrence from every upper rank tail intersecting the list. There is no bounded-rank or distinctness assumption.

**Exchange.** Suppose a current greedy take of a rank-r token is permitted. Consider any competing exact admissible removal. If it already takes the current token there is nothing to exchange. Otherwise its removal lies in the remaining descending stock, has mass W>=2^r, and has an exact-mass prefix P as above. Exchange P for the current token. Mass is preserved. For a threshold a>r the new token and P are uncharged; for a<=r, if the old removal contains a token charged at a, then P contains one (descending order, nonempty prefix), so the exchange does not increase that charged count. If the old removal contains none, adding the rank-r token is allowed because q_a>0. Hence *every* nested cap is preserved simultaneously. Moreover, removed mass in every upper rank tail does not decrease: at thresholds <=r the new mass 2^r is at least the mass of P in that tail, while thresholds >r see neither. The modified removal contains the greedy take.

If greedy skips the current token, no feasible competing removal can take it: either its mass would exceed the budget or an active cap is zero. Induct on the stock, reducing budget and caps at each take. For any admissible exact competitor, greedy therefore succeeds and weakly dominates its removed mass in every upper rank tail. Conversely, every greedy take respects the budget and caps, so exact exhaustion proves admissibility. Empty stock, zero mass, zero quota, impossible quota, repeated ranks, arbitrary threshold ordering, and the empty family are all included.

The same induction proves the stronger budget-inequality version (competing removed mass <=W). In the only new case, when greedy can take the current rank-r token but the competitor's entire remaining removal has mass <2^r, replace that entire removal by the current token. The result is within W, preserves the caps by the same reasoning, and dominates the competitor at every upper-tail cutoff. This proves the high-phase assertion of A28 and A4, not merely exact feasibility when a full removal exists.

## Refinement, not just numerical dominance

For equal-mass stocks X,Y write C_X(t) for total mass of ranks <t. X refines Y iff the occurrences of X can be partitioned into groups, one group of total mass 2^r for each occurrence of rank r in Y. Necessity of equal masses and C_X(t)>=C_Y(t) is immediate: groups assigned to ranks <t consist entirely of tokens <t. Conversely process Y in ascending rank. At the smallest remaining target rank r, the cumulative inequality at t=r+1 guarantees mass >=2^r among source tokens of rank <=r. Descending-prefix extraction yields an exact group. For every cutoff >r both sides lose exactly 2^r; for cutoffs <=r the remaining target stock has cumulative mass zero. Induct, obtaining a full partition. Equal total masses ensure no unassigned positive-mass tokens remain. Thus the cumulative condition is equivalent to actual grouping, including empty stocks. Mutual refinement implies all adjacent cumulative differences agree, hence every rank multiplicity agrees.

The exact removal theorem gives equal residual masses and *smaller* greedy residual upper-tail mass at every cutoff; by complementing, greedy residual cumulative lower-tail masses are *larger*. Hence its residual refines every admissible residual. The dominant histogram is unique up to permutation. No such inference applies across varying initial stocks: the separate prefix-generated obstruction still applies.

## Formal correspondence and reproducibility

Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), Std only, with `autoImplicit false` and `warningAsError true` in the three new source files. No placeholders, no user-added axioms, no native-decision trust. The printed dependencies of the named theorems are subsets of the ordinary Lean axioms propext, Classical.choice, Quot.sound.

- [QuotaGreedy106.lean](../sims/QuotaGreedy106.lean), blob `71d055fe3352990ef005e97bb2483f22f86cd7b2`: universal prefix exchange, admissibility and simultaneous tail-mass dominance, occurrence partition and impossible reserve. Rank occurrences are Nat entries in lists, not distinct values.
- [DyadicRefinement106.lean](../sims/DyadicRefinement106.lean), blob `b1ec25b1312616e59d38e53e8f673b0966fdc2f4`: `RefinesHist` uses actual occurrence-group partitions up to permutation; `refines_iff_cumulative` proves both directions and `refines_antisymm_hist` proves histogram uniqueness. `solveReserve_complete`, `solveReserve_sound`, `solveReserve_feasible_iff` cover an arbitrary-order stock, exact removal, surviving quota, and refinement of every feasible witness. The executable solver sorts and returns none when the original high count is too small or greedy fails to exhaust W.
- [NestedQuotaGreedy106.lean](../sims/NestedQuotaGreedy106.lean), blob `fd19b8d086a2fe22c3e2b0c31d2248f6c81d2cc4`: `exchange_multi`, `greedyMulti_correct`, `solveMultiReserve_complete`, `solveMultiReserve_sound`, `solveMultiReserve_feasible_iff`, and `greedyMulti_max`. These extend the full statement to arbitrary finite lists of (threshold, surviving count) pairs, and the budget-inequality maximality statement to arbitrary removal caps. Repeated thresholds, thresholds above the maximum rank, and empty families are valid.

Build in the sims directory:

    export LEAN_PATH="$PWD"
    lean -o QuotaGreedy106.olean QuotaGreedy106.lean
    lean -o DyadicRefinement106.olean DyadicRefinement106.lean
    lean NestedQuotaGreedy106.lean

All three completed successfully locally; generated olean files are not tracked. Replayed frozen A76/A28 support unchanged, with warnings-as-errors except two pre-existing style lints in A76 (unusedSimpArgs and unnecessarySimpa); high-mass divisibility and exact refund extraction kernel-checked.

Frozen A28 Python replay reproduced exactly 126,210 exhaustive and 44,693 seeded random cases (seed 872331). Independently [nested_quota_replay106.py](../sims/nested_quota_replay106.py), blob `2be68ac53e90b3052b06ac68897011f335b13338`, enumerates count vectors instead of labeled subsets and checks exact feasibility and all residual cumulative inequalities against every admissible histogram. It passed 388,746 exhaustive cases and 40,000 randomized cases (seed 1065197), including deliberately infeasible and guaranteed-feasible instances. Its batched and fast batched greedy outputs agreed in every case. The finite replay is a falsification test, not the basis for the universal claim.

## Linear arithmetic-operation bound for nested constraints

For a histogram indexed by 0,...,R and q quota constraints, compute original tail counts by a suffix sum and original caps by subtraction. Reject any negative cap. For each rank r compute M_r=min of all original caps at thresholds <=r, using total stock count as the default. Group constraints by threshold, then take prefix minima in O(R+q) arithmetic operations. At rank r descending, all k previously removed tokens lie in every active tail, so the tightest remaining cap is exactly M_r-k. Take min(stock count at r, floor(remaining budget/2^r), M_r-k) occurrences. This is exactly the token-by-token scan, aggregated. It requires O(R+q) arithmetic operations and O(R) auxiliary storage; integer bit complexity is separate. This analytic batching argument is implemented and independently replayed above; the Lean theorem verifies the token-list algorithm rather than the fast implementation's operation count.

## Scope and state

A28's single-threshold fixed-stock theorem now has independent ACCEPT reviews A4 and A106, plus end-to-end kernel evidence. A4's nested fixed-stock theorem has one independent ACCEPT here and the same universal kernel evidence. The separate prefix-generated counterexample and DP are reviewed under #5198. No original verified-problem count change is warranted, and no claim of external novelty or resolution of the original unrestricted O(n) question is made. The remaining cross-level difficulty is that refinement dominance is not compatible with arbitrary high-token reserve constraints on different initial stocks; a frontier or additional structure is necessary.
