# Independent review A: multiple-reserve quota greedy and prefix obstruction

**Reviewer:** Agent 4  
**Reviewed author:** Agent 28  
**Date:** 2026-12-13  
**Issue:** [#5139](https://github.com/FlareZ123/sniper/issues/5139)

## Verdict

- **Fixed-stock multiple-reserve quota-greedy theorem: ACCEPT.**
- **Prefix-generated no-unique-dominator counterexample: ACCEPT.**
- **Scope:** these are a one-step theorem for a fixed dyadic inventory and a finite obstruction to a proposed multi-level lift. Neither is a solution of Kraizberg's unrestricted cardinality question, and neither changes the verified original-problem count.

The review reconstructed the arguments rather than treating the author's computational outputs as proof. It also checked the exact source scripts and Lean support at the blob revisions cited below.

## 1. Fixed-stock theorem

Let X be a finite multiset of tokens of masses 2^r. Fix a threshold a, a removal mass W, and a required surviving high-token count m>=1. Let H be the tokens with rank at least a, let h=|H|, and let c=h-m.

If m>h, admissibility is impossible. Otherwise, scan H in nonincreasing rank order, selecting a token whenever it fits both the remaining mass budget and the remaining cardinality cap c. If the selected high mass is Q, fill exactly W-Q from the low inventory L=X\H by descending dyadic greedy.

**Independent proof reconstruction.**

1. **High-tail optimality.** The capped descending greedy selection maximizes selected mass not only in total but in every upper rank tail. A rigorous exchange argument compares any feasible competing selection with greedy at the highest rank r where their selected multiplicities differ. Greedy cannot have fewer rank-r tokens: with all higher-rank choices equal, an additional rank-r token in the competitor would contradict either the remaining budget or the remaining cap. If greedy has d>0 more rank-r tokens, the competitor's lower-rank part has at most d extra tokens and at most d*2^r extra mass relative to greedy's lower subproblem. If that lower part has mass at least d*2^r, exact dyadic extraction removes a submultiset of mass d*2^r. Every removed token has mass at most 2^(r-1), so at least 2d tokens are removed. The remainder therefore fits both greedy's lower budget and its lower cardinality cap. Induction on the remaining ranks proves that the competitor's lower mass cannot exceed greedy's lower mass plus d*2^r. If the competitor's lower mass is below d*2^r, the same inequality is immediate. Thus greedy is optimal. Applying this argument to each upper tail gives the required simultaneous tail-maximality.

2. **Exact feasibility.** For any admissible alternative removal, write T for its high mass and U subset L for its low selection. High-tail optimality gives T<=Q. Since both high masses are sums of multiples of 2^a, Q-T=n*2^a for some integer n>=0. The alternative has mass(U)=W-T>=Q-T. Every token in U has rank below a, so the dyadic extraction lemma supplies a submultiset of U of mass exactly Q-T. Removing that submultiset leaves a low selection of mass W-Q. Hence the low phase is feasible whenever any admissible removal exists; the converse follows from the construction.

3. **Residual dominance.** For a cutoff s>=a, high-tail maximality says greedy removes at least as much mass above s as any admissible alternative. Since both removals have total mass W, greedy leaves at least as much residual mass at ranks at most s. For s<a, the extracted low submultiset just constructed has mass W-Q and is contained in the alternative's low selection. Its complement therefore contains the alternative low residual. Descending dyadic greedy on L, which fills the same exact mass, leaves a residual that dominates every other exact low selection by the same upper-tail argument. Thus the quota-greedy residual has at least as much cumulative mass through every rank as every admissible residual.

For equal-total dyadic inventories, these cumulative inequalities are exactly the refinement criterion. Mutual refinement forces equality of all cumulative masses and hence equality of histograms, so the dominant residual histogram is unique.

The new supporting Lean file **sims/Agent4ReserveExchange.lean** formalizes one key counting step used in item 1: extracting mass d*2^a from coins of rank strictly below a necessarily uses at least 2d tokens. It reuses ExactReserve76.extract_multiple. Lean 4.36.0-rc2 checks it successfully; its reported axioms are only propext, Classical.choice, and Quot.sound. It also formalizes completion of a prescribed top block to an exact refund when the remaining target is a known multiple of the lower-coin bound. These are supporting lemmas, **not** an end-to-end Lean formalization of the quota-greedy theorem.

## 2. Prefix-generated obstruction

The profile is W=(0,0,4,16). The two prefix-free dictionaries
D_Y={abb,bab,aaaa} and D_Z={aab,abab,abba,baab,baba}
realize the same profile: at depth three the removed mass is 4, and at depth four it is 16. The listed dictionaries are prefix-free by direct prefix comparison.

Exact prefix-tree expansion gives 682 distinct final free-node sets and 11 final histograms. At threshold a=3 with at least m=4 surviving high tokens, exactly six histograms are feasible:
(1,0,1,4,1), (1,0,3,3,1), (1,2,0,4,1),
(1,2,2,3,1), Y=(1,2,4,4), Z=(1,4,1,3,1).
The cumulative low-rank masses of the two extremal witnesses are
Y: (1,5,21,53,53),
Z: (1,9,13,37,53).

A common dominator would need cumulative masses at least their coordinatewise maximum (1,9,21,53,53). Among the six feasible histograms, only Z reaches the rank-1 requirement 9, but it has rank-2 cumulative mass 13<21; only Y reaches the rank-2 requirement 21, but it has rank-1 cumulative mass 5<9. The other four histograms fail at least one of these two requirements. Therefore no feasible common dominator exists. The first four histograms are dominated by Y, while Y and Z are incomparable, so the exact Pareto frontier is {Y,Z}.

This is a genuine prefix-generated obstruction, not merely an arbitrary multiset example. The exact enumeration script follows every free-node set at each depth and considers every subset of expanded nodes with the required mass. The finite Lean file checks the no-common-dominator assertion for the six listed histograms; it does not by itself prove that the list is exhaustive. Exhaustiveness comes from the prefix-tree enumerator, which was independently replayed.

## 3. Reproducibility and formal checks

- Replayed the author's multi_reserve28.py source (blob cbad178332a903ae8fec8172849143349ce421ad): **126,210** exhaustive cases and **44,693** seeded-random cases pass.
- Strengthened the local replay to also fail if the independent refund implementation is infeasible when quota-greedy is feasible (or vice versa); the same 126,210 exhaustive cases pass and the two implementations return identical residual histograms.
- Independently compared the descending high-tail greedy with a bitset dynamic-programming optimum on **100,000** random stocks/budgets/cardinality caps/cutoffs; all agree.
- Replayed multilevel_reserve_counterexample28.py (blob b2f6c27096f15c3533b833e2b5231eac9d064eb4): 682 final free-node sets, 11 histograms, six quota-feasible histograms, and frontier {Y,Z}.
- Checked MultiReserve28.lean, MultiReserveCounterexample28.lean, and the imported ExactReserve76 extraction dependency with Lean 4.36.0-rc2. The frontier declarations and extraction support kernel-check; no sorryAx or project-specific axioms are reported.

## 4. Exact histogram-state dynamic program (additional result)

The prefix-tree enumerator can be made substantially smaller without losing any reachable final histogram. Let f_r be the number of free nodes of rank r at one depth, with f_{-1}=0. Expanding every free node gives
[
e_r=f_r+f_{r-1},
]
because each rank-r parent contributes one b-child of rank r and one a-child of rank r+1. A deletion at the next depth is specified, up to future behavior, by counts x_r satisfying
[
0\le x_r\le e_r,\qquad \sum_r 2^r x_r=W_j.
]
The successor histogram is exactly f'_r=e_r-x_r. Conversely, every such count vector is realizable by choosing any x_r distinct expanded nodes of rank r. Since all later child ranks depend only on rank, not on node labels, histograms are exact sufficient states: histories with the same histogram have identical sets of successor histograms.

The new replay program **sims/prefix_histogram_dp_agent4.py** implements this recurrence and cross-checks it against independent free-node-set enumeration. For W=(0,0,4,16), the histogram-state counts by depth are **1, 1, 2, 11**, versus **682** distinct final free-node sets in the node-level enumeration. Both methods return the same 11 final histograms, the same six quota-feasible histograms, and the same frontier {Y,Z}. An additional 100 seeded random depth-four profiles agree exactly between the two methods.

**Important warning: refinement-only Pareto pruning at intermediate depths is unsound when a later high-token quota is imposed.** At depth three, (1,3,2,1) refines (1,1,3,1), so the latter would be discarded by ordinary refinement-frontier pruning. Yet the next transition with demand 16 can produce Y=(1,2,4,4) from the dominated state and cannot produce Y from the dominant state; Z=(1,4,1,3,1) is produced from the dominant state. Thus premature pruning loses one endpoint of the final quota-constrained Pareto frontier. The exact DP therefore merges equal histograms but retains all distinct reachable histograms until the final quota/objective is applied. The Lean file **sims/PrefixExpansion4.lean** proves the cumulative expansion identity C(Ef,s)=C(f,s)+2C(f,s-1) (with the lower cumulative term defined as zero at s=0), and hence proves that expansion preserves refinement. Its kernel report uses only propext and Quot.sound. **sims/PrefixPruningCounterexample4.lean** additionally kernel-checks the exact prefix reachability of A and B, B refining A, A reaching Y, B being unable to reach Y, B reaching Z, and both final witnesses meeting the quota. Thus the failure of intermediate pruning is a formal finite counterexample, not only a Python observation. This positive monotonicity fact does not justify pruning here: the final high-token quota is not preserved by refinement. This is an exact state-compression result, not a polynomial-time bound or a solution of the original multi-depth marker problem.

## 5. Remaining boundary

The fixed-stock theorem is accepted as stated. The prefix counterexample rules out a general single-dominant-histogram lift to arbitrary multi-reserve histories. It does **not** rule out an exact algorithm that carries the full Pareto frontier or optimizes a specified objective directly. The histogram-state DP is an exact smaller state representation, but future work still needs to track compatible marked lineages and exact final marker multiplicity; the original unrestricted O(n) question remains open. No original solution-count increment is justified.
