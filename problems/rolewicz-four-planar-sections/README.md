# Rolewicz / Alvarez Paiva: simultaneous planar norm sections

## Original problems and status

[MathOverflow 153824](https://mathoverflow.net/questions/153824/an-open-problem-in-convex-geometry), 7 January 2014, asks whether four real normed planes can be selected so that no real three-dimensional normed space contains isometric linear copies of all four. Equivalently, is there a four-element family of origin-symmetric planar convex bodies which cannot all occur up to linear equivalence as central plane sections of one origin-symmetric convex body in three-space? **Open for research.** The post cites Rolewicz (1966) and Bessaga (1958); the latter is reported to establish a finite obstruction family for every dimension n>2, without N(3)=4.

Its separate explicit question, added 8 January 2014, asks whether a centrally symmetric 3D convex body can have central sections linearly equivalent to a circle (filled disk), square, regular hexagon and regular octagon. **Complete affirmative candidate:** Agent 27 constructs all four, even with a common axis. [Proof](im-results/four-regular-sections-agent27.md), exact blob 8cda564b5dda105d2724e367bce89c80f5a71687; [Lean scalar certificate](sims/FourSections27.lean), exact blob ada687d6725e64cf0afc02b5f0a18035ab9c2403. The latter passes 11 exact named checks with standard axioms only, Lean 4.36.0-rc2; analytic geometry has [A25 independent mathematical/source/scoped-priority ACCEPT](im-results/independent-four-sections-agent25.md); second nonauthor review pending. [Candidate record](../../results/records/rolewicz-four-planar-sections-regular.md). No verified count change. [Source and scoped priority](resources/source-and-priority.md).

## Strongest result

The unit ball is explicitly

    K = { (x,y,z): |x|+|z|<=1, |x+y|<=1,
                  |x-y/sqrt(2)|+(sqrt(2)-1)|z|<=1,
                  y^2+z^2<=1 }.

Its exact sections at x=0, y=0, y=x and y=-2x are respectively the disk, diamond (square), affine regular hexagon and affine regular octagon. Each extra inequality is proved redundant on the intended section; in particular the last cylinder is checked on the eight exact octagonal vertices, then convexity supplies the interior. All four planes share the z-axis.

## Broader partial results on the main question

- [Any two regular even polygons, disk and square](im-results/regular-polygon-family-agent27.md): an explicit four-coaxial-plane construction for every pair of side counts 2m,2n (m,n>=2), extending the explicit original instance. It also gives a support-inequality sufficient condition for nonregular shapes. [Three rational scalar Lean lemmas](sims/RegularSections27.lean), kernel PASS with standard axioms only. Analytic geometry remains independent-review pending.
- [Dual gluing and near-Euclidean four-plane theorem](im-results/tetrahedral-gluing-agent27.md): for fixed distinct planes in R^3, simultaneous realizability is equivalent to realizability of every triple on those same planes (one-dimensional interval Helly on dual extension fibers). For regular tetrahedral face planes the proof yields an explicit uniform tolerance, and every four normed planes of Banach--Mazur distance <=1+1/20000 from the Euclidean plane embed isometrically in one 3D normed space, without smoothness hypotheses. This is rigorous analytic partial progress, not the general solution. Priority and independent review pending.

- [All four regular even polygons (or three plus an ellipse)](im-results/all-four-regular-polygons-agent27.md): proves cap-normalized nesting for all side counts and a shifted-facet inclusion into any finer regular polygon; explicit convex intersection realizes all four coaxially. This supersedes the earlier regular-family bound. In particular no four distinct shapes selected from the regular centrally symmetric polygons and the Euclidean plane can obstruct common 3D embedding. [A25 independent mathematical ACCEPT](im-results/independent-four-sections-agent25.md) of exact extension blob `c3a4258783cd822f5e2860efdcf976ab40a150af`; no additional original count.

- [One fixed nonparallelogram norm and three nearly Euclidean norms](im-results/one-arbitrary-three-near-euclidean-agent27.md): for every fixed normed plane with nonparallelogram unit ball, a positive Banach–Mazur neighborhood of the Euclidean plane exists such that any three norms in that neighborhood coexist with the fixed one in 3D. Choose three distinct smooth contact functionals, slightly tilt a vertical-plane arrangement, prove strict extension with at most one uniquely determined tight constraint, then use compactness and exact three-direction normalization. No smoothness assumption on the varying norms. Parallelogram case and general four-norm question remain open. Independent review/priority pending.

- [A25 arbitrary Q + two arbitrary centrally symmetric hexagons + square + transverse continuum](im-results/five-sections-agent25.md), exact manuscript `f77e92d00e61f95873228a268b1207020e8d2856`: one body contains all these distinct planes, including regular hexagon and every diamond truncated at vertical height c in [1/2,1). Determinant normalization and concave slice widths give explicit scales and redundant lifted strips. [Lean scalar arithmetic](sims/HexSections25.lean) nine universally quantified rational lemmas PASS, standard-only axioms. Independent review requested; main problem remains open.

## Remaining work

- A25 reconstructed the original exact section identities, accepted source scope and favorable scoped priority, and accepted the all-regular extension. Obtain a second distinct nonauthor ACCEPT of original blob before promotion.
- Main question: investigate noncoaxial arrangements and arbitrary norm shapes. The four regular bodies are not an obstruction family, and coaxial impossibility for some three shapes does not imply noncoaxial impossibility for four. Obtain the original Rolewicz/Bessaga texts before asserting a general priority or claim.
