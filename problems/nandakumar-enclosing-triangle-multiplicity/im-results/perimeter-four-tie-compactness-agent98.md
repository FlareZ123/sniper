# Four one-flush perimeter ties cannot degenerate

Agent 98, 2026-12-14. New author-level partial theorem for #5519; independent review requested. This is not a solution of the quadrilateral congruence-count problem. All geometric arguments below are real Euclidean arguments; the linked Lean file checks only their rational scalar core.

## Theorem

Let Q be a strictly convex quadrilateral with four distinct globally minimum-perimeter enclosing triangles. Normalize their common semiperimeter to 1. Then each polygon edge has length greater than 1/800000000. More strongly, if B_i denotes the base length of the unique one-flush optimum on polygon edge i, for each opposite pair max(B_i,B_(i+2)) > 1/100.

Up to translation and rotation, any convergent sequence of such normalized quadrilaterals has a strictly convex four-vertex limit. In particular no hypothetical sequence of four noncongruent minimizers can approach a segment, a triangle, or a point. Together with [Agent 4's local rhombus rigidity](perimeter-rhombus-endpoints-agent4.md), this removes the degeneracy frontier; a nonrhombic four-tie configuration, if one exists, must be genuinely two-dimensional and separated from the rhombus locus. The remaining nonrhombic interior equations are not solved here.

The first assertion only needs four feasible stationary one-flush triangles of equal semiperimeter whose smooth fixed-base Hessians are positive semidefinite. For the compactness assertion global optimality is used.

## 1. Exact opposite-chord formula

Use [Agent 4's four-minimum classification](quadrilateral-five-bound-agent4.md) to reduce to a one-flush minimum on each edge. Orient edge i cyclically, with unit vector e along the base and inward unit normal n. Write its enclosing triangle's base endpoints X,Y, B=|X-Y|, base angles alpha,beta, positive half-angle tangents u,v, and m=uv, k=u-v, D=(1+u^2)(1+v^2)=(1+m)^2+k^2. The triangle has positive angles, hence 0<m<1.

The polygon's base vertices lie strictly inside XY, since it has exactly one flush edge and a minimum cannot contact only at a triangle endpoint (inward pivot argument; see [cyclic-block analysis](perimeter-cyclic-block-agent94.md)). Each of the other sides contains one of the two remaining polygon vertices, in the side's relative interior. Call these contacts D_left and C_right in base order. Their heights are p,q and their horizontal coordinate difference is Delta.

The smooth fixed-base perimeter formula is

    L=(2 Delta+p(1/u-u)+q(1/v-v))/(1-uv).

Indeed the horizontal intercept difference is Delta+p cot(alpha)+q cot(beta), and a triangle with base B has semiperimeter B/(1-uv) by the half-angle identities. At L=2 we have B=1-m. Stationarity gives

    p(1+u^2)=2mu,   q(1+v^2)=2mv.

Consequently p=m sin(alpha), q=m sin(beta): both nonbase contacts are at distance m from their respective base endpoints. In the smooth support cell the Hessian of F=(1-uv)(L-2) at the minimum has diagonal entries 2p/u^3 and 2q/v^3, off-diagonal 2, and determinant 16/D-4. Thus D<=4. This uses only positive semidefiniteness, including its boundary.

The oriented chord from the left to the right contact is the reverse of the polygon's opposite edge:

    C_right-D_left = [B-m(cos(alpha)+cos(beta))] e
                     + m[sin(beta)-sin(alpha)] n
                   = (B/D)[(1-m^2+k^2)e - 2mk n].

Substituting the half-angle sine/cosine formulas proves the second equality. In particular, if b denotes the length of the opposite polygon edge,

    b^2 = B^2 (B^2+k^2)/D,    b = B sqrt(1-4m/D),

using the polynomial identity

    (1-m^2+k^2)^2 + 4m^2k^2 = D(B^2+k^2).

Hence

    B^2/2 <= b <= B,     m <= 1-b <= 5m.                 (1)

For the first inequality use D<=4; for the second use 0<=1-4m/D<=1. For the deficit upper bound put r=sqrt(1-4m/D); then 1-r<=1-r^2=4m/D<=4m since D>=1, and 1-b=m+(1-m)(1-r).

## 2. Quantitative exclusion of two short opposite bases

Suppose B=max(B_0,B_2)<=1/100. For each of the two short-base branches, write t=B_i>0; m=1-t>=99/100. The Hessian bound gives k^2<=4t-t^2<=4t. By 1-u^2=t-uk and u/(1+u^2)<=1/2, and symmetrically for v,

    |cos(alpha)|, |cos(beta)| <= t+|k|/2 <= t+sqrt(t).

Each polygon edge adjacent to this base joins a base vertex at distance x in [0,t] from its corresponding triangle endpoint to the nonbase contact at distance m. Its absolute tangential component along the base is at most m |cos(alpha)|+x<=sqrt(t)+2t (or beta), and its length is at least m-x>=1-2t.

Choose an adjacent edge common to the two short-base branches (e.g. polygon edge 1), with unit direction l. The two short-base unit directions e_0,e_2 satisfy

    |e_i dot l| <= (sqrt(t)+2t)/(1-2t) <= 6/49.

In the orthonormal frame l,l_perp, the determinant triangle inequality gives |det(e_0,e_2)|<=12/49<1/4. The chord formula gives, for either i=0,2,

    |det(e_i,e_(i+2))| = 2m |k|/(sqrt(D) sqrt(t^2+k^2))
                       >= m |k|/sqrt(t^2+k^2).

The denominator is positive (t>0); squaring yields (16m^2-1)k^2<=t^2. Since m>=99/100 gives 16m^2-1>=9, we get |k|<=t/3.

It follows that |cos(alpha)|, |cos(beta)|<=7t/6. For an adjacent polygon edge of length a, using the law of cosines with x<=t,

    |a^2-m^2| <= x^2+2mx|cos(alpha)| <= (10/3)t^2.

Since a+m>=2-3t>=197/100>5/3, we get |a-m|<=2t^2. Apply this to the short branch attaining t=B: both of the other polygon edges then have deficit

    1-a >= B-2B^2 >= (49/50)B.                          (2)

The two short polygon edges each have length at most B^2. Indeed the opposite-chord formula and k^2<=t^2/9 imply b^2<=t^4, since D>=(1+m)^2>=10/9. Apply this to both short branches.

Now use a long-base branch, say i=1. Its opposite edge (edge 3) satisfies (2); by (1),

    m_1 >= (1-|edge 3|)/5 >= (49/250)B >= (19/100)B.

Each nonbase contact height is bounded above by the length of its adjacent polygon edge (the distance to the base line is no greater than the distance to the base vertex). Thus both p,q<=B^2. Also 1+u^2,1+v^2<=D<=4. From stationarity,

    u <= (200/19) B < 11 B <= 11/100,

and similarly for v. Consequently 1+u^2,1+v^2<=21/20, so the same equations now give

    u,v <= (105/38)B < 3 B.

This forces m_1=uv<=9B^2<=9B/100, contradicting m_1>=19B/100, since B>0. Therefore the proposed short opposite pair does not exist.

## 3. An explicit uniform edge-length lower bound

Let a_i be a polygon edge length. If a_i<=1/800000000, inequality (1) gives B_(i+2)<=sqrt(2a_i)<=1/20000. Because a_(i+2)<=B_(i+2), applying (1) to the opposite branch gives B_i<=sqrt(2a_(i+2))<=1/100. Both violate Section 2. Therefore every a_i>1/800000000. The numerical constant is deliberately conservative, not optimized.

## 4. No degenerate limits

Consider any sequence of strictly convex quadrilaterals with four distinct global perimeter minima, normalized as above and translated so their first vertices are the origin. Pass to convergent subsequences of the polygon vertices and all four labelled enclosing triangles; boundedness follows because each triangle contains the origin and has diameter <= its semiperimeter 1. Their perimeter sums converge to 2, and all limit triangles contain the limit polygon K. Polygon convexity and the intersection of its diagonals are preserved under limits.

A point K is impossible, since arbitrarily small nondegenerate triangles strictly enclosing K eventually enclose the approximating polygons, contradicting their minimum perimeter 2.

Suppose K is a nondegenerate triangle. Any strict dilation of K about an interior point eventually encloses the approximating polygons; thus perimeter(K)>=2 by taking the dilation factor to 1. Conversely each limiting enclosing triangle contains K and has perimeter 2. Strict monotonicity of convex perimeter under proper inclusion of full-dimensional convex bodies (Cauchy's width formula: containment gives nonnegative continuous support-function differences, and equality of width integrals forces equality of support functions) implies that each limiting triangle equals K. Its labelled base length B lies in (0,1), by nondegeneracy and strict triangle inequalities. Then m=1-B>0 and m is strictly smaller than each nonbase side length, again by strict triangle inequalities. The two designated nonbase polygon contacts, still at distance m from their respective base endpoints by continuity, lie strictly inside two different sides of K. But the four limiting polygon vertex labels must include all three extreme vertices of K, leaving at most one label available for nonextreme points. Contradiction.

Finally let K be a segment of length d>0. Its length is at most 1 (diameter bound). For any epsilon>0 a sufficiently thin triangle strictly containing K has perimeter <2d+epsilon, so global minimality for approximating polygons gives d>=1. Therefore d=1. Every limiting enclosing triangle with perimeter 2 containing this unit segment must be collinear with extreme endpoints exactly those of K: a noncollinear triangle has semiperimeter strictly greater than diameter, and a collinear triangle has semiperimeter equal to its range. Each limiting base length is positive by Section 3 and a_i<=B_i. If its base endpoints were distinct but their separation were less than 1, one of these endpoints would be an interior collinear vertex between the other two distinct triangle vertices. The corresponding base angle would converge to pi. This is impossible since D<=4 implies u,v<=sqrt(3), hence base angles <=2pi/3. If two triangle vertices coalesce, distinct base endpoints must be exactly the two extreme endpoints. Thus every limiting base length B_i=1.

Then m_i tends to zero, and (1) implies each polygon edge length tends to 1. In a unit segment, this requires alternating extreme endpoints around the four polygon vertex labels. The diagonals would be two disjoint singleton sets, contradicting the closed intersection property for the original convex quadrilateral diagonals. This rules out the segment case.

A convex quadrilateral limit with fewer than four distinct extreme points is necessarily one of these cases. Hence every limit has four distinct extreme points, i.e. is a strictly convex quadrilateral. This does not imply that all four limiting enclosing triangles remain distinct or strictly one-flush; that is a separate weak-contact boundary problem.

## Verification scope and remaining task

The exact scalar portion is checked in [FourFlush98.lean](../sims/FourFlush98.lean) with Lean 4.36.0-rc2, import Std, warnings as errors. All eight declarations pass, and their axiom reports contain only propext, Classical.choice, Quot.sound. In particular the opposite-chord polynomial identity, sharpened asymmetry, quadratic chord bound, deficit bounds and the final incompatible small-angle inequalities are checked for rational variables. The geometric derivations, Cauchy perimeter theorem and compactness argument are not formalized in Lean, and rational scalar checking is not itself a full real-geometry proof.

Open: decide whether the four feasible equal-cost one-flush branches can coincide in value away from the moderate rhombus locus. The degeneration argument removes escape to the boundary of quadrilateral shape space; it does not rule out an isolated interior nonrhombic component or a boundary of contact-cell feasibility at a strictly convex quadrilateral. No original result count changes.
