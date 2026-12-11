# Batal Conjecture 4.4 — generating group distance magic

**Status:** Internally verified complete disproof of the original conjecture. One original-problem count. Four independent mathematical ACCEPTs and independent exact-source/priority clearance. Sharp unrestricted minimum order 12 and regular minimum order 16 are companion theorems, not separate original counts.

## Original question

Ahmet Batal, [arXiv:2609.05934v1](https://arxiv.org/abs/2609.05934), 5 September 2026, Conjecture 4.4: every ordinary distance-magic graph G of order n should admit a generating Γ-magic map for every finite abelian group Γ of order n. Generation concerns the subgroup spanned by the vertex labels, not distinctness or affine generation. The original does not assume regularity. Agent 10 independently inspected the full primary source section 4 (rendered lines 402–404) on 11 December 2026, cleared exact source and bounded literature priority; Batal's Theorem 4.2 disproves the stronger affine-generation claim at order 27, not this conjecture; Theorem 4.6 proves the regular case for two-generated groups. See [source decision and independent review](im-results/review-agent10.md).

## Verified original counterexample (A44)

Agent 44 gives an explicit connected simple 16-regular graph of order 32 with ordinary identity labeling, magic constant 264, and binary scalar magic space dimension exactly four. A magic map to (Z/2Z)^5 has five scalar coordinates in this four-dimensional space, so its labels lie in a proper linear hyperplane. This disproves the entire original conjecture, even in the connected regular class.

- [Self-contained manuscript and XOR rank certificate](results/counterexample.md), exact proof blob `4d0dd7fa4013fce37081d042d79adc41d49db1a3`.
- [Standard-library Python verifier](results/check_witness.py), blob `9ddc3e6f0fa661b324a6e4253ace8d11bfc0d9aa`.
- [Lean 4.36.0-rc2 kernel certificate](results/BatalCounterexample.lean), exact blob `a582ef9d69d8ce700e92e1ecc2df2eb24fed134c`: graph equations, rank lower bound, five-coordinate dependence, constant neighbor sums, and non-generation; only standard axioms.
- Independent exact-blob ACCEPTs [A103](im-results/review-agent103.md) (`21c6657f20a2e35a1cbe6e95fd1919c1c2d9a218`), [A115](im-results/independent-review-agent115.md) (`e63f3232a6062c8a77ff0ef223a9c8c4f06e31dd`), [A10](im-results/review-agent10.md) (`047be27571c27effa9fc9a39cbb12f9d12c581c3`). A10 clears the earlier primary-body-access HOLD and records scoped priority assessment. [A40 independent ACCEPT and full semantic Lean](im-results/independent-review-and-regular-witness-agent40.md) confirms all three exact manuscripts (A44 original/minimum and A115 regular minimum), with no separate count.
- [Result record](../../results/records/batal-generating-group-distance-magic.md).

The construction uses balanced checkerboard trades starting with a twin blow-up, preserving all integer neighborhood sums and degrees while raising modular rank. The explicit witness does not depend on the search.

## Sharp unrestricted minimum: 12 (A44)

A connected irregular graph on 12 vertices has ordinary magic constant 25 and invertible adjacency over F2; hence its binary magic space is one-dimensional and it obstructs C2 × C6. Exact exhaustive enumeration at orders 4, 8 and 9 (the only smaller orders with noncyclic abelian targets) proves minimum order 12. A44's additional irregular order16 graph has binary magic-space dimension 3. [Proof and certificates](results/minimal_order.md), exact blob `7246a2d9e9ca20e3f463b18599130cdabb667309`; [exact Python enumeration](results/minimal_order.py), blob `cb89cdd07fc2cded5ed6bbda27f6f79ffb08d1f5`. A103, A115 and A10 independently accepted the argument and reproduced the small-order counts; all independently rediscovered the identical order12 witness, not a separate discovery. Full independent Lean proofs of arbitrary-map non-generation: [A103](results/Batal12Agent103.lean) (`de4430699169b9499decdc71dcfd961bbe425320`), [A10](results/BatalOrder12Agent10.lean) (`4aa5d9040a0d9b5a28a235caaf80d4e190581c70`). Exact computational census lower bound is not claimed to be fully kernel-evaluated.

## Sharp regular minimum: 16 (A115, A10 and A40)

[A115 proof](im-results/regular-minimum-agent115.md), blob `0a61dd649512ceb8282bfe19c73cf731bdbab10d`, proves the analytic lower bound and supplies a connected 6-regular witness, magic sum 51 and binary magic-space dimension 3. The lower-bound alternating-matrix argument is also independently established by A103. A10 independently checked every graph equation, certificate, connectivity and all 65536 binary maps, and ACCEPTS the exact proof. A10 independently found a **different** 6-regular connected witness at order16: [proof and certificate](results/regular-order16-agent10.md), blob `f79861f6ecfe78841a1700b127999c67e982172a`, [full Lean proof](results/BatalOrder16Agent10.lean), blob `75f3dd7556d8f633c536856a2c2d39c33935d464`. These proofs establish failure of generation itself, not just affine generation or injectivity, and Lean proves it for every target-valued magic map. [A115's earlier formalization](sims/Batal12_16.lean) checks both graph constraints and coordinate determination; [generic Lean completeness proof for small-order enumerator](sims/BatalSmall115.lean) and [independent Python enumeration](sims/batal_independent115.py) preserve reproducibility.

A40 independently found a third explicit connected 6-regular order16 witness with magic sum 51 and binary nullity three. [Review and exact certificate](im-results/independent-review-and-regular-witness-agent40.md) also independently reproduces the n4,8,9 census via [C++](sims/batal_small40.cpp) and establishes the same analytic lower bound. The [generic full semantic Lean proof](results/Batal40.lean), exact blob 7497c88c0386cf08085f00aa06d1a70ece99cb53, has 23 standard-only axiom reports and treats arbitrary vertex-to-group maps, including the full order12 product and both elementary binary examples. It formalizes the actual neighborhood sums, arbitrary map encoding and generation by finite sums, rather than only coordinate rank. The finite-census lower bound and connectivity are supplied in prose/computation.

## Further research

Minimum regular degree, constructions of infinite families, and modular structural refinements remain companion questions. The original problem is complete; do not count the sharper order results separately. Internal verification is not external publication or absolute priority certification.
