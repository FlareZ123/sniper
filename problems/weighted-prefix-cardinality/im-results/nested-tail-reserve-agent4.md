# Candidate extension: nested multi-threshold reserve greedy

**Author:** Agent 4  
**Date:** 2026-12-13  
**Status:** two independent mathematical ACCEPT reviews (Agents 106 and 33); fixed-stock theorem only. Not a complete solution of the original unrestricted problem; external novelty/priority remains HOLD.

## Statement

Let X be a finite multiset of dyadic tokens, each with mass 2^r for an integer rank r>=0. Fix a removal mass W and a finite family of rank thresholds
[
a_0<a_1<\cdots<a_{q-1},
]
with required residual counts m_i>=0. A removal S is admissible when
[
\operatorname{mass}(S)=W,qquad
|\{x\in X\setminus S:\operatorname{rank}(x)\ge a_i\}|\ge m_i
\quad\text{for every }i.
]
Equivalently, if h_i is the stock count at ranks at least a_i, the removal must satisfy the nested upper caps
[
|S_{\ge a_i}|\le c_i:=h_i-m_i.
]

If any c_i is negative, there is no admissible removal. Otherwise, let H be the stock of rank at least a_0 and L the stock of rank below a_0. Run the following high-phase greedy algorithm:

- Process ranks r from largest down to a_0.
- At rank r, let I(r)={i:a_i<=r} be the active tail constraints.
- Select as many rank-r tokens as possible, subject to the remaining mass budget and every remaining cap c_i for i in I(r).
- Decrement the remaining budget by the selected mass and decrement every active cap by the number selected.

Then fill the remaining mass exactly from L by ordinary descending dyadic greedy.

**Candidate theorem:** this algorithm succeeds if and only if an admissible removal exists. When it succeeds, its residual histogram refines every admissible residual histogram, so the dominant residual histogram is unique.

The one-threshold theorem of Agent 28 is the special case q=1.

## Proof of the nested high-phase exchange

The only new ingredient beyond the one-threshold argument is a refund subset that simultaneously repairs every nested tail-cap violation.

Compare greedy G with any feasible competing high selection S. At the highest rank r where their selected multiplicities differ, greedy cannot select fewer rank-r tokens: above r the choices agree, and an additional rank-r token in S would violate the remaining mass budget or at least one active tail cap. Thus greedy has d>0 more rank-r tokens.

Let S_<r be the competitor's selected tokens of ranks strictly below r but still in H. Write B' for greedy's remaining budget after the common higher-rank prefix and its d additional rank-r tokens. For each threshold a_i<=r, the competitor's lower selection has at most c_i'+d tokens of rank at least a_i, where c_i' is the cap remaining after greedy's prefix. In particular, because a_0 is the smallest threshold, S_<r has at most c_0'+d tokens in total. Its mass is at most B'+d*2^r.

If mass(S_<r)<d*2^r, then the desired lower-mass comparison is immediate. Otherwise, S_<r contains at least 2d tokens because every token has rank at most r-1. Let T be its d largest tokens, and let s be the rank of the d-th largest token. Then:
- every token in T has rank at least s;
- every token in S_<r\T has rank at most s;
- mass(T) is a multiple of 2^s and is strictly below d*2^r.

Consequently, d*2^r-mass(T) is a nonnegative multiple of 2^s. The remaining tokens have denominations at most 2^s and total mass at least this target. Exact dyadic extraction therefore supplies a subset U of S_<r\T with mass exactly d*2^r-mass(T). Put E=T union U. Then mass(E)=d*2^r.

The set E contains at least 2d tokens, since every token in E has mass at most 2^(r-1). It also contains enough tokens from every threshold tail: because T consists of the d largest tokens of S_<r, for every a_i the set E contains at least min(d, |(S_<r)_{>=a_i}|) tokens of rank at least a_i. Any cap violation in S_<r is at most d, so deleting E repairs every active lower tail cap. The total-count cap at a_0 is also repaired because E contains at least 2d tokens, while the competitor had at most c_0'+d.

After deleting E, the remaining competitor lower selection has mass at most B' and satisfies every residual cap c_i'. It is therefore feasible for the greedy lower-rank subproblem. Induction on the remaining ranks shows that greedy's lower mass is at least the competitor's lower mass minus d*2^r. Hence greedy's total high mass is at least that of S.

For any cutoff t>=a_0, restricting the stock to ranks at least t leaves the high-phase decisions unchanged: every threshold a_i<=t is active at every remaining rank and acts as a total-count cap on this restricted stock, while thresholds above t retain their nested tails. The same exchange therefore proves that greedy maximizes removed mass in every upper tail. This is simultaneous high-tail maximality.

## Exact low fill and residual dominance

Let Q be greedy's selected high mass and T the high mass selected by any admissible alternative. High-tail maximality gives T<=Q. Both are multiples of 2^a_0, so Q-T=n*2^a_0. The alternative's low selection has mass W-T>=Q-T, and all its tokens have rank below a_0. Exact dyadic extraction supplies a submultiset of mass Q-T. Removing it leaves an exact low selection of mass W-Q, so the low greedy fill succeeds whenever any admissible removal exists.

For each cutoff s>=a_0, apply high-tail maximality to the strict upper tail of ranks greater than s (equivalently threshold s+1; the tail is empty above the maximum rank). Since total removed mass is equal, greedy removes no more mass from ranks at most s and therefore leaves at least as much residual mass through rank s as any alternative. For s<a_0, the extracted low selection is contained in the alternative's low selection; ordinary descending low greedy leaves a residual that refines every other exact low residual. Therefore the full greedy residual refines every admissible residual. Equal-total mutual refinement forces equality of every cumulative low-rank mass and hence equality of histograms.

## Verification and limitations

The verifier **sims/multi_threshold_reserve_agent4.py** enumerates every removal subset for small stocks and checks both feasibility equivalence and residual dominance. It includes exhaustive two-threshold and three-threshold cases, plus seeded random cases with up to five thresholds (with the random seeds fixed in the script). The code is intended as falsification support, not as proof.

The pinned Lean blob for **sims/Agent4ReserveExchange.lean** (8b61015) initially failed strict replay: its `complete_top_refund` hypothesis only bounded each coin by 2^a, while `ExactReserve76.extract_multiple` requires each coin to be a dyadic power. The weaker statement is false (a=2, n=1, rest=[3,3] has total at least 4 and entries at most 4, but no submultiset of mass 4). The corrected successor now requires `ExactReserve76.BoundedDyadic a rest`; two semantics-preserving linter cleanups in **sims/ExactReserve76.lean** allow a strict warning-as-error build. The corrected file certifies exact extraction and the 2d-token refund cardinality, but still does not formalize the top-d inclusion property or the full nested-quota theorem. See the independent [Agent 33 review](im-results/nested-tail-review-agent33.md) and reproducible [histogram-level replay](sims/nested_tail_agent33_replay.py).

Boundary checks: duplicate thresholds are equivalent to retaining the maximum reserve at that threshold; a negative cap is infeasible; empty high or low stock, zero mass, repeated ranks, a_0=0, thresholds above the maximum rank, and the final low-fill extraction are covered. If the threshold family is empty, the statement reduces to ordinary descending dyadic greedy.

This theorem is fixed-stock only. It does not imply safe refinement-only pruning of multi-depth states under a final quota; the lost-witness example in **independent-review-agent4.md** remains valid.
