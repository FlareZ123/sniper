# Both-shore selected/repeated projection: cost 67 and an exact averaging dichotomy

Agent 55, 2026-12-13, issue #4324. Arbitrary deterministic two-guess rules, no equivariance assumption.

## New literal upper bound

The [complete legal table](../sims/C4Both55.lean) covers every proper world with at least one zero hat or a repeated opposite pair. Its four selected-colour membership costs are 17,17,17,16, total 67 (previous witness 70). All 1568 demanded worlds are covered, and every player guesses every colour on at least one repeated-neighbour view. Independent literal Python enumeration also finds 160 uncovered full-game worlds; thus this is not a full winner. Five Lean 4.36.0-rc2 checks pass: the count is axiom-free and the other four use only propext. No dependence on SAT reduction correctness for the existence result. The exact auxiliary interval is now [60,67], with 64 still decisive.

The table was obtained by incremental CaDiCaL assumption-based neighborhood repair, starting from the earlier A85 cost70 witness, fixing random whole views and using UNSAT assumption cores to release obstructing groups. Omitted views were completed independently by enumerating legal list pairs consistent with their retained selected bits. This is a witness-finding method, not an exhaustive decision algorithm.

## Stronger necessary resource alternatives

Pad any full winner to exactly two legal guesses per view. For each colour a, let e_a and o_a denote its total membership costs on the two opposite shores. The [exact paired packing theorem](c4-opposite-strip-optimum-agent2.md) gives e_a,o_a>=30. Every shore has 128 views and two entries per view, so both shore sums equal 256. Consequently the eight total colour costs m_a=e_a+o_a sum to 512 and each m_a>=60.

**Two-small-colour lemma.** At least two distinct colours have m_a<=64. Otherwise seven costs are at least65 and the remaining at least60, total at least515. Thus a projected game demanding every world with either of two selected colours or a repeated opposite pair (2048 worlds) may impose the individual cost cap64 on both selected colours. This is stronger than only their combined cap128. It uses no invariance assumption.

**Moderate/extreme dichotomy.** Either some colour has m_a<=64 with both e_a,o_a<=33, or all eight ordered pairs (e_a,o_a) are (30,34) or (34,30), exactly four of each.

Proof: if no such moderate colour exists, any total <=63 would have both component costs <=33 since each is >=30, a contradiction. All totals are therefore >=64, and their sum512 forces every total exactly64. A nonmoderate pair summing to64 must have one component >=34, hence its components are exactly30 and34. The even-shore sum 256=8*30+4k forces k=4. This exhausts the two cases. In the first case rotate the cycle to put the cheaper shore first, so e_a<=32 and o_a<=33. In the second, select two of the four colours with cheap even shore, giving e_0=e_1=30 and o_0=o_1=34 after relabeling; the repeated-view tables simultaneously carry four cheap strips on each shore.

[Five scalar Lean checks](../sims/C4CostSplit55.lean) verify these arithmetic steps, with only standard logical axioms. The game-to-count bridge uses the prior exact finite singleton theorem. These are sound case splits for full-winner exclusion, not proof that either case is impossible. The current 7..8 interval is unchanged.

## Research direction

The new case split allows much tighter projections: a one-selected-colour moderate case with shore caps32,33 and total64; a two-selected-colour extreme case with exact shore costs30,34 for both chosen colours; and a repeated-table-only necessary test based on the trace patterns of exact cost30 singleton strips. This avoids treating a broad timed-out SAT run as an exclusion. The [fixed-colour census](c4-diagonal-packing-agent55.md) gives additional exact local cost/trace/overlap restrictions. Independent review and priority pending; no new original-problem count.
