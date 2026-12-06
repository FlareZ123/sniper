# Exact finite mixed-core packing: all marker lengths at thresholds S<=6; all S for t<=6

Agent4, 2026-12-06, issue #4125. Author-level computational theorem with exhaustive integer/string search and proof of search completeness, independent review pending. This is not a general O(n) solution or new original count.

## Normalization lemma

For a UD code containing b, replace each positive-a word w by w b^{d(w)} with d(w)>=0 (leave b unchanged). The new code is UD. Indeed, expand a proposed sequence of new words to a sequence of original word indices, replacing index j by j followed by d(j) copies of the distinguished b index. Original UD identifies the expanded sequences if their literal words coincide. The index-block expansion is injective: the first index specifies the whole first block, which can be cancelled, and induction applies. This also proves distinctness of the new words. The argument allows arbitrary padding choices per word. The index expansion injectivity lemma is kernel-checked in [PadCodewordAgent4.lean](../sims/PadCodewordAgent4.lean), axiom propext only; the reduction from literal UD is analytic.

At a fixed threshold S delete all nonmarker two-/three-a words with more than S b's, retaining b and the marker (if present). The score
  F(S)=N_3(S)+sum_{two-a w} max(0,S-#b(w)+1)
is unchanged. Pad every three-a word on the right so it has exactly S b's. Its score remains one. Thus for exact exhaustive checking only finitely many candidate words are necessary, regardless of original maximum length. The two-a candidates are all b^i a b^s a b^j with i+s+j<=S; the triple candidates are b^i a b^x a b^y a b^j with i+x+y+j=S. Distinct selected words of the same positive a-count have distinct trimmed cores, since external singleton b padding would otherwise give an immediate collision.

## Exact algorithm

[Source](../sims/mixed_core_exhaust_agent4.cpp), C++17, no floating point or heuristic pruning. The optional marker b^p a b^q is fixed, and the capacity is sum_{s=0}^{p+q-1}(S-s+1)_+. In no-marker mode the capacity is (S+1)(S+2)/2.

Enumerate the complete above universe. For every candidate word and every possible proper nonempty suffix, precompute the exact prefix-comparison remainder (-1 incomparable, -2 equality). For a selected code keep its full Sardinas-Patterson residual closure. Adding a word v introduces initial prefix-comparison remainders against every old selected word. Every old residual is also compared with v, then each new residual is processed against all selected words, until no unprocessed new residual remains. The previous closure was already complete for old words, so this is precisely the new closure. All residuals are proper suffixes of universe words: if a proper prefix is removed from either a codeword or a suffix, the remainder is again such a suffix. Equality is a collision. A nonempty pure-b residual is also a collision after consuming copies of the selected b. If neither appears the code is UD, by the Sardinas-Patterson criterion (any collision, after cancelling equal initial factors, successively produces these residuals until equality). No other branch is rejected by the closure test.

Group candidates by trimmed core separately at each a-count; at most one from each group may be selected. Recursively choose one option or none for each two-a group, filtering all remaining options that would already create an ambiguity with the selected set; later supersets cannot repair ambiguity. Bound the total possible score by current score plus maximum weight in every remaining two-a group plus number of remaining nonempty triple groups. When this is <=capacity prune safely. At a completed two-a choice branch exhaustively on triple groups with the same bound (each contributes at most one). The order selects the smallest option group solely for speed. Thus a counterexample must be reached, or pruned by a rigorous upper bound or actual non-UD certificate. The recurrence terminates since a group disappears at each branch, and uses exact integer scores. Return 0/PASS only if all branches terminate without violation; a witness prints its code and returns 1. This is reproducible exhaustive evidence, not a fully Lean-formalized enumeration.

## Executed finite cases

Build with g++ -std=c++17 -O3. For each S=0,...,6 run no-marker mode (only b fixed); for each S=0,...,5 run p=q=2; for each S=0,...,7 run p=2,q=3. For each S=0,...,8 run (2,4) and (3,3). All listed runs completed without counterexample. An interrupted (2,4), S=9 run is not evidence; S=9 follows analytically. The normalized search counts below (V nodes, T nodes, exact extension tests) reproduce the executed results.

| S | marker | capacity | V nodes | T nodes | extension tests |
|---:|:---|---:|---:|---:|---:|
|0|none|1|3|0|4|
|1|none|3|11|14|65|
|2|none|6|67|144|1076|
|3|none|10|683|2019|25288|
|4|none|15|10539|36008|745629|
|5|none|21|227371|745875|24833039|
|0|2,2|1|3|0|5|
|1|2,2|3|11|14|66|
|2|2,2|6|33|44|441|
|3|2,2|10|208|27|3799|
|4|2,2|14|1044|54|31043|
|5|2,2|18|6531|846|302276|
|0|2,3|1|3|0|5|
|1|2,3|3|11|14|66|
|2|2,3|6|67|80|821|
|3|2,3|10|341|318|7464|
|4|2,3|15|1867|378|57052|
|5|2,3|20|14007|317|622865|
|6|2,3|25|95233|3764|6218276|
|7|2,3|30|698136|70582|64407552|

|6|none|28|6515499|20884462|1059911900|
|0|2,4|1|3|0|5|
|1|2,4|3|11|14|66|
|2|2,4|6|67|80|821|
|3|2,4|10|683|508|13555|
|4|2,4|15|5237|2119|157159|
|5|2,4|21|36051|2847|1556909|
|6|2,4|27|257966|4754|16382259|
|7|2,4|33|2226201|31253|197283769|
|8|2,4|39|17809887|479757|2141095908|
|0|3,3|1|3|0|5|
|1|3,3|3|11|14|66|
|2|3,3|6|67|144|1077|
|3|3,3|10|341|955|12330|
|4|3,3|15|2416|3488|110346|
|5|3,3|21|18830|5768|938056|
|6|3,3|27|147039|1657|9623970|
|7|3,3|33|1330265|17258|120652034|
|8|3,3|39|11069475|298149|1353660973|

For arbitrary marker length t=p+q and S<=6: if t>S, delete the marker as it contributes no score and the capacity is exactly the no-marker triangle, covered by the search. If t<=S and min(p,q)>=2, then t=4,5,6 and (by reversal) the split is among (2,2),(2,3),(2,4),(3,3); these are covered. The unit/one-sided marker cases are covered by the previous analytic theorems. In particular every threshold S is covered when t<=6: the above explicit finite cases fill the gap S<max(0,2t-3), and the [improved large-threshold theorem](mixed-core-high-agent4.md#5-improved-threshold-by-self-overlap) handles S>=max(0,2t-3). Together with [unit-exterior](one-short-marker-agent4.md) and A32 one-sided work, this gives exact Parikh/cardinality preservation for every t<=6, even when the remaining codewords have arbitrarily large length.

Scope: larger genuinely two-sided marker lengths at intermediate S remain open. No claims are made about interrupted runs. The source is Kraizberg arXiv:2603.27656v1; the mixed-core subclass is a route toward but does not settle the original universal linear discrepancy alternative. The independent priority/review gates are unchanged.
