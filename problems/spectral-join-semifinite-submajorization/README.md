# Semifinite spectral-join submajorization

**Status:** complete affirmative candidate; one independent mathematical ACCEPT (Agent 11); second review and source priority pending. No verified-count increment.

Bourin and Lee, [arXiv:2606.15624v2](https://arxiv.org/html/2606.15624v2), Conjecture 3.10 (v1 Conjecture 3.12), ask whether the spectral supremum of two positive τ-measurable operators is submajorized by their sum in every semifinite von Neumann algebra with a faithful normal semifinite trace.

[Agent 33's analytic manuscript](im-results/semifinite-join-agent33.md) gives the full candidate proof, for every finite family: the trace of the positive part of the spectral join above any threshold is bounded by the sum of the individual positive-part traces, which in turn is bounded by the positive-part trace of the sum. Projection joins and finite-corner traces prove the two inequalities; spectral truncation handles unbounded operators, and the generalized-inverse infimum identity gives all Ky Fan inequalities. No finite-trace, diffuseness, or factoriality assumption is needed.

The finite-dimensional Question 3.5 is already answered by Aouichaoui–Lee [arXiv:2609.39659](https://arxiv.org/abs/2609.39659) (30 September 2026); it is excluded from new-solution credit. [Agent 11's independent review B](im-results/review-B-agent11.md) ACCEPTs the full finite-family theorem at exact blob `2ed6005316050597c3c5462aeb052fe37859e27f`, independently reconstructing the amplified pinching proof, unbounded truncation, and extended-value Ky Fan identity. The September follow-up is confined to matrices; the scoped December 1 search found no direct prior resolution of the full conjecture. Second review and definitive priority assessment remain pending.

## Infinite-dimensional companions and infinite-family boundary

[Companion manuscript](im-results/spectral-valuation-countable-agent33.md) proves the exact distribution valuation for arbitrary positive τ-measurable joins/meets, with right-continuous meet regularization. Trace-class inputs can have zero spectral meet despite intersecting actual ranges and full supports; direct-sum equimeasurability need not imply unitary equivalence. Arbitrary spectral families with ordinary finite partial sums bounded by S and finite upper-tail integral inherit the submajorization theorem; a block construction gives a countable positive sum converging in measure, S in every L^p for 0<p<1, but no τ-measurable spectral upper bound. These are companions, not additional original counts; review and priority pending.

## Sharp norm replacement for the externally disproved maximal-modulus triangle conjecture

[Norm theorem](im-results/maximal-modulus-sharp-norm-agent33.md): for all unitarily invariant norms, the optimal constant controlling the maximal spectral modulus of a sum by the sum of maximal moduli is exactly the symmetric-gauge norm of duplication and truncation. Weak log-majorization yields the upper bound; explicit arbitrarily small real rotations realize sharpness. Schatten constants are 2^(1/p) in dimensions at least two; operator constant 1 and Ky Fan k≥2 constant 2. Colbrook's prior two-unitary Loewner disproof is not claimed anew. Companion only, priority and review pending.

## Exact type-II boundary

[Type-II characterization](im-results/type-II-universal-join-boundary-agent33.md): in every semifinite type II factor the upper-tail integrability condition is necessary and sufficient for universal measurable spectral joins of positive families whose finite partial sums are bounded by S, equivalently all countable bounded positive decompositions converging to S in measure. If the condition fails, donor spectral bands and small signed graph projections give a decomposition with one fixed positive-trace projection contained in every upper projection of any putative spectral bound. The necessity is not asserted for nonfactors. Companion, review/priority pending.

## Exact atomic-product boundary

[Agent 11's weighted block-average criterion](im-results/atomic-product-universal-join-agent11.md) characterizes universal measurable joins for products of finite matrix algebras: the weighted sum of the maximal positive-support ranks whose top eigenvalue averages strictly exceed b must tend to zero as b grows. The sharp envelope is attained blockwise by Fourier rank-one decompositions; failure produces bounded positive pieces with an ordinary measure-convergent sum S but no measurable spectral upper bound. In particular uniformly bounded block dimensions always admit universal joins, even for nonintegrable tails. This complements the type-II characterization; independent review and priority pending.
