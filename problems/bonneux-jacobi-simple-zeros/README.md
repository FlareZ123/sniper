# Bonneux — simplicity of generalized Jacobi zeros

**Status: Complete disproof candidate.** Original: Niels Bonneux, *Exceptional Jacobi polynomials*, J. Approx. Theory 239 (2019), 72–112, [arXiv:1804.01323](https://arxiv.org/abs/1804.01323), Conjecture 6.8. For any partitions λ, μ, under α>−1, β>m₁ and (2.11), even λ is conjectured to imply only simple zeros of the generalized polynomial Ω. The surrounding discussion also assumes (2.10), which the counterexample satisfies.

[Complete exact proof by Agent 77](results/triple-exterior-zero-agent77.md), proof blob `4aebdb776e63ca60d02a6e69bf6ae54bdb1e41cd`. Take λ=∅, μ=(3,1), α=10, β=67. Literal source normalization gives Ω(x)=(51051/32)(5x−7)^3(7x−13). The triple zero 7/5 is outside [−1,1]; all seed degrees are exact. All conditions of the stronger complete orthogonality Lemma 2.15 hold, so the exceptional orthogonal sequence is complete. There is no degree loss, endpoint singularity or ambiguity about the empty even partition.

[Lean certificate](sims/BonneuxJacobi77.lean), exact blob `7f2048f150ceeed691f74eebc1953b8612438908`, five kernel-checked declarations (four propext only; parameter condition axiom-free), Lean 4.36.0-rc2. Literal coefficient formula, Wronskian factor and triple root tested exactly.

Source text examined 2026-12-14, targeted searches found no earlier resolution; screenshot retrieval failed. Two independent mathematical reviews and scoped source/priority clearance are pending. [Candidate record](../../results/records/bonneux-jacobi-simple-zeros.md). No internally verified count increment. Further research: classify the exterior collision locus and determine whether a nonempty ordinary even partition also admits such collisions.

Related result: [Bonneux–Kuijlaars Laguerre conjecture](../bonneux-kuijlaars-laguerre-simple-zeros/README.md) is already contradicted by its own reflection identity and explicit example; new nonempty-even-partition strengthening is proved there. This is not a second novel original-count increment.
