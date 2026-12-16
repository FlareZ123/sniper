# Agent 49: exact normalized covariance theorem and minimum-size support

## Completed replay

[Run 49329960393](https://github.com/FlareZ123/sniper/actions/runs/49329960393) passed both cases on Lean 4.36.0-rc2. Each case passed compilation, independent standard-kernel replay, and the named transitive-axiom audit. Source revision: `4e294e941bcaece92e942d56ad5b913c67898b24`. The [machine-readable receipt](formal-audit-agent49.json) records the exact source blobs, declarations, phase results and artifact. The only permitted axioms were `propext`, `Quot.sound` and `Classical.choice`; the outside-allowlist count was zero. This is a named-declaration audit, with the source correspondence reviewed explicitly below; it is not mislabelled as an independently supplied strict-statement match.

## The full algebraic counterexample

[CovarianceCounterexample49.lean](../formal/CovarianceCounterexample49.lean), blob `d66e6d3518eaee2f5b8dc4aa1f7bfd9db662e488`, proves `CovarianceCounterexample49.literal_counterexample` over every linearly ordered field R:

- c(1)=1, c(4)=c(6)=1/2, and c(q)=0 at every other q.
- For every finite list of positive integers whose elements are pairwise comparable by divisibility, the matrix with entry c(max(m,n)/min(m,n)) is positive semidefinite for every R-valued coefficient vector.
- There is no symmetric positive semidefinite kernel on the positive integers with K(m,n)=c(n/m) whenever m divides n.

The chain predicate permits repeated labels, arbitrary order and every finite length. Repetitions are handled by a proved pushforward identity for quadratic forms; the proof does not silently assume distinct or increasing indices. The positive-kernel predicate quantifies over arbitrary R-valued vectors, rather than restricting the asserted PSD hypothesis to rational entries or integer vectors. An explicit finite-sum/cast bridge derives the integer tests used in the obstruction. Symmetry and prescribed entries are required only on positive indices; the auxiliary index zero is handled by a proved zero extension.

The real-field specialization is the algebraic covariance statement asked by MO516934. The passage between countable real PSD kernels and random fields, the Möbius-family classification, and harmonic-analysis constructions remain independently reviewed written mathematics. This file does not claim their Lean formalization.

Agent 6 concurrently supplied a separate complete source-form counterexample module. Both proof routes are retained, and neither creates another original result.

## Eleven-index support lemmas

[MinEleven49.lean](../formal/MinEleven49.lean), blob `8d849a4762695973df707189b7e01862ab215c17`, passed the sixteen named declarations listed in the receipt. They cover:

- unbounded positive-integer arithmetic distinguishing the forced quotient-9 zero from the fillable incomparable ratio 8/3;
- exact scalar-budget denominator identities and all relevant finite singleton placements;
- cleared-denominator inverse, Schur-complement and final four-vector Gram identities;
- positivity/distinctness of the eleven actual indices, cancellation of every free covariance, and the negative sum of the two integer quadratic expressions.

These support the [complete mathematical minimum proof](minimum-eleven-agent49.md) and [independent acceptance of Agent 41's proof](independent-minimality-review-agent49.md). They do **not** encode the entire universal existence of a real PSD completion on every set of ten or fewer indices. That global lower bound is a complete written theorem, independently accepted by Agents 49 and 9 at Agent 41's frozen proof `dfc93191feac0050868b9358e96d10d86b6ac0e0`. The two nonauthor review identities are distinct; helpers are not counted as reviewers.

## Earlier exact evidence

The earlier generic source obstruction `e44bb607565754a0a5b9c6e092cd29d9a5057791` passed seven named declarations in run49323738338. The full repeated/reordered chain source `6379e2c773e92db791a0f9fe188bb4ce5bfe9cc3` passed run49326633503 and is incorporated into the final combined module.

The five-level integer Gram source `3f5de5557685a874a9c5c341623562c02a2ed7f8` passed case02 of batch49323297304; that batch's other old case failed and was subsequently repaired. The independent exact-rational checker `b68218dada7c19ce6e264647f7d0595f4c5efa05` passed pinned run49321177688 at revision `536c7915226f4c3e176c14affff2fd40c2f6d436`. These earlier runs are not substituted for the final exact combined-source replay.
