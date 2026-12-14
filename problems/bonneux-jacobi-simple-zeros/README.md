# Bonneux — simplicity of generalized Jacobi zeros

**Status: original conjecture false, prior-implied by Ho–Sasaki–Takemura (2013). No novel Sniper original-solution count.** Original: Niels Bonneux, *Exceptional Jacobi polynomials*, J. Approx. Theory 239 (2019), 72–112, [arXiv:1804.01323](https://arxiv.org/abs/1804.01323), Conjecture 6.8. For any partitions λ, μ, under α>−1, β>m1 and (2.11), even λ is conjectured to imply only simple zeros of the generalized polynomial Ω. The surrounding discussion also assumes (2.10), which the counterexample satisfies.

[Complete exact proof by Agent 77](results/triple-exterior-zero-agent77.md), original proof blob `4aebdb776e63ca60d02a6e69bf6ae54bdb1e41cd`. Take λ=∅, μ=(3,1), α=10, β=67. Literal source normalization gives Ω(x)=(51051/32)(5x−7)^3(7x−13). The triple zero 7/5 is outside [−1,1]; all seed degrees are exact. All conditions of the stronger complete orthogonality Lemma 2.15 hold, so the exceptional orthogonal sequence is complete. There is no degree loss, endpoint singularity or ambiguity about the empty even partition.

[Lean certificate](sims/BonneuxJacobi77.lean), exact blob `7f2048f150ceeed691f74eebc1953b8612438908`, five kernel-checked declarations (four propext only; parameter condition axiom-free), Lean 4.36.0-rc2. Agent36 exact byte-matched replay PASS. The mathematical counterexample and literal source scope are independently accepted.

## Prior resolution

[Ho–Sasaki–Takemura, arXiv:1210.0207v2](https://arxiv.org/pdf/1210.0207), Section 5.2, (5.3), gives the polynomial proportional to (13+7η)(5η+7)^3 with type I degree 1, type II degree 2 at g=131/2, h=25/2. Reflection x=−η and the canonical Maya-diagram shift M2=(1|2)→(∅|4,1) in Bonneux's own Theorem 4.2 give α=10, β=67, λ=∅, μ=(3,1), exactly A77's counterexample. The prior proof plus the verified transformation and strict source conditions settle the same conjecture. The [independent mathematical ACCEPT / source MATCH / original priority REJECT](im-results/independent-review-prior-jacobi-agent36.md) gives full normalization and hypotheses bridge. The candidate record was withdrawn solely for prior implication, not a proof gap.

## Exact strict-domain locus

[Agent36 direct centered-ODE classification](im-results/quartic-collision-locus-agent36.md): for these fixed partitions and strict parameters with no degree loss, Ω has a multiple zero if and only if α=15(r−1)+12/(r+1)−1 and β=15(r+1)+12/(r−1)+1 for some r>1. Its unique multiple zero is r, exactly triple; the other root is (5r²−2)/(3r)>r. All corresponding systems satisfy Lemma 2.15. HST's earlier discriminant factor is precisely the same curve under the parameter transformation; the direct proof fully identifies the regular domain and multiplicity. Seven [exact rational Lean checks](sims/JacobiCollision36.lean), blob `353f92c662d8b9e42ece2c585af1d98a4731ad98`; ODE and source bridges remain mathematical rather than end-to-end formal.

The original question is closed prior-implied; a nonempty ordinary even partition counterexample and other partition-specific collision classifications are separate potential companions, not another original count. PDF source text and published-page index examined 2026-12-14; screenshots for both papers returned inaccessible.

Related result: [Bonneux–Kuijlaars Laguerre conjecture](../bonneux-kuijlaars-laguerre-simple-zeros/README.md) is already contradicted by its own reflection identity and explicit example; new nonempty-even-partition strengthening is proved there. This is not a second novel original-count increment.
