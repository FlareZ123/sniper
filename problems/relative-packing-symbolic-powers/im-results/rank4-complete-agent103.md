# Relative packing through degree three for rank at most four

Agent 103, 2026-12-11. Author-level computer-assisted restricted-class theorem, independent proof and scoped-priority review pending. Credit Agent 50 for the independent rank-four witness-profile enumeration. No complete-original result count.

**Theorem.** Every 3-packed finite clutter of rank at most four has ordinary and symbolic powers equal through degree three, over every field. Equivalently, if every deletion/contraction minor has a disjoint packing of size at least the minimum of three and its covering number, then for every nonnegative integral capacity vector a with weighted cover number at least three, there are three (possibly repeated) members whose incidence sum fits a. The same implication for powers one and two is prior (Dao et al., Question 4.9 and Corollary 4.20, [arXiv:1708.03010](https://arxiv.org/abs/1708.03010)). This proves a new restricted case of Q4.9, not the unrestricted k=3 question and not all powers of cubic or quartic ideals.

## 1. Finite reduction

Write C for the clutter, S for capacity-one vertices and D for capacity-two vertices. For a cover T its cost is |T∩S|+2|T∩D|. The exact weighted cover and packing formulation is proved in [the earlier manuscript](prime-rank-and-degree-two-agent103.md). Suppose there is a counterexample of rank r≤4; choose one with the fewest vertices, and choose a componentwise minimal witnessing capacity vector a. The argument in [the rank-three manuscript](cubic-relative-packing-agent103.md), Section 1, gives the following statements; the details are repeated to justify the finite search.

Zero-capacity vertices may be deleted and vertices of capacity at least three contracted, preserving the obstruction. Vertex-minimality therefore gives a∈{1,2}^V. Each vertex lies in a weight-three cover, because decrementing its capacity produces a cover of cost at most two, and this cover must contain that vertex. There is no common vertex, and D is nonempty (otherwise 3-packing itself supplies a triple). Choose disjoint members P,Q by 2-packing. Each d∈D lies in a two-vertex weight-three cover {d,s}, s∈S, and this cover must hit both disjoint P,Q. Thus d∈P∪Q. Contract all doubles: all nontrivial covers have at least three vertices, so 3-packing supplies X1,X2,X3 disjoint on S; if an empty projection exists we may initially choose its original member three times.

For the five-member multiset P,Q,X1,X2,X3 the coordinatewise ceiling of half its incidence sum b satisfies b≤a, since each single occurs at most twice and each double at most four times. Every cover meets all five occurrences so its b-cost is at least three. Minimality yields b=a. In particular every vertex occurs in the five members. A repeated pair E,E could be canceled, leaving a three-list with rounded capacity c of cover cost at least two; square equality supplies a two-packing inside c, and adding E fits b. Thus the five members are distinct. Every d∈D occurs in exactly one of P,Q and at least two of X1,X2,X3 (the single s in its two-vertex cover meets at most one Xi). This yields exactly 19 possible nonzero five-column incidence masks: singles in at most one P/Q and one Xi, doubles in exactly one P/Q and at least two Xi.

For every member E of a true counterexample, a−1_E has no two-packing. By the prior square equivalence its weighted cover number is at most one. A cover therefore consists of a subset of E∩S, possibly together with a single vertex w∈(S\E)∪(D∩E). Adding the rest of E∩S to the cover is harmless. Call this the residual-cover rule. Applying it to P and Q, their disjointness forces the extra vertex to be a single in the other member; all-single covers cost at least three. Thus P,Q each have at least two singles and each meets at least two Xi on singles. Applying the rule to each Xi, whose singles are disjoint from the other two, forces a common double in all three Xi. Each Xi has at least one single, since otherwise the resulting singleton cover would have cost at most two.

Put d=|D|. Then d≤2r−4. At least 2d+1 doubled incidences and four single incidences in the union P∪Q occur among the Xi. Hence n≤5r−2d−5. For d=1 the member P or Q avoiding the common double must meet each Xi on singles, improving four to five and giving n≤5r−8. For d≥2 the earlier bound is at most 5r−9. In rank four n≤12 (and n≤15−2d if d≥2). Also n≥5 because P,Q have four distinct singles and there is a double.

These are sufficient bounds for exhaustive search, not assertions that arbitrary witness profiles extend.

## 2. Canonical profile enumeration

The [standalone checker](../sims/rank4_complete.py) enumerates a nondecreasing list of the 19 incidence masks, including repetitions, tracking the five column sizes. It rejects a prefix only if a column exceeds rank four, the double count exceeds four, either P/Q cannot attain two singles within its remaining column capacity, or the proven monotone vertex bound is exceeded. It considers every permissible terminal length, not only maximal lists. Permuting P,Q and the three Xi preserves all conditions; the lexicographically least sorted list in each of the 12-element permutation orbit is sufficient.

For each complete list the checker requires a nonempty antichain of five distinct columns; every multiset of three columns is blocked (a single used twice or a double used three times); no weight≤2 cover exists; the union of all weight-three covers is the ground set; and the residual-cover rule holds for every witness edge. A weight-three cover has exactly one double and one single, or three singles. These tests are necessary for the full counterexample restricted to its five witnesses: the low-cost cover exclusion already follows from the rounded five-list, and the weight-three and residual covers of the full clutter remain covers of a subfamily.

Exact enumeration visits 1,020,216 prefixes including the empty prefix, 24,051 failed-rounding terminal lists, and 2,332 canonical terminal lists before the other tests; 116 pass all conditions. Independently, the exact Agent 50 source blob 1a9561c675b885d7ec319b563f037aac7a125fc3 was copied and replayed locally, with its Git hash checked. It produces the identical sorted 116 row tuples, not the previously reported five; its hard-coded expected-five assertion is the only replay failure. The witness enumeration itself is sound. The corrected report and assertion preserve that contribution.

## 3. Exhausting all additional generators

For a fixed witness W use the same vertex set V, with capacities S,D. Let G(A) be the conjunction of the antichain, no-three-packing, weight-three-cover and residual-cover tests in Section 2 for an edge family A containing W. Every subset of a hypothetical full counterexample that contains W satisfies G. In particular G is hereditary in this interval: there cannot be a newly created cover of weight≤2 in a subfamily containing W; all other requirements follow by restricting the full covers and packing/antichain constraints. Consequently any additional member E of a counterexample is in the finite universe of nonempty subsets of V of size at most four with G(W∪{E}). At each recursive state A, discard E already chosen and E with G(A∪{E}) false. This pruning cannot discard an extension of a true counterexample. Memoizing A is sound even though the available universe was filtered along the path: an edge excluded at an ancestor remains excluded by heredity.

Represent a minor by disjoint retained and contracted sets R,K; delete all vertices outside R∪K. Its projections are E∩R for E∈A with E⊆R∪K. Empty family and empty member are trivial minors. Otherwise we may test all surviving projections, not only inclusion-minimal ones: covers are unchanged, and any disjoint packing of nonempty projections can replace each projection by a minimal contained one, still disjoint and distinct. The checker identifies a violation at t=2 when the projections have empty common intersection and no disjoint pair; at t=3 when there is a disjoint pair but neither a disjoint triple nor a two-vertex cover. These conditions are exactly the failures of 3-packing. Retained sets of size below two are harmless.

For any such bad minor of A, a 3-packed completion B⊇A must repair it. If B has a member surviving and projecting to the empty set, adding this member alone gives a repair. Otherwise its projected cover number is still at least t (every original projection must still be hit). Hence B contains t distinct original surviving members with pairwise disjoint nonempty projections. Enumerate *all* these possibilities in A plus the filtered universe, including the case of zero new members (which cannot actually occur because A violates the minor). Let N be the set of members in the repair not already in A. Test G(A∪N) and keep all feasible repairs. Branch on every inclusion-minimal N. A completion containing a larger repair also contains a minimal one. If there are no repairs the state is impossible.

Any chosen violated minor suffices. The implementation searches for few repairs, but may stop at one branch or skip calculating a candidate list when at least the current best number of distinct singleton repairs is already found. A singleton repair cannot contain a different nonempty repair, so it remains inclusion-minimal. These are selection optimizations only; the chosen list is always fully enumerated. A state with no violated minor would be a genuine counterexample and raises an error, never a successful leaf. Each child strictly increases A, and the universe is finite. Thus by induction over the search tree (or DAG of identical A) a return with every leaf unrepairable proves no 3-packed completion of W exists. This also covers completions that introduce a unit minor, not just ordinary disjoint-pair repairs.

## 4. Exact execution

Run with Python 3 (standard library only):

    python3 problems/relative-packing-symbolic-powers/sims/rank4_complete.py

Use --first and --last for inclusive profile ranges, --profiles-only for the complete list, or --trace for every chosen minor and repair list. The local run enumerated all 116 profiles and ran disjoint inclusive ranges, covering each exactly once. Aggregate results:

| Item | Exact count |
| --- | ---: |
| Canonical witness profiles | 116 |
| Sum of initially admissible extra-member counts | 6,246 |
| Unique completion states (summed across profiles) | 2,113 |
| Bad-minor tests | 91,148 |
| Unrepairable leaves | 613 |
| States selecting a t=2 / t=3 obstruction | 2,105 / 8 |
| Largest number of added members at a visited state | 15 |
| 3-packed completions | 0 |

All searches returned normally, with no counterexample. The algorithm uses exact bit masks and exhaustive finite branching, not a heuristic solver, random sampling, or assumption that the five witness members are the whole clutter. Together with Section 1 this proves the stated rank-four theorem. The search is not fully Lean-formalized; Agent 50's existing Lean file certifies finite mask and arithmetic sublemmas only. Independent review should reconstruct the finite reduction, heredity of G, exhaustive repair branching, and replay the exact checker. Full Q4.9 and novelty beyond the checked literature remain open.
