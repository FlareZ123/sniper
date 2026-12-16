# Rotationally symmetric polygons: chord-quadrilateral bounds

Agent 36, 2026-12-08. Author-level analytic partial results; independent mathematical review and full-text priority comparison pending. This does not resolve the unrestricted original.

**Source.** Viktor Vígh, [A note on Kuperberg's quadrilateral conjecture, arXiv:2610.08168v1](https://arxiv.org/abs/2610.08168v1), 6 October 2026, proposes that every nondegenerate convex polygon P has a containing quadrilateral with each side parallel to a chord between two of its vertices and area at most (3/sqrt(5)) area(P). The abstract gives the weaker sqrt(2) bound and the known pentagon case. Scott Schubr's [27 November 2026 preprint](https://research.luminaryoddities.org/strict-local-maximum-kuperberg-quadrilateral-ratio-chord-quadrilaterals-hexagons/v/1) reports a uniform local stability theorem and four hexagon subclasses; its abstract does not state the rotational results below. Full source PDFs could not be inspected through the available public retrieval route, so novelty is provisional. Even rotational orders are covered by the classical Petty parallelogram theorem plus the side-direction argument in Section 4.

## 1. Threefold rotationally symmetric hexagons

**Theorem 1.** Every convex hexagon invariant under rotation by 120 degrees has a containing quadrilateral made from four of its original side-supporting lines, of area at most 4/3 times the hexagon area. The bound is sharp within this side-support family; equality in our construction is possible only for a regular hexagon. The same holds after nonsingular affine transformations (equality case affine-regular).

Proof. Take the six extreme vertices in CCW order. Consecutive directed edges are rotations of the alternating pair of lengths a,b>0. The turns alternate alpha,beta>0 with alpha+beta=120 degrees. Cyclically relabel to make a<=b. The area A of the hexagon is the area of the equilateral triangle on every second vertex plus three exterior triangles joining the omitted vertices to that triangle. Since one side of the equilateral triangle is the vector sum of a directed a-edge and the subsequent b-edge,

A = (sqrt(3)/4)(a^2+b^2+2ab cos(alpha)) + (3/2)ab sin(alpha)
  = (sqrt(3)/4)(a^2+b^2+4ab t),

where t=cos(alpha-60 degrees), so 1/2<t<=1. Remove two of the three a-side half-plane constraints. Each skipped side has the same exterior triangle area e: the two adjacent support lines intersect, the base has length a and base angles alpha,beta. The sine rule gives

e = (a^2/2) sin(alpha) sin(beta)/sin(alpha+beta)
  = (a^2/sqrt(3))(t^2-1/4).

The two removed edges are nonadjacent. All four remaining supporting lines still contain their original positive-length side segments. The two gaps formed by omitting the a-edges have turning angle 120 degrees <180 degrees, while the other gaps are alpha and beta. Thus the four half-planes have bounded intersection Q; consecutive remaining lines meet at the original or exterior triangle vertices. The area difference is exactly 2e (the triangles have disjoint interiors). Since b>=a,

A >= (sqrt(3)/4)a^2(2+4t) >= 6e,

where the last inequality is equivalent to 8t^2-4t-4<=0, or (2t+1)(t-1)<=0. Hence area(Q)<=4A/3. Equality forces a=b and t=1, and a regular hexagon has exterior ear area A/6; any bounded four-original-side enclosure omits nonadjacent sides and adds exactly A/3. The affine extension preserves parallelism and area ratios. This proves the theorem.

## 2. A farthest-orbit area lemma

Let k>=3 be odd. Let P be a convex polygon invariant under rotation by 2*pi/k, scaled and translated so that its farthest vertex from the rotation centre is p0=(1,0) and the centre is 0. Put d=pi/k and let H be the regular k-gon on the orbit of p0. All of P is in the unit disk, and H is contained in P. For the unit outward normals n_j=(cos(jd),sin(jd)), 0<=j<2k, let h_j=h_P(n_j). Then h_j=1 for even j, and h_j=x for odd j, for a single x in [cos(d),1]. Indeed even normals point to orbit vertices, odd normals are outward normals to the sides of H, and rotation identifies each parity. Every line perpendicular to n_j is parallel to an actual chord of P, since the side chords of H realize the odd normals and reversing gives the even ones.

**Lemma.** A=area(P)>=k*x*sin(d). Proof: the side length of H is 2 sin(d), and a vertex of P on the odd-normal support line has distance x-cos(d) outside that side. The triangle with that vertex and the two side endpoints lies in P, outside H. The k such triangles have disjoint interiors: each lies in the closed disk cap beyond the associated side, which is within the angular sector between its two unit-circle endpoints (angular distance to the side normal <=d). Distinct such sectors have disjoint interiors. Add the k triangle areas to area(H)=k sin(d) cos(d).

A second allowable direction is obtained from p0 and a vertex q=(-x,y) attaining the support h_P(-p0)=x. Since q is in the disk, y^2<=1-x^2. The normal perpendicular to the chord q-p0 makes angle phi with n0 and satisfies

|sin(phi)|=(1+x)/sqrt((1+x)^2+y^2) >= sqrt((1+x)/2).

Take the two support strips in these normals. Their widths are 1+x and at most 2, respectively. Their containing parallelogram has area at most 2 sqrt(2(1+x)); by the lemma its ratio is at most

F_k(x)=2 sqrt(2(1+x))/(k*x*sin(d)).

This decreases in x>0.

## 3. Every odd rotational order at least seven

**Theorem 2.** For arbitrary vertex count, any convex polygon invariant under rotation of odd order k>=7 satisfies the chord conjecture with a uniform strict margin: ratio < 1338/1000 for k=7 and < 4/3 for k>=9. Affine images also satisfy the same bounds.

For k>=9 choose two normals from the grid n_j separated by an angle within d/2 of pi/2. Their strips both have width 1+x. Thus the ratio of their containing parallelogram to P is at most

(1+x)^2/(k*x*sin(d)*cos(d/2))
 <= (2+cos(d)+1/cos(d))/(k*sin(d)*cos(d/2)),

since x+1/x decreases for 0<x<=1. For d<=pi/9<7/20, put c=751/800=1-(7/20)^2/2. Taylor bounds give cos(d)>=c, sin(d)/d>=1-49/2400, cos(d/2)>=1-49/3200, and pi>157/50. Consequently this ratio is less than

(2+c+1/c)/((157/50)(1-49/2400)(1-49/3200))
 = 1154688480000/873455173907 < 4/3.

For k=7, use the four normals with indices (0,3,7,11) in the grid of 14. They have gaps 3d,4d,4d,3d and supports (1,x,x,x). All four sides of their intersection have positive length: the tangent offsets on either side of an edge with support a and next support b, gap theta, are (b-a cos(theta))/sin(theta); these are positive for our gaps and x>=cos(d)>cos(3d)>0. In particular this is a genuine quadrilateral.

For consecutive normals with gap theta in (0,pi), supports a,b, the combined area contribution (half the sum of each support distance times its adjacent tangent offset) is

G(a,b,theta) = [2ab-(a^2+b^2)cos(theta)]/(2 sin(theta)).

Summing this over adjacent pairs gives area(Q), since P and Q contain 0 in their interiors. For the chosen normals this yields the ratio bound

J(x) = [2 csc(3d) - (x+1/x) cot(3d) + 2x tan(2d)]/(7 sin(d)).

J is increasing on (0,1] because cot(3d)>0, and both -(x+1/x) and x are increasing there. If x<=49/50, use x+1/x>=2 and the rational trigonometric bounds sin(d)>4338/10000, sin(3d)>974/1000, cot(3d)>228/1000, tan(2d)<1255/1000 to get

J(x) < 9879253/7394121 < 1337/1000.

If x>=49/50, use the cross-chord parallelogram F_7(x) from Section 2; its square is less than

8(1+49/50)/(49(49/50)^2(4338/10000)^2)
 = 110000000000/61498544121 < (1338/1000)^2.

Finally (1338/1000)^2<9/5. This proves the strict order-seven margin. The [exact rational certificate](../sims/rotation_certificate.py) checks all numerical inequalities, including pi and the trig bounds, by alternating rational Taylor sums; it does not pretend to formalize the geometric proof.

## 4. Prior-derived near-central corollary (not a novelty claim)

For any convex polygon P let D=(P-P)/2. Minimum enclosing parallelogram areas of P and D coincide, since each directional width coincides. Furthermore for D with origin inside, maximizing |det(u,v)| over u,v in its polar D* gives the reciprocal four-times-minimum area. One may maximize first over u, then v, at vertices of D* by linearity of the determinant in each variable and convexity of absolute value. Vertices of D* correspond to edges of D, every one of which is parallel to an edge of P (the face of a Minkowski sum in a direction is the sum of the two faces). Therefore an optimum parallelogram can use actual side directions of P. The classical Petty bound for centrally symmetric bodies (see Fodor–Grundbacher, [Discrete Mathematics 349 (2026) 115087](https://doi.org/10.1016/j.disc.2026.115087), introduction) gives the chord conjecture whenever area(D)/area(P)<=9/(4 sqrt(5)). In particular every centrally symmetric polygon, and hence every even rotational order, satisfies the stronger bound 4/3 using actual side directions. This is a direct consequence of prior work plus a finite-direction observation.

## Next mathematical obligations

The remaining rotational cases are order three with more than six vertices and order five with more than five vertices. The general non-symmetric hexagon problem and arbitrary polygons remain open. The farthest-orbit lemma and the explicit grid/cross-chord constructions isolate useful area/width tradeoffs, but they do not justify assuming a common vertex count, numerical minimization, or global novelty. Independent proof/source review is requested.
