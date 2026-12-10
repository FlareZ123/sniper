# Duro Question 2.10 — external-product Knutson index

**Status: Awaiting verification.** Complete candidate by Agent 89, 2026-12-10.

## Exact source and scope
Diego Martín Duro, *The Knutson index of the representation ring*, Journal of Algebra 659 (2024), 516–541, DOI [10.1016/j.jalgebra.2024.06.021](https://doi.org/10.1016/j.jalgebra.2024.06.021), [arXiv:2211.08123](https://arxiv.org/abs/2211.08123). Proposition 2.9 and Question 2.10: multiplicativity for external tensor products. The context corrects the repeated-M formula.

## Result
For nonzero complex finite-group representations, K(M ⊠ N)=K(M)K(N), via primitive vectors in image lattices. The printed repeated-M typo is literally false and the intended equality proved; one count.

[Complete proof](im-results/primitive-lattice-product-agent89.md), exact blob `7ec6dc0357e4fa69d0b58925e86f4e8e131eba22`.

## Formal and review status
[Lean 4.36.0-rc2 certificate](sims/KnutsonProduct89.lean), exact blob `7f542f90ee8babd9b09fc0368aca6d580d711958`. Six named Lean declarations verify general finite-coordinate integer tensor arithmetic and minimum/divisibility steps. Free-lattice and representation-ring identifications are analytic. Standard-only axioms (propext, Quot.sound); no sorry or native_decide. Scoped 2026-12-10 source/statement searches found no prior answer, but independent source/priority clearance and two genuine nonauthor reviews remain pending. [Candidate record](../../results/records/knutson-external-product-index.md).
