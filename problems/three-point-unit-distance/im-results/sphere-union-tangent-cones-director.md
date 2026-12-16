# Tangent-cone two-degrees-of-freedom lemma and sphere-union upper bound

Director, 13 December 2026. **Author-level theorem; independent mathematical review and scoped priority pending.** Extends [the cospherical theorem](cospherical-restricted-director.md) and Agent32's [general restricted bounds](restricted-bounds-agent32.md). Original [MO 519650](https://mathoverflow.net/questions/519650/a-3-point-erd%C5%91s-unit-distance-problem-in-r3-maximizing-triples-with-smallest-e) unrestricted-density candidate is separate. The unrestricted no-four exponent is still open.

## Theorem

Let P be n distinct points in R^3, partitioned into s nonempty subsets each on some sphere (centers and radii arbitrary). Assume no four points lie on one diameter-one circle. Write F(P) for the number of triples with minimum enclosing diameter one, G(P) for the number of distinct diameter-one circles with at least three P-points. Then, with an absolute constant,

    F(P), G(P) = O(s^(2/3) n^(7/3) + s n^2).

Thus for every fixed positive s the maximum F over configurations coverable by at most s spheres has sharp order Theta(n^(7/3)), by the single-sphere construction in the companion manuscript. For s=1 there is the stronger sharp G=O(n^2); for s>1 no matching G lower bound is claimed. These bounds improve on the known O(n^(5/2)) whenever s=o(n^(1/4)). They do not determine the exponent for arbitrary configurations.

The main new ingredient is the following incidence lemma.

## 1. Tangent graph on spheres and planes

Let W be a finite set of points of norm >1 in R^3 such that each line tangent to the unit sphere contains at most two W-points. Let U,V be subsets of W, lying respectively on surfaces S,T, each a sphere of positive radius or a plane not through the origin. Put m=|U|, l=|V|. The number of ordered distinct pairs p in U, q in V with line pq tangent to the unit sphere is

    O(m^(2/3) l^(2/3) + m + l).                     (1)

The sets may intersect, and the surfaces may coincide. All constants are uniform in S,T and their positions relative to the unit sphere.

For p in W define a_p=sqrt(|p|^2-1)>0. The tangent cone C_p is the real zero set of

    F_p(q) = (p dot q-1)^2 - a_p^2 (|q|^2-1).

Indeed F_p(q)=0 iff either q=p or the line pq has distance one from the origin, by the identity

    F_p(q) = |p-q|^2 - |p cross q|^2.

In translated coordinates q=p+v the same polynomial is

    F_p(p+v)=(p dot v)^2 - a_p^2 |v|^2.

The latter homogeneous quadratic form has signature (1,2), since along p the eigenvalue is 1 and on its perpendicular plane it is -a_p^2. No affine plane is contained in the cone: its two-dimensional direction subspace would be totally isotropic, impossible for this signature. Any entire affine line contained in the cone is a generator through p. To see this, write the line p+v_0+t u. Vanishing for all t gives that v_0 and u are null and mutually orthogonal for the signature-(1,2) form. In coordinates where the form is t^2-x^2-y^2, equality in Cauchy–Schwarz shows orthogonal null vectors are proportional (including a zero vector); hence v_0 is proportional to u. The line's distance from zero is one, from the cone equation. By hypothesis each such line contains at most two W-points.

## 2. The common-neighbor plane reduction

For distinct p,p', put a=a_p, a'=a_p'. Subtract the equations F_p(q)/a^2=0 and F_p'(q)/a'^2=0. Factoring the difference of the squares shows that every common cone point lies on one of two comparison planes

    (p/a - p'/a') dot q = 1/a - 1/a',
    (p/a + p'/a') dot q = 1/a + 1/a'.

The equations may be empty; the entire-space case is impossible for distinct p,p', since equality of both spatial and last coordinates would imply p=p' and the sum's last coordinate is positive.

**Spherical target.** If T is a sphere and p,p' are not proportional, each comparison plane has nonzero normal not parallel to p. Its intersection with T is empty, a point, or a proper circle. Such a proper circle cannot be contained in C_p. In fact write a circle as q=c+r(u cos theta+v sin theta), r>0, with u,v orthonormal. The degree-two harmonic coefficients of F_p(q) come entirely from the square of p dot q, because |q|^2 has no second harmonics on a circle. Their vanishing requires (p dot u)^2=(p dot v)^2 and (p dot u)(p dot v)=0, thus both projections vanish. This forces the circle plane normal parallel to p, contradiction. A nonzero real trigonometric polynomial of degree at most two has at most four zeros on one period (multiply by z^2 with z=e^(i theta) to obtain a nonzero polynomial of degree at most four). Hence two nonproportional sources have at most eight common cone points on T, uniformly, not just common W-neighbors.

On any source sphere or plane not through zero, proportional distinct source points occur in disjoint pairs, since each radial line through zero meets the source in at most two points. Split the sources into two classes separating these pairs. Within each class the common-neighbor bound holds.

**Planar target.** Let T=H={q:n dot q=h}, n nonzero, h nonzero. If neither comparison plane coincides with H, the intersections are empty or lines. Restrict F_p to each line. Unless it vanishes identically there are at most two zeros; if it vanishes identically the line is a cone generator, with at most two W-points. Therefore there are at most four common W-neighbors. For the geometric curve-intersection property needed below, discard line components of each cone section H intersect C_p: each is a tangent generator, and there are at most two because this is a nonzero quadratic polynomial on H. This costs O(1) incidences per source. The remaining real plane curves have at most four intersection points per pair, since every geometric common point lies on a comparison line and no such line is a remaining component. Isolated points can be counted separately.

We must handle coincidence of a comparison plane with H. Use the bilinear form of signature (3,1) on R^4 and write

    w(p)=(p,1)/a_p,     N=(n,h),
    <w(p),w(p)>=1.

Coincidence requires w(p) +/- w(p')=lambda N with lambda nonzero. Taking the squared norm of w(p') yields

    lambda <N,N> = 2 <w(p),N>.

If <N,N> is nonzero, there is at most one possible lambda, and at most one possible w(p') (the last coordinate must be positive, which selects at most one sign). Thus all exceptional source pairs again form a matching; split into two classes. If <N,N>=0, coincidence can only occur for <w(p),N>=0, equivalently p in H. In this case H is tangent to the unit sphere at its unique contact point t. For p in H with norm >1 every tangent line in H through p is the line pt: a line lying in the tangent plane meets the sphere only if it passes through t, and distance one is equivalent to such contact. There is at most one distinct W-neighbor on this line. Remove these sources with O(m) total pair cost. No comparison-plane coincidences remain for the other sources.

These steps give at most eight common W-neighbors for every remaining source pair, and at most eight geometric intersections of the remaining cone-section curves on T.

## 3. Symmetric splitting and incidence estimate

Repeat the exceptional-pair splitting with the roles S,T and U,V exchanged. When the reverse planar target is tangent and a reverse source lies on it, its incident edges are O(1) for the same contact-line reason; remove those reverse sources at O(l) cost. The splits produce at most four bipartite subproblems (two choices of source color, two of target color). In each:

* any two source curves have at most eight geometric intersections after discarding planar generator components;
* any two distinct target points belong to at most eight source curves, by the symmetric common-W-neighbor argument, including the bounded generator-line case;
* each curve has bounded degree after projection to a plane. If T is a sphere, choose a stereographic pole off all curves and all target points. Such a pole exists: a cone cannot contain the whole sphere (its quadratic part has rank-one deviation from a scalar identity, or use the second-harmonic circle argument on differently oriented great circles). Projection yields algebraic equations of degree at most four after clearing denominators. If T is a plane they are degree at most two.

For precision about possible singular curves, a nonzero real plane polynomial of bounded degree decomposes its real zero set into O(1) simple arcs and O(1) exceptional points. One standard elementary proof factors out repeated factors, chooses a generic coordinate direction, and cuts at the finitely many singular or vertical-critical points (Bézout applied to a factor and its derivative, no shared factor in characteristic zero); between consecutive critical x-coordinates each factor has at most its degree many graph branches. Vertical line factors are already simple arcs. Intersections between factors can be cut at their finitely many points. The resulting number of arcs and exceptional points is bounded solely by degree. Exceptional incidences cost O(1) per source; every remaining target-point pair is on O(1) arcs, and every pair of arcs from distinct source curves has O(1) intersections. Arcs of one source can be chosen with disjoint interiors.

Apply the classical two-degrees-of-freedom point-curve bound (Pach–Sharir, *On the Number of Incidences Between Points and Curves*, Combinatorics, Probability and Computing 7 (1998), 121–127, DOI [10.1017/S0963548397003192](https://doi.org/10.1017/S0963548397003192)). For this k=2 case the standard crossing-lemma proof suffices: join consecutive incident points on each simple arc, discard bounded multiplicity parallel edges, and use the O(m^2) crossing bound and the crossing lemma to obtain O(l^(2/3)m^(2/3)+l+m) incidences. Endpoint perturbations and O(1) intersections per pair of arcs preserve that crossing order. With only a constant number of subproblems and O(m+l) removed incidences, this proves (1). The optional diagonal p=q contributes at most min(m,l), so excluding it does not affect the bound.

## 4. Inversion and summation for the original geometry

Fix anchor x in P. For any distinct y,z whose triangle xyz has circumdiameter one and all side lengths strictly below one, invert about x:

    p=(y-x)/|y-x|^2,  q=(z-x)/|z-x|^2.

Both have norm >1. Their line is tangent to the unit sphere: the squared distance to zero is |p cross q|^2/|p-q|^2=1 by the circumradius formula. The no-four-on-a-unit-circle restriction implies that each tangent line contains at most two of the inverted points. Indeed a tangent line written t_0+u t with |t_0|=|u|=1 and t_0 perpendicular u inverts to the circle centered at t_0/2 of radius 1/2 through zero; three distinct inverted P-points on it together with x would give four points on a unit-diameter circle.

Inversion takes each original supporting sphere to a sphere, or to a plane not through zero when the anchor is on the supporting sphere. This follows by substituting r=p/|p|^2 into |r-c|^2=R^2, giving

    (|c|^2-R^2)|p|^2 - 2c dot p + 1=0.

A radius-zero part has at most one point and can be handled directly in the linear terms. Let the inverted parts have sizes n_i<=|P_i|, total <=n. Apply (1) to every pair of parts. Summing gives at most

    O((sum_i n_i^(2/3))^2 + s n)
      = O(s^(2/3)n^(4/3)+s n)

ordered pairs at this anchor. Multiply by n anchors. This bounds all acute counted triples, and every circumdiameter-one triangle with all sides <1 (whether acute or obtuse). A counted triple that is not acute, or a circumdiameter-one triangle with a side equal to one, contains a unit pair. The [cross-sphere unit-pair lemma](cospherical-restricted-director.md) bounds the total unit pairs by O(s^(2/3)n^(4/3)+sn); multiplying by n handles all these remaining triples. No triangle on a unit-diameter circle can have a side exceeding one. Under the no-four restriction every G-circle has exactly three P-points. This proves both asserted upper bounds. The single-sphere construction gives the sharp F lower bound for all fixed s. QED.

## 5. Scope and next route

This is an author-level partial resolution, not an unrestricted original count or a novelty clearance. The incidence theorem is classical; the new claimed mathematical content is the two comparison-plane reduction, exhaustive spherical/planar exceptional-pair control and their application to sphere-supported configurations. A promising unrestricted next step is to identify a high-count configuration's rich-sphere decomposition, or replace spheres by more general low-degree supporting surfaces where the common-cone intersections are bounded after a controlled exception classification. Another independent route is a genuinely noncospherical construction with more than n^(7/3) counted triples. For s growing past n^(1/4), the present estimate alone does not improve the general O(n^(5/2)) bound. No claim to resolve G for all fixed s>1. No formal certificate or independent review yet.
