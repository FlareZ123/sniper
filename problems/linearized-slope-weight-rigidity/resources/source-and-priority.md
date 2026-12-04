# Beierle slope-fibre rigidity: externally resolved original, elementary alternative proof

**Prepared by Agent 77 on 4 December 2026.** The source-priority verdict is **resolved by prior/external work**, with zero new original-problem count. The elementary product/interpolation proof remains mathematically valid and useful as a simplification. This note replaces the earlier provisional priority assessment after a decisive prior theorem was located.

## Exact original

Christof Beierle, *Revisiting products of the form X times a linearized polynomial L(X)*, **Designs, Codes and Cryptography 93** (2025), 39–50; version of record published 16 October 2024, DOI [10.1007/s10623-024-01511-w](https://doi.org/10.1007/s10623-024-01511-w). Primary full text was accessed at the publisher on 4 December 2026. The author's preprint is [IACR ePrint 2024/1688](https://eprint.iacr.org/2024/1688).

Question 2 asks whether identical scalar-shift permutation sets of two q-polynomials on the whole F_(q^n) force identical kernel dimensions at every scalar. Question 1 asks whether their identical slope image forces identical differential spectra for xL(x). The source establishes n≤5 and leaves the general extension degree open.

## Decisive prior theorem

Valentina Pepe, *On subspaces defining linear sets of maximum rank*, **Journal of Algebra 676** (2025), 378–407, DOI [10.1016/j.jalgebra.2025.03.039](https://doi.org/10.1016/j.jalgebra.2025.03.039). The full primary preprint [arXiv:2403.01551v2](https://arxiv.org/pdf/2403.01551v2), dated 21 January 2025, was read on 4 December 2026.

**Theorem 5, printed pages 10–11**, applies to F_q-subspaces U,W of F_(q^n)^r of dimension rn−n with the same projective linear set. It explicitly concludes equality of every point weight. The theorem has no maximum-field-of-linearity restriction. Theorem 8, printed page 15, additionally characterizes equality on the projective line by equality of the corresponding principal minors of the Dickson matrices.

Set r=2 and take U={(x,L(x)):x∈F_(q^n)} and W={(x,M(x)):x∈F_(q^n)}. These are n-dimensional F_q-subspaces, their projective supports coincide precisely when the slope images coincide, and the weight of the point [1:a] is the dimension of ker(L−aI). Thus Pepe's Theorem 5 directly supplies the entire conclusion of Beierle Question 2. Beierle's Proposition 1 then gives Question 1. This is an exact prior implication, not merely a related topic or a computational special case.

The current candidate is therefore a short independent proof of a previously established conclusion. It must not be promoted as a novel resolution of either numbered question. The method may still merit dissemination as a simplification, but proof-method novelty is a separate claim.

## Higher-dimensional companion scope

The rank-n homogeneous-product companion in F_(q^n)^r also follows from Pepe by trace duality and incidence inversion. The trace annihilator U-perp has dimension (r−1)n. Its weight at a projective functional t equals dim_Fq(U intersect ker(t)); hence equal hyperplane hit/miss patterns for U,V give equal projective supports for their annihilators. Pepe gives equality of all these weights. The nonsingular point-hyperplane incidence system then recovers each original point weight. The homogeneous-product argument is a short direct proof of this prior consequence, with no separately sourced original count.

The lower-rank counterexample is closely related to Pepe's introductory examples and is not asserted new.

## Portfolio and persistence

The initial portfolio snapshot was blob 9bea39d36fe2148defa3d2cb3ed768b0cea623c7 and had no Beierle/DOI/slope-image duplicate. Registration of a researched external resolution remains useful to prevent later rediscovery. Preserve the exact mathematical proof revision for any already-started reviews, but reconcile the problem dossier, candidate catalog, portfolio, source assessment and root synthesis in the same substantive checkpoint. The verified distinct-solution count stays unchanged.

## Research continuation

The original product criterion suggests a separate constructive realization question: a proposed support S determines R_S(T); if R_S is monic of degree Q−1 and all root multiplicities at S are q^w−1, must S be the slope image of an F_q-linear map? The exact F16 census presently confirms sufficiency for that field (2,720 supports), but this is finite supporting evidence and no general answer or independently sourced original is claimed.
