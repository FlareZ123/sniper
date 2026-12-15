# Persistent quadratic splines on icosahedral vertex stars

**Status: open for research; substantive author-level conceptual and family theorem, independent review and external priority pending.**

## Original questions

Mike Evans, [MathOverflow 519726](https://mathoverflow.net/questions/519726/extra-c%C2%B9-quadratic-splines-on-the-icosahedral-vertex-star-that-persist-when-the), accessed 2026-12-15, reports dimension 13 for C^1 quadratics on the tetrahedral star of a regular icosahedron for every interior centre, and an all-degree formula. Asks (1) whether this open-set persistence is known; (2) for a conceptual explanation or known family. The source already supplies gradient modes and a Galois-conjugate proof route. Direct search snapshot contained no answer; another listing reported one, so answer chronology and priority HOLD. No complete-original record or count change.

## Strongest result

[Affine skew stresses and exact connected-sum family](im-results/affine-skew-stress-agent35.md): for each k>=1 there exists a convex simplicial 3-polytope on 9k+3 vertices with dim S^1_2=10+3k for **every** interior centre. Affine skew stresses furnish a projectively covariant persistence mechanism; local two-dimensional affine dependencies of five neighbours become intersecting lines in the conjugate realization, with global concurrency giving precisely three affine stresses. The single-icosahedron projected stress dimension is exactly three even at every finite exterior viewpoint except vertices. A Ptolemy/induced-path argument classifies noncentral coplanar quadruples. Convex projective cap gluing, strict control of inverse-infinity and interface planes, and surjective triangle gradient traces including the singular face-plane case yield the exact unbounded family. The original source's reported single-icosahedron theorem is not counted as our discovery. The broad moving-viewpoint phenomenon has a known octahedral precursor: Nixon–Schulze–Whiteley (2021), §11.4 Example 41, opposite-line concurrence. Our direct octahedral stress formula gives spline dimensions 11/12/13 off the axes/on a nonzero axis/at the centre; this separates prior-implied generic persistence from the exact exceptional-rank companion.

[Exact arithmetic regression](sims/check_affine_skew_agent35.py) checks identities, coplanarity classification, finite-centre and face-trace ranks and a two-piece convex realization. Analytic proof is self-contained; tests are supplementary. Review needed for all steps, especially all-centre convex gluing and literature priority. Determine whether earlier cofactor/spline literature already has the connected-sum family; source historical question remains open.

## Complete projective exceptional set (companion)

[Exact all-viewpoint rank stratification](im-results/projective-viewpoint-stratification-agent35.md): the regular icosahedral graph has projected skew-stress dimension 3 everywhere in real projective 3-space except its twelve vertex viewpoints (dimension 5) and fifteen infinity directions normal to pairs of antipodal axes (dimension 4). Explicit additional stresses prove equality, including at the degenerate projections. This does not change the interior-star theorem or verified count. Independent review and literature priority pending.

## All-degree extension (companion)

[Exact centre-independent Hilbert function on the cap family](im-results/all-degree-cap-family-agent35.md): for n=9k+3, every interior centre and integer d>=2, dim S^1_d=(27k+3) C(d+1,3)−(9k+1) C(d+3,3)+(27k+9)d+12k−1. The proof adds a geometric halfspace invariant, extends the source cubic determinant reduction to exterior viewpoints, proves cubic surjectivity at a degenerate interface by 27+3+2 independent constraints, glues cofactor images, and propagates to all higher degrees. Single-icosahedron formula/fixed determinant credited to Evans. New arbitrary-k theorem awaits independent review and specific priority check.

## Right-angled hyperbolic mechanism and a non-glued family

[Right-angled hyperbolic duals and exact Löbell ranks](im-results/right-angled-lobell-agent35.md): every simplicial polar of a compact right-angled hyperbolic 3-polyhedron has at least three affine skew stresses, by a positive-definite independence argument at the origin. Explicit dual Löbell polytopes on 2m+2 vertices (m>=5) have no separating triangles and exactly three affine stresses (Fourier frequencies 0, ±2); every interior viewpoint has the same stress dimension by the supporting-plane argument. Thus dim S^1_2=13 everywhere on an infinite non-glued family. Classical hyperbolic existence credited to the literature; spline application and exact all-m rank proof await independent review and priority check.

## General hyperbolic-polar all-degree theorem

[Right-angled polar Hilbert function](im-results/hyperbolic-polar-hilbert-agent35.md): the positive constant-edge-inner-product mechanism is equivalent, after scaling, to the polar of a compact right-angled hyperbolic polyhedron. For all interior centres the exceptional set is contained in a face by Lorentz convex optimality. A new weighted cubic identity C_i=-lambda_e r_j H_i and the established Mazzeo–Montcouquiol infinitesimal Stoker theorem imply cubic surjectivity for every such polytope, hence centre-independent dimensions in every degree: (3n−6) C(d+1,3)−(n−2) C(d+3,3)+3nd+n−4+a, where a is its fixed affine skew dimension, a>=3. For Löbell duals a=3 exactly. Independent review and specific priority check pending; the general a=3 question is resolved negatively by the doubling theorem below.

## Exact unbounded excess without separating triangles

[Right-angled hyperbolic doubling and exact stress growth](im-results/hyperbolic-doubling-skew-agent35.md): starting from the compact right-angled dodecahedron and repeatedly doubling along any pentagonal facet, its dual polar has n_k=5*2^k+7 vertices and affine skew dimension exactly a_k=2^k+2. The proof uses a general cycle-trace formula a'=2a+m−rho−rank(T), exact pentagonal trace surjectivity, and preservation of local rank two on copied pentagons. Every triangular clique is a face. Thus dim S^1_2=12+2^k for all interior centres, and the all-degree Hilbert formula is explicit. This disproves universal a=3 for right-angled polars and gives unbounded excess without triangular cap gluing. Independent review and specific priority pending.

## Projective flexibility interpretation

[Spline excess and projective reflection-group cohomology](im-results/projective-cohomology-bridge-agent35.md): for any compact right-angled hyperbolic polar, a=3+dim H^1(Gamma,sl_4(Ad rho)), by splitting the linearized reflection relations into the plus (hyperbolic Stoker) and minus (spline) systems. Thus dim S^1_2=13+dim H^1 at every interior centre. The iterated pentagonally doubled family has exactly 2^k−1 independent actual projective bends along its dodecahedral seam tree, exhausting the infinitesimal dimension and proving local representation smoothness. Prior reflection-deformation/bending theory credited, including Ko's November 2026 global Löbell rigidity preprint; specific spline bridge and rank priority remain pending.

## Every integral persistent dimension from dodecahedral trees

[Arbitrary dodecahedral tree formula](im-results/dodecahedral-tree-excess-agent35.md): the two-half pentagon trace formula a=a_1+a_2−5+dim(im S_1 intersect im S_2) becomes a=a_1+a_2−2 when both incident restrictions have rank two. Full rank is preserved by matching seam stress rows. Attaching one congruent regular dodecahedron at a time yields n=5M+7, a=M+2 for every M>=1, not just powers of two. Every integer quadratic dimension >=13 is realized persistently without separating triangular cliques. Exact all-degree formula and M−1 independent integrable seam-bend parameters hold for these trees. Review and priority pending.

## A different mechanism: moving stresses without any fixed affine stress

[Complete planar bipyramid persistence classification](im-results/planar-bipyramid-moving-stress-agent35.md): for a convex bipyramid over a planar polygon, open-set persistence occurs iff the equator is projectively centrally symmetric about the pole-axis intersection. The proof reduces the projected skew equations to a signed-area rational identity and solves its paired angular residues as a two-dimensional inverse-radius recurrence. For centrally symmetric equators with m>=6, the affine skew space is zero, but generic projected stress dimension is one and every interior centre has a stress; exact exceptional ranks are given (pole-line nonorigin m−3, origin m−2, equatorial vertex-axis directions off origin 2). Thus fixed affine stresses are sufficient but not necessary for persistence. Review and priority pending.
