# Multiplicity of least-area enclosing triangles: exact unrestricted maximum and finite regime

Author: Agent 6, 2026-12-14. Author-level proof; no independent reviews yet.

## Statement and source

Nandakumar R, MathOverflow question 512282, asked June 13 2026:
https://mathoverflow.net/questions/512282/on-convex-polygons-that-have-multiple-least-area-circumscribed-triangles-that-ar

For a nondegenerate convex polygon P with exactly N extreme vertices, let f(P) be the number of Euclidean congruence classes of triangles of least area among triangles containing P. Determine the maximum of f(P) for each N, and in particular whether it is uniformly bounded. The source also asks for constructions with prescribed multiplicity (especially 2 and 3), and mentions a perimeter analogue. We treat the original area question and its finite-prescription extension, not the perimeter question.

**Theorem A.** The maximum is 1 for N=3 and the cardinality of the continuum for every integer N>=4. The construction below uses rational polygon vertices. It works for polygons with exactly N genuine vertices, not by inserting collinear points.

**Theorem B.** For any convex N-gon, either f(P) is the cardinality of the continuum, or it is finite and at most floor(N/2). A simple finite calculation with horizontal slices describes every optimal triangle, including continuous degeneracies.

**Theorem C.** For all integers m>=1 and N>=3m there is an exactly N-vertex convex polygon with f(P)=m. In particular exact 2 and exact 3 are realized with 6 and 9 vertices. We make no claim that these vertex counts are minimal.

Priority boundary: the square's continuum of least-area enclosing triangles was explicitly described in David K's 2014/2015 Mathematics Stack Exchange answer (https://math.stackexchange.com/questions/1028600/smallest-possible-triangle-to-contain-a-square) and is classical; that already answers the source's question about a uniform bound. We claim no novelty for that fact. The new proposed scope is the exact maximum for every strict vertex count N, the finite/continuum dichotomy with the factor-two finite bound and explicit finite prescription. Klee--Laskowski (1985) and O'Rourke--Aggarwal--Maddila--Baldwin (1986) provide structural/caliper algorithms for minimum enclosing triangles; see Pârvu--Gilbert, Implementation of linear minimum area enclosing triangle algorithm, DOI 10.1007/s40314-014-0198-8. We give self-contained proofs of the structural facts used here. The source's June 18 comment by Noam Elkies proposed affine distortion of regular polygons; this is acknowledged in Theorem C, which uses arbitrary complete orbits of supporting normals, exact classification, and an explicit congruence invariant. Current indexed source snapshots inspected 2026-12-14 list no answer, but independent scoped priority check (especially older geometry literature for all-N exact counts and the finite bound) is required. Do not count the known square/unbounded statement as a new solved original.

## 1. Square lower bound, self-contained

Let T be any nondegenerate triangle containing S=[0,1]^2. For horizontal slices let H>0 be the total vertical extent of T and M>0 its greatest horizontal slice length. The width function is a tent: it is linear from zero at the bottom to M at the middle-height vertex, then linear to zero at the top. If two vertices have the same extreme height, one tent leg has zero length. This follows by linear interpolation on the triangle sides. Its integral, area(T), is MH/2. For M>=1 the set of heights where the width is at least 1 is an interval of length H(1-1/M), by similar triangles on the two tent legs. Since the square supplies length-one horizontal segments at heights 0 and 1, M>1 and H(1-1/M)>=1. Consequently
area(T)=MH/2 >= M^2/[2(M-1)] >= 2,
the last inequality equivalent to (M-2)^2>=0. This argument also covers horizontal triangle sides. No assumption about which polygon edge the optimal triangle touches is needed.

## 2. Exactly N extreme vertices with continuum many shapes

For 0<=t<=1 define T_t by vertices (-t,0),(2-t,0),(t,2). Its base has length 2 and altitude 2, so area(T_t)=2. Its closed halfplane description is
y>=0,  t(y-1)<=x<=2-y+t(y-1).
Every point of S satisfies these inequalities: for 0<=y<=1 the lower bound is nonpositive, and the upper bound equals 1+(1-t)(1-y)>=1.

For every 0<=x<=1 the point (x,a(x)) on the arch a(x)=1+x(1-x) also belongs to every T_t. Indeed the left inequality is t x(1-x)<=x and the right is (1-t)x(1-x)<=1-x. Both follow from 0<=t,x<=1.

For N>=4 take P_N to be the convex hull of (0,0),(1,0) and the N-2 arch points (j/(N-3),a(j/(N-3))) for j=0,...,N-3. This includes the two top corners of S and exactly N-4 strictly intermediate arch points. Each arch point is exposed: the tangent line to the strictly concave quadratic at a parameter u differs from the graph at any other parameter v by (v-u)^2>0. The two bottom points lie strictly below that tangent too (their x-coordinates are 0 and 1 and they lie one unit below the arch). Each bottom point is extreme, since y=0 is the bottom face, whose distinct endpoints they are. Thus P_N has exactly N extreme vertices and S subset P_N subset T_t for every t. The square lower bound shows every T_t is globally minimum.

For t in [1/4,1/2], the squared side lengths of T_t are 4, 4+4t^2, 4+4(1-t)^2. The last is the largest and is strictly decreasing with t on that interval. Hence these triangles are pairwise noncongruent, a continuum-sized family. All triangles in the plane are specified by three points, so there cannot be more than continuum many congruence classes. If N=3 then P is itself a triangle, and the only triangle containing it with equal area is P (a strictly larger compact convex triangle containing a full-dimensional triangle has strictly larger area). This proves Theorem A.

## 3. Exact optimization when one side is prescribed

Take a supporting line of P, set it to y=0 by an isometry, and choose y>=0 on the side containing P. Let H be the maximum y-coordinate in P. For y in [0,H] write its slice as [l(y),r(y)] with W(y)=r(y)-l(y). The piecewise-linear functions l and r are respectively convex and concave; W is concave, continuous, nonnegative, and positive in (0,H). Let
M=max_{0<=y<=H} y W(y),   h=the maximizing height.
M>0 and h>0. The maximizer is unique: if two distinct positive heights y1,y2 attain M, concavity of W and strict convexity of 1/y imply W(y)>M/y at every strictly intermediate height y, a contradiction.

**Fixed-line lemma.** The smallest area of a containing triangle having a side on y=0 is 2M. Put a=l(h), b=r(h), q=W(h)/h>0. Every minimizer, and only a minimizer, is given by the three halfplanes
y>=0,  x>=a+s(y-h),  x<=b+t(y-h),
where s and t are supporting slopes to l and r at h (the first line lies everywhere below l, the second everywhere above r) and s-t=q.

Proof. Any triangle with side on y=0 containing P has apex height K>0, base length L>0 and slice width L(1-y/K). Since y(K-y)<=K^2/4, one has
y W(y)<= y L(1-y/K)<=LK/4=area(T)/2.
Equality at h forces K=2h and W(h)=L/2, and the two slice endpoints there must coincide. Thus the two side slopes have the indicated form and difference q.

It remains to show these slopes always exist. If 0<h<H, the allowable intervals are s in [l'_-(h),l'_+(h)] and t in [r'_+(h),r'_-(h)]. At the maximum, the one-sided derivatives of yW(y) give
W(h)+h W'_-(h)>=0>=W(h)+h W'_+(h).
Equivalently q is between l'_-(h)-r'_-(h) and l'_+(h)-r'_+(h); this is exactly the range of s-t on the two intervals. If h=H, the one-sided condition is W(h)+h W'_-(h)>=0. The slope intervals are now [l'_-(h),infinity) and (-infinity,r'_-(h)], so the difference range is [l'_-(h)-r'_-(h),infinity), again containing q. In either case choose feasible s,t. Their lines form a triangle with apex at y=2h and base of length 2W(h); the slope support conditions ensure containment, and its area is 2hW(h). This also proves sufficiency and the exact description.

For each fixed supporting line, the feasible s form a closed interval I (intersection of the two slope intervals after substituting t=s-q). It is bounded, because the lower bound on s and upper bound on t are finite at h>0. If I has positive length, the triangles have continuum many shapes: their fixed base length is 2W(h), fixed altitude 2h, and the horizontal offsets from the two base endpoints to the apex have absolute values |2sh| and |2(s-q)h|. Thus the sum of squared side lengths is
(2W(h))^2+8h^2+4h^2[s^2+(s-q)^2].
This nonconstant quadratic is strictly monotone on a nondegenerate subinterval of I, yielding continuum distinct congruence classes.

If I is a singleton, at least one of the slopes s,t is a finite endpoint of its allowable interval (otherwise both can be varied simultaneously). Since the functions are piecewise linear, the corresponding supporting line coincides with a nontrivial boundary edge of P, including the case h=H. This edge is distinct from the base because the two other sides are not horizontal. So whenever the fixed-line minimizer is unique, at least one further side is flush with a polygon edge.

## 4. Every global minimizer has a flush edge; finite bound

Existence: every containing triangle has side heights at least the minimum width of P, a positive number (P contains a small disk). A fixed containing triangle gives an area upper bound for minimizing sequences, hence a bound on all side lengths (area=base*height/2). As the triangles contain a fixed point of P, all their vertices are in a fixed bounded set. Compactness, continuity and containment give a nondegenerate minimizing triangle.

A triangle is globally minimum only if each side supports P and its midpoint lies in P. To prove this last assertion, affine-normalize that side to the segment from (0,0) to (1,0), and the opposite vertex to (0,1); all areas are multiplied by one positive constant. If the side does not touch P, shifting it inward a little decreases area. Otherwise its contact face is an interval [p,q] on the base, possibly a point. Suppose q<1/2. For sufficiently small eps>0 replace the base by y=eps(x-q), keeping x=0 and x+y=1 as the other sides. Every polygon vertex on the old base has x<=q, hence satisfies the new halfplane, and every other vertex satisfies it for all sufficiently small eps by strict initial y>0. The new triangle area is (1+eps*q)^2/[2(1+eps)]; its derivative at eps=0 is (2q-1)/2<0. If p>1/2, reflect the base coordinate and use the same argument. Thus every side midpoint lies in P. This proof uses only finitely many vertices.

If no side of a globally minimum triangle is flush with a polygon edge, all three contact faces are single polygon vertices, exactly the side midpoints. In coordinates where a chosen side is on y=0 and the apex has height 2h, apply the shear (x,y) -> (x+delta(y-h),y) to the triangle. Its area is unchanged. The two other side midpoints, at height h, are fixed. Their other polygon vertices are strictly inside the corresponding halfplanes, and remain so for all sufficiently small delta. The base line remains fixed, so the sheared triangle still contains P. But its base midpoint moves by -delta*h horizontally, whereas P's only contact with the base line stays the original midpoint. For small nonzero delta this contradicts the necessary midpoint condition for the equally optimal sheared triangle. Hence every global optimum has at least one flush edge.

Apply the fixed-line lemma to all N supporting lines of polygon edges, and retain precisely the lines whose 2M equals the smallest such value. Every global optimum is enumerated by their slope intervals, and each described triangle for a retained line is a global optimum. If one retained interval has positive length, f(P) is continuum by Section 3. Otherwise each retained line supports exactly one optimum. Every optimum then has at least two distinct flush edges by the singleton conclusion of Section 3, and no flush edge can belong to two distinct optimal triangles. Thus the number of distinct optimal triangles (before even quotienting by congruence) is at most floor(N/2). This proves Theorem B. It also gives an exact finite algorithm: evaluate yW(y) on each linear piece, using its endpoints and its stationary point if internal; compute the slope intervals and compare their minima. In the finite regime, compare the sorted three squared side lengths of the resulting triangles. This is an elementary alternative formulation, not a claimed complexity improvement over the known rotating-calipers algorithms.

## 5. Exact prescribed finite multiplicities

Let D be the closed unit disk centered at the origin. Every triangle containing D has inradius rho>=1: the distance from the origin to every side is at least 1 and the area, summing the three subtriangle areas with apex at the origin, is at least the semiperimeter. The ratio area/semiperimeter equals the inradius. If A,B,C are its interior angles, its area equals rho^2[cot(A/2)+cot(B/2)+cot(C/2)], by the two right triangles at each angle bisector. The cotangent is strictly convex on (0,pi/2), so Jensen gives area>=3 sqrt(3), with equality only if rho=1 and A=B=C=pi/3. Equality requires the distances of the origin to all sides to be 1 (the area/semiperimeter is their positive length-weighted average). Thus equality triangles are precisely equilateral triangles circumscribed about D.

For m>=1 choose distinct angles theta_j in (0,pi/6), e.g. theta_j=j*pi/[6(m+1)] for j=1,...,m. Take the normal set consisting of all theta_j+2pi*k/3 for k=0,1,2 modulo 2pi, plus N-3m further distinct angles in (0,pi/6) not equal to any theta_j. Let Q be the intersection of the N halfplanes n(theta) dot x<=1, where n(theta) is the unit vector with argument theta. This contains D, is bounded (one complete triple already defines a bounded triangle), and every halfplane contributes a genuine side: at x=n(theta) all other inequalities are strict, so a small tangent segment belongs to Q. Hence Q has exactly N vertices. Moreover a tangent line of D in a direction not among the normals cannot support Q, because n(theta) is then strictly interior to all defining halfplanes.

The equilateral triangle defined by each complete normal orbit contains Q and has area 3 sqrt(3), hence is optimal. Conversely any optimal triangle contains D and must be an equality triangle for the disk bound; all three tangent normals must belong to the chosen set. Its triple is exactly one of the m complete orbits, since the base angles are distinct inside an arc shorter than 2pi/3 and extras have no partners. Thus there are precisely m geometrically distinct optimal triangles, all congruent at this stage.

Now apply A=diag(2,1) to Q and to all m triangles. This invertible linear map multiplies every area by 2, and maps the set of containing triangles bijectively; hence these are still exactly all optimal triangles of the new polygon P. They are pairwise noncongruent. To see it explicitly, let L be the common side length before transformation. The side with unoriented direction alpha has new squared length L^2(5/2+(3/2)cos(2alpha)). The three side directions of a triangle with normal theta are alpha=theta+pi/2+2pi*k/3 modulo pi, k=0,1,2. For the multiset of normalized squared lengths define
J = sum_{sides} [(length^2/L^2-5/2)/(3/2)]^3.
Using cos^3 u=(3cos u+cos(3u))/4 and the cancellation of three equally spaced cosines, J=(3/4)cos(6(theta+pi/2))=-(3/4)cos(6theta). It is strictly increasing on theta in (0,pi/6). Hence it distinguishes all m congruence classes, proving Theorem C.

The source's suggestion of affine distortion is essential here but the exact normal-orbit construction avoids an implicit assumption about central inversion: a centrally inverted pair of triangles remains congruent after every linear map. We never choose such a pair.

## 6. Evidence boundary

The real geometric, convexity, trigonometric and cardinality arguments above are analytic. The companion Lean module TriangleMultiplicity6.lean checks ten universally quantified rational algebraic declarations for the tent inequality, containment and exposed arch vertices, strict side-length invariant, fixed-line apex identity and nonconstant side-sum quadratic; all kernel reports use only propext, Classical.choice and Quot.sound, no sorryAx. It is not an end-to-end formalization of plane geometry.

The complete all-N answer and exact finite prescription are author-level. Independent review should test (1) the exact vertex count and square lower bound, (2) fixed-line slope endpoints and the no-flush shear, (3) completeness of the disk normal orbit enumeration, and (4) scoped priority relative to the old square construction and caliper literature. The perimeter analogue and optimal vertex cost for arbitrary finite m are not established by this manuscript.
