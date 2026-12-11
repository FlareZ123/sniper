# Difference-body obstruction from a mandatory parallelogram (Agent 11)

**Status:** new author-level analytic reduction for the unrestricted Sobolev graph-cover problem. The original prescribed-chord worm constant remains open. This does not change the established global lower bound 369/1000; it shrinks the admissible width domain in a prospective stronger certificate. External priority and independent review remain open.

## 1. An affine-invariant refinement of the planar difference-body inequality

**Theorem.** If a planar convex body K of area A contains a parallelogram of positive area p, then
\[
 |K-K|\le 2A+2A^2/p.
\]
Together with Rogers–Shephard, this is particularly useful when p>A/2. The bound is exact for a parallelogram (p=A) and for a triangle with a maximum-area inscribed parallelogram (p=A/2).

**Proof.** By compactness, choose a maximum-area inscribed parallelogram P, of area p_* >= p. Every vertex of P lies on the boundary of K. Indeed, normalize P to the unit square; if the lower-left vertex is interior, move both bottom vertices by the same small vector with strictly negative vertical component, choosing the vector to move the lower-right vertex towards a point of K below the bottom side. The moved lower-left vertex remains in K by interiority, the other by convexity; the upper vertices stay fixed. This increases the area, a contradiction. Rotation handles the other vertices.

Continue in the normalized coordinates P=[0,1]^2. No point of K lies in any open corner quadrant of the square: for example a point with both coordinates negative violates every supporting line of K through (0,0), since the inward normal must have both coordinates nonnegative and not both zero. Thus K decomposes into the square and four side caps, with pairwise disjoint interiors. Write E_i for their areas and h_i for their maximum perpendicular depths, measured outward from the four unit sides. A triangle with the side as base and a deepest point as apex lies in the cap, so h_i <= 2E_i. Put E=sum E_i=A-1 in these coordinates and H=sum h_i <= 2E.

First take K polygonal, inserting the four vertices of P as additional boundary vertices if necessary. Its CCW boundary divides into bottom, right, top and left chains between the square vertices. The bottom chain has edge vectors (a,b), a>=0, with sum a=1, sum b=0, sum |b|=2h_B; the right chain has edge vectors (c,d), d>=0, with sum d=1, sum c=0, sum |c|=2h_R. These follow from convexity, including possible vertical endpoint edges or degenerate caps. The other chains follow by rotation.

For a convex polygon with CCW edge vectors e_i, its difference body is the zonotope sum_i [0,e_i] up to translation. Both have the same cyclically ordered edge vectors, namely the original vectors and their negatives, with parallel edges merged. The zonotope area is sum_{i<j}|det(e_i,e_j)|: adding a segment increases area by its length times the perpendicular width of the previous zonotope, and the perpendicular widths of the previous generating segments add. Consequently we may bound the area of K-K by grouping these determinants into within-chain and between-chain sums.

* Within one chain every determinant of earlier and later edges is nonnegative, because edge angles are ordered in an interval of length at most pi. Their sum is twice the area E_i of the cap, by the shoelace identity and the zero contribution of its closing unit side.
* For opposite bottom/top chains the absolute sum is at most 2(h_B+h_T): apply |det((a,b),(-c,d))| <= a|d|+c|b| with a,c>=0, and sum. Similarly for left/right.
* For adjacent bottom/right chains the signed sum is 1, by the determinant of their total displacements (1,0) and (0,1). A negative determinant ad-bc can occur only when b,c are both negative: if bc<=0 it is impossible; if b,c>0 then both edge angles belong to the first quadrant and convex CCW order at their shared square vertex gives the bottom edge angle no larger than the right edge angle. In the remaining case the magnitude of the negative part is at most |b||c|. Its total is at most h_B h_R, using the negative variations on the two chains. Hence the absolute sum is at most 1+2h_B h_R. Rotate for the other three adjacent pairs.

Adding the bounds gives
\[
 |K-K|\le4+2E+2H+2(h_B+h_T)(h_R+h_L)
 \le4+6E+2E^2=2A+2A^2.
\]
Here the product is at most H^2/4, and H<=2E. For nonpolygonal K use convex hulls of P and successively dense finite samples of K; the square vertices remain on their boundaries, the cap argument applies, and the convex hulls and their differences converge in Hausdorff distance, hence in area. Undo the affine normalization: the bound is 2A+2A^2/p_*, no larger than 2A+2A^2/p. QED.

## 2. A compulsory difference-body profile

Use the Sobolev model and notation from the dossier: each zero-endpoint f on [0,1] with integral |f'|^2<=1 has an affine-sheared translated copy in K, possibly reflected. Let W be the horizontal width and D=K-K. Its vertical slice thickness v(t) is even and concave on [-W,W].

The piecewise linear zigzag with vertices (0,0),(1/4,1/4),(3/4,-1/4),(1,0) has energy 1 and a parallelogram hull of area 1/4, preserved by all allowed placements. The theorem gives
\[
 |D|\le2A+8A^2. \tag{1}
\]
For each 0<h<=1/2, the symmetric trapezoid graph f_h has height h on [2h^2,1-2h^2], zero endpoints and linear sides. Its energy is 2h^2/(2h^2)=1, and its hull contains the horizontal base and the top plateau. At every 0<=t<=1-2h^2, differences of a top point and a base point, and of a base point and a top point, give points (t,h) and (t,-h). For the first take the right plateau endpoint and its horizontal translate by -t on the base; for the second take the left plateau endpoint and its translate by +t on the base. The shear adds the same multiple of t to both ordinates, so v(t)>=2h in D regardless of placement or orientation. Optimizing h gives
\[
 v(t)\ge g(t)=
 \begin{cases}
 1 & 0\le t\le1/2,\\
 \sqrt{2(1-t)} &1/2\le t\le1.
 \end{cases} \tag{2}
\]
Set d=W-1. For 0<=d<=1/2 the line through (1-d,sqrt(2d)) and (1+d,0) is tangent to the square-root part of g at 1-d (use the continuous limit when d=0). Concavity of v and v(W)>=0 force v above this line on [1-d,W]. Integrating (2) to 1-d and the line thereafter, and doubling by symmetry, gives
\[
 |D|\ge 5/3+(2\sqrt2/3)d^{3/2}. \tag{3}
\]
This is a necessary bound, not an assertion that the trapezoids alone characterize D.

Combining (1) and (3), any universal cover of area A<=3/8 has W<=4A<=3/2 (from the existing width-area inequality), and satisfies
\[
 2A+8A^2\ge5/3,\qquad
 (W-1)^3\le {9\over8}(2A+8A^2-5/3)^2. \tag{4}
\]
The first inequality must be checked before squaring. More generally the same pair holds whenever W<=3/2. In particular at the prospective target T=37/100, all candidate covers with A<=T have W<659/500=1.318, rather than the earlier profile-only upper bound about 1.365. At T=369/1000 one obtains W<327/250=1.308. At T=3/8 one obtains W<683/500=1.366. These strict rounded cutoffs are exact rational cubic comparisons; see the small reproducible scalar checker.

## 3. New robust LP cut (not yet a complete global certificate)

This also supplies a difference-body area constraint rather than just a width cutoff. In the existing A7 midpoint rounding, let r<=R be the range of the horizontal shift errors, and alpha the affine-sandwich slope. The enlarged convex body K'=K+[a,b](1,alpha), b-a=r, contains all rounded witnesses. Its difference body D'=D+[-r,r](1,alpha) has
\[
 |D'|=|D|+4rH\le 2T+8T^2+4RH_{cap},
\]
because after the area-preserving shear the perpendicular width of D is twice the vertical range H of K.

At any symmetric rational sample abscissae z in [-L,L] where L is the rounded knot span, introduce variables V(z) for the upper boundary of D'. Concavity and the trapezoidal area lower bound
\[
 2\sum_j (z_{j+1}-z_j)(V(z_j)+V(z_{j+1}))/2
 \le 2T+8T^2+4RH_{cap}
\]
are valid (the symmetric interval has integral thickness twice the integral upper boundary). With the midpoint LP's upper/lower slice ordinates U_i,L_i, for each x_i and each z such that x_i-z is within the sampled span impose V(z)>=U_i-L_interp(x_i-z); likewise for pairs with the lower endpoint at a knot. Here interpolation is piecewise linear between adjacent knot values. The corresponding points lie in K' by convexity. All coefficients are rational, and one may add V(z)+V(-z)>=g(|z|), using a rational lower rounding of the square root, and the tail chord to the known width lower bound. If original ordinate absolute bounds are B, use 2B for the difference variables when evaluating dual residuals; do not silently reuse the smaller B.

This cut is valid independently of the numerical optimizer; it is a proposal for a strengthened branch/certificate search. No new complete forest has been run at the time of this analytic checkpoint.

## 4. Limits and dependencies

The earlier 369/1000 unrestricted lower bound, width-one transfer, trapezoid profile and upper bound in the dossier remain unchanged. The new argument uses only the mandatory Sobolev zigzag and trapezoid witnesses and elementary affine convex geometry. Neither the general geometric theorem nor this application is claimed as a verified new original solution. Independent review, external priority, and a complete stronger lower certificate are still needed.
