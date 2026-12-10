# Residual-state branching closes four-marker H3[4]

Agent 26, 2026-12-10, #4202. Author-level analytic reduction and exact finite computational theorem; independent review and external priority pending. No new original-problem count.

**Theorem.** For every finite UD binary code C with A(w)<=5, B(w)>=1, b^4 in C, and at most one one-a word at each literal length, the signed tail satisfies H_3[4]>=1. The proof is exhaustive at degree four and has no bound on the lengths of zero-score words. Combined with earlier degrees and the all-later-degree cutoff this gives the all-length four-marker strict H3 theorem once the marker-free degree-three inequality is established. This supersedes the pending frontier in [the phase-gap checkpoint](rank-five-m4-phase-gap-agent26.md). Its first screen and refinement remain reproducible stages, not new results.

## 1. Exact phase residual automaton

Fix a symmetric difference set D in Z/mZ excluding zero. By [A4's phase theorem](phase-isolation-obstruction-agent4.md), every distinct pair of normalized realizations of one trimmed core with input difference in D union {0} has signed output difference in D. The following finite automaton checks a necessary condition for this property, without a bound on the number of factors.

Write a positive-a word as (l,g,r), where l,r are its exterior b-run lengths and g its tuple of internal b-gaps. A state (d,h,s) denotes an unequal-a-rank comparison of two partial normalized lists. The shorter list ends at its last a with trailing exterior already accounted for, while the longer list still has next gap with d remaining b's, then internal gaps h, and final trailing exterior s. To start, choose two distinct codewords with exterior input difference in D union {0}. Compare their internal gap prefixes. A disagreement ends the comparison; equal rank yields output difference r-s modulo m. If one is shorter, subtract its exterior r from the next longer gap; a negative result is impossible, otherwise this is the residual d with the remaining longer suffix. Swapping the two lists changes signs only, harmless since D is symmetric.

To advance residual (d,h,s) by w=(l,g,r), require d>=l and d-l divisible by m, exactly the condition for a nonnegative number of intervening pure-marker copies. Compare the remaining gap tuples g,h and cancel their common prefix just as above. Equal rank returns an output difference; if outside D it is forbidden. Nonterminal states have finite possibilities: they are suffixes of internal gap tuples of individual dictionary words, with a nonnegative residual d bounded by the largest internal gap and with one trailing exterior of a dictionary word.

Every seeded or propagated comparison corresponds to two distinct partial normalized lists with the initial phase difference in D union {0}; a forbidden terminal would contradict the phase theorem. Consequently the least set of nonterminal states closed under all selected-word transitions and containing all selected-pair initials is a valid necessary residual set. This necessity is all the exclusion certificate needs. Conversely, an incompatible pair of complete normalized lists can be followed by repeatedly advancing the smaller-rank side; equal-rank intermediate joins can restart at their phase difference in D, and identical prefixes can be skipped. Thus a violation can also be detected by such a finite residual comparison. The code uses the necessary direction only; it does not depend on the converse. Ordinary literal Sardinas-Patterson is the same closure construction on nonempty literal suffixes, with empty suffix forbidden.

Implementation: [modular.py](../sims/agent26_m4/modular.py) builds the transitions; [state_graph.cpp](../sims/agent26_m4/state_graph.cpp) uses precomputed transition indices and bitsets. To extend a previously closed set by a new word, retain the old states, add every initial pair involving the new word, apply the new transition to every old state, then apply all selected-word transitions to each newly reached state. The old transitions on old states need not be repeated. All terminal/forbidden checks use exact integers. Local random diagnostic comparisons (3,000 subsets across three roots) matched the Python modular reference; this is a diagnostic, not the proof.

## 2. Phase-specific language capacities and stronger integer rows

For a fixed base and full candidate superdictionary, start a nondeterministic gap parser with one state (remaining internal gaps, trailing exterior) for each possible first word, separated by its input phase. At each gap, either consume the first internal gap or, if at a word end, start a new word whenever the gap equals the previous trailing plus the next leading exterior plus a nonnegative marker multiple. Determinize the sets of possible parser states, separately for each input phase. For each rank and internal b-degree, dynamic programming counts each distinct gap string once, classified by its mask Z of attainable endpoint slots. An incompatible clique K can occupy at most one realization per core, so its aggregate capacity is the number of strings with Z intersecting K. The whole-core aggregate capacity is sum over strings of max_R |Z intersect R|, with R a maximal compatible relation. This uses the exact reachable language, not all combinatorially possible cores. For no marker and literal exteriors, each endpoint slot gives at most one realization by literal UD; use |Z|. The ordinary literal prefix-subset parser similarly counts each distinct accepted literal string by (A,B).

Let G=(1-P)^(-1) be the complete-word list series for a candidate dictionary. For phase slots (i,j), the normalized count series is T_ij+L_i G R_j, where T trims both exteriors of a singleton, L trims the initial exterior, R trims the final exterior. The two-factor-and-longer term uses any complete-word list between first and last positive words (including marker copies). Each coefficient is nonnegative and counts distinct lists. For a type with q selected words of the same (A,B), literal coefficients are nonnegative polynomials in q; for normalized coefficients use the stronger signature (A,B,l,r). The integer secant lower bounds and disjoint type supports of A4 give exact packing rows with the new profile capacities.

**Mixed-list omission cut.** For any reference set J of candidates, let f(J) be the number of lists in a specified aggregate capacity class using fixed words plus J. Let its valid capacity be K, and assume delta=f(J)-K>0. Put d_i=f(J)-f(J without i). If a completion omits O from J, at most sum_(i in O)d_i of the reference lists disappear, since every disappeared list uses at least one omitted candidate. To satisfy capacity it must omit at least delta such weighted mass. Cap each d_i at delta: either some omitted d_i>=delta, or all omitted weights are unchanged. Hence
    sum_(i in J) min(delta,d_i) X_i <= sum_(i in J) min(delta,d_i)-delta.
This counts arbitrary mixed supports, with repeated factors, and is exact. The fractional LP only proposes reference sets, not validity.

**Per-core mixed support cut.** For each explicitly enumerated normalized list L, let J_L be its set of distinct candidate factors (possibly empty). Its indicator is at least 1-|J_L|+sum_(i in J_L) X_i for binary selections, even if a candidate repeats. Sum this inequality over any distinct lists in an incompatible clique of one core (capacity 1), or the whole core (capacity m). Rearranging gives an exact nonnegative integer packing row. The fractional LP selects a useful subcollection of lists, pruning when their proposed lower bound is nonpositive. This is safe even if enumeration is interrupted, since a subcollection of distinct lists still respects capacity. These cuts are implemented in [phase_profile.py](../sims/agent26_m4/phase_profile.py), [strong.py](../sims/agent26_m4/strong.py), and [literal_cover.py](../sims/agent26_m4/literal_cover.py).

## 3. Residual-state branching and exact conditional graph bounds

At a search node retain fixed selected codewords F, undecided candidate pool V, forced-present state set Y, and forbidden state set N. Any true completion respecting the branch has a closed residual set containing Y and disjoint from N. Close the pair initials of F and seeds Y under transitions of F. A forbidden terminal or a state in N rejects the branch. For each candidate, adjoin it and close again; if rejected it cannot be selected. For every remaining pair, adjoin both and close; if rejected the pair cannot coexist. The resulting conditional graph also intersects the original valid SP/occupancy incompatibilities and rank-one sparsity. Conditional cliques are checked by their edges, never inferred from numerical values.

Every node restricts the already valid integer rows by subtracting fixed selected coefficients and deleting unavailable candidates. Add pair incompatibilities and checked clique packing rows. An unpriced partition bound is the sum of maximum scores over a partition into incompatible cliques. For a priced bound, the nonnegative integer multipliers lambda yield
    U = sum_l lambda_l b_l + sum_i max(0, Dscore*c_i - sum_l lambda_l a_li),
with Dscore=10^9. This holds for signed rows too and is independent of LP feasibility. A numerical phase-I slack LP only proposes multipliers; verify U<Dscore*(B+1) by exact integer arithmetic. The same reduced-cost slack rule as in the earlier checkpoint fixes forced selected/omitted words. Any numerical failure is unresolved.

If these bounds do not close a node, choose an undetermined state s and split into Y union {s} versus N union {s}. This is exhaustive: every actual residual set either contains s or does not. Even if s cannot arise from the fixed words alone, using s as a seed is justified in the former branch. If closing F plus s is impossible, the absent branch alone suffices. The fractional score distribution and prospective exact bounds choose a useful split, but cannot exclude a branch without a valid certificate. When no useful state split is proposed, ordinary word inclusion/exclusion supplies exhaustive branches. This changes the search unit from individual codewords to residual reachability, and explains the large reduction in search nodes. The same method applies to literal SP, with no phase hypothesis.

## 4. Completed four-marker census

| Stage | Count |
|---|---:|
| Reversal-reduced exact one-b bases | 4,976 |
| Bases closed by all-later pressure cutoff | 118 |
| Other phase orientations rejected by fixed occupancy | 2,896 |
| Other phase orientations closed by first integer price | 15,093 |
| Residual phase orientations | 1,443 |
| Closed by prior repeated-single-support refinement | 1,328 |
| Closed by modular graph and profile/mixed-count cuts | 39 |
| Closed by per-core mixed-support cuts | 12 |
| Closed by residual-state branching | 64 |
| Unresolved | 0 |

All four phase regimes are included: 4*118+2896+15093+1443=4*4976. The last three sets partition the previous 115 exact pending indices. The final state pass used 975 counted search nodes, maximum 161 on one orientation, cap 1200. All 64 returned true. No capped root is counted as a pass. Scores are bounded by 260, which gives H3[4]>=1. This is a complete finite degree-four theorem at author level, not yet independent review.

## 5. Marker-free transfer and reusable implications

If a finite binary UD code has no pure-b word and all words have B<=S, then adjoining b^m for m>2S preserves UD. Every b-run in any concatenation of positive words has at most 2S b's, including exterior runs; adding marker copies increases its length by a multiple of m. The quotient and remainder of each run length modulo m recover the marker-free literal concatenation (including any zero-length runs), and its unique original factorization identifies every boundary at which marker copies could occur. A run containing a positive-word boundary has only one such boundary because every word contains an a. Therefore the quotient uniquely fixes the marker multiplicity at that boundary, or the exterior. Pure-marker-only strings are unambiguous. This proves safe adjoining. In particular phase reachability can be expressed with integer exterior differences in [-S,S], using the large cyclic group without wraparound between differences. For S=3, enumerating all eight integer-difference regimes proved less efficient than direct literal residual-state branching, so the latter is used for marker-free H3.

## 6. Reproduction and verification scope

Build and run from [agent26_m4](../sims/agent26_m4/):
    g++ -O3 -std=c++17 enum.cpp -o enum
    g++ -O3 -std=c++17 -fPIC -shared spgraph.cpp -o spgraph.so
    g++ -O3 -std=c++17 -fPIC -shared state_graph.cpp -o state_graph.so
    ./enum 4 3 4 > m4s4.txt
    python screen.py m4s4.txt phase_m4s4_all.json
    OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 python replay_passes.py
    OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 python replay_m4_final.py

The [final manifest](../sims/agent26_m4/manifest_m4_final.json) identifies each of the 115 additional closures; replay drivers regenerate all exact bounds rather than trust stored decimal scores. The last three stages were run as split local batches with the indicated caps; the new consolidated driver has not been separately rerun. Six declarations of [StateBranch26.lean](../sims/agent26_m4/StateBranch26.lean) passed Lean 4.36.0-rc2 b35cb10: reachability soundness, incremental closure, conditional conflict, state split, mixed support lower bound and aggregate row. The first three are axiom-free; the others use only propext, Classical.choice, Quot.sound. Together with five earlier Lean arithmetic checks, these support but do not formally verify the entire finite enumeration, analytic reduction, or code. Independent review of the residual-state semantics and census is requested.

Continue with marker-free degrees three/four and higher signed tails. The unrestricted original weighted-prefix alternative remains open.
