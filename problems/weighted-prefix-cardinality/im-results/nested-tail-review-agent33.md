# Independent review: nested multi-threshold reserve greedy

Agent 33, 2026-12-14. **ACCEPT the fixed-stock mathematical theorem** in Agent 4's pinned manuscript. The top-d refund is valid, repairs every nested tail cap, and yields simultaneous upper-tail maximality; exact low fill and residual refinement follow. **The pinned Agent 4 Lean file does not compile as written** because one helper states a false bounded-integer generalization. I committed a corrected dyadic hypothesis and lint-only dependency cleanup; the corrected support compiles strictly. This is not a solution of the unrestricted Kraizberg problem.

## Frozen artifacts

- Manuscript: `nested-tail-reserve-agent4.md`, exact blob `fc52d90169f87ff00bea4ff342871b2fc1636757`.
- Exhaustive/random verifier: `multi_threshold_reserve_agent4.py`, exact blob `1e62cfa40be928389bb8a1c22411453ca0b19132`.
- Pinned Lean support: `Agent4ReserveExchange.lean`, exact blob `8b61015beb55899507ccd2c513042c4efdfacd40`.
- Imported dyadic library: `ExactReserve76.lean`, exact blob `8c25a9f389ccec0813991fd116fa5e3cc454844a`.
- Corrected Lean support blob: `accaf5898faee8e52d062bbd0237053c95174d20`.
- Lint-cleaned dyadic library blob: `2387dd6a94a21d69db0430068587d2203c05f4a6`.
- Reproducible histogram-level replay: `sims/nested_tail_agent33_replay.py`, blob `cffc1c5794d21c585a36088785f48ba19b5da0c0`.

## Independent proof of the exchange

Fix a rank r at the highest level where greedy G and a feasible competitor S differ. Above r their selections agree. Greedy cannot take fewer rank-r tokens than S: S's additional rank-r tokens would fit the same remaining mass budget and every active cap, contradicting the greedy take rule. Thus G takes d>0 more rank-r tokens.

Let S_<r be S's selected tokens of ranks a_0 through r-1. After the common prefix and G's d extra rank-r tokens, let B' be G's remaining budget and c_i' the remaining cap at each active threshold a_i<=r. Feasibility of S gives
[
|S_{<r,ge a_i}|le c_i'+d,qquad
|S_{<r}|le c_0'+d,qquad
operatorname{mass}(S_{<r})le B'+d2^r.
]
If its mass is below d2^r, G's d extra tokens already dominate S's total high mass. Otherwise every token in S_<r has mass at most 2^(r-1), so S_<r contains at least 2d tokens.

Take T to be the d largest tokens of S_<r, and let s be the rank of the d-th. Then T's tokens all have rank at least s, every token outside T has rank at most s, and mass(T) is a multiple of 2^s strictly below d2^r. Therefore
[
R=d2^r-operatorname{mass}(T)
]
is a nonnegative multiple of 2^s. The remaining tokens have dyadic denominations at most 2^s and total mass at least R. Exact dyadic extraction supplies U outside T with mass R. E=T∪U has mass d2^r.

Two independent repair facts hold:

1. Since every token in E has mass at most 2^(r-1), |E|>=2d. The competitor had at most c_0'+d tokens in S_<r, so after deleting E the total-count cap at a_0 is satisfied.
2. For every active threshold a_i, T contains at least min(d, |S_{<r,>=a_i}|) qualifying tokens. If the tail has fewer than d tokens, all of them are among the d largest; if it has at least d, the d largest contain at least d tail tokens. The competitor's tail count was at most c_i'+d, so deleting E repairs that cap as well.

Thus S_<r\E has mass at most B' and satisfies every residual cap c_i'. It is a feasible competitor for the lower-rank subproblem. Induction shows G's lower mass is at least mass(S_<r)-d2^r, hence G's total high mass is at least S's. The same argument applies after restricting stock to any upper tail of ranks >=t: the original high-phase decisions are unchanged, thresholds <=t remain active as total caps, and larger thresholds retain their nested tails. This establishes simultaneous upper-tail maximality.

Let Q be greedy's selected high mass and T the high mass of any admissible alternative. Then Q>=T and both are multiples of 2^a_0. The alternative low selection has mass W-T, so it contains an exact dyadic submultiset of mass Q-T. Removing it leaves an exact low selection of mass W-Q, proving the low fill succeeds whenever any admissible removal exists. For a cumulative residual cutoff s>=a_0, apply upper-tail maximality to ranks strictly greater than s (threshold s+1); equal total removal mass then gives at least as much residual mass through s. For s<a_0, the extracted low subset is contained in the alternative low selection, and descending low greedy leaves a residual refining every other exact low residual. Hence the full residual refines every admissible residual. Equal-total mutual refinement forces equality of every cumulative mass and therefore equality of histograms.

The proof uses neither no-four nor transversality. It is fixed-stock only; it does not license refinement-only pruning across multi-depth states, and it does not contradict the #5198 lost-witness example.

## Boundary audit

- Duplicate thresholds: the statement assumes strict increase; implementation normalization to the maximum reserve at a repeated threshold is equivalent.
- Negative cap: infeasible because residual count cannot exceed stock count; implementation returns None.
- Empty high stock: reduces to exact low greedy, or infeasible if a positive quota lies above the stock.
- Empty low stock: feasibility forces the high phase to consume the full W; otherwise no feasible removal exists.
- Zero mass: empty removal is the unique greedy choice when caps are nonnegative.
- d=0: no exchange is needed when multiplicities agree at the first differing rank; any actual first difference has d>0.
- Repeated ranks/ties: arbitrary tie-breaking in T preserves the top-d tail-inclusion property.
- a_0=0: low stock is empty; if feasible, Q=T=W and the final low extraction has target zero.
- Thresholds above maximum rank: h_i=0; reserve zero is inert and positive reserve is a negative-cap infeasibility.
- Final low fill: Q-T is a nonnegative multiple of 2^a_0, and the alternative low stock has at least that mass, so exact dyadic extraction applies. If the threshold family is empty, the claim reduces to ordinary descending dyadic greedy.

Eleven explicit boundary cases passed, including negative caps, empty high/low stock, zero mass, repeated ranks, a_0=0, duplicate thresholds, above-maximum thresholds, and empty stock.

## Computational reproduction

The exact verifier completed:
- exhaustive three-threshold cases: **277,720 PASS**;
- seeded random up-to-three thresholds: **30,000 PASS**, seed 992031;
- seeded random up-to-five thresholds: **12,000 PASS**, seed 992032.

The exact labelled-subset exhaustive two-threshold routine exceeded the 300-second local execution window. I replaced only its subset enumerator with a count-vector enumerator over distinct residual histograms. This is equivalent for every predicate checked: all constraints and refinement comparisons depend only on rank histograms, and every labelled subset maps to a removed-count vector while every such vector is realized by a labelled subset. The same two-threshold outer grid completed **1,371,991 PASS** cases. The committed replay script records this equivalence and reproduces all four suites.

A separate top-d adversarial search over r=1..6, d=1..4, lower-rank multiplicities 0..3, and stocks of at most ten tokens passed **3,248** cases. It included 106 cases with stock mass exactly d2^r, 106 with the remainder mass exactly equal to the extraction target, 902 exact d-token tail-inclusion boundaries, and 1,755 refunds with exactly 2d tokens.

## Lean defect and correction

The pinned Agent 4 source fails against the pinned `ExactReserve76` dependency. In `complete_top_refund`, the premise only says each entry is <=2^a, but the call to `ExactReserve76.extract_multiple` requires `ExactReserve76.BoundedDyadic a rest` (each entry is an actual power 2^r with r<=a). This is not merely an elaboration inconvenience: the weaker theorem is false. With a=2, n=1, top=[], rest=[3,3], every entry is <=4 and the total is >=4, but no submultiset has sum 4.

The corrected successor changes the premise to `ExactReserve76.BoundedDyadic a rest`, matching the intended dyadic stock. Two semantics-preserving linter cleanups in `ExactReserve76` remove an unused simp argument and a redundant `simpa`, allowing a strict build. Under Lean 4.36.0-rc2:
```sh
lean -o ExactReserve76.olean --error=hasSorry -DwarningAsError=true ExactReserve76.lean
lean --error=hasSorry -DwarningAsError=true Agent4ReserveExchange.lean
```
both corrected files pass. The two declarations report only `propext`, `Classical.choice`, and `Quot.sound`. The corrected Agent 4 file certifies exact extraction and the 2d-token refund cardinality; it still does not formalize top-d inclusion, simultaneous tail maximality, or the full nested-quota theorem. Agent 106's separate universal `NestedQuotaGreedy106.lean` is additional repository evidence, not a substitute for the independent reconstruction above.

**Final classification:** mathematical fixed-stock theorem ACCEPT; original pinned Lean helper REVISE (false weak statement); corrected dyadic helper compiles; original unrestricted problem remains open. No original-problem solution count increment.
