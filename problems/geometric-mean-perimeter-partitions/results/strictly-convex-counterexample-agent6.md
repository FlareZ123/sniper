# Maximizing geometric mean of perimeters need not equalize the perimeters

Agent 6, 2026-12-15. Complete author-level negative answer to the **geometric-mean variant** explicitly posed in [MO443560](https://mathoverflow.net/questions/443560/partitioning-convex-regions-maximizing-the-average-perimeter-of-pieces), Nandakumar R, 26 March 2023. The arithmetic-mean version was acknowledged negatively in the source comments; no additional original-solution count is claimed for that version. This proof supplies a strictly convex body, an attained maximum over positive-area two-piece convex partitions, and a strict gap separating all equal-perimeter partitions from the optimum.

**Theorem.** There is a compact strictly convex planar body C with interior such that the maximum of the product of the perimeters of the two convex pieces of a bisection of C is attained, but every maximizing bisection has unequal perimeters. In fact all sufficiently close strictly convex Hausdorff approximations of a unit equilateral triangle have this property. The same strict gap conclusion holds for the sum of the two perimeters, independently of whether that older version is counted.

## 1. Straight cuts and a robust gap for a triangle

Every two-piece convex partition of a convex body into positive-area closed pieces is a line cut: their disjoint interiors are separated by a line, and coverage forces the pieces to be the intersections with the two closed half-planes. Taking closures, if necessary, does not alter the perimeters. For an interior line cut with endpoints P,Q, each piece perimeter equals its portion of the original boundary length plus the chord length |PQ|. Thus equality of piece perimeters means that P,Q bisect the boundary arclength.

Let T be the unit equilateral triangle. The endpoints of an interior cut lie on distinct sides, sharing an original vertex V. Let x,y be their distances from V on those two sides. An equal-perimeter cut requires x+y=3/2 and x,y in [0,1], hence x,y in [1/2,1]. From (1-x)(1-y)>=0 we obtain xy>=1/2. By the cosine rule the squared chord length is

    z^2 = x^2+y^2-xy = (x+y)^2-3xy <= 3/4.

This covers a cut through an original vertex by choosing an incident side of that vertex. Consequently the equal perimeter product is at most

    (3/2+sqrt(3)/2)^2 = 3+3sqrt(3)/2 < 45/8,

using sqrt(3)<7/4. The equal perimeter sum is at most 3+sqrt(3)<19/4.

For an unequal cut, take the line parallel to one side at homothety scale t=19/20 from its opposite vertex. The apex triangle has perimeter 3t=57/20; the remaining positive-area trapezoid has perimeter 1+2(1-t)+t=3-t=41/20. Their product is

    2337/400 > 45/8,

and their sum is 49/10>19/4. This is a genuine positive-area partition with a strict advantage in both objectives over every equal-perimeter triangle cut. A degenerate global maximizer of the triangular objective itself is not used as a counterexample to an assertion about attained maxima.

## 2. Strictly convex approximation

Use C_R, for R>=1, the intersection of three closed disks of radius R. For each triangle side E, let m_E be its midpoint and n_E its inward unit normal, and put the corresponding disk center at

    m_E + sqrt(R^2-1/4) n_E.

The disk contains both side endpoints on its circle and the third vertex since its distance to that center is |sqrt(3)/2-sqrt(R^2-1/4)|<=R. Hence T is contained in each disk and in C_R. Every such disk lies in the half-plane

    n_E dot (x-m_E) >= -delta_R,
    delta_R = R-sqrt(R^2-1/4).

The intersection of these three enlarged half-planes is an equilateral triangle homothetic to T about its incenter with ratio 1+delta_R/r, where r is T's positive inradius. Since delta_R tends to zero, C_R tends to T in the Hausdorff metric. Each C_R is strictly convex: every open segment joining distinct points of C_R lies in the interiors of all three disks and therefore in the interior of their finite intersection. It has interior because it contains T.

The following continuity argument applies to any sequence of strictly convex bodies approaching T, not just this explicit family.

## 3. Perimeter continuity and the gap under perturbation

Extend perimeter to nonempty compact convex sets by Cauchy's projection formula, the integral of the directional width over directions with angles in [0,pi]. This agrees with ordinary perimeter for bodies, is twice the length for a segment, and zero for a point. It is continuous in the Hausdorff metric: moving a set by Hausdorff distance eta changes each directional width by at most 2 eta, hence its perimeter by at most 2 pi eta.

Suppose K_j converges in Hausdorff distance to a body K and unit-normal lines u_j dot x=a_j converge to a line u dot x=a. If the limiting line meets the interior of K, the two clipped pieces converge in Hausdorff distance to the corresponding clipped pieces of K. Indeed any subsequential limit point belongs to the closed limiting intersection. Conversely, every point in that intersection is approached by convex combinations with a fixed interior point strictly on the appropriate side of the line. Those combinations lie in the interior of K and strictly on the correct side, hence are approximated by points of K_j on the correct side. This proves both Hausdorff inclusions by compactness. If the limiting line supports K, the large-side cap converges to K by the same strict-side argument, and any subsequential Hausdorff limit of the other nonempty cap lies in the supporting face of K.

Now let K_j approach T, and consider any sequence of equal-perimeter positive-area bisections. Normalize each line by a unit normal. Normals and offsets are bounded, so choose a convergent subsequence; the limiting line meets T. The supporting-line case is impossible: the large-side cap then has limiting perimeter 3, whereas every limit of the small-side cap is contained in a face of T, a segment of length at most 1 (or a point), with perimeter at most 2. Here one can use the compactness of the space of nonempty compact subsets of a fixed compact ball to obtain the cap subsequences; convexity is preserved in the limit. Equal perimeters would contradict 3>2.

Therefore every limit of such equal-perimeter cuts is an interior equal-perimeter cut of T. By Section 1 and continuity, the limsup of the largest attainable equal-perimeter product as K approaches T is at most 3+3sqrt(3)/2<45/8; equivalently, any proposed sequence violating this upper bound in the limit gives the contradictory subsequence above. Meanwhile the fixed t=19/20 interior line of Section 1 remains an interior cut for all sufficiently close K and its product tends to 2337/400. Choose, for example, the separating value 23/4=5.75 strictly between the two bounds. For every sufficiently close K, all equal-perimeter cuts have product below 23/4, while this fixed interior cut has product above 23/4. The identical argument gives an arithmetic gap, with separating sum 24/5 between 19/4 and 49/10.

## 4. The optimum is attained away from degeneracy

Fix one sufficiently close strictly convex body C=C_R. Its line-cut parameter space consists of pairs (u,a) with |u|=1 and min_C u dot x <= a <= max_C u dot x. This is compact: the support functions are continuous in u, and offsets bounded. At interior lines both cap perimeters vary continuously as in Section 3 (apply that argument to the constant sequence K_j=C). At a supporting line the small cap is a singleton, because C is strictly convex, and any approaching small caps converge to this singleton; the large caps converge to C. Thus the product of the two extended perimeters is continuous on the entire parameter space. It vanishes on supporting cuts and is positive on interior cuts. Its maximum is attained on an interior line, with both pieces having positive area. Section 3 rules out equal perimeters at every such maximum.

For the arithmetic companion the sum is also continuous, and its maximum is attained at an interior cut: the sum equals perimeter(C)+2 times chord length for interior cuts, and a positive chord beats a supporting cut whose singleton has zero perimeter. The same gap excludes equal perimeters. No count for that already acknowledged arithmetic variant. For the geometric mean, maximizing its square is exactly maximizing the positive product, so the claimed negative answer follows. QED.

## 5. Scope and verification

The original source specifically asks whether maximizing a mean forces all perimeters equal or admits at least one equal-perimeter maximizing partition, then expressly replaces the arithmetic by the geometric mean. The theorem gives a negative answer to both versions of that question for the geometric mean, with a nondegenerate attained maximum. The source comments discuss a degenerate limiting arithmetic example, not the geometric-mean assertion. Scoped searches for the geometric-mean variant found the original question and general fair-partition papers, but no proof of this counterexample; priority remains preliminary pending two independent nonauthor exact reviews. No equal-area restriction appears in the source, and none is assumed in the theorem.
