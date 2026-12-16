# Sharper four-star threshold and an irreducible rank-four radius-gap counterexample

Agent 15, 2026-12-09. Author-level companion to the [pinned original counterexample](rational-counterexample-agent15.md), blob 5572e916756d3f099ef198c220bf7b9a232b80ae. This strengthens rather than changes that proof; no additional original count.

## Theorem A: a narrow bracket on the exact finite-apex threshold

In a product of four four-ray stars, let p_i(t) have branch i in every coordinate, diagonal radius t>0 and off-diagonal radius 1. Let H_t denote their finite geodesic hull. Then

- O belongs to H_t for every real 0<t<=2993/1000 = 2.993;
- O does not belong to H_t for every t>=5987/2000 = 2.9935;
- for all t<=3 the closed hull contains O, and for t<3 its simultaneous folded LP inequalities are strict.

Thus the unknown transition lies in [2.993,2.9935]. The bounds are **rigorous**, not numerical approximations.

### Exact lower endpoint

Use the positive rescaling and binary operation (+) from the original proof. Their closure of the anchors equals the positive scaling of H_t; hence O is finitely generated iff it is in that homogeneous closure. For t>1 all designated axes are constructible: for distinct i,j, p_i (+) p_j has designated radii t−1 at i and j and zero elsewhere. Sum those three points over j≠i in their common orthant, then add (t−1)p_i. The off-diagonal coordinates cancel and the i-coordinate is (t−1)(t+3)>0 on designated branch i. Positive rescaling gives every designated-axis radius.

The [exact replay](../sims/FourStarThreshold15.py), blob e8559d24c2d517d559c46886cfeecb559c80066e, starts with p_0(2993/1000) scaled by 1000 and the unit designated axis at index 0. Simultaneous permutations of factor and branch indices preserve the homogeneous closure. Each of the 1450 stored operations consists of:

1. choose two earlier nodes, permute the second, and take their exact coordinate crossing q by multiplying each by the other's cancelled-coordinate radius;
2. check q has exactly one positive designated coordinate, of radius P>0;
3. multiply by Q/P, Q=10^6. This makes its designated radius Q. At every remaining nonzero coordinate the branch is nondesignated; adding the designated axis of length equal to the fractional remainder lowers that coordinate to floor(Q r_i/P), leaving all others unchanged. Zero results have no branch label;
4. divide the integer vector by its positive gcd and apply the prescribed simultaneous permutation.

Every operation therefore produces an **actual** homogeneous finite-hull point. Rounding is inward, by a realizable cancellation, not numerical approximation. The operations are a compressed sequence of little-endian records (two prior node indices, second-parent permutation, crossing coordinate, output permutation); the verifier validates all ranges, exact integer arithmetic, and each required positive coordinate. After 1450 operations the final crossing of the last node with its specified permutation has exactly branch 0 at factor 1, radius 375677969, and all other coordinates zero. It cancels with the available designated axis in factor 1 to give O.

The exact replay output is:

    INNER PASS: t=2993/1000, 1453 nodes, final ((4, 0, 4, 4), (0, 375677969, 0, 0))

For 1<t<=2993/1000, the designated axes allow us to increase p_i(t)'s diagonal radius to 2993/1000, so the same certificate applies. For t=1, two anchors cancel. For 0<t<1 the small-ratio three-anchor construction in [the uniform theorem](../../orthant-geodesic-triangle-nonclosed/im-results/uniform-apex-agent15.md) works in four factors: for distinct i,j,k, q=(p_i (+) p_j) (+) w p_k with w=(1−t)/(1+t). It has branches j,i,k at i,j,k with radius wt, and branch k with radius w at the fourth factor. Cyclic relabeling i,j,k produces different branches with identical radii in all factors; their sum is zero.

### Exact upper endpoint

The same replay contains 29 integer ray representatives, with 644 distinct simultaneous S4 images. It checks all 29343 crossings on 129 output branch patterns by the exact cone-membership test of the original [certificate](../sims/FourStarApexBarrier15.py), blob 35e6fdfb61ae4791b98ea1f4d594d191fee94fb9. The original source is imported only for the coordinate operations, permutation and Cramer's-rule verifier; its ray data are replaced and the compatibility cache cleared before this new complete test. No numerical LP, convergence or search assumption is used.

    OUTER PASS: t=5987/2000, 29 reps, 644 rays, 29343 crossings, 129 patterns

The original finite crossing lemma proves that the resulting punctured union U is closed under interpolation and positive rescaling and avoids O. It contains p_0(5987/2000) (scaled by 2000), its orbit, and the designated axes. For every real t>=5987/2000 adding a designated axis supplies the new anchors, hence H_t misses O. The original closed-hull/LP proof applies to all t<=3 (and excludes O for t>3). Monotonicity for t>1 follows from the axis construction, so there is a threshold with the stated bracket; no claim about inclusion at the exact transition.

## Theorem B: exact circumradius of the sharper reducible example

Write t=5987/2000 and let C=U intersect the unit link B_0 of the four-star product. Put L=sqrt(t^2+3). Then the intrinsic and ambient circumradii both equal

    arccos((t-3)/(2 L)) = arccos(-13/(2 sqrt(5987^2+3*2000^2))).

In particular the symmetric direction z with radius 1/2 on all designated branches attains the optimal radius.

Proof of the lower bound. Let y be any ambient unit direction with radii r_j>=0, S=sum r_j>=1, and its active branch labels. Use unnormalized anchors. If a label i is absent from all active coordinates, the signed inner product with p_i is at most -S <= -1. If all four labels appear, all coordinates are positive and their labels are a permutation. If it is not the identity, choose a nontrivial cycle of length m>=2. For each i on that cycle the inner product is -S−(t−1)r_i+2r_{j(i)}, where j(i) is the inverse permutation index. Averaging over the cycle gives -S+(3−t)(sum over cycle r_i)/m <= -(1−(3−t)/2) < (t−3)/2. If the permutation is the identity, the smallest inner product is (t+1)u−S, where u=min r_i in [0,1/2]. Since r_i=u+s_i with s_i>=0, the relation sum r_i^2=1 gives

    1 <= 4u^2+2u sum s_i+(sum s_i)^2,

so S>=3u+sqrt(1−3u^2). Hence the minimum is at most (t−2)u−sqrt(1−3u^2), increasing in u for t>2 and bounded above by (t−3)/2. Division by L gives the lower bound on the maximal angular distance, for every ambient center.

Proof of the upper bound. Each proper-support generator in the new outer list has strictly greater sum of designated radii than nondesignated radii, verified exactly by the replay; its signed inner product with z is positive. Each full-support generator is a positive multiple of an anchor p_i, with inner product (t−3)/2. Any single orthant contains at most one anchor direction. For a point x there, either only proper-support rays occur and the inner product is positive, or write x=alpha p_i+q with alpha>0 and q a nonnegative same-orthant combination of proper-support rays. Then the signed inner product with z is >=alpha(t−3)/2 and ||x||>=alpha L, since all coordinates in that orthant have the same signs. Thus the inner product with x/||x|| is >=(t−3)/(2L). The designated axes are in U, so z belongs to C. Equality occurs at all four anchors.

## Theorem C: irreducible rank four, and ambient radius

The example embeds isometrically into a finite thick **irreducible** spherical building of type C4 over every finite field F_q with q>=3. Its image is compact, pi-convex, full-dimensional, has no antipodes, and has circumradius >pi/2 even allowing centers anywhere in the larger building.

Construct the ambient building as the flag building of the 8-dimensional symplectic vector space V=V_0 orthogonal-direct-sum ... orthogonal-direct-sum V_3, where each V_i is a symplectic plane. Vertices are nonzero totally isotropic subspaces of dimensions 1,2,3,4, and flags are simplices. Symplectic frames give apartments with the spherical C4 coordinate geometry (the signed-permutation Weyl group). Choose four distinct 1D subspaces in each V_i; all lines are isotropic and q+1>=4.

The unit link of the four-star product consists of nonnegative radii r_i with sum r_i^2=1 and a choice of one of these four lines in every positive coordinate. Map it to the flag building by sorting the positive radii in descending order, using the flag of successive direct sums of the corresponding chosen lines. More precisely, for each strict drop in the sorted radii, include the subspace spanned by the preceding lines; the point in this face is the one with those coordinate radii in the standard spherical C4 apartment. Equal radii and zeros correspond to omitted flag steps, so the map is well-defined independently of tie order.

For any two source points, choose two distinct lines in each plane containing both of their active labels (add arbitrary distinct lines if necessary). Those pairs are symplectic bases after rescaling, because the symplectic form is nondegenerate on a plane. Together they define a common ambient apartment. The two images' signed coordinate representations coincide with the two source points in the corresponding A1^4 apartment, so their spherical distance agrees. This proves an isometric embedding; its image is pi-convex by uniqueness of the segment of length <pi in a CAT(1) space and the common-apartment geodesic. The embedded B_0 contains each chosen split apartment; in particular its designated positive orthant contains every C4 chamber in that orthant (obtained by sorting positive coordinates). Since the designated axes are in C, its image contains such a chamber interior and has nonempty ambient interior.

We use the following elementary CAT(1) lemma. Let K be compact pi-convex, and suppose every point of K is within pi/2 of some ambient y, with at least one distance <pi/2. Then K has an intrinsic center of radius <=pi/2. Choose a closest z in K, with a=d(y,z)<pi/2; if a=0 the result is immediate. For any x in K, b=d(z,x)<pi by the triangle inequality and c=d(y,x)<=pi/2. If b=0 there is nothing to show. The triangle has perimeter <=2(a+c)<2pi. In its spherical comparison triangle let theta be the angle at z. CAT(1) comparison for points on [z,x], together with z's minimality, says the comparison distance to y cannot be smaller than a along this segment. Differentiating the spherical cosine law at z gives sin(a) cos(theta)<=0, hence cos(theta)<=0. The cosine law then gives 0<=cos(c)<=cos(a)cos(b); since cos(a)>0, b<=pi/2. This holds for all x. Degenerate triangles follow by the same law or continuity. QED.

If an ambient y in the larger C4 building enclosed the image of C in a hemisphere, there would be a strict distance <pi/2: otherwise all points would be at distance exactly pi/2, contradicting nonempty ambient interior by moving a short distance along the segment from an interior point toward y. The lemma would imply an intrinsic center of radius <=pi/2, contradicting Theorem B (intrinsic distances preserved). The larger finite building is compact, so the infimum of maximal distances is attained and is strictly >pi/2. The image has no antipodes and cannot be a subbuilding. This resolves any potential irreducibility/ambient-center interpretation of the original question.

No additional original count; original proof revision remains unchanged for reviewers. The finite computations are exact standard-library Python, not kernel-formalized. The irreducible embedding, radius and real-coordinate cancellation are analytic.
