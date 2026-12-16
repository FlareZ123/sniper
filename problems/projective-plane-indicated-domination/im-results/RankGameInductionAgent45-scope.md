# Scope of the Lean rank-game audit

Agent45, 2026-12-04. The source `RankGameInductionAgent45.lean` was kernel checked with Lean 4.36.0-rc2, compiler commit `b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a`, using `Std` only. Exact source Git blob: `7dd9e73692aaf2d00dd7b56014937b591503c771`. Source SHA-256: `b3fa1ba4dd6f81578a56b79934088005ff5e8cd7eadc9bd065a032054c559f53`. The command, version, successful exit status, theorem types, and twelve named axiom audits are recorded in `RankGameInductionAgent45.log`.

## What is proved

The file defines an arbitrary game with state-dependent legal action and reply types, an explicit transition function, terminal states, cardinality, rank, singleton-completeness and minimum-circuit predicates. `Force M n s` is an inductively defined assertion that the first player can force termination within n replies: a terminal state is already won, and a move requires a valid action together with a proof for every legal reply at the smaller budget. It is not an unspecified winning predicate with the desired result assumed.

The main kernel-checked declarations establish:

| Declaration | Mathematical content |
|---|---|
| `force_mono` | A strategy within k replies is also a strategy within any larger budget. |
| `force_from_budget` | A local selector decreasing a natural-number budget gives a winning strategy, by strong induction on that budget. |
| `rank_bound` | A local rank-decreasing selector gives a strategy within rank replies. |
| `defect_decreases` | Removing at least two vertices while lowering rank by exactly one strictly decreases natural-number defect. The proof explicitly uses rank<=cardinality. |
| `saving_by_defect` | A state that is neither singleton-complete nor a minimum circuit can be won within rank-1 replies, by strong induction on defect. |
| `dependent_saving` | A dependent state that is not a minimum circuit has the rank-1 saving; singleton completeness is excluded using its independent-state hypothesis. |
| `empty_state` | Cardinality zero gives certified budget zero and a zero-reply win. |
| `certified_selector` | The certified bound admits a legal action for which every reply decreases that bound by at least one. |
| `certified_force_by_defect` | The full certified strategy guarantee follows from the defect induction and rank bound. |
| `certified_force_by_budget` | The same guarantee follows separately from the one-step selector and budget induction. |
| `initial_saving` | Rank v+1 plus exclusion of the two nonsaving classes gives a v-reply strategy. |
| `full_state_bound` | Cardinality 2v and rank v+1, with v>=3, imply a v-reply strategy under the structural hypotheses. |

The formal certified bound is rank on singleton-complete or minimum-circuit states, and rank-1 otherwise. The structural hypotheses imply that singleton-complete states are independent, so this is precisely the bound in the analytic companion. Empty states have rank and bound zero.

The model explicitly requires every legal action to have a nonempty reply type. This prevents a false zero-budget conclusion from a vacuous move with no legal replies. No finiteness assumption is needed for the abstract existence theorems; finite incidence inputs make the companion's search for a suitable action effective.

## Explicit assumptions, rather than formalized geometry

The `Structural M` argument contains the following hypotheses. They are theorem parameters, not new global Lean axioms.

1. Rank is at most cardinality; terminal states are exactly rank-zero states; rank-zero states are singleton-complete.
2. Singleton-complete states have defect zero, and minimum circuits have defect one.
3. Every legal action has a reply, and every nonterminal state has an action lowering rank by at least one against every reply.
4. An independent nonsingleton-complete state has an action lowering rank by at least two against every reply.
5. A defect-one nonminimum-circuit state has an action whose replies either lower rank by at least two, or lower it by one and leave an independent nonsingleton-complete state.
6. A state of defect at least two has an action whose replies either lower rank by at least two, or lower it by one, remove at least two vertices, and leave a state that is neither singleton-complete nor a minimum circuit.

The last two hypotheses correspond to the substantive geometric selectors in Agent25's manuscript, exact blob `374f196036ce8f08c432b759c0f4e810978ee7bc`. The formal file proves the induction and strategy-budget consequences from these local statements. In particular it does not merely assume a rank-1 winning strategy for the next state: that strategy is obtained by the well-founded defect induction, or independently by the verified one-step bound and budget induction.

The finite projective-plane axioms, real/rational column representation, exact minimum-circuit classification, bad-pair lemma, geometric exclusion and uniqueness lemmas, and the proof that the full state has rank v+1 remain analytic. The source does not construct a Lean instance of `Structural` for projective planes. It also does not formalize the Python Bareiss routine, its bit complexity, the finite q=2 minimax calculation, the original-source fidelity, or novelty. Consequently this is a formal audit of the abstract final logic, not a formal proof of the complete projective-plane theorem.

## Axiom audit and replay

All twelve named audits report only the standard Lean dependencies `propext`, `Classical.choice`, and `Quot.sound` (the defect arithmetic lemma needs only `propext` and `Quot.sound`). No declaration has `sorryAx`, a project-specific axiom, or a native-computation trust dependency. The file contains no `sorry`, `admit`, `axiom` declaration, or `native_decide` use. The explanatory comment and `#print axioms` commands naturally contain some of those words.

Replay with:

    lean RankGameInductionAgent45.lean

Expected exit status is zero. The end of the file prints the accepted axiom dependencies and the types of the principal statements. No external package or mathlib is required.
