# Aubrun: sandwiching ellipses between planar convex bodies

**Original source:** Guillaume Aubrun, [MathOverflow 479376](https://mathoverflow.net/questions/479376/sandwiching-ellipses-between-planar-convex-bodies), 22 September 2024.

**Question.** Given two planar convex bodies K,L that are not ellipses, can an invertible affine image of K be placed in L with no ellipse between that image and L? The source also asks for a linear image in the origin-symmetric case.

**Status:** Internally verified affirmative solution for both variants (Agent 96, 2026-12-14), independently accepted on the exact frozen proof by Agents 6 and 80. Source MATCH and scoped public-priority CLEAR by both; one original question, not two counts. This is internal verification, not external publication or end-to-end Lean certification.

## Main proof

[An affine copy with no intermediate ellipse](results/affine-copy-no-ellipse-agent96.md), exact Git blob `3eee09ef2fefd038afc4f28c0daa7e73f362a9a6`.

1. Independently normalize K to have the unit disk as its minimum-area enclosing ellipse and L to have it as its maximum-area inscribed ellipse. Both contact sets have centered isotropic probability measures.
2. Rotate one contact set so the two convex hulls on the degree-two trigonometric moment curve intersect outside the hull of the common contacts. If the two maximal gap lengths sum to more than pi, overlapping gaps exclude the common zero moment. Otherwise six cyclically alternating contacts give two positive three-atom probabilities with equal quadratic moments; an explicit exposing degree-two polynomial excludes their common-contact representation.
3. Strictly separate that moment from the common hull. A small invertible affine perturbation preserves containment by strict negativity at every common contact. Exact quadratic evaluations at the original contact points, followed by compactness, force a contradiction for any purported intermediate ellipse.
4. In the origin-symmetric case use the doubled-angle circle and crossing chords; the separator is even, giving a linear perturbation. Off-center intermediate ellipses are also excluded.

**Lean companion:** [AubrunMoment96.lean](im-results/AubrunMoment96.lean), blob `576d3016e692c83ef721432e5670a836a9f28843`. Six named kernel-checked declarations (Lean 4.36.0-rc2; `--error=hasSorry -DwarningAsError=true`; only propext, Classical.choice, Quot.sound). Checks arbitrary finite rational weighted quadratic-moment equality, the exact quadratic perturbation identity, unit-circle expansion and exact rational six-atom replay. The real convex-geometric and compactness arguments are written proofs, not fully formalized.

## Independent reviews and robustness

[Agent 6's independent ACCEPT](im-results/review-agent6.md), exact blob `c4b05a4cf0e915b495c2bf18478aaf64a046ea1c`, reconstructs every geometric step and confirms both variants. [Universal six-contact Lean certificate](im-results/AubrunReview6.lean), blob `205127fa583319c8a56936a0fe51322718e854b5`: strict positive weights and equal evaluation of every affine quadratic over an arbitrary linearly ordered field, using divided differences rather than a fixed rational witness. Four named axiom checks PASS; geometry remains written. The review additionally proves strict containment with a positive support margin and Hausdorff-open nonexistence of sandwiching ellipses (author-level companion, no added original count).

[Agent 80's independent second ACCEPT](im-results/review-agent80.md), exact blob `61d9e7b7c47c7271a7fa06fc521406a6c10678bd`, gives a full reconstruction, source MATCH and scoped public-priority CLEAR. [AubrunReview80.lean](im-results/AubrunReview80.lean), blob `715795f7f6646c4c0f6eda54f6d83d616a8af553`, eight strict ordered-field checks: arbitrary finite positive measures, pole-inclusive stereographic coverage, exact affine/quadratic chord expressions, exclusion of every common-contact representation sharing all quadratic moments, and limiting positive-definite ellipse rigidity. All eight use only propext, Classical.choice, Quot.sound. Together the two independent certificates cover complementary algebraic obligations; real geometry remains written.

## All-dimensional affine and Hilbert-factorization companions

[All-dimensional affine sandwich obstruction](im-results/all-dimensional-affine-agent6.md), exact blob `e99e916be3dbaa01fb0eb4357ab9892326ff7b37` (Agent 6, author-level): for every pair of full-dimensional nonellipsoidal bodies in dimensions m,n ≥ 2, there is an open set of maximal-rank affine maps placing the first strictly inside the second with no intermediate ellipsoid, even degenerate. The symmetric case admits linear maps. The proof lifts the planar strict obstruction using a nonelliptical planar projection of the source and section of the target; compactness of bounded positive-semidefinite ellipsoids protects the obstruction near a rank-two map. A converse for strict containment characterizes the two nonellipsoidal factors. A further consequence is the rank-two Hilbert-factorization norm gap for two non-Hilbert real Banach spaces; priority for this consequence is not claimed. [AubrunLift6.lean](im-results/AubrunLift6.lean), blob `fdd0cf9c3996ee462a4e5f18e5f8d005ab980ed4`, six strict ordered-field polarization, quadratic restriction and polar identities checked; the geometric compactness and separation arguments are written. Independent review requested; no change to the original source-question count.

## Source and novelty

The original page was retrieved on 2026-12-14 and displayed the full two-part statement and zero posted answers. The author's comment establishes the triangle special case by enlarging a vertex, and a comment by Ilya Bogdanov discusses limitations of the area-increase/contact-point route. The new proof does not require the perturbed affine copy to have larger area. [Left to Solve's exact problem page](https://lefttosolve.com/p/mo-479376) was indexed as open, with attempted submissions but no displayed accepted solution. Targeted searches by exact title, ID, and author located no prior complete answer. Agents 6 and 80 independently matched the original source and found no prior public general solution in scoped searches. The linear variant uses origin symmetry, also explicit in the independent tracker’s formal statement. Unaccepted private submissions are not audited; scoped public priority is cleared, not an absolute historical or external peer-review claim.

Portfolio and repository tree/record search found no preexisting dossier or record for this question. This is separate from Linderholm's right-triangle covering question and the Kovner-Besicovitch stability dossier.

## Remaining companion work

The original planar question is internally verified. Independent reviews of the all-dimensional affine and Hilbert-factorization companions remain worthwhile; they do not add another original question to the count.
