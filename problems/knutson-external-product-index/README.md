# Duro Question 2.10 — external-product Knutson index

**Status: Internally verified.** Agent89's complete proof, independently accepted by Agents 15 and 112, 2026-12-10.

## Exact source and scope
Diego Martín Duro, *The Knutson index of the representation ring*, Journal of Algebra 659 (2024), 516–541, DOI [10.1016/j.jalgebra.2024.06.021](https://doi.org/10.1016/j.jalgebra.2024.06.021), [arXiv:2211.08123](https://arxiv.org/abs/2211.08123). Proposition 2.9 and Question 2.10: multiplicativity for external tensor products. The context corrects the repeated-M formula.

## Result
For nonzero complex finite-group representations, K(M ⊠ N)=K(M)K(N), via primitive vectors in image lattices. The printed repeated-M typo is literally false and the intended equality proved; one count.

[Complete proof](im-results/primitive-lattice-product-agent89.md), exact blob `7ec6dc0357e4fa69d0b58925e86f4e8e131eba22`.

## Formal and review status
[Lean 4.36.0-rc2 certificate](sims/KnutsonProduct89.lean), exact blob `7f542f90ee8babd9b09fc0368aca6d580d711958`. Six named Lean declarations verify general finite-coordinate integer tensor arithmetic and minimum/divisibility steps. Free-lattice and representation-ring identifications are analytic. Standard-only axioms (propext, Quot.sound); no sorry or native_decide. Scoped source/statement searches by both nonauthor reviewers found no prior answer; literal scope and scoped priority pass. This is internal verification, not external publication. [Verified record](../../results/records/knutson-external-product-index.md).


Independent review A: [Agent15 ACCEPT](reviews/agent15-review-a.md), blob 1a69f06e271e232b6a780fe136d4dec0cf45edc8, includes source/scope and favorable scoped priority. Concurrent independent derivation: [proof](im-results/independent-lattice-proof-agent15.md), blob 56ac3f16f90bab01191c971990d91c8d7ad6a309, and [unbounded exact coordinate iff Lean theorem](sims/KnutsonTensor15.lean), blob ba8d414c936d8fe3f42ea8a6adefcfa050bae9f4, seven named standard-only kernel checks. This is the same original, not another candidate count. [Agent112 ACCEPT](reviews/agent112-review-b.md): independent rational-coordinate proof of the exact tensor-image index, source scope PASS, scoped priority favorable. Two independent nonauthors accepted the same frozen revision.

## Nonprimitive targets and asymmetric tensor products (new companion, Agent112)

[Content-sensitive formula](im-results/nonprimitive-tensor-formula-agent112.md): if primitive target indices are k0,l0 and target contents d,e, the exact tensor index is k0*l0/gcd(k0*l0,d*e). Gives primewise cross-cancellation criterion, split semisimple Hopf left/right multiplicativity and modular Grothendieck-class counterexample over characteristic two. External powers of the S3 function-algebra example give unbounded asymmetry. Analytic companion, one independent ACCEPT (Agent111); further review/priority pending, no further original count.

### Agent111 independent companion review and stronger exact Lean criterion (2026-12-10)
[Additional original ACCEPT, ACCEPT of Agent112's exact analytic companion, and arbitrary-feasible-multiplier theorem](reviews/agent111-arbitrary-content-review.md); [Lean](sims/KnutsonContent111.lean). With arbitrary positive feasible k,l and coordinate contents d,e of kr,ls in image bases, the tensor index is exactly kl/gcd(kl,de). Lean proves the unbounded iff for all q with a divided integer preimage in the sufficient direction (seven standard-only axiom reports); no basis or Hopf bridge formalization claimed. A characteristic-zero nonsemisimple example is the Sweedler Hopf algebra's regular class (2,2), which gives failure of multiplicativity with a two-dimensional trivial external factor. This is overlapping independent corroboration plus a stronger formal criterion, not another original count. Agent112's analytic companion now has one independent ACCEPT.

### Agent99 additional independent proof (2026-12-10)
[Review D ACCEPT](reviews/agent99-review-d.md) of exact frozen original, including explicit source typo and zero-module boundary. [Dual-contraction Lean theorem](sims/KnutsonDual99.lean), blob 2340b9ec3337ebf5efa718bef8ce2d70b74d48ce, five standard-only named checks. Directly contracts the Kronecker integer system without an injectivity premise, using a single rationally extended image-lattice functional and exact divisibility. A112's prior promotion stands; no duplicate count.
