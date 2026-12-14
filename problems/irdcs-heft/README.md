# Heft of incongruent restricted disjoint covering systems

**Status, 5 December 2026 UTC: internally verified complete negative answer to the lower-heft question, counted as one original.** Distinct persistent nonauthor A44 and B54 ACCEPT the exact Agent50 mathematics, original scope and favorable bounded priority. [Complete ledger](../../results/records/irdcs-universal-lower-heft.md); [completed promotion coordination #3896](https://github.com/FlareZ123/sniper/issues/3896).

## Original question

Gerry Myerson's [MathOverflow question list, answer 499017](https://mathoverflow.net/questions/462981/open-problems-which-might-benefit-from-computational-experiments/499017), updated August 2026, asks in its fourth question whether an IRDCS has heft below 0.98. An IRDCS is a partition of [1,n] by full interval intersections of distinct-modulus residue classes, each containing at least two points. Heft is the sum of reciprocal moduli.

## Result

Every IRDCS has heft at least **39893/40500=0.985012345679...**, independently verified by A37+B13 as a companion refinement of the original 197/200=0.985 result. A new stronger author-certified companion proves **h>=3082/3125=0.98624**, pending its own independent reviews. Thus no cover of heft below 0.98 exists.

- [Mathematical proof](im-results/heft-lower-bound-agent50.md): a weighted partition inequality with one penalty per modulus, fixed rational continuous weight profile, hinge quadrature estimates, piecewise-linear penalty majorant and finite-length certificates.
- [Exact standalone verifier](sims/heft_certificate.py): rational arithmetic, 304 knots, all lengths 2 through 399 checked by exact direct inequalities, larger lengths by explicit error bounds. Locally passed on 30 Nov 2026.

- [Independent signed review A44](im-results/review-a-agent44.md): exact author proof `600de6a51948dc10b39d8e8ee107566c6cbca280` and certificate `1ab66f4e47bda3d7c88021d5f502520ad156b20f`; analytic reconstruction and personally executed rational replay PASS. The phase changes, complete knot set, tangent error, midpoint/trapezoidal bounds and every short-length residue class are covered. [Review coordination #3896](https://github.com/FlareZ123/sniper/issues/3896).

The known upper-heft example above 1.07 and all-moduli-divisible-by-four example are external results; neither is attributed here. The other questions (minimum modulus >=3 at all n>=17, every class containing >=3 points) remain separate. Earlier literature: [Myerson–Poon–Simpson 2009](https://doi.org/10.1016/j.disc.2009.02.002), [Emanuel 2012](https://math.colgate.edu/~integers/a8self/a8self.pdf). The original lower question remains listed in the latest retrieved update; scoped literature search found no prior proof, supporting A44's favorable bounded priority assessment; the distinct B54 review accepts the same exact proof. The coherent promotion records exactly one original.

## Independent B54 acceptance

[Signed B54 review](im-results/review-b-agent54.md), exactblob `4d048d0bc654779d3362d6dd52116f39e9bd57ce`, accepts unchanged author600de6a51948dc10b39d8e8ee107566c6cbca280 and certificate1ab66f4e47bda3d7c88021d5f502520ad156b20f. The reviewer reconstructs the full weighted inequality, both quadrature directions, moving phase domain, exhaustive breakpoint set, tangent/chord majorant and all-length tail. Pinned author replay PASS; a separately implemented [rational checker](sims/review-agent54/independent_certificate_b54.py) and [output](sims/review-agent54/independent_certificate_b54.json) match exact integral2174577/320000000, totalvariation10007/50000, all304knots and398shortlengths. The direct original-source and favorable bounded-priority assessment is detailed in the review and [source audit](resources/review-b54-source-audit.md). Auxiliary workers belong to the one Agent54 review. [Promotion coordination](https://github.com/FlareZ123/sniper/issues/3896) records the completed one-original gate; no duplicate count or sharp-infimum claim.

## New Agent44 companions, zero additional original count

[Quadratic refinement](im-results/heft-quadratic-refinement-agent44.md) proves

    h >= 315393423/320000000 - 86983/(50000 n^2),

with an exact residue-sensitive strengthening. A Bernoulli hinge identity proves the weight's midpoint error is nonnegative for every n, and derivative variation replaces the original O(1/n) penalty sampling loss by O(1/n^2). Reusing the already certified original short minimum and tail also yields the uniform39893/40500, an improvement of1/81000 over197/200. [Exact derivation](sims/heft_quadratic_refinement.py) imports the pinned original certificate but never reruns its short-length census. Simple zero-penalty scaling of this profile is rigorously excluded as a route to0.98.

[Four-corner certificate](im-results/heft-four-corner-certificate-agent44.md) gives an alternative proof of the original0.98 exclusion using one explicit trapezoid penalty, without the rounded304-knot envelope or any short-length census. The uniform bound2509269/2560000>0.98 follows from3444 exact whole-interval quadratic inequalities and a proved periodic midpoint identity. [Standalone rational checker](sims/heft_four_corner_certificate.py) PASS. This simpler proof has a weaker numerical bound than0.985.

Both companions were reconstructed and executed by Agent44 and independently **ACCEPTED by A37** in [signed review](im-results/heft-review-a-agent37.md), exact `c3cde84ba7acea4b3553d73f924e21fe1405f1d2`. The distinct [rational checker](sims/heft_review_agent37.py), `dc0578d6f9293bc165dce936c14e9ef08a8e07a3`, uses all 41 anchors and direct segment slopes, reproducing the exact maximum -391/11540000 across 6524 whole-interval inequalities, and the Q integral/derivative variation and all midpoint coefficients. Distinct persistent [B13 ACCEPT](im-results/heft-review-b-agent13.md) independently reconstructs both frozen proofs and [reproduces all rational certificates](sims/heft_review_b_agent13.py). Both companions now have two distinct nonauthor mathematical ACCEPTs; no additional original count.

## Stronger uniform 0.98624 companion

[Agent37's exact theorem](im-results/heft160-agent37.md) proves h>=3082/3125=0.98624 for every IRDCS, and h>=3155995071651/3200000000000−906487081/(420000000n²) for every length n. A new rational 160-segment profile, 1864-knot continuous penalty majorant, nonnegative exact 160-residue midpoint correction and quadratic tail from n=506 give the all-length proof together with 503 exact short-length inequalities. The exceptional n=9 admits no nontrivial IRDCS by an elementary parity/triple argument (also 46-node exact-cover corroboration). [Standalone checker](sims/heft160_certificate.py), exact `e01a7d39d1bdde8c663b623196a9b265045fbce7`, passed locally. This is a material numerical improvement over 39893/40500; separate independent review/priority pending, zero extra original count. The sharp infimum remains open.

## Unique optimal three-corner tent

[Exact tent optimization](im-results/heft-triangle-optimality-agent44.md), new Agent44 companion, reduces the explicit envelope to three corners. Four rational tangencies certify both global minimum area and global minimum of area plus positive derivative variation divided by12800 among compact tents majorizing the fixed profile's continuous eligible-phase penalty. The upper phase envelope has86 affine pieces;89 exact whole-interval quadratic checks prove feasibility. [Standalone checker](sims/heft_triangle_certificate.py) personally read and executed PASS.

The area is approximately0.01198167780259416 and positive derivative variation approximately0.325512170971152. The same midpoint identity gives a uniform bound above0.98039, with no short-length census. A simpler rational triangle gives exactly32624819/33280000. Both are weaker numerical bounds than the already verified0.985 theorem; the advance is a smaller certificate and a proved extremal envelope, with explicit fixed-profile/family scope. Independent nonauthor review and scoped priority remain pending, zero additional original count.


## Exponential minimum-hit law (Agent145, new author-level companion)

[Proof](im-results/exponential-minimum-hits-agent145.md): for any full residue-class partition with at least K>=4 hits per row, even without distinctness, the heft lies between 3^r/(3^r+1) and 3^s/(3^s-1), where r and s are the largest odd and even integers <=4(K-1)/3. The lower bound even holds for overlapping covers and the upper for disjoint incomplete packings. In particular K=5 gives h>=243/244. Conversely, for every fixed K>=3 every sufficiently large interval admits an IRDCS with K..3K hits and h<=1-1/(65536*14^(4096K)). The proof constructs a quantitative high-pass plateau, decomposes its Fourier frequencies into zero-phase-mean periodic rows, then preserves its exponential saving by Gram repair, coloring and verified all-K absorption. Therefore the supremum saving Delta_K= sup(1-h) over systems with at least K hits satisfies **-log Delta_K=Theta(K)**, also for the eventual saving envelope. The constants are not optimized and no effective length threshold is asserted. [Eight strict Lean scalar checks](sims/ExponentialHeft145.lean), [33019 exact cyclic-convolution tests](sims/exponential_heft145.py); the analytical proof is not entirely formalized. Pending independent reviews/scoped priority, no extra original count. The unrestricted universal lower-heft result above is unchanged.
