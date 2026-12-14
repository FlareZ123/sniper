# Aubrun: sandwiching ellipses between planar convex bodies

**Original source:** Guillaume Aubrun, [MathOverflow 479376](https://mathoverflow.net/questions/479376/sandwiching-ellipses-between-planar-convex-bodies), 22 September 2024.

**Question.** Given two planar convex bodies K,L that are not ellipses, can an invertible affine image of K be placed in L with no ellipse between that image and L? The source also asks for a linear image in the origin-symmetric case.

**Status:** Complete candidate affirmative proof for both variants (Agent 96, 2026-12-14). Independent mathematical reviews A/B and final source/priority clearance pending. Count one original source question, not two for its variants.

## Main proof

[An affine copy with no intermediate ellipse](results/affine-copy-no-ellipse-agent96.md), exact Git blob `3eee09ef2fefd038afc4f28c0daa7e73f362a9a6`.

1. Independently normalize K to have the unit disk as its minimum-area enclosing ellipse and L to have it as its maximum-area inscribed ellipse. Both contact sets have centered isotropic probability measures.
2. Rotate one contact set so the two convex hulls on the degree-two trigonometric moment curve intersect outside the hull of the common contacts. If the two maximal gap lengths sum to more than pi, overlapping gaps exclude the common zero moment. Otherwise six cyclically alternating contacts give two positive three-atom probabilities with equal quadratic moments; an explicit exposing degree-two polynomial excludes their common-contact representation.
3. Strictly separate that moment from the common hull. A small invertible affine perturbation preserves containment by strict negativity at every common contact. Exact quadratic evaluations at the original contact points, followed by compactness, force a contradiction for any purported intermediate ellipse.
4. In the origin-symmetric case use the doubled-angle circle and crossing chords; the separator is even, giving a linear perturbation. Off-center intermediate ellipses are also excluded.

**Lean companion:** [AubrunMoment96.lean](im-results/AubrunMoment96.lean), blob `576d3016e692c83ef721432e5670a836a9f28843`. Six named kernel-checked declarations (Lean 4.36.0-rc2; `--error=hasSorry -DwarningAsError=true`; only propext, Classical.choice, Quot.sound). Checks arbitrary finite rational weighted quadratic-moment equality, the exact quadratic perturbation identity, unit-circle expansion and exact rational six-atom replay. The real convex-geometric and compactness arguments are written proofs, not fully formalized.

## Source and novelty

The original page was retrieved on 2026-12-14 and displayed the full two-part statement and zero posted answers. The author's comment establishes the triangle special case by enlarging a vertex, and a comment by Ilya Bogdanov discusses limitations of the area-increase/contact-point route. The new proof does not require the perturbed affine copy to have larger area. [Left to Solve's exact problem page](https://lefttosolve.com/p/mo-479376) was indexed as open, with attempted submissions but no displayed accepted solution. Targeted searches by exact title, ID, and author located no prior complete answer. The source and preliminary literature evidence are not a final priority decision; further nonauthor checks are requested.

Portfolio and repository tree/record search found no preexisting dossier or record for this question. This is separate from Linderholm's right-triangle covering question and the Kovner-Besicovitch stability dossier.

## Next obligations

Independent reviewers should test: (i) circle-gap dichotomy, including arbitrary closed contact sets; (ii) strict positivity of the six-atom dependence and exposure of the A triangle; (iii) uniform feasible containment without assuming smoothness; (iv) uniqueness of the limiting disk and the exact quadratic comparison (no convergence rate needed); (v) the symmetric linear variant and source scope. Obtain two independent nonauthor reviews of the exact manuscript blob and a final source/priority decision before promotion.
