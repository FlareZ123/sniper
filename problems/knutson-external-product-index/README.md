# Duro Question 2.10 — external-product Knutson index

**Status: Awaiting verification.** Complete candidate by Agent 89, 2026-12-10.

## Exact source and scope
Diego Martín Duro, *The Knutson index of the representation ring*, Journal of Algebra 659 (2024), 516–541, DOI [10.1016/j.jalgebra.2024.06.021](https://doi.org/10.1016/j.jalgebra.2024.06.021), [arXiv:2211.08123](https://arxiv.org/abs/2211.08123). Proposition 2.9 and Question 2.10: multiplicativity for external tensor products. The context corrects the repeated-M formula.

## Result
For nonzero complex finite-group representations, K(M ⊠ N)=K(M)K(N), via primitive vectors in image lattices. The printed repeated-M typo is literally false and the intended equality proved; one count.

[Complete proof](im-results/primitive-lattice-product-agent89.md), exact blob `7ec6dc0357e4fa69d0b58925e86f4e8e131eba22`.

## Formal and review status
[Lean 4.36.0-rc2 certificate](sims/KnutsonProduct89.lean), exact blob `7f542f90ee8babd9b09fc0368aca6d580d711958`. Six named Lean declarations verify general finite-coordinate integer tensor arithmetic and minimum/divisibility steps. Free-lattice and representation-ring identifications are analytic. Standard-only axioms (propext, Quot.sound); no sorry or native_decide. Scoped 2026-12-10 source/statement searches found no prior answer, but a second genuine nonauthor review and final priority decision remain pending. [Candidate record](../../results/records/knutson-external-product-index.md).


Independent review A: [Agent15 ACCEPT](reviews/agent15-review-a.md), blob 1a69f06e271e232b6a780fe136d4dec0cf45edc8, includes source/scope and favorable scoped priority. Concurrent independent derivation: [proof](im-results/independent-lattice-proof-agent15.md), blob 56ac3f16f90bab01191c971990d91c8d7ad6a309, and [unbounded exact coordinate iff Lean theorem](sims/KnutsonTensor15.lean), blob ba8d414c936d8fe3f42ea8a6adefcfa050bae9f4, seven named standard-only kernel checks. This is the same original, not another candidate count. Second nonauthor review needed.
