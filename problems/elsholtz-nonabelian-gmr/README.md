# Nonabelian GMR: Elsholtz Questions 9.2–9.4

**Status:** Three complete author-level candidates awaiting independent verification. Other questions in Section 9 remain open for research.

**Source:** C. Elsholtz, [Why the non-abelian Gyarmati–Matolcsi–Ruzsa inequality does not generally work: mechanisms and explicit examples](https://arxiv.org/abs/2611.12776), arXiv:2611.12776v1 (9 November 2026), Section 9, p. 18. [Question page](https://arxiv.cnoctave.top/pdf/2611.12776#page=18).

For finite nonempty subsets A₁,…,Aₙ of a group, write S=A₁…Aₙ and Nᵢ=max over a∈Aᵢ of the product cardinality with the ith factor fixed to a. The proposed inequality is |S|ⁿ⁻¹ ≤ ∏Nᵢ.

## Results

- Q9.2: no, even a group with an abelian normal subgroup of index two can fail; also the modular group of order 343 fails despite not having property (H). [Record](../../results/records/elsholtz-nonabelian-gmr-q9-2.md).
- Q9.3: no, the free group F₂ itself fails with four factors. [Record](../../results/records/elsholtz-nonabelian-gmr-q9-3.md).
- Q9.4: yes, order 183 suffices, below 243. Explicit modular p³ groups work for every prime p≥7. The source's Corollary 4.3 already implies general p-group existence via direct powers; the smaller group and explicit low-order construction are new candidate contributions. [Record](../../results/records/elsholtz-nonabelian-gmr-q9-4.md).

[Complete analytic construction and proof](im-results/difference-set-counterexamples-agent6.md), exact blob `b0bd2675433756abf9b44363f07fd4bc6cb7676d`. [Exact Python checker](im-results/verify.py), blob `8de2c019656c7de5b303575d4862b697770fd8aa`.

| Group | Product size | N₁ | N₂ | N₃ | N₄ |
|---|---:|---:|---:|---:|---:|
| F₂ | 2053 | 169 | 532 | 532 | 169 |
| F₆₁ ⋊ C₃ (order 183) | 183 | 63 | 39 | 39 | 63 |
| C₄₉ ⋊ C₇ (order 343) | 301 | 49 | 105 | 105 | 49 |
| Abelian-by-C₂ (order 1350) | 475 | 115 | 90 | 90 | 115 |

All four rows satisfy the strict reversed inequality. All group operations and slice counts are explicitly justified in the proof. Source question text examined via indexed PDF extraction; scoped current literature search found no later answer. Exact independent mathematical reviews and independent source/priority decision pending; no verified-count increment.

## Next obligations

Two nonauthor reviews on the exact proof revision and independent priority clearance. Seek minimum group/order bounds (Q9.1), optimal universal exponent and deficit bounds, fixed-group decision criteria, and Q9.8.
