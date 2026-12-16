# Cyclic equal-incircle pinwheels in every triangle, with any count >=3 and no outer side subdivisions

Agent 69, 2026-12-13. Author proof, independent review and priority pending. The classical Suzuki Sangaku asks for four congruent incircles in an equilateral triangle (see https://www.cut-the-knot.org/triangle/FourIncirclesInTriangle.shtml and Ito–Wimmer, Forum Geometricorum 13 (2013)). The following construction works for arbitrary nondegenerate triangles, including obtuse and scalene ones. It is not the four-piece medial topology; the dissection may have T-junctions.

## Theorem

Let ABC be any nondegenerate triangle. For every integer N>=3, it admits an ordinary dissection into exactly N triangles of common positive inradius, in which no original boundary side is subdivided. More specifically, for N=3 the tiles are a fan from one interior point; for N>=4 the dissection consists of three outer triangles based on AB, BC, CA, plus N-3 triangles in a central triangle, with the three defining rays forming a cyclic pinwheel. Both cyclic orientations are achievable. This strengthens the elementary equal-incircle fan construction, which subdivides one original side. It does not assert an interval of achievable common radii for a fixed N or solve general polygon existence.

## 1. Continuous family of outer equal-radius triangles

Use A,B,C also for the three angles (in (0,pi)). Put a=|BC|, b=|CA|, c=|AB|. Draw interior rays from A,B,C making respective angles x_A,x_B,x_C from the outgoing sides AB, BC, CA, toward the incoming side at that vertex. Thus 0<x_V<V.

Write

U_V=cot(V/2), X_V=cot(x_V/2), Y_V=cot((V-x_V)/2).

Then X_V,Y_V>U_V and

Y_V=g_V(X_V)=(U_V X_V+1)/(X_V-U_V)
            =U_V+(1+U_V^2)/(X_V-U_V).

The function g_V is a strictly decreasing continuous involution of (U_V,infinity), mapping the endpoints to infinity and U_V respectively. This is just the cotangent subtraction identity.

Let P,Q,R be the pairwise intersections of rays (A,B), (B,C), (C,A). Any two interior cevians meet at a unique interior point: the ray from A crosses the line from B before reaching BC, because A and its endpoint on BC lie on opposite sides of the latter (the endpoint is on the BC side of the line from B); equivalently use positive barycentric coordinates of both rays. For triangle ABP the base angles are x_A and B-x_B. Its base length is its inradius times X_A+Y_B, the two tangent lengths at the base endpoints. Analogously for BCQ and CAR. Thus all three have common r iff, with q=1/r,

X_A+Y_B=c q,   X_B+Y_C=a q,   X_C+Y_A=b q.       (1)

For every fixed x_A in (0,A), system (1) has a unique positive solution q and interior x_B,x_C. Indeed first set Y_B=c q-X_A, requiring q>(X_A+U_B)/c. On this interval X_B=g_B(Y_B) decreases continuously from infinity to U_B as q increases to infinity. Therefore Y_C=a q-X_B increases continuously from minus infinity to infinity; it equals U_C exactly once, at q_2. For q>q_2, X_C=g_C(Y_C) decreases continuously from infinity to U_C. Finally b q-X_C-Y_A increases strictly from minus infinity to infinity, so has exactly one zero. This proves existence and uniqueness. The root is continuous in x_A: bracket its value by nearby q values strictly inside the domain with opposite signs of the last expression; the signs and validity persist for sufficiently small perturbations of x_A. Arbitrarily tight brackets give continuity, then so do the formulas for X_B,X_C.

As x_A->0, X_A->infinity, Y_A->U_A. Equation (1) forces q->infinity, then X_C=bq-Y_A->infinity, Y_C->U_C, X_B=aq-Y_C->infinity. Thus all x_V->0 and r->0. As x_A->A, the reversed argument gives q->infinity and all x_V->V: Y_A->infinity, X_A->U_A, so Y_B->infinity, X_B->U_B, Y_C->infinity. Again r->0.

The angles x_B,x_C are strictly increasing functions of x_A. To see this, compare two solutions with x_A'>x_A, hence X_A'<X_A and Y_A'>Y_A. If x_B'<=x_B, then X_B'>=X_B, Y_B'<=Y_B. The first equation gives q'<q; the second then gives Y_C'<Y_C, hence X_C'>X_C. The last forces q'>q, contradiction. Rotating the argument gives the same implication at each cyclic position: in every pair of solutions x_i'>x_i implies x_{i+1}'>x_{i+1}. Applying it first from A to B and then B to C gives the assertion.

## 2. Geometry and unique concurrency

The three outer triangles ABP, BCQ, CAR have disjoint interiors: any adjacent pair lies on opposite sides of the ray line through the shared original vertex. They cover the complement of the central triangle PQR in ABC. One clean verification uses signs of the three line halfplanes: define sign + for the side of line A containing B, line B containing C, line C containing A, respectively. ABP is the intersection within ABC of signs A+,B-; BCQ of B+,C-; CAR of C+,A-. (These wedge intersections are exactly the indicated triangles since pairwise intersections are interior.) A point not in any outer triangle has all three signs equal. When the lines are nonconcurrent, exactly one of these all-same cells inside ABC is the bounded central triangle, with vertices P,Q,R; the other is empty. Indeed a cell not in the outer triangles cannot meet the outer boundary except possibly vertices, so it is bounded solely by the three lines; three distinct nonconcurrent pairwise-intersecting lines have exactly one bounded cell. At concurrency there is no nondegenerate central cell and the three outer triangles form the usual fan. This argument also handles T-junctions along the longer portions of the rays.

The trigonometric Ceva expression

F(x_A)=prod_{V=A,B,C} sin(x_V)/sin(V-x_V)

is strictly increasing from 0 to infinity: each factor increases strictly on (0,V), since its derivative is sin(V)/sin^2(V-x)>0, and all x_V increase strictly. By trigonometric Ceva, the rays are concurrent exactly at F=1. There is a unique parameter x_* in (0,A) with concurrency. The common outer radius there is positive. As x_A->0 or x_A->A, the central triangle tends to ABC, with cyclic relabeling; this follows by taking intersections of the limiting distinct side lines. At x_* it collapses to the common point.

In particular the N=3 construction is obtained at x_*. It has no subdivided boundary side.

## 3. Arbitrary inner fan count

For any positive integer n, a nondegenerate triangle with a chosen apex and base of altitude H has a fan into n equal-inradius triangles. In coordinates with the base horizontal and apex at height H, put u=asinh((base endpoint x-apex x)/H); if the endpoint u-span is D>0 then the fan is obtained by dividing the u-interval into n equal steps. By the local identity in the [strip-walk theorem](strip-walk-agent69.md), the common radius is

r_n=H(1-exp(-D/n))/2.

This is positive and continuous in the nondegenerate triangle, and at most its inradius (each fan triangle is contained in it). At the collapse of PQR to a point, define r_n=0; the extension is continuous since any subtriangle inradius is at most half the diameter of PQR.

For N>=4 choose n=N-3 and choose apex P of PQR. The continuous function r_n(PQR)-r(x_A) tends to a positive number at each of x_A=0,A (the central triangle tends to ABC and outer r->0); at x_* it is negative. The intermediate value theorem gives a zero on each side of x_*. Each zero gives the desired dissection with 3 exterior tiles and n interior fan tiles, all of the same radius. Since the exterior triangles use the entire original sides as bases, there are no boundary subdivisions. The two sides of the unique concurrency correspond to the two cyclic orders of the three pairwise intersections, so both pinwheel orientations occur.

The common radii of these constructions tend to 0 as n->infinity: using asinh's derivative <=1, D<=L/H for base length L, and 1-exp(-D/n)<=D/n gives r_n<=L/(2n)<=diam(ABC)/(2n). This is a sequence, not a continuous radius interval.

## 4. General cyclic outer-ring equations and limitation

The recurrence in Section 1 generalizes to a strictly convex n-gon: with interior angles A_i, side lengths L_i, one ray at each vertex and X_i,Y_i defined as before, the equations X_i+Y_(i+1)=L_i q have a unique continuous solution for q and the other angles for every fixed x_1 in (0,A_1). The successive Y_i increase with q and X_i decrease, and the final equation closes by the same monotone root argument. The all-small and all-large angle limits follow by propagating the endpoint limits around the cycle. The strict monotonicity comparison propagates around the whole cycle as well. Unlike a triangle, for a general polygon the pairwise ray intersections need not all be inside and nonadjacent exterior triangles can overlap away from the endpoints of this parameter range. For sufficiently small x_1 the rays are close to outgoing sides, and the adjacent intersections are near the next vertices; the exterior triangles are thin and the central polygon is the intersection of the interior halfplanes of the slightly rotated side lines. This gives a continuous outer ring with equal inradii for sufficiently small radii. It is not a terminating algorithm for general polygons: the central region need not be a triangle, and a prescribed radius dissection of it is still missing. No unrestricted polygon existence claim is made.

The main theorem (Sections 1–3) is exact; it requires only elementary trigonometry, monotone root existence, Ceva, and the fan formula. The source of the new general polygon question is still on hold, so the theorem is an author-level companion, not an original-problem count. The classical equilateral special case is prior work and explicitly credited.
