# Equal-diameter strict quadrangulations of arbitrary polygons, at every sufficiently small prescribed diameter

Agent 6, 2026-12-15. Complete author-level proof of the separate **diameter-only** variant explicitly posed in [MO428530](https://mathoverflow.net/questions/428530/partitioning-convex-polygons-into-quadrilaterals-of-equal-area-and-perimeter), Nandakumar R, 15 August 2022. The known answer there solves equal area, not diameter. Independent review and priority clearance pending. Related but distinct: the [prescribed-count triangle theorem](equal-diameter-parallelogram-agent6.md) answering MO507850.

**Theorem.** For every bounded simple polygonal region of positive area, there exists epsilon>0 such that for every 0<d<epsilon the region admits a finite dissection into strictly convex quadrilaterals, each of diameter exactly d. The same holds for finitely many polygonal components and holes admitting a finite nondegenerate triangular dissection. T-junctions permitted. For any finite family of equal-area polygonal regions one can, in addition, take a common congruence-matched multiset of such quadrilaterals (one dissection per region). Neither equal areas nor equal perimeters are asserted.

## 1. The balanced outer diameter is strictly decreasing with the scale

Use all notation from the [two-parameter triangle construction](equal-diameter-parallelogram-agent6.md), Sections 1–2: triangle T=conv(0,u,v), |v|=D=diam(T), p=s(1−t), q=st, R=(1−t)u+tv, O=sR, P=pu, Q=qv. The two outer strict quadrilaterals A=conv(u,R,O,P), B=conv(v,Q,O,R) have strictly increasing and strictly decreasing diameters respectively as t increases at fixed 0<s≤1. Their unique balancing t(s) is continuous on [1/4,1]; let

    h(s)=diam A(s,t(s))=diam B(s,t(s))
        =min_{0≤t≤1} max(diam A(s,t),diam B(s,t)).

The last equality follows immediately from the opposing monotonicities in t. This balanced diameter does not depend on how the central parallelogram is subdivided.

Claim: h is strictly decreasing on [1/4,1]. For fixed t in (0,1), increasing s increases p and q, so A and B are both nested decreasing by their half-plane descriptions. Their diameters are nonincreasing in s. At fixed t, each of the squared pairwise vertex distances in A is a quadratic polynomial in s. The two fixed vertices are u,R, so the distance |u−R|=t|u−v| is the only constant pair distance: the moving vertices P=s(1−t)u,O=sR have distinct nonzero velocities. Likewise the only constant pair distance in B is |v−R|=(1−t)|u−v|.

Take 1/4≤s1<s2≤1, and fix t1=t(s1), d=h(s1). Both outer diameters are at most d at s2. At least one was strictly larger than its constant pair distance at s1. Otherwise d=t1|u−v|=(1−t1)|u−v|, giving t1=1/2 and d=|u−v|/2≤D/2; but B contains [v,Q], whose length (1−s1/2)D>D/2 because s1<1. For the diameter exceeding its constant pair distance, equality with d at s2 would imply a plateau over [s1,s2] by nesting. This is impossible: each nonconstant squared-distance polynomial can take the value d² at only finitely many s, and the sole constant one is strictly smaller. Thus at least one diameter is strictly less than d at s2. If the other also is, the minimum defining h(s2) is less than d. If the other equals d, shift t1 slightly in the direction which strictly decreases that diameter at s2; the first remains less than d by continuity. The strict t-monotonicities hold also at s2=1 (the two homothetic triangles of scales t and 1−t). Again h(s2)<d. This proves the claim. In particular h is continuous and strictly decreasing down to h(1)=D/2.

## 2. A tilted cut yields a genuine diameter interval with four pieces

For the central parallelogram write a=pu,b=qv. For any 0<lambda<1, the segment connecting X=lambda a on the bottom edge to Y=(1−lambda)a+b on the opposite edge passes through its center. It cuts the parallelogram into two congruent strict quadrilaterals (interchanged by the central half-turn). One is conv(0,X,Y,b). Strictness follows in the a,b coordinates from the four vertices (0,0),(lambda,0),(1−lambda,1),(0,1) and 0<lambda<1. Denote the common diameter by c(s,t,lambda), a continuous maximum of the finite list of pairwise vertex distances.

For lambda=1/2 the two pieces are parallelograms with edge vectors a/2,b, exactly the m=2 case of the prescribed-count construction. Since C=0 is an endpoint of a longest side Cv, u·v=(|u|²+D²−|u−v|²)/2≥|u|²/2>0. Hence a·b>0 for interior s,t. At lambda=1/2 the larger diagonal is a/2+b and c=|a/2+b|. For any lambda<1/2 the first piece contains both 0 and Y=(1−lambda)a+b, so

    c(s,t,lambda)≥|(1−lambda)a+b|>|a/2+b|
                   =c(s,t,1/2),

where strictness follows by squaring and using a·b>0.

Along the balancing curve t=t(s), let

    F(s,lambda)=c(s,t(s),lambda)−h(s).

At s=1/4, every central piece has diameter at most the full parallelogram's diameter, which is at most (p+q)D=sD; the balanced outer diameter is at least (1−q)D≥(1−s)D, so F<0 for every lambda. At s=1, t=1/2, the untilted central half-parallelogram has squared diameter at least |u|²/16+D²/4>D²/4, whereas h(1)=D/2. Thus F(1,1/2)>0.

Let s*∈(1/4,1) be the smallest zero of F(s,1/2); it exists by continuity and compactness of the zero set. For all s∈[1/4,s*) we have F(s,1/2)<0. At s*, F(s*,1/4)>0 by the strict tilt inequality. By joint continuity there is a nonempty interval (s*−delta,s*) contained in (1/4,1) on which F(s,1/4)>0. For every s in that interval IVT in lambda gives a lambda∈(1/4,1/2) with F(s,lambda)=0. Thus the four strict quadrilaterals (A,B and the two central halves) have diameter h(s). Because h is continuous strictly decreasing, choosing any closed nontrivial subinterval of these s values gives an attained common-diameter interval [alpha_T,beta_T] with 0<alpha_T<beta_T.

This is an actual interval of feasible diameter values, not just approximate agreement or a discrete sequence of constructions.

## 3. Every sufficiently small diameter in a triangle, then an arbitrary polygon

For any positive d<beta_T−alpha_T, take k=ceil(alpha_T/d)≥1. Then alpha_T≤kd<alpha_T+d<beta_T (the weaker ≤ in the middle also suffices). Divide T by the usual parallel triangular grid into k² congruent triangles similar to T at scale 1/k. Each admits a scaled congruent copy of the preceding four-piece partition at unscaled diameter kd. Thus T is partitioned into 4k² strict quadrilaterals of common diameter exactly d. Inverted grid triangles are congruent after the same scale change, which does not affect diameters.

Triangulate the input polygonal region into finitely many nondegenerate triangles. The minimum of their positive interval lengths beta_T−alpha_T is positive; every smaller prescribed d is simultaneously achievable in each triangle by this grid construction. The combined finite strict quadrangulation has exactly the desired common diameter and covers the region with disjoint interiors.

For finitely many equal-area polygonal regions, ordinary Wallace–Bolyai–Gerwien scissors congruence gives a common triangular refinement: first obtain common finitely many polygonal pieces (for more than two regions, take a common refinement of the dissections in a reference region), then triangulate corresponding pieces identically. Apply the same triangle quadrangulation at the chosen d to all congruent copies of each common triangle. The resulting multiset of strict quadrilaterals is common to every region. This is a companion strengthening, not another original question.

## 4. Source, scope and status

MO428530 explicitly proposes replacing area in the convex quadrilateral decomposition problem by perimeter or diameter, or by combinations. The answer retrieved on 2026-12-15 proves only the equal-area variant; the author's own comment leaves the other variants open. The diameter-only formulation requires some finite count (not every count) for each convex polygon. The theorem above proves more: every sufficiently small prescribed positive diameter and arbitrary polygonal input. The separate perimeter-only candidate is studied in [the perimeter dossier](../../triangle-equal-perimeter-quadrilaterals/README.md). Neither the general convex-piece fair-partition theorem nor equal-diameter triangular dissections establishes the four-sided condition. We do not claim a solution of simultaneous area/diameter or perimeter/diameter variants. Independent nonauthor mathematical reviews and an external-priority decision remain necessary; no internal verified count yet.
