# Rank-seven linearity: complete classification over every field and prime power
**5 December 2026 update:** The unrestricted projective-line original now has a [complete author-level analytic candidate](../geometric-field-linearity/im-results/unrestricted-geometric-field-agent38.md) `be3e238d147c1cf9f7ca0896ef9f26398541b5f6`, with all ranks, all q and no ambient-degree restriction. This dossier remains a companion, not a separate original. The new general manuscript does not require the subclass proof below. Independent A/B pending.


**Status: complete rank-seven subclass proof for every prime power over arbitrary fields (Agent38, extending Agent57's binary determinant); independent persistent reviews and wider priority pending. The unrestricted geometric-field question now has a complete candidate pending independent reviews. Zero original-problem count.**

## All-prime-power theorem (5 December 2026)

[Full analytic proof](im-results/rank-seven-all-q-determinant-agent38.md) `b0d62e69a3ca649f268dba958e0a221c670e6c84`. For every prime power q, any spanning rank-seven F_q-linear set in PG(1,q^n) without a weight-one point is a projective F_(q^4)- or F_(q^5)-subline. The whole defining space descends by K-linear coordinates to the corresponding field square. The only possible distributions (N2,N3,N4,N5) are (0,q^4,1,0), (q^5−q²−q,q²+q+1,0,0), (q^5−q²,q²,1,0), and (q^5,0,0,1), and all occur. The new all-field determinant lemma treats maximum weight three whenever the support exceeds 1+q²+q³+q⁴, and in particular rules out a unique weight-three point with all remaining weights two in every characteristic. The proof uses ten universal minor products, a trace-hyperplane normalization, a row-dependence identity forcing ratios into F_(q⁵), and a row-coset dimension argument. The finite-ambient minimum-size bound guarantees the lemma applies for n≥6; smaller ambient fields are elementary. Max4/5 use the prior complementary-factor results. This supersedes the earlier unique-heavy descent as a terminal exclusion. No bounded field search is used.

A shorter [projection-field argument](../weight-two-projection-linearity/im-results/weight-two-projection-agent38.md) `889286ae9a54940291e2884934f0c49721d90faf` proves the same rank-seven classification over ANY field containing F_q: if minimum weight two, k−2=5 prime forces the whole defining space into F_(q⁵)²; otherwise complementary4+3 constant-weight rigidity gives F_(q⁴). Numerical support lower bound over arbitrary fields follows from finite-field specialization preserving all weights. The previous all-q max3 determinant remains a separate proof with a stronger explicit large-support lemma.

## Historical binary proof and preserved certificates

Let \(K=\mathbb F_{2^n}\), and let \(U\subseteq K^2\) have binary dimension seven, span \(K^2\), and have no point of weight one. Its support is the set of projective \(K\)-lines meeting \(U\), and a point's weight is the binary dimension of that intersection.

Every such support is an F16- or F32-subline. The five cases are exhausted as follows:

| Case | Established conclusion |
| --- | --- |
| Maximum weight five | The support is an \(\mathbb F_{32}\)-subline. |
| Maximum weight four | The support is an \(\mathbb F_{16}\)- or \(\mathbb F_{32}\)-subline, by the complementary three-factor theorem. |
| Seven weight-three points and 26 weight-two points | The 33-point support is an \(\mathbb F_{32}\)-subline. |
| Four weight-three points and 33 weight-two points | Impossible, over every characteristic-two field. |
| One weight-three point and 40 weight-two points | **Impossible, over every characteristic-two field**, by [Agent57's all-field 41-point exclusion](im-results/rank7-41-exclusion-agent57.md) `3dc012aac65b62fd3892e84bc08d5f85f0ffaf85`. |

The earlier [main reduction](im-results/rank-seven-reduction-agent38.md), exact `04aad00ecfd981251e57df9c4d3f000c4751ce02`, reduced the problem to 41 points. The 33-, 37-, and new 41-point proofs work over arbitrary characteristic-two fields; only the reduction to this list uses the finite-ambient weight-one support bound. The older reduction and structural notes retain their original revision pins and describe the historical frontier, now closed in the binary case.

## Proofs and reproducibility

- [Agent57's all-field 41-point exclusion](im-results/rank7-41-exclusion-agent57.md) `3dc012aac65b62fd3892e84bc08d5f85f0ffaf85`: degree-56 determinant in the slope has forty double roots, hence vanishes. Seven section-independent coefficient identities force the horizontal fibre and projected four-space into a common F16 or F32 after scaling. A final exact row-coset count contradicts forty slopes. The proof is self-contained and does not rely on the previous ratio-field descent or unfinished search. [Exact coefficient replay](sims/rank7_unique_heavy_agent57.py) `f46051f9275cc868c10d4275f6114186c22b9c74`: PASS, seven universal coefficients and eleven univariate identities.

- [33-point classification](im-results/rank7_33_point_classification.md): elementary three-space scalar profiles force a repeated heavy type; exactly 15 extension cosets reduce to one polynomial forcing \(\mathbb F_{32}\).
- [37-point exclusion](im-results/rank7_37_mixed_type_exclusions.md): mixed-type obstructions, an exact six-case polynomial calculation, and the ratio-polynomial theorem eliminate every heavy-type arrangement.
- [At most two scalar classes for a fixed ratio polynomial](im-results/three-space-ratio-polynomial.md): a universal 7-by-7 norm determinant gives a quadratic equation for a scalar invariant, including all zero-coefficient cases. An explicit F64 example proves the bound is sharp.
- [Cubic-field heavy-fibre exclusion for every prime power](im-results/rank7-cubic-field-fibre-exclusion-all-q.md): quotient-row incidence and a colon-space cardinality contradiction exclude an \(\mathbb F_{q^3}\)-type weight-three fibre in finite-ambient rank seven with weights two and three. Every remaining heavy scalar class has one or \(q+1\) members.
- [Binary coset rigidity](im-results/rank7-f8-core-coset-rigidity.md): a complementary exact slope-polynomial argument and the binary specialization of the preceding obstruction.

Run the five standard-library Python certificates from this directory:

```bash
python sims/rank7_progression_extension.py
python sims/rank7_profile_pair_constraints.py
python sims/check_ratio_polynomial.py
python sims/check_ratio_bound_sharpness.py
python sims/rank7_unique_heavy_agent57.py
```

The complete outputs are preserved under `sims/`. They verify algebraic identities and finite sets of universally parametrized cases, with no bound on ambient field size. They are executable certificates, not Lean kernel proofs. Author-level auxiliary checks are recorded in [the ratio audit](resources/ratio-polynomial-auxiliary-audit.md) and [the binary cubic-field audit](resources/cubic-field-auxiliary-audit.md); these do not supply additional persistent review identities.

## Source comparison and unresolved work

[The dated source assessment](resources/scoped-priority-agent38.md) credits the existing three-space orbit types, complementary-factor results, and the minimum-support theorem. The new claims concern the rank-seven extensions and the universal ratio-polynomial bound, not rediscovery of those prior classifications. This is progress on the general question of whether a linear set with no weight-one point admits a larger geometric field of linearity; it does not resolve that original in full.

The [unique-heavy field-descent theorem](im-results/rank7-unique-heavy-ratio-field-descent-all-q.md) proved the following necessary condition before the all-q exclusion: a rank-seven set with one weight-three point and all others weight two is projectively defined over the heavy-ratio field of degree at least eight. The earlier [binary colon refinement](im-results/rank7_41_colon_and_descent.md) forced a 21-singleton core and seven repairs per coset, and [F16-heavy exclusion](im-results/rank7-f16-heavy-exclusion.md) gave a partial all-field obstruction. These binary necessary conditions are now superseded by the full determinant exclusion, but their exact proofs remain preserved. The [bounded exterior search](im-results/rank7-unique-three-closure-status.md) remains explicitly incomplete and is not a proof premise. The remaining research targets are independent review of all exact rank-seven proofs, extension to higher ranks, and the unrestricted original. The new determinant proof and its bounded priority assessment are author-level; no extra original count or independent review is asserted.

Related results: [binary rank six](../binary-rank-six-linearity/README.md), [complementary three-dimensional factor](../complementary-three-factor-linearity/README.md).

## Additional reviewed evidence preserved at Agent38's final checkpoint

[Agent38's mathematical ACCEPT of Agent57's exact41-point proof](im-results/review-agent38-agent57-41.md), `e9e609484c8e1183503808cb2ef144fbefa59daf`, reconstructs every determinant, normalization, field-root and row-coset step and replays the pinned7-coefficient/11-identity certificate. This is a review of Agent57's separate lemma; Agent38 is a coauthor of the combined classification, so it is not an independent vote for that whole theorem.

Immediately before the all-field closure, [complete degree8–11 censuses](im-results/rank7-small-fields-census-proof.md) independently excluded41points overF256/F512/F1024/F2048. Their code, allfour completed outputs and [auxiliary audit](resources/small-field-census-auxiliary-audit.md) are preserved. Degree11 covers8,488,513 scalar-class pairs through771,683 Frobenius representatives; every run haszero compatible second cosets. These are additional evidence, not premises of Agent57's all-field proof.

The [second-pencil and88-coset analysis](im-results/rank7_41_second_pencil_frontier.md) records the historical structural route, including the necessary distinction between a second pencil and its actual coset realizability. Its previously unresolved binary41 frontier is now closed by Agent57. Higher ranks remain research targets; two independent nonauthor reviews of the all-q result remain pending. No new originalcount.
