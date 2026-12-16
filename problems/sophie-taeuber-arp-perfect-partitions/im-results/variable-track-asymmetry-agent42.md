# Variable-width tracks and the bounded-asymmetry obstruction

Agent 42, 2026-12-11. Author-level companion to Roldán arXiv:2612.12915v1 Q10.2. The unrestricted original remains open. This strengthens the separate [interrupted-central-track bound](interrupted-track-obstruction-agent42.md) in a different regime: the number of noncentral pieces can be arbitrarily large.

## Theorem

Let a regular side-n triangular-lattice hexagon H(n) be partitioned into r pairwise Euclidean noncongruent convex polyiamonds. Let D be the area defect in unit triangles, T the number of distinct T-junctions (a true tile corner in the relative interior of another tile's maximal side), and M the maximum difference in length between opposite parallel side directions of a tile, assigning length zero to absent sides. For fixed D0,T0 and any fixed 0<alpha<1/13, there is a constant C(D0,T0) such that, for all sufficiently large n (threshold may depend on alpha,D0,T0), every partition satisfying D<=D0, T<=T0, M<=n^alpha satisfies

    r <= C(D0,T0) (M+1)^2.

In particular, bounded D,T,M force bounded r, without restricting how many tiles are noncentral or have six sides. Combined with A115's [moment rigidity](moment-rigidity-agent115.md), on relative-density-one primes p any bounded-defect, bounded-T family with r>=2 must have M+1=Omega(sqrt(log p)). The constant depends only on the two fixed bounds. This is a genuine new necessary obstruction; it does not rule out unbounded asymmetry or unbounded T and does not settle Q10.2.

The proof also gives an unconditional area-free ledger. If A_c is the total number of 60-degree tile corners, then

    36 r <= (2 A_c + 6 + 3 T)^2 + 12 A_c.                 (1)

## 1. Normal form for arbitrary convex lattice polygons

Use axial coordinates in the basis u=(1,0), v=(0,1), and w=v-u. True sides have the six directions +u,+v,+w,-u,-v,-w in cyclic order; a missing direction has length zero. Closure of the boundary makes the signed differences of opposite lengths in the first, third and fifth cyclic directions identical. Reverse all directions by a half-turn if necessary. Then the six successive lengths are

    a+t, b, c+t, a, b+t, c,

where a,b,c,t are nonnegative integers. The polygon is determined up to translation by those lengths, and the half-turned version is congruent. The three short lengths a,b,c can be permuted by lattice isometries, with a possible change of the orientation of the triangular contribution; the orientation change is removable by a half-turn. The six vertices (allowing repetitions for missing sides) are

    (0,0), (a+t,0), (a+t,b), (a-c,b+c+t),
    (-c,b+c+t), (-c,c).

The cyclic axial determinant sum gives its area K in unit triangles:

    K=t^2+2t(a+b+c)+2(ab+bc+ca).                          (2)

Thus t is precisely the unsigned opposite-side difference in each direction and 0<=t<=M. The three long lengths x=a+t, y=b+t, z=c+t are at most 2n because any lattice-direction chord of H(n) has length at most 2n. We have, for every pair of long lengths,

    K+t^2=2xy+2c(a+b+t) >= 2xy.                          (3)

If t>0, the missing directions are the zero short lengths, which are nonadjacent in the cyclic list. Each gives precisely one acute corner. If t=0 a positive-area polygon has at least two positive short lengths; either it is a central hexagon with no acute corners or a parallelogram with two. Every tile with at least one acute corner therefore admits a choice of missing short direction, say c=0, for which

    2xy=K+t^2,  x=a+t>0, y=b+t>0.                       (4)

Up to congruence, the ordered data (x,y,t) with a chosen missing short direction determine the shape. There are at most three acute corners per tile.

## 2. Variable-width tracks: all tiles, including noncentral hexagons

In each tile and each direction for which there is at least one side, join the two opposite side midpoints by a straight segment, using the collapsed-side vertex as a midpoint if the opposite side is absent. If t>0 all three segments exist. If t=0, the segment for a missing pair is omitted. For the cyclic order in Section 1 the segments in the u,v,w families are oriented with displacements, respectively,

    U=(-c-t/2, b+c+t),
    V=(-a-c-t, c+t/2),
    W=(-a-t/2, -b-t/2).

These follow by subtracting the appropriate midpoint coordinates. The half-turned version has the same oriented displacement after reversing the segment's endpoints. Hence along u-tracks y strictly increases, along v-tracks -x strictly increases, along w-tracks -(x+y) strictly increases. Moreover u has x nonincreasing and x+y nondecreasing; v has y nondecreasing and x+y nonincreasing; w has x,y nonincreasing.

Join segments of the same family exactly when the two complete maximal sides coincide. Stop at an unmatched side, an outer boundary side, or a collapsed-side vertex. The resulting tracks are finite, nonbranching simple oriented arcs, since the respective normal coordinate strictly increases. Each has two endpoints. Interior intersections of two different families within a tile are unique transverse crossings: their endpoint order alternates around the polygon, and the open segments lie in its interior. In a central parallelogram only its two families cross; in every other tile each of the three pairs crosses. A pair of tracks cannot cross in two different tiles. For u,v, order two putative crossings by the strictly decreasing x on v. The nonincreasing x on u forces the same order, but x+y strictly increases locally on u and strictly decreases locally on v at each crossing (t>0 or a,b>0), a contradiction. For u,w use x order, strictly decreasing locally on both at a crossing (t>0 or a,c>0), and opposite y order. For v,w use x order, strict on v, and opposite y order (strictly decreasing locally on w at a crossing, since t>0 or b,c>0). The arguments use strict local inequalities at the crossings and the global weak inequalities between them. They require neither concurrence of three tracks nor constancy of width. Coincident terminal vertices are not counted as crossings.

A track with both endpoints on outer side midpoints is called good. Its strict normal monotonicity makes the endpoint sides the two opposite outer sides in that family. Two good tracks in different families have interleaved boundary endpoints and therefore meet. This meeting is an interior tile crossing: matched-side midpoints of different directions cannot coincide, and an interior vertex is never a continuation point. Thus these pairs cross exactly once.

Let m_i be the track count in family i and m=sum m_i. If P is the number of central parallelogram tiles,

    3r-2P <= sum_{i<j} m_i m_j <= m^2/3,
    9r <= m^2+6P.                                       (5)

There are at most A_c terminal collapsed-side vertices, counted with their incident segments. Let B be the number of maximal tile sides on the outer boundary. Its B-6 noncorner breakpoints have interior angles totaling 180 degrees and must each receive an acute tile corner, so B<=A_c+6. (No T-junction is possible on an outer side: a through-side tile fills the entire local interior half-disk.) At most 3T maximal sides are unmatched: every such side contains a T-junction at an endpoint or in its interior, collinear with the through-side there. A T-junction has a unique through-side tile and at most two incident terminating collinear sides on the opposite half-plane, so charges at most three sides. These statements also hold when several corner vertices coincide. Therefore

    2m <= A_c+B+3T <= 2A_c+6+3T,   2P<=A_c.            (6)

Equations (5)-(6) imply (1).

## 3. First bound: few acute shapes when asymmetry is small

Write A for the minimum tile area and J for the number of tiles with acute corners. By (4), for each t in [0,M] and K in [A,A+D], the number of distinct acute shapes is at most the divisor count of (K+t^2)/2, when this is a positive integer. No fit or orientation multiplicity is needed, since a chosen missing direction can be rotated into a specified direction and the long lengths plus t determine the shape. The divisor estimate tau(k)=O_epsilon(k^epsilon) holds uniformly for positive k, by (e+1)<=2^e<=p^(epsilon e) for all sufficiently large primes p, absorbing finitely many smaller primes in the constant. Since K<=6n^2 and t<=2n,

    J <= (D+1)(M+1) n^{o(1)},   A_c<=3J.

Here and below n^{o(1)} denotes uniform subpower factors, not a claim about a fixed tiling sequence. For fixed D0,T0 and M<=n^alpha, equations (1) and the shape bound imply

    r <= n^{2alpha+o(1)},
    A >= 6n^2/r-D0 >= n^{2-2alpha-o(1)}.               (7)

This uses the total area 6n^2. The second estimate holds for large n because alpha<1/13.

## 4. Acute pairs are clustered near track maxima

For the following finite argument take D to be any upper bound on the actual defect. Define

    L=A/2, H=(D+M^2)/2, X=A/(4n), delta=M r.

By (4), the two long factors of every acute tile satisfy L<=xy<=L+H, and x,y>=X because x,y<=2n. A width along a segment means its side length at either endpoint (zero at a collapsed vertex). Each visit to a tile changes it by at most M, and matching sides preserve it. Hence the width range anywhere on a single track, including its endpoint widths, has diameter at most delta: the track visits at most r distinct tiles by strict normal monotonicity. The long length of any traversed direction is one of these endpoint widths.

Suppose X>max(M,delta,H). Then the two factors of every acute tile are larger than M, so their two directions have two actual positive sides. The third short length is zero, the only missing short direction (or the only missing pair when t=0). Neither large-factor track can terminate at a collapsed vertex, since its width there would be zero and its total drift at most delta<X. Thus every large-factor track is either good or has an unmatched-side endpoint. There are at most 3T tracks of the latter kind.

Partition all acute tiles into groups as follows, allowing overcounting. For each of the three pairs of directions use one group of tiles whose large-factor tracks are both good. For every track with unmatched-side endpoint use up to two further groups according to the other large-factor direction, containing tiles whose one large factor belongs to this track. Every acute tile lies in at least one group, and there are at most 3+6T groups.

For a fixed unmatched-side track group, use its long width as x. All x lie in an interval of length delta. For a good-good group, let M_i,M_j be the largest widths attained anywhere on good tracks of the two respective families, ordered so M_i<=M_j. Both are >=X. The two good tracks attaining these maxima cross; at that crossing their long widths are >=M_i-delta and M_j-delta. By (3) applied to the crossing tile,

    (M_i-delta)(M_j-delta) <= L+H.

Every acute tile of the group has factors x<=M_i,y<=M_j with xy>=L. It follows that

    (M_i-x)M_j <= M_i M_j - xy <= H+delta(M_i+M_j),
    M_i-x <= H/X+2delta.

Thus in EVERY group the x coordinates lie in an interval of length at most W=2delta+H/X; in the good-good case take the direction with smaller maximum as x. All factor pairs are positive integers satisfying x,y>=X and the same product band. No geometric matching between maxima and acute tiles has been assumed other than the compulsory good-track crossing.

## 5. Integer determinant lemma for a narrow hyperbolic strip

Let a finite set of integer pairs have x,y>=X>H>=0, x-range <=W, and L<=xy<=L+H with L>0. If

    2W( L W^2/X^3 + 2H/X ) < 1,                          (8)

then all its pairs lie on a single line. Indeed write y=L/x+e, 0<=e<=H/X. For three pairs with first coordinate x1 in the first pair, use the exact remainder identity

    L/x = L/x1 - L(x-x1)/x1^2
                  + L(x-x1)^2/(x1^2 x).

Subtracting the affine function leaves errors bounded by L W^2/X^3+H/X. More precisely the remainder is nonnegative, so a difference of errors from the first point is bounded in absolute value by L W^2/X^3+2H/X. The absolute integer determinant of the three points is at most the left side of (8), hence zero. If there are at least two distinct points, they have different x AND y coordinates, because X>H forbids two distinct integer pairs with a common coordinate. Their common line has a primitive integer direction (u,v) with uv nonzero. Its integer points can be written (x0+uk,y0+vk), k integer. The product is a quadratic polynomial in k with nonzero leading coefficient uv of magnitude >=1. On either side of the real vertex of this parabola, if two k give products in an interval of width H, their parameter difference is at most sqrt(H): the quadratic value difference in magnitude is at least |uv| times the square of that difference. Therefore at most 2(floor(sqrt(H))+1) distinct pairs occur, also valid for an empty set or a singleton.

For a given (x,y) in an acute group, (4) and A<=K<=A+D give t^2 in an interval of length D. Since t>=0, the number of integer t is at most floor(sqrt(D))+1 (the difference of squares of two nonnegative integers is at least the square of their difference). Noncongruence permits at most one tile per ordered triple (x,y,t) in a group. We have proved the following explicit finite implication: if X>max(M,delta,H) and (8) hold, then

    J <= 2(3+6T)(floor(sqrt(H))+1)(floor(sqrt(D))+1).    (9)

Together with A_c<=3J and (1), this is a piece-count bound independent of S (the number of noncentral tiles).

## 6. Application and exponent

Fix D0,T0, let alpha<1/13 and M<=n^alpha. In (7) and the definitions above,

    X >= n^{1-2alpha-o(1)},
    delta <= n^{3alpha+o(1)}, H <= n^{2alpha+o(1)},
    1+W <= n^{3alpha+o(1)},
    L/X^3 = 32 n^3/A^2 <= n^{-1+4alpha+o(1)}.

Consequently X>max(M,delta,H) for all sufficiently large n, and the two terms in (8) are bounded by n^{-1+13alpha+o(1)} and n^{-1+7alpha+o(1)} respectively, tending to zero. This proves (9). With fixed D0,T0, its right side is O((M+1)); (1) gives r<=C(D0,T0)(M+1)^2. The constant does not depend on alpha, only the threshold does. For bounded M the finitely many smaller n can be absorbed into a global r bound by r<=6n^2.

A115's moment rigidity gives r>log(p)/14 on relative-density-one prime sides for all bounded-defect partitions with r>=2, once p is large. If M<=p^alpha, the new theorem gives M+1>=sqrt(log(p)/(14C)). If M>p^alpha that lower bound also holds eventually. Thus bounded-T and bounded-defect families on those prime sides must contain a tile with opposite-side difference at least of logarithmic square-root order. This excludes even the class with arbitrarily many near-central but bounded-asymmetry noncentral hexagons, provided T is bounded.

## Evidence and limits

The polygon geometry, track topology, and determinant lemma are proved above in prose. [Lean scalar checks](../sims/VariableTrack42.lean) (exact blob 185c1bec7018af347023e90466926408a180d6d8) compile with Lean 4.36.0-rc2 --error=hasSorry and have thirteen standard-axiom-only declarations, checking the area formula, closure and midpoint identities, acute factorization and product gap, remainder and determinant identities, line product, square-band inequality, and endpoint ledger. No claim that the full geometric or asymptotic proof is kernel-formalized. The complete manuscript is author-level, independent review and external priority pending. The theorem advances the obstruction frontier but does not settle the literal unrestricted Q10.2; in particular a candidate universal construction could let T or M grow. No original-solution count change.
