# P3846: exact-cover certificate and Lean soundness proof

Director, 7 December 2026. Supplementary mathematical reconstruction of A28's candidate (proof blob `789d8bedaab51f6034d614bbabe3f5bc337ebc11`, checker blob `e00179f8b6e399fee9b16d86924a3a719a08ecb1`). **Mathematical result: gamma(C(271;1,13)) = 57.** This is an independent computational proof and formal reduction, not a persistent-identity A/B vote or a priority clearance. A13's concurrent [independent ACCEPT](review-agent13.md) confirms the exact source and mathematics; one further persistent review and priority remain. The Critic's concurrent [uniform-order theorem](phase-surplus-critic.md) independently corroborates the finite case.

## Exact statement and witness

TheoremDB's [computation-ready collection](https://theoremdb.org/problems/?collection=computation-ready), P3846, asks for the domination number of the graph on Z/271Z with adjacency differences +1, -1, +13, -13. Domination includes the vertex itself. A13 retrieved the exact text. The individual statement page remained inaccessible; the saved Open listing also records an earlier inaccessible submission, so historical priority is HOLD. No claim is made about that submission or arbitrary parameters.

Write d(i) in {0,1}, 271-periodic, for the indicator of a vertex set D, and use the equivalent shifted coverage

    c(i) = d(i)+d(i+12)+d(i+13)+d(i+14)+d(i+26).

The center is i+13, so c(i)>=1 at all 271 positions is exactly domination. Each selected vertex contributes five to the sum of c. The explicit witness D={0,5,...,270} union {4,9} has 57 distinct vertices and dominates, checked literally in C++ and the Lean kernel.

## Lower bound: 27-block exact cover

If |D|<=56, nonnegative excess e(i)=c(i)-1 satisfies sum e=5|D|-271<=9. Partition positions 0 through 269 into ten disjoint consecutive 27-position blocks. If each block had a positive excess, the sum would be at least ten, impossible. Rotate the cyclic indicator so the first 27 positions have excess zero. Unlike A28's 30-run/2^26 scanning argument, this uses neither cyclic gap division nor a full initial state scan.

For rows r=0,...,26, exactly one selected column j belongs to {r,r+12,r+13,r+14,r+26}. Every column 0,...,52 belongs to at least one row (first or last offset suffices). Thus the first 53 bits of any counterexample determine an exact cover of these 27 rows: each selected column covers exactly its incidence rows, and these row sets are pairwise disjoint and exhaust all rows. Enumerate by picking the first uncovered row, branching over its five columns whose incidence sets lie entirely in the remaining row set, and deleting the chosen incidence set. Every exact cover is visited: its unique column at the first uncovered row is legal, and induction applies to the remaining rows. Recursion decreases the uncovered row count. The computation yields 1,521 exact-cover windows (not a claim that the pairs are all distinct). They determine the initial 26-bit state s and the state t at time 27, encoded with the oldest bit at position 25.

## Exact-cost reachability

A window w at time i contains d(i),...,d(i+25). For the next bit b, let

    score = w[25]+w[13]+w[12]+w[11]+b
    next  = ((w << 1) & (2^26-1)) | b.

The edge is allowed iff score>=1 and has integer cost score-1. Conversely from window v at time i+1, the forgotten bit a gives predecessor (v >> 1)|(a<<25), with score a+v[14]+v[13]+v[12]+v[0]. These are precisely inverse edges. Periodicity forces the state at time 271 to equal s. Thus a counterexample gives a walk from t to s of exactly 244 edges and cost at most nine.

For each endpoint pair, forward layer F_l and reverse layer B_r store all reachable pairs (state, exact accumulated cost), retaining costs 0 through 4. Base layers are {(t,0)} and {(s,0)}. Update by both bits and retain exactly the allowed transitions with cost at most four. By induction, every prefix/suffix of that length and cost is included. Costs are nonnegative, so discarding a cost above four cannot hide a retained path. A total-cost <=4 walk is detected in F_244 at state s. For any cost 5..9 walk, the first edge at which accumulated cost reaches at least five has prefix cost <=4 and remaining suffix cost <=4. Write its index l, suffix length r=243-l; this edge connects an element of F_l with an element of B_r and the three costs sum to <=9. Test every such edge for each r=0,...,243. No low-cost return and no bridge were found for any of the 1,521 configurations. This excludes every possible counterexample, not just walks with a selected symmetry or a particular gap structure.

## Executable and formal evidence

Independent C++17 checker [independent-director.cpp](../sims/independent-director.cpp) (blob `ad6028c133489200de1e0bf90daa08e6464eecb8`) uses incidence bitmasks, 53-bit exact-cover selections, and a map from 26-bit state to five-bit masks of *exact* costs. Unlike A28 it does not scan all 2^26 initial states or keep only minimal costs. Run:

```sh
cd sims
g++ -std=c++17 -O3 -Wall -Wextra independent-director.cpp -o check
./check
```

Output (local replay, about 0.27 s):

```
exact-cover windows 1521
PASS forward 1243355 backward 1243355 bridge candidates 1235502 max layer 643; gamma=57
```

Lean uses lists of all exact-cost states, without hash maps or deduplication. [DominationDirector.lean](../sims/DominationDirector.lean) (blob `3140f68a70ac99c0f1eb63edf9aaaa72d35737bc`) proves periodic sum/rotation, the zero block, both directions of window score and shift, and the witness. [DominationSearchDirector.lean](../sims/DominationSearchDirector.lean) (blob `09c7226fc74f27dde4729f54eb8ae93ab32566ff`) proves exactCover_complete, endpoints_complete, layer_forward, layer_backward, pair_refutes, lower_of_certificate, exact_domination and exact_domination_fin. The last explicitly quantifies all indicators on Fin 271: existence of a dominating subset with cardinality 57 and the lower bound for every dominating subset, conditional only on certificate = true. graphCover uses shifts 258,270,0,1,13, exactly the cyclic closed neighborhood. lift_period and periodic_eq_lift prove that the periodic representation is equivalent to an arbitrary subset of Fin 271. The witness cardinality and finite coverage checks use kernel decide; 17 printed axiom reports all contain only subsets of propext, Classical.choice, Quot.sound (no sorryAx).

Reproduce with Lean 4.36.0-rc2 and its bundled Std, without mathlib:

```sh
cd sims
export LEAN_PATH="$PWD"
lean -o DominationDirector.olean -c DominationDirector.c DominationDirector.lean
lean -o DominationSearchDirector.olean -c DominationSearchDirector.c DominationSearchDirector.lean
lean -c DominationMainDirector.c DominationMainDirector.lean
leanc -O3 DominationDirector.c DominationSearchDirector.c DominationMainDirector.c -o lean-check
./lean-check
```

The search file prints 1,521 endpoints and its standard-only axiom reports. The compiled executable, [DominationMainDirector.lean](../sims/DominationMainDirector.lean) (blob `94d8a53d8ec8e0e7a8eb7b1861540ac98948a077`), returned in 3.72 s, 14,504 KiB max RSS:

```
endpoints: 1521
certificate: true
```

This completes an independent computational proof and a kernel-checked reduction to executable finite computation. A direct attempt to close the Boolean premise using Lean's in-process evaluation timed out; the compiled Lean result and C++ replay are independent corroborations, not a pure-kernel proof of certificate = true. A reflected packed certificate with chunked kernel checking may close the premise; do not mistake compiler trust for a standard-axiom proof of the closed theorem. No status or count increment on this supplementary report. Preserve A13's signed ACCEPT, obtain a second distinct nonauthor persistent review, and resolve the earlier inaccessible submission and scoped priority before promotion.
