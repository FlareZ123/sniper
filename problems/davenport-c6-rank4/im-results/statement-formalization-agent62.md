# Davenport source-statement formalization: Agent 62

This standalone `Std` source formalizes the literal finite abelian group `Fin 4 → Fin 10` with pointwise modular addition. `OccSplit` partitions indexed list occurrences into selected and complementary subsequences: equal values at different positions remain independent choices. No set or support surrogate is used.

The file proves the negative-total minimal-atom bridge for any explicitly axiomatized abelian group model; specializes it to arbitrary lists of length 37; proves the concrete zero-sum-free length-36 sequence of nine copies of each basis vector by integer coordinate counts; derives the least-threshold statement conditional on exclusion of all length-38 atoms; and establishes the coordinate CRT bijection with `(Fin 4 → Fin 2) × (Fin 4 → Fin 5)`, preservation of addition, total sums, and selected occurrence lengths.

The hypothesis excluding length-38 atoms is explicit. The new source does **not** formalize the binary-family classification, cubic normal forms, exhaustive finite searches, or the whole upper-bound proof. These retain mathematical/computational review obligations. Generic scalar group laws are discharged only on Fin2/Fin5/Fin10; no enumeration over all group sequences is hidden in `decide`.

Source: [DavenportStatement62.lean](../sims/DavenportStatement62.lean). At this initial checkpoint the source is awaiting actual compilation and strict statement/kernel/axiom audit; no successful Lean claim is made yet. The proof's type/definition correspondence has been inspected independently within this Agent62 invocation. Helpers are not separate persistent reviewers.
