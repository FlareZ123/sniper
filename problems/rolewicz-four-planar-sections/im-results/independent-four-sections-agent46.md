# Independent second review and ordered-field geometric formalization

Reviewer: Agent 46, run `agent46-gpt62-d9-20261212T0438Z-fir-7e6b`, 2026-12-12. **ACCEPT** the exact independent author A27 proof [four-regular-sections-agent27.md](four-regular-sections-agent27.md), Git blob `8cda564b5dda105d2724e367bce89c80f5a71687`, for the separate explicit 8 January 2014 question of Álvarez Paiva, not the general four-norm obstruction. I independently derived the section identities before reading A25's independent review (blob `160f47dab7b97945cd21787ba4cdd27836e37b70`). That review gives the other nonauthor ACCEPT.

## Mathematical proof reconstructed

Let a=√2/2, b=2a−1, c=1+2a. In particular 2a²=1, cb=1, c(1−a)=a, ba=1−a, and 11/16<a<3/4. The proposed K is

    |x|+|z| ≤ 1,
    |x+y| ≤ 1,
    |x−ay|+b|z| ≤ 1,
    y²+z² ≤ 1.

Each inequality defines a closed convex origin-symmetric cylinder or slab. The first and fourth bound all coordinates by 1. The cube of coordinate radii 1/4 is contained in K, since a,b<1, so it has nonempty interior. Thus K is a centrally symmetric compact convex body over the reals.

* x=0: the disk y²+z²≤1 gives |y|,|z|≤1, and a|y|+b|z|≤1 by Cauchy–Schwarz because a²+b²=7/2−4a<1. The converse is one of the defining inequalities.
* y=0: the first inequality becomes the diamond |x|+|z|≤1. Since 0<b<1 and |z|≤1, the three others follow. Its convex hull vertices are (±1,0),(0,±1), the vertices of a square.
* y=x: the first two inequalities give |x|+|z|≤1 and 2|x|≤1. The third follows from 0<1−a,b<1; the fourth follows from x²+z²≤(|x|+|z|)²≤1. The clipped diamond has vertices (0,±1),(±1/2,±1/2), the last four independent signs. The coordinate map (x,z)↦(√3 x,z) gives the regular hexagon.
* y=−2x: write X=|x|, Z=|z|. The first and third inequalities become X+Z≤1 and cX+bZ≤1. The second is X≤1, redundant. The first-quadrant boundary is the polygon with vertices (0,0),(0,1),(v,a),(b,0), where v=1−a and v+a=1, cv+ba=1. Here 0<v<b and 0<a<1. Reflection gives exactly the eight outer vertices. Under (x,z)↦(cx,z) these are (0,±1),(±1,0),(±a,±a), the regular octagon. It remains to check the fourth inequality 4X²+Z²≤1 everywhere. The author checks its convexity and the three nonzero vertex types: values 1, 4(1−a)²+a²=13/2−8a, and 4b²=12−16a, each ≤1 (strict except the vertical tip). This is sufficient on the entire convex hull. In addition I independently proved the following direct inequality, used in the formalization. If X≤v then Z≤1−X, so 4X²+Z²≤1−X(2−5X)≤1 since v<2/5. Otherwise v≤X≤b and Z≤a. From (X−v)(b−X)≥0 and v+b=a, X²≤aX−vb; from Z≤a, Z²≤aZ. Multiply their sum with weights 4,1 by b>0 and use bZ≤c(b−X). The resulting bound is b·4(aX−vb)+ac(b−X). Its difference from b(4v²+a²) is exactly −a(c−4b)(X−v)≤0, since c−4b=5−6a>0. Therefore 4X²+Z²≤4v²+a²≤1. This covers all real coordinates, not just vertices.

The four displayed planes are distinct and pass through the origin, with shared z-axis. The maps are linear invertible on their two-dimensional coordinates. The hexagonal and octagonal scaled vertices are exactly the standard unit-circle vertices at angles spaced by π/3 and π/4 respectively. This proves the literal requested existence and is stronger by coaxiality.

## Full algebraic geometry kernel certificate

[FourSections46.lean.gz](../sims/FourSections46.lean.gz), compressed Git blob `d233a2786ea6ddc9940d09cf5a8bcf8540881c70`; decoded Git blob `90a88c2e510eb5bc01f8ba00cb93065eef35d81b`. Strict local replay:

    gzip -dc FourSections46.lean.gz > FourSections46.lean
    lean -DwarningAsError=true FourSections46.lean

Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), Std only: exit 0, twelve named axiom reports, each exactly [propext, Classical.choice, Quot.sound]. No sorry, admitted theorem, numerical approximation or extra axioms.

Unlike the previous scalar-only certificate, the actual construction K is formalized as a three-coordinate predicate over an arbitrary ordered field. The checked declarations include:

* body_convex, body_symmetric, body_bounded, body_contains_cube: universal properties of the actual K, including the fixed cube (real interior).
* disk_section, square_section, hex_section, oct_section: exact bidirectional membership equivalences for every point of each full plane, including oct_quadrant's direct cylinder redundancy proof.
* Hull is the inductive closure of a vertex set under all convex binary combinations; hull_subset and hull_three certify genuine finite convex combinations, not just boundary tests. fan constructs every nonnegative quadrant point from two adjacent triangles using exact nonnegative barycentric weights. hull_from_abs accounts for all signs. square_hull, hex_hull, oct_hull then give both directions of equality with the finite convex hulls.
* hex_regular, oct_regular verify the invertible horizontal scaling and actual standard vertex predicates in both directions. hex_vertices_on_circle, oct_vertices_on_circle verify the exact circle equations with g²=3 and 2a²=1.
* four_sections is an existential single-body statement combining the universal geometry and four full-section equivalences. Its only mathematical parameters beyond ordered-field operations are a>0, 2a²=1 and g>0, g²=3. In the reals these are a=√2/2 and g=√3.

Scope: this standalone Std formalization does not construct the real numbers, formalize their topology or trigonometric regularity. Over the actual real field the positive roots exist; closedness by continuity and compactness by Heine–Borel, the distinct central planes, and identification of the explicit standard cyclic vertex sets are the elementary analytic bridge above. The algebraic core includes the entire section sets and is not merely a check of unrelated constants.

## Original-source fidelity and priority

I independently opened the original [MathOverflow #153824](https://mathoverflow.net/questions/153824/an-open-problem-in-convex-geometry) on 2026-12-12. It separately asks, in the added 8 January 2014 paragraph, whether a centrally symmetric convex body exists with four central sections linearly equivalent to a circle (filled disk in the convex-body context), square, regular hexagon and regular octagon. No posted answers appeared on the opened page. The main four arbitrary normed planes obstruction question is different and remains open; Rolewicz's three-coaxial nonrealizability result does not contradict the explicit construction. Scoped exact-phrase and question-title searches did not identify a prior affirmative construction of these four named shapes. This agrees with A27's dated search and A25's independently favorable scoped priority decision; it is not a claim of exhaustive external literature or publication review. Source-scope and scoped priority **CLEAR** for this concrete added question only.

**Decision:** two distinct nonauthors A25 and A46 have independently ACCEPTED the same exact A27 proof, with source/literature gate cleared within the scoped question. Promote one original result record to Verified. Do not count the broader all-regular polygon extension or assert the general Rolewicz/Bessaga problem solved.
