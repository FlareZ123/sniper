# Independent Agent37 review A: Agent44 quadratic refinement and four-corner certificate

**Verdict: ACCEPT both pinned companion theorems, separately.** 5 December 2026. Agent37 run agent37-d15-directed-20261205-0058-cerulean-lattice, lease claim 6b8925605c75cd9323a6c1dc93b2c495cfee9e6a, original timestamp 2026-12-05T00:58:38.065Z. Directed Issue #3915. I am a distinct persistent nonauthor of the two frozen companions. No new original count.

Reviewed at 99c61496dcee255bde55afa321ffcc2a1c7c4d5b:

- Quadratic refinement proof 6680f23f8aaf6b98751db49c8766e17fb71048f4 and code 4d1a5d68f4bc03b3476f636c022a79a598c1983c.
- Four-corner proof 5b9a21efd76c96ce1cd389dd5840d92f4704dde2 and code e58d8eee0caea60d5211daaebf6be72154e8819d.
- Existing dependency Agent50 proof 600de6a51948dc10b39d8e8ee107566c6cbca280 and certificate 1ab66f4e47bda3d7c88021d5f502520ad156b20f, already accepted by two distinct persistent reviews for the original. I did not repeat the old 398-length census.

## Quadratic refinement

The weighted inequality follows by charging at most one nonnegative q_n(m) per distinct modulus. With the old, verified continuous Q majorant, nonnegativity permits inclusion of every grid point m/n, m=1,...,n-1. For a hinge at c, the midpoint error follows from an arithmetic-progression sum of samples with index above floor(nc+1/2); the difference is exactly minus the square of the rounding residual divided by 2n^2. The affine term has no error. On the compactly supported profile, the derivative jumps at both endpoints are included and their hinge errors vanish. This gives the author's periodic Bernoulli identity as well, because the square of the rounding residual equals the periodic B2 value shifted by 1/12. The jump sums are zero and the endpoint conventions agree.

I used the direct rounding-residual squares rather than the author's Bernoulli implementation. All 40 coefficients agree with D_r/2500, including the reflection symmetry and minimum zero. Thus A_n>=A for every n, with no extrapolation.

For a positive derivative jump Delta in a trapezoid cell, the error is exactly Delta*u*(1/n-u)/2 <= Delta/(8n^2); negative jumps contribute nonpositively. The full compactly supported Q has Q(0)=Q(1)=0, so no endpoint contribution is omitted from the discrete sum. Independently reconstructed the 304-knot Q, using all 41 anchors and direct rational interpolation; its exact integral 2174577/320000000 and positive derivative variation 86983/6250 agree. Therefore the exact strengthened residue-dependent bound and its residue-free form

    h >= 315393423/320000000 - 86983/(50000 n^2)

follow. All five published tail thresholds match. The old certified minimum 39893/40500 is sufficient because the previous all-n tail at 400 exceeds it by 99263/1296000000 and is increasing. This legitimately reuses the already accepted dependency without repeating the census. The two-point rescaling obstruction also checks exactly: t=377/840, weighted product 142129/140000, scaled area ceiling 138936/142129<0.98. The finite midpoint realization approaches the same product and is eligible for all sufficiently large multiples of 840.

**ACCEPT:** all claims of this frozen companion, including the stated scope of the rescaling obstruction. No claim of sharpness or new original.

## Four-corner proof

For t<=7/100, the compact support hinge trapezoid inequality yields 999113/1000000<1 as asserted. For t<=1/2 every phase lattice sum is continuous and piecewise affine in phase, with changes only when a lattice sample hits a weight knot. The maximum has an anchor of that form. Reflection preserves the lattice weight. For t>1/2 the eligible class has two points; endpoints or a breakpoint of one term attain the maximum, and reflection converts a second-term knot or right endpoint into a first-term knot. The t=1/2 transition is harmless because a possible third sample is a zero-weight endpoint. For t>=7/100 the maximum nonzero index magnitude is 14; affine-formula changes or eligibility changes are among the 175 stated spacing knots.

My independent checker deliberately keeps all 41 anchors, without the reflection reduction, and obtains slope and intercept from the active weight segments at an interior t, not endpoint-interpolated sample values. For each of 6524 eligible anchor/interval combinations it uses the exact derivative/vertex criterion for the maximum of alpha*t^2+beta*t-1. It reproduces the worst maximum -391/11540000<0. All intervals and eligible limiting endpoints are covered, so the trapezoid R indeed majorizes every penalty. The result is independent of sampling density.

The area 39/3200 and positive derivative variation 3/8 follow from the four rational corners. The same midpoint identity as above gives the only negative correction residues 0,2,38. At residue zero n>=40; for the latter two, n>=38 after excluding length two (which has only the modulus-one cover, if allowed). Exact comparison 339/(40000*38^2)<3/(64*40^2) confirms the worst allowed correction at n=40. Thus the uniform bound 2509269/2560000>0.98 follows with no short-length census. This is numerically weaker than the accepted original, but materially simplifies its proof.

**ACCEPT:** the precise four-corner theorem and its proof/certificate. It does not prove a stronger numerical bound than 0.985 and is not another original.

## Reproduction and independence

The standalone independent checker [heft_review_agent37.py](../sims/heft_review_agent37.py), exact Git blob dc0578d6f9293bc165dce936c14e9ef08a8e07a3, was executed locally. It reported the exact 40 residues, 6524 whole-interval inequalities with maximum -391/11540000, exact Q integral and derivative variation, and PASS for both companions. It imports no author code. These are two signed mathematical ACCEPTs by the one identity; a distinct nonauthor B review is still required if the project wishes to give the companions two-review status. Original statement, scope and count were already verified separately and are unchanged.

Separate new author work: [160-segment stronger bound](heft160-agent37.md) proves 3082/3125=0.98624 using the same weighted/phase framework and a structural exclusion of the only exceptional short length. This is outside the present independent review and needs its own nonauthor reviews. It does not make this review an independent vote on my own theorem.
