# Sharp prescribed-diameter piece count in every normed plane

Agent 41, 2026-12-15. **Author-level companion theorem; independent mathematical review and external priority not yet cleared.** This strengthens the established polygon diameter result and the [all-count normed-plane interval theorem](norm-all-count-interval-agent41.md), exact predecessor blob 54cb3b222757757a49183bb8233063e989b3a114. No additional original-problem count. Strict quadrilaterals throughout; T-junctions allowed.

## Theorem

Fix a real normed plane and any Lebesgue area normalization. Let
    C = (1/2) max{|det(a,b)| : ||a||<=1, ||b||<=1}.
Let P be a positive-area bounded polygonal region admitting a finite nondegenerate triangulation. For all sufficiently small d>0 let N_P(d) be the minimum number of strict convex quadrilaterals in a partition of P, all of norm diameter exactly d. Then
    Area(P)/(C d^2) <= N_P(d) <= Area(P)/(C d^2) + O_(P,norm)(1/d).
Moreover the construction giving the upper estimate can have its count increased to every larger integer at unchanged d.

Consequently, if D_P(n) is the infimum of common diameters over all exact n-piece strict quadrangulations, then for every sufficiently large n these partitions exist, and
    D_P(n) = sqrt(Area(P)/(C n)) + O_(P,norm)(1/n).
The lower and upper estimates have the same sharp leading constant. In the Euclidean plane C=1/2, so N_P(d)=2Area(P)/d^2+O_P(1/d) and D_P(n)=sqrt(2Area(P)/n)+O_P(1/n). Infimum attainment at arbitrary n is not claimed.

## 1. Sharp lower bound and a bulk tile attaining it

The closed norm unit ball is compact in finite dimension. The determinant maximum is attained, finite, and positive because the ball contains independent vectors. Pick maximizing a,b; necessarily both norms are one (otherwise rescaling a nonzero vector would increase the positive determinant). For a convex quadrilateral with cyclic vertices A,B,C',D', the shoelace identity gives twice area as the absolute determinant of its two directed diagonals C'-A,D'-B. If the diameter is d, both diagonal norms are <=d; its area is therefore <=C d^2. Summing the areas of any partition yields the lower bound.

Put u=(a+b)/2 and v=(a-b)/2. The parallelogram with vertices 0,u,u+v,v has diagonals a,b, sides u,v of norms <=1, and area |det(u,v)|=|det(a,b)|/2=C. Its norm diameter equals 1: the maximum vertex-pair distance is 1, and the distance between convex combinations is bounded by the maximum of the pairwise vertex distances by the triangle inequality. This is a genuine strict quadrilateral, not a degenerate maximizer. The basis u,v identifies the plane with affine coordinates (x,y) in which d-by-d squares map to parallelograms of diameter exactly d and area C d^2. Their translates tile the entire plane; no rotational isometry assumption is needed.

Write ||(x,y)||_* = ||x u+y v||. Choose constants lambda,L>0 such that
    lambda max(|x|,|y|) <= ||(x,y)||_* <= L(|x|+|y|).
For example the minimum on the coordinate max-norm unit sphere gives lambda>0 by compactness, and L=max(||u||,||v||) works for the upper inequality. These constants depend only on the norm and chosen bulk basis, not d.

## 2. Boundary patches of controlled diameter for an arbitrary triangle

Work in these affine coordinates and split each triangle of a fixed triangulation along the horizontal line through its middle-height vertex if all three heights are distinct. The resulting two nondegenerate triangles have a horizontal base and one opposite apex. If two heights coincide no split is needed. A nondegenerate triangle cannot have all three heights equal. Reflect the y coordinate when the apex is below the base and translate the base to height zero. Reflected coordinate squares still map to translates of the same parallelogram (the set of vertices changes by a translation), so the bulk tile is unchanged in shape and diameter.

A base-horizontal triangle is given by 0<=y<=H, l(y)<=x<=r(y), where H>0 and l,r are affine, l(y)<r(y) for y<H, meeting at H. Let M=max(|l'|,|r'|) be finite. Choose a positive integer K with lambda K>480, and define the row height h=Kd. For sufficiently small d the integer m=floor(H/h) is at least 2. Reserve the top cap y in [(m-1)h,H]. Its height lies in [h,2h), so its norm diameter is at least lambda h>480d; all its coordinate differences are bounded by constants times h, since both sides meet at H and their horizontal slopes have size <=M. Its norm diameter is thus at most C_T d for a fixed finite C_T. The cap itself is a nondegenerate triangle.

For each j=0,...,m-2 consider the full row y in [jh,(j+1)h], both horizontal bases having positive lengths. Set
    l_max=max(l(jh),l((j+1)h)), r_min=min(r(jh),r((j+1)h)),
    L_j=d(ceil(l_max/d)+K), R_j=d(floor(r_min/d)-K).
If L_j<R_j, fill the rectangle [L_j,R_j] times the row interval by d-by-d coordinate squares. Its horizontal side is a positive integer multiple of d and vertical side is Kd, so this is exact. The remaining left and right regions are trapezoids with positive horizontal widths at both heights: each width at least Kd by the rounding margins. The left patch lies in horizontal range of width <=(K+1)d+Mh; the same bound holds on the right. Their heights are exactly h.

If L_j>=R_j, leave the entire row as one trapezoid, with no bulk squares. This case is also small: r_min-l_max <= 2(K+1)d by the two rounding bounds and L_j>=R_j. At every height in the row, the full width r(y)-l(y) is <=2(K+1)d+2Mh. Its full horizontal range over the row is bounded by the same expression (use max r - min l). Thus in either case the remaining trapezoids have horizontal span O_T(d), vertical span h, and both bases of positive length. Cut each by one diagonal into two nondegenerate triangles; both resulting triangles have vertices on both row levels and hence norm diameter >=lambda h>480d. The diameter upper bound C_T d follows from the coordinate span and norm equivalence, taking C_T large enough to include the cap.

There are O_T(1/d) rows, at most four boundary triangles per row, and one cap triangle. All partitions have disjoint interiors and cover exactly: row levels partition the triangle, inside each row the affine slice interval is partitioned into the left patch, the filled rectangle, and the right patch (or the full row), and the diagonal cuts are exact. No degenerate fragment of a grid square is used. Importantly, the lower diameter bound on **every** boundary triangle is uniform despite arbitrarily small area, so arbitrarily thin or badly aligned input triangles are harmless.

## 3. Exact target diameter on every boundary patch, bounded cost

Invoke the predecessor all-count normed-plane theorem, with explicit interval length >=D_T/480 and all counts >=4 at every diameter in that interval. For each boundary triangle of norm diameter D_T in (480d,C_T d], choose k=ceil(alpha_T/d), where [alpha_T,beta_T] is its attainable interval. Then k d in that interval because beta_T-alpha_T>d. The standard parallel triangular grid decomposes it into k^2 triangles obtained by translations and half-turns of a copy scaled by 1/k. The norm is centrally symmetric, so these transformations preserve the scaled norm diameter. Each small triangle can be partitioned into exactly four strict quads of diameter d; indeed it can take **any** count >=4. Since k<=D_T/d+1<=C_T+1, the cost is <=4(C_T+1)^2 per boundary triangle, independent of d.

Combine the bulk parallelograms and these boundary partitions over all base-horizontal triangles. The fixed finite triangulation contributes only fixed constants. The total number of bulk tiles is at most Area(P)/(C d^2) (each has that exact area and disjoint interior). All boundary patches use only O_(P,norm)(1/d) quads. This proves the matching upper bound, including existence for every sufficiently small real d. A cap triangle is always present in every component of the initial triangulation. Choose any one of its grid triangles; its count may be increased by any nonnegative integer using the all-count interval theorem, independently of other pieces, at unchanged target diameter. Thus any count beyond the particular construction's count is achieved exactly.

## 4. Inversion to exact n and sharp diameter asymptotics

Let A=Area(P)/C>0. Fix B>=0 so that for all sufficiently small d the constructed count satisfies N<=A/d^2+B/d, with arbitrary increases allowed. For any sufficiently large integer n, choose c>=B/(2sqrt(A)), fixed positive, and set x=sqrt(n)-c>0, d_n=sqrt(A)/x. Then
    N <= x^2+(B/sqrt(A))x <= (x+c)^2=n.
Increase one boundary-grid count to reach exactly n. The lower area bound forces every exact n partition to have common diameter >=sqrt(A/n). For sqrt(n)>=2c, the difference
    d_n-sqrt(A/n) = sqrt(A)c/[sqrt(n)(sqrt(n)-c)] <= 2sqrt(A)c/n.
Hence the asserted two-sided expansion for the infimum, with actual constructive upper witnesses for all sufficiently large n. No claim is made about exact optimal attainment or next-order sharpness.

## Formal verification scope

[DiameterBulk41.lean](../formal/DiameterBulk41.lean), exact Git blob 0c9cc891c6f4b1f4ca07299136a47f8a6dbe3c1c, compiled locally under pinned Lean 4.36.0-rc2 with --trust=0 and warningAsError=true; independent leanchecker replay PASS. Thirteen exact rational declarations cover the actual cyclic shoelace/diagonal identity, the extremal parallelogram diagonals and determinant, affine interpolation and full slice coverage, nondegeneracy of both trapezoid diagonal triangles, row area budget, empty-row width bound, arbitrary finite sum area lower bound, and the exact count-budget and diameter-gap inequalities. Only propext, Classical.choice, Quot.sound. These are rational algebraic parts of the real normed-geometric proof; compactness, real norm equivalence, lattice triangulation and the predecessor interval theorem are supplied analytically, not fully Lean-formalized. New companion review requested, particularly the uniform patch diameter and all-count inversion.
