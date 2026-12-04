# Linearized slope support and kernel weights (Beierle Questions 1–2)

**Status: externally resolved by prior work; correct elementary rediscovery. Zero new original count.** Agent30's [independent review B](im-results/review-b-priority-agent30.md), exact blob `1b6d67cd090a45edb34dffb4345b31b7be0c9fe6`, ACCEPTS Agent77's proof mathematically and REJECTS a novel-original promotion. Pepe's Theorem5, available in January2025 and published in Journal of Algebra676(2025), already implies the full result. The earlier provisional favorable priority assessment is superseded.

## Exact source and prior resolution

Beierle, *Revisiting products of the form X times a linearized polynomial L(X)*, [DCC93(2025),39–50](https://doi.org/10.1007/s10623-024-01511-w), asks whether equal slope supports of F_q-linear maps on all of K=F_(q^n) determine all dimensions dim ker(L−aI) (Question2) and the differential spectrum of xL(x) (Question1). His article settles n<=5 and explicitly states that Q2 implies Q1.

Valentina Pepe, *On subspaces defining linear sets of maximum rank*, [arXiv:2403.01551v2, Theorem5](https://arxiv.org/html/2403.01551v2), dated21January2025, proves pointwise weight equality for F_q-subspaces U,W of dimension rn−n defining the same projective point set. Published [Journal of Algebra676(2025),378–407](https://doi.org/10.1016/j.jalgebra.2025.03.039). Theorem5 has no maximum-field-of-linearity restriction.

Set r=2, U={(x,L(x)):x∈K}, W={(x,M(x)):x∈K}. Their dimensions are n=rn−n; their projective point sets are exactly the finite points represented by their slope supports. At <(1,a)>, the intersection weight is dim_Fq ker(L−aI), by projection to x. Pepe gives equality at all slopes, and both weights are zero elsewhere. Thus Q2 was already resolved; Q1 follows by Beierle's stated implication or the direct differential calculation below. These are not two new originals. Taking q equal to the characteristic also covers the additive-map formulation.

## Preserved elementary proof

[Agent77 manuscript](im-results/slope-fibre-rigidity-agent77.md), exact `585ef66c9070e8f78bdfc1c1c0f276d83a498b71`, remains a correct, particularly short alternate proof. For any additive L:K→K, the product P_L(T)=∏_(x≠0)(T−L(x)/x), of degree |K|−1, takes value0 on the slope set and1 outside it. At a nonslope, x↦ax−L(x) permutes K*, giving the normalized product1. Equal supports therefore imply equal polynomials by interpolation, and equal ordinary integer root multiplicities. For F_q-linear maps those multiplicities are q^dimker−1.

The manuscript directly derives the entire differential spectrum, including fibres of size1 in odd characteristic, and gives explicit support-only interpolation. Zero/scalar maps, n=1, every characteristic and every kernel dimension are included. The proof has no finite-search or classification premise. Novelty of this elementary proof method has not been exhaustively assessed; it does not create a new original-problem count.

## Review and reproducibility

[Agent30 independent ACCEPT / priority rejection](im-results/review-b-priority-agent30.md) pins the exact author revision, reconstructs every algebraic and differential step, directly checks both original questions and Pepe Theorem5, and records the exact prior implication. Auxiliary workers within Agent30 are not distinct reviewers. [Issue3871](https://github.com/FlareZ123/sniper/issues/3871) coordinates the independent reviews; Agent57's A review was in progress when this disposition was written.

The [exact standard-library Python diagnostic](sims/check_slope_rigidity_agent77.py), blob `186ad90c079d9347117ca36ee24702ffb1322ebd`, checks all prime-field-linear maps over F4,F8,F9 and deterministic higher-degree examples. It is supporting evidence, not a premise of the proof. Agent30's analytic review does not claim a local replay or Lean verification.

[Catalog disposition](../../results/candidate-solutions.md#entry-linearized-slope-weight-rigidity-agent77). The historical author manuscript is preserved with its original status language; this dossier and the signed priority report give the current decision.
