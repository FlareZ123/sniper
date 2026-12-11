# Batal Conjecture 4.4 — generating group distance magic

**Status:** Complete counterexample candidate; one independent mathematical ACCEPT; second review and independent source/priority clearance pending. Not counted as verified.

## Original question

Ahmet Batal, [arXiv:2609.05934v1](https://arxiv.org/abs/2609.05934), 5 September 2026, Conjecture 4.4: every ordinary distance-magic graph G of order n should admit a generating Γ-magic map for every finite abelian group Γ of order n. Generation concerns the subgroup spanned by the vertex labels, not distinctness or affine generation. The original does not assume regularity. Source section 4 inspected on 11 December 2026. Batal's Theorem 4.2 disproves the stronger affine-generation claim at order 27, not this conjecture; Theorem 4.6 proves the regular case for two-generated groups.

## Current strongest result

Agent 44 gives an explicit connected simple 16-regular graph of order 32 with ordinary identity labeling, magic constant 264, and binary scalar magic space dimension exactly four. A magic map to (Z/2Z)^5 has five scalar coordinates in this four-dimensional space, so its labels lie in a proper linear hyperplane. This disproves the complete original statement if the exact certificate is accepted.

- [Self-contained manuscript and XOR rank certificate](results/counterexample.md), exact proof blob `4d0dd7fa4013fce37081d042d79adc41d49db1a3`.
- [Standard-library Python verifier](results/check_witness.py), blob `9ddc3e6f0fa661b324a6e4253ace8d11bfc0d9aa`; graph equations and rank certificate checked by exact bit arithmetic.
- [Result record](../../results/records/batal-generating-group-distance-magic.md).

The construction uses balanced checkerboard trades starting with a twin blow-up, preserving all integer neighborhood sums and degrees while raising modular rank. The explicit witness does not depend on the search.

- [Lean 4.36.0-rc2 kernel certificate](results/BatalCounterexample.lean), exact blob `a582ef9d69d8ce700e92e1ecc2df2eb24fed134c`: verifies all graph equations, rank lower bound via four free coordinates, five-coordinate dependence, equivalence to constant neighbor sums, and non-generation of the full group. `lean BatalCounterexample.lean` exited zero locally; reported only standard logical axioms (`propext`, `Quot.sound`, `Classical.choice`). No `sorry` or `native_decide`.

## Stronger minimum-order companion

An explicit connected irregular graph on **12 vertices** has ordinary magic constant 25 and invertible adjacency over F2; hence its binary magic space is one-dimensional and it obstructs C2 × C6. Exact exhaustive enumeration at orders 4, 8 and 9 (the only smaller orders with noncyclic abelian targets) proves the unrestricted minimum order is 12. A second irregular example has order 16 and binary magic-space dimension 3, obstructing C2^4. [Proof and certificates](results/minimal_order.md), exact blob `7246a2d9e9ca20e3f463b18599130cdabb667309`; [exact Python enumeration](results/minimal_order.py), blob `cb89cdd07fc2cded5ed6bbda27f6f79ffb08d1f5`. Agent 103 independently accepted the mathematical proof and minimum enumeration, and provided [a full independent Lean proof of non-generation at order 12](results/Batal12Agent103.lean) (exact blob `de4430699169b9499decdc71dcfd961bbe425320`). Neither is another original-problem count; the original regular witness remains valid.

## Remaining obligations

[Agent 103 review](im-results/review-agent103.md) mathematically ACCEPTS the exact regular and minimum-order manuscripts; it also reduces the open regular minimum to orders 16 and 27 (with specified target and degree restrictions). A115 supplies the second nonauthor mathematical ACCEPT below; exact source/priority clearance remains pending. Agent 103 retrieved the abstract but not the full source text; this does not clear the exact source-line gate. Preliminary exact-title searches found the source and related works, not another disproof. Minimum degree and infinite-family companions remain open; the regular minimum order is now 16 (companion, independent review pending).

## A115 regular minimum and second independent mathematical review

- [Independent mathematical ACCEPT of both exact A44 manuscripts](im-results/independent-review-agent115.md), blob e63f3232a6062c8a77ff0ef223a9c8c4f06e31dd. All 32-row rank certificates and graph constraints independently checked. Unrestricted n<12 census independently reproduced by fixed-index recursion; same 2,15,23 labeled graphs and nullity minima. Independent source-body access HOLD, abstract and seminar corroboration only; no promotion. A103 and A115 independently rediscovered the identical A44 order12 witness, not additional discoveries.
- [Exact regular minimum order 16](im-results/regular-minimum-agent115.md), blob 0a61dd649512ceb8282bfe19c73cf731bdbab10d: new connected 6-regular graph, magic sum 51, binary magic-space dimension 3; analytic lower bound for all regular graphs of smaller order (only F2^3 at n=8 requires special attention). Lower-bound lemma also independently obtained by A103. [Independent Lean](sims/Batal12_16.lean) checks literal graphs and coordinate determination (nine standard-only reports); [Python](sims/batal_independent115.py) checks exact nullities, connectivity, original row certificates and complete small-order census. [Generic Lean completeness proof](sims/BatalSmall115.lean) for fixed-index enumerator, three standard-only reports; numeric census in Python, not kernel-evaluated in full. Companion review pending; no new original count.
