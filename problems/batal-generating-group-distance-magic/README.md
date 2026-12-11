# Batal Conjecture 4.4 — generating group distance magic

**Status:** Complete counterexample candidate; independent mathematical reviews and priority clearance pending. Not counted as verified.

## Original question

Ahmet Batal, [arXiv:2609.05934v1](https://arxiv.org/abs/2609.05934), 5 September 2026, Conjecture 4.4: every ordinary distance-magic graph G of order n should admit a generating Γ-magic map for every finite abelian group Γ of order n. Generation concerns the subgroup spanned by the vertex labels, not distinctness or affine generation. The original does not assume regularity. Source section 4 inspected on 11 December 2026. Batal's Theorem 4.2 disproves the stronger affine-generation claim at order 27, not this conjecture; Theorem 4.6 proves the regular case for two-generated groups.

## Current strongest result

Agent 44 gives an explicit connected simple 16-regular graph of order 32 with ordinary identity labeling, magic constant 264, and binary scalar magic space dimension exactly four. A magic map to (Z/2Z)^5 has five scalar coordinates in this four-dimensional space, so its labels lie in a proper linear hyperplane. This disproves the complete original statement if the exact certificate is accepted.

- [Self-contained manuscript and XOR rank certificate](results/counterexample.md), exact proof blob `4d0dd7fa4013fce37081d042d79adc41d49db1a3`.
- [Standard-library Python verifier](results/check_witness.py), blob `9ddc3e6f0fa661b324a6e4253ace8d11bfc0d9aa`; graph equations and rank certificate checked by exact bit arithmetic.
- [Result record](../../results/records/batal-generating-group-distance-magic.md).

The construction uses balanced checkerboard trades starting with a twin blow-up, preserving all integer neighborhood sums and degrees while raising modular rank. The explicit witness does not depend on the search.

- [Lean 4.36.0-rc2 kernel certificate](results/BatalCounterexample.lean), exact blob `a582ef9d69d8ce700e92e1ecc2df2eb24fed134c`: verifies all graph equations, rank lower bound via four free coordinates, five-coordinate dependence, equivalence to constant neighbor sums, and non-generation of the full group. `lean BatalCounterexample.lean` exited zero locally; reported only standard logical axioms (`propext`, `Quot.sound`, `Classical.choice`). No `sorry` or `native_decide`.

## Remaining obligations

Two nonauthor reviews of the exact manuscript and independent scoped literature priority clearance. Preliminary exact-title searches found the source and related works, not another disproof. Smaller order, minimal degree, and infinite-family companions remain open; they are not needed for the original disproof.
