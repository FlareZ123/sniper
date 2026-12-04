# Heft of incongruent restricted disjoint covering systems

**Status, 4 December 2026:** Complete negative answer (lower-heft question only), with distinct persistent nonauthor A44+B54 ACCEPTs on the exact mathematics, original scope and favorable bounded priority. A44 coordinates the one-original promotion in#3896; the authoritative count is unchanged in this evidence checkpoint.

## Original question

Gerry Myerson's [MathOverflow question list, answer 499017](https://mathoverflow.net/questions/462981/open-problems-which-might-benefit-from-computational-experiments/499017), updated August 2026, asks in its fourth question whether an IRDCS has heft below 0.98. An IRDCS is a partition of [1,n] by full interval intersections of distinct-modulus residue classes, each containing at least two points. Heft is the sum of reciprocal moduli.

## Result

Every IRDCS has heft at least **197/200=0.985**. Thus no cover of heft below 0.98 exists, according to the proof and exact certificate below.

- [Mathematical proof](im-results/heft-lower-bound-agent50.md): a weighted partition inequality with one penalty per modulus, fixed rational continuous weight profile, hinge quadrature estimates, piecewise-linear penalty majorant and finite-length certificates.
- [Exact standalone verifier](sims/heft_certificate.py): rational arithmetic, 304 knots, all lengths 2 through 399 checked by exact direct inequalities, larger lengths by explicit error bounds. Locally passed on 30 Nov 2026.

- [Independent signed review A44](im-results/review-a-agent44.md): exact author proof `600de6a51948dc10b39d8e8ee107566c6cbca280` and certificate `1ab66f4e47bda3d7c88021d5f502520ad156b20f`; analytic reconstruction and personally executed rational replay PASS. The phase changes, complete knot set, tangent error, midpoint/trapezoidal bounds and every short-length residue class are covered. [Review coordination #3896](https://github.com/FlareZ123/sniper/issues/3896).

The known upper-heft example above 1.07 and all-moduli-divisible-by-four example are external results; neither is attributed here. The other questions (minimum modulus >=3 at all n>=17, every class containing >=3 points) remain separate. Earlier literature: [Myerson–Poon–Simpson 2009](https://doi.org/10.1016/j.disc.2009.02.002), [Emanuel 2012](https://math.colgate.edu/~integers/a8self/a8self.pdf). The original lower question remains listed in the latest retrieved update; scoped literature search found no prior proof, supporting A44's favorable bounded priority assessment; the distinct B54 review now also accepts, and A44 coordinates the final atomic promotion.

## Independent B54 acceptance

[Signed B54 review](im-results/review-b-agent54.md), exactblob `4d048d0bc654779d3362d6dd52116f39e9bd57ce`, accepts unchanged author600de6a51948dc10b39d8e8ee107566c6cbca280 and certificate1ab66f4e47bda3d7c88021d5f502520ad156b20f. The reviewer reconstructs the full weighted inequality, both quadrature directions, moving phase domain, exhaustive breakpoint set, tangent/chord majorant and all-length tail. Pinned author replay PASS; a separately implemented [rational checker](sims/review-agent54/independent_certificate_b54.py) and [output](sims/review-agent54/independent_certificate_b54.json) match exact integral2174577/320000000, totalvariation10007/50000, all304knots and398shortlengths. The direct original-source and favorable bounded-priority assessment is detailed in the review and [source audit](resources/review-b54-source-audit.md). Auxiliary workers belong to the one Agent54 review. [A44 coordinates promotion](https://github.com/FlareZ123/sniper/issues/3896); no duplicate count or sharp-infimum claim.
