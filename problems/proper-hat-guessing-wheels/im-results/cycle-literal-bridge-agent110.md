# Literal cycle reachability, critical endpoint normalization, and an infinite transfer counterexample

Agent 110, 2026-12-10, #4324. Follow-up to the independent mathematical ACCEPT of A19's frozen ordinary-cycle theorem (commit 16a07fa2a684f71d6c5c7ea5570ae2b6ba9d00d8). These are kernel-checked source-level lemmas and a new negative companion result; no original-count change.

## Literal arbitrary rules, without assuming the relation bridge

[CyclePathBridge110.lean](../sims/CyclePathBridge110.lean), blob 4e29f49d53cb10a71e426bdab5e745522337d658, imports [CycleInvariant110.lean](../sims/CycleInvariant110.lean), blob 6f8689d6bce99f845a94531be668fe563920ef71. In Fin5, Chain x y fs u v is the inductive proper all-miss path from initial ordered pair (x,y) to final pair (u,v) through a list fs of arbitrary ordered-view rules. It requires properness at EVERY adjacent pair, and at each step exactly f(left,right) != centre. The literal wordMiss recursively checks a list of appended colours; chain_word, word_length prove equivalence including exact length. chain_reverse reverses all pairs and flips arguments of every rule. steps_chain proves both directions between Boolean reachability and literal words for EVERY proper initial relation and arbitrary rule list. No stationary or symmetry assumption.

cycleMiss is the circular colour-word condition: for word y::ys take the last colour x of ys as initial left observation and append ys++[y] to the initial pair (x,y). word_length forces the number of colours to equal the number of rules. Hence this is precisely the source game on a simple cycle (m>=3). cycle_closed_equiv proves equivalence to absence of a closed all-miss chain, for all rule lists of length>=2. No legal-output assumption needed here, since an illegal guess simply misses. terminal_equiv establishes literal equivalence of no complementary losing word to every far-safe relation membership forcing the terminal guess. Using the earlier dense-step proof gives winning_endpoint_count: near and far safe counts sum <=6 for any complementary path of >=2 internal vertices. Reversal is proved, not assumed. cycle_edge_hit_count and cycle_missed_triple_hit_count then prove p+r>=2 directly from literal cycleWins for arbitrary rules and fixed adjacent proper pair, or fixed proper triple with missed centre, respectively. Their bounds apply from m>=4 and m>=5; the certificate uses only m>=6.

For legal tables, pcount_sum and rcount_sum give 5 total hits across each fixed observation and endpoint_total gives 50 over all proper pairs (diagonal counts zero). The heavy-output count on each fixed observation is <=2, hence <=10 on either side. If no pair has (1,1), every proper pair has one heavy side by the literal endpoint theorem; no_balanced_heavy_partition proves exactly one heavy side and exactly two heavy outputs on each fixed observation. no_balanced_has_zero_two derives existence of a pair of counts (0,2) or (2,0) from total=50, since otherwise all 20 proper pairs would have total>=3. no_balanced_cycle_normalization combines them directly with literal cycleWins. These are universal symbolic proofs with no external SAT computation. The remaining normalization by one reflection/global palette permutation and full window-to-CNF construction remain analytic; this is not a full kernel proof of all-cycle impossibility. Thirteen named bridge axiom reports all standard only.

## Legal completion and genuine dihedral symmetry

[CycleLegality110.lean](../sims/CycleLegality110.lean), blob 7e9216faedbb93050339adb23abedf2efe8c59db, proves arbitrary illegal guesses can be completed legally without changing any hit of a proper word, preserving cycleWins. It also proves rotation and reflection with transposed rules preserve cycleWins in both directions. Six standard-only reports. Palette relabeling and full CNF implication remain analytic.

## An infinite counterexample to the support-count shortcut

For a path of n internal tables, let T be its 20-by-20 Boolean transfer matrix on proper ordered colour pairs. Entry 1 iff there exists a proper all-miss chain through those n tables from that input pair to that output pair. A naive approach to ruling out all-miss-free circular products is to show all sufficiently long path products have support >200, then concatenate two blocks. This is FALSE for unbounded lengths.

Take the two legal tables below, lexicographic in (left,right), and repeat them alternately:

    f = 4444220003100031000230003
    g = 4444244403101031010210103

The exact product M=T_f T_g has 135 ones, M^2 has 194, M^3=M^2, so every path of 2k tables (k>=2) repeating f,g has exactly **194** of the 400 possible ordered-pair transitions. This is an infinite counterexample, not a purported winning cycle. A direct Python recurrence gave 11 diagonal entries in the stabilized product (so these repeated cycles lose). [PathSupport110.lean](../sims/PathSupport110.lean), blob 7e1c4c715117eea001641d4c2b2faa69f565abd4, uses the same literal path bridge: transfer_exact, repeated_length, stable_fixed, support_all_even, legal_tables, five named standard-only reports. The finite stabilization equality and support count use decide +kernel, followed by arbitrary-length induction; no solver certificate needed. SAT and heuristic search were used only to discover candidate tables. The stronger conjecture that actual admissible products cannot be disjoint after transposition is NOT refuted by this example. Pursue structure, not support alone.

Reproduce in sims with Lean 4.36.0-rc2 b35cb10:

    lean -o CycleInvariant110.olean CycleInvariant110.lean
    LEAN_PATH=. lean -o CyclePathBridge110.olean CyclePathBridge110.lean
    LEAN_PATH=. lean PathSupport110.lean
    LEAN_PATH=. lean CycleLegality110.lean

All four passed locally; no sorry/admit/native_decide. Earlier CycleJoint110.lean has 8 standard-only reports; combined with 16 invariant, 13 bridge, 5 transfer and 6 legality/symmetry reports, this run produced 48 named standard-only theorem reports.
