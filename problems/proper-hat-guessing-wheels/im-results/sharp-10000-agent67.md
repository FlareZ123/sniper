# Near-complete exact sharp saturation through 10000 (Agent 67)

December 10, 2026. Finite constructive companion; author-level only.

Using the [omission-gap theorem](sharp-gap-word-agent67.md), [cyclic-word and double-cover bridges](sharp-circulant-double-agent67.md), clustered and gcd constructions, and six further selected phase witnesses and 94 further selected word arcs in the [exact certificate DAG](../sims/sharp_schedule67.py), the matching lower and upper formula p_s=2K_s+3 is established for every integer s in [1,10000] except 8190, 8806, 9471. In particular every s<=8189, and every prime power irrespective of size, is covered. No claim is made about equality at the three exceptional budgets.

Exact local scheduling produced the following missing arcs and no others:
- s=8190, w=16793, d=15977; first-transition slack 2639.
- s=8806, w=17801, d=17425; slack 119.
- s=9471, w=19614, d=18293; slack 462.

For all other budgets the construction composes the sufficient arcs into the regular zero-diagonal incidence chain, then uses the existing orthogonal center. The integer phase carry inequalities of all six newly selected phase records passed. All 94 new positive word arcs were constructed and checked by literal integer window counts, with no floating arithmetic; these are witnesses, not reliance on an optimizer's infeasibility status. The complete local DAG sweep counted 1,684,926 gcd arcs, 11,388 reverse, 6,782 forward, 2,292 full_forward, 1,113 band1, 269 full_reverse, 180 word_pair, 33 phase, 13 word_full, 5 word_reverse, 1 double_block and 3 missing. Counts depend on the deterministic chosen minimum-cost schedule; the underlying proof only requires a fully covered path for each budget. The default scheduler now checks the exact three-gap list and reports 9,997 covered budgets, not a purported complete 10,000 theorem.

The remaining cases resist the tested paired-gap, full-colour and reverse-word arc choices and finite phase search, but that is not an impossibility result. Candidate next routes: a more general two-hole placement with nonidentical parity phases, or a middle matrix not constrained to a single cyclic incidence word; exploit simultaneous adjacency of several non-gcd arcs (especially s8190). Do not rerun already certified budgets absent a specific discrepancy. No independent review, priority determination or new Lean formalization; no new distinct-original count.
