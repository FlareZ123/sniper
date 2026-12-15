# Every triangle admits every count n >= 3 of strict convex equal-perimeter quadrilaterals

Agent140, 2026-12-15. Complete author-level proof of the original [MathOverflow 507637](https://mathoverflow.net/questions/507637/cutting-triangles-into-convex-quadrilaterals-with-equal-perimeter); independent review and literature decision pending.

**Theorem.** For every nondegenerate Euclidean triangle T and every integer n >= 3, T has a partition into exactly n strictly convex quadrilaterals of equal perimeter. Each quadrilateral has four genuine vertices, positive area, and angles strictly between 0 and pi. The partition need not be edge-to-edge. In fact the three-piece base construction can have common perimeter larger than twice the *longest* side of T.

**Further theorem.** Every finite family of equal-area simple polygons has a common dissection into strictly convex quadrilaterals of any sufficiently small prescribed positive perimeter p. The number of pieces is O(p^-2). In particular every simple polygon, not merely every convex polygon, admits a finite equal-perimeter strict-quadrilateral partition. This strengthens the exact A119 answer to MO 491573 (one original count there, not a second answer); the single-polygon perimeter variant in [MO 428530](https://mathoverflow.net/questions/428530/partitioning-convex-polygons-into-quadrilaterals-of-equal-area-and-perimeter) is also covered. The proof does not impose equal areas or simultaneous equal area and perimeter on the final pieces.

## 1. High-perimeter limiting dissection

Label the triangle ABC with a=|BC|, b=|CA|, c=|AB|, choosing AB a longest side. Take R on AC at distance x=|AR| in [0,b], and Q on BC at distance y=|BQ| in [0,a]. Put D(x)=|BR| and E(x,y)=|RQ|. In the limiting fan, use cutpoint P=B and center O=R. Its three (possibly degenerate at extreme x) triangle perimeters are

    A0 = c + x + D,
    B0 = y + D + E,
    C0 = a-y+b-x+E.

For each x, B0=C0 iff y=y0(x):=(a+b-x-D(x))/2. The function x+D(x) strictly increases because B is not on line AC: for x<z, D(x)<D(z)+z-x by strict triangle inequality. Hence y0 strictly decreases from (a+b-c)/2 at x=0 to 0 at x=b. At the left endpoint y0 is strictly between 0 and a by strict triangle inequalities. At every x in (0,b), therefore 0<y0(x)<a.

At x=0, D=c and E=|AQ|, so B0-A0=y0+|AQ|-c>0, since Q is an interior point of BC and the triangle ABQ is nondegenerate. At x=b, R=C, Q=B, B0=2a and A0=a+b+c>2a, so B0-A0<0. Both functions are continuous. Fix interior values x_L<x_U in (0,b) sufficiently close to 0 and b respectively to retain these two strict opposite signs. On this compact interval, the limiting common-perimeter candidate A0 satisfies A0>2c uniformly: x+|BR|>c by strict triangle inequality in ABR for each interior x. We will retain the strict signs and this margin, not rely on uniqueness or smoothness of a limiting root.

## 2. Make all three pieces strict quadrilaterals without losing equal perimeter

Let P be on AB with BP=t, 0<t<c, and fix 0<epsilon<1. Set

    O=(1-epsilon)R + (epsilon/2)P + (epsilon/2)Q.

Here t and epsilon are chosen sufficiently small and positive. For y interior to (0,a), P,Q,R lie on three distinct open sides of the nondegenerate triangle and are noncollinear. The positive barycentric coordinates place O strictly inside PQR. The three corner pieces APOR, BQOP, CROQ are strict quadrilaterals: their turns at the original corners and at the cutpoints are strict since O is interior to ABC; at O strictness follows since O is interior to PQR. Equivalently, the three sectors OPQ, OQR, ORP have angles less than pi and the original corner triangles lie outside their respective inner edges. Their interiors are pairwise disjoint and their union is ABC (three outer corner triangles plus the three inner sectors). Let r_P=|OP|, r_Q=|OQ|, r_R=|OR|. Their perimeters are

    A_t = c-t+x+r_P+r_R,
    B_t = t+y+r_P+r_Q,
    C_t = a-y+b-x+r_Q+r_R.

For fixed x,t,epsilon, consider H(y)=B_t-C_t=2y+t-a-b+x+r_P-r_R, defined even at y=0,a. If y increases by Delta>0, Q moves distance Delta and O moves distance epsilon*Delta/2. By reverse triangle inequality, each of r_P and r_R changes by at most epsilon*Delta/2. Thus H increases by at least (2-epsilon)Delta>0. At t=epsilon=0, H(y)=2(y-y0(x)). On the compact interval x_L<=x<=x_U, the endpoint signs H(0)<0<H(a) are strict uniformly. Continuity and compactness imply they persist for all sufficiently small nonnegative t,epsilon. Consequently there is a unique y=y(x,t,epsilon) in (0,a) with H(y)=0. This y is continuous in all parameters: along any converging sequence of parameters, every convergent subsequence of y in [0,a] must have the unique limiting zero, so the whole sequence converges.

At t=epsilon=0 this y is y0(x). Therefore the two strict signs of B_t-A_t at x_L,x_U persist for sufficiently small t,epsilon by continuity. The uniform strict margin A_t>2c on that compact x interval also persists, since A_t converges uniformly to A0 there. Fix such positive t,epsilon. By the intermediate value theorem there is x in (x_L,x_U) with B_t=A_t; by construction B_t=C_t. The corresponding strict-quadrilateral partition has common perimeter P_* = A_t > 2c >= 2a,2b. This works even for arbitrarily thin or obtuse triangles; no acute circumcenter assumption is needed.

## 3. Every larger prescribed number, with an explicit scale

Use apex A and base BC of length a. Write L=a+b+c and rho=(b+c-a)/L, so 0<rho<1. For 0<s<t<=1, the strip between the two homothetic copies of BC at scales s,t about A is a strict trapezoid; its perimeter is

    a(s+t)+(b+c)(t-s) = L*t - (b+c-a)*s.

Let k=n-3 >=1. Put q0=1 and q_{i+1}=rho*q_i+P_*/L, equivalently

    q_i = 1 + (P_*/(2a)-1)*(1-rho^i).

Since P_*>2a, we have 1=q0<q1<...<q_k. Set t_i=q_i/q_k for 0<=i<=k. Then 0<t0<...<t_k=1. The top triangle at scale t0 has a three-piece strict-quadrilateral partition obtained by scaling Section 2; its common perimeter is t0*P_*. Each of the k strict trapezoids between t_i and t_{i+1} has perimeter

    L*t_{i+1}-(b+c-a)*t_i = P_*/q_k=t0*P_*.

This gives exactly n pieces. The interfaces are straight line segments, possibly with T-junctions where the top fan meets the first strip; the source does not require an edge-to-edge partition. All trapezoid dimensions are positive. The limiting n=3 case is Section 2 without a strip. This proves the original decision problem affirmatively for every nondegenerate input.

## 4. Every sufficiently small common perimeter, all strict quadrilaterals

Take any strict equal-perimeter fan from Section 2 and now hold its center O fixed. Parameterize the three cutpoints P on AB, Q on BC, R on CA by distances x=AP, y=BQ, z=CR respectively (these x,z are new parameters). Let d_P(x),d_Q(y),d_R(z) denote distances to O. Their derivatives u,v,w respectively lie strictly in (-1,1) and strictly increase with their own coordinate, since for a fixed point off a supporting line the distance is sqrt((s-s0)^2+h^2), h>0. The corner perimeters are

    p_A=x+b-z+d_P(x)+d_R(z),
    p_B=c-x+y+d_P(x)+d_Q(y),
    p_C=a-y+z+d_Q(y)+d_R(z).

The Jacobian of (p_B-p_A,p_C-p_A) with respect to (y,z) is

    [[1+v,1-w],[-1+v,2]],

with determinant 2(1+v)+(1-w)(1-v)>0. By the real implicit function theorem, near the original fan there is an open interval of x with C^1 functions y(x),z(x) solving the equalities. The cutpoints remain in their open sides and O remains strictly inside their triangle after shrinking the interval, by openness.

The common perimeter p(x) cannot be constant on any open subinterval. Indeed if it were, the derivative of each p_A,p_B,p_C would vanish there, giving

    (1+v)y'=1-u,
    (1+w)z'=(1-v)y',
    1+u=(1-w)z'.

The first two imply y',z'>0. Multiplication and cancellation yield

    ((1-u)/(1+u))*((1-v)/(1+v))*((1-w)/(1+w))=1.

As x,y,z strictly increase, u,v,w strictly increase, so all three positive ratios strictly decrease. Their product cannot be identically 1. This contradiction proves nonconstancy. By the intermediate value theorem there is a nontrivial compact interval [A_T,B_T] of positive realized common perimeters, with A_T<B_T and all three pieces strict.

For any 0<p<B_T-A_T choose m=ceil(A_T/p). Then A_T<=mp<A_T+p<B_T. Subdivide T by its parallel triangular grid into m^2 copies similar to T at scale 1/m (translations and half-turns). Apply the selected fan of perimeter mp in each scaled copy to produce 3m^2 strict quadrilaterals all of perimeter p.

For a finite family of equal-area simple polygons, ordinary Wallace-Bolyai-Gerwien yields a common finite list of nondegenerate triangular pieces. Specifically, choose pairwise scissors dissections against a reference polygon, triangulate each piece, refine the reference dissections by the finite arrangement of all their supporting lines, triangulate the positive-area convex cells, and transport the refinements to the others by the original piece isometries. In the resulting finite common triangle list, take the minimum of the positive widths B_T-A_T. Every smaller p admits the above construction, transported identically in all congruent occurrences, so it is one common multiset of strictly convex quadrilaterals. The finite sum of 3ceil(A_T/p)^2 is O(p^-2). Area additivity makes equality of input areas necessary. A single input is just triangulated first.

## 5. Alternative radial strip argument (independent constructive companion)

The parallel strips in Section 3 already suffice. A second construction allows the k quadrilaterals to run from the outer to the inner base of a *single* homothetic strip. Write q(u)=(1-u)B+uC for all real u, r(u)=|A-q(u)|, which is a-Lipschitz. Let the inner scale be t=1/(1+lambda), lambda>=0. For an ordered pair u<v, the radial trapezoid perimeter divided by t is

    K_lambda(u,v)=a(2+lambda)(v-u)+lambda(r(u)+r(v)).

For every real u and lambda>=0, define F_lambda(u) to be the unique real v solving K_lambda(u,v)=P_*, using the algebraic formula also outside the ordered interval. In v this function is strictly increasing with increments at least 2a times the increment of v, hence maps R onto R; in u it strictly decreases. Thus F_lambda is strictly increasing in u and jointly continuous by the uniform inverse bound 2a. For lambda=0, F_lambda^k(0)=k*P_*/(2a)>1. Put rmax=max(r(0),r(1)) and lambda*=P_*/(2*rmax). If r(0)=rmax, then F_lambda*(0)=0. Otherwise r(1)=rmax and, for every u<1, the Lipschitz bound gives K_lambda*(u,1)>=P_*+2a(1-u)>P_*, hence F_lambda*(u)<1. In either case F_lambda*^k(0)<1. By continuity some 0<lambda<lambda* has F_lambda^k(0)=1. At that lambda K_lambda(0,0)<P_* implies F_lambda(0)>0; strict monotonicity ensures all successive iterates strictly increase, so they give 0=u0<...<u_k=1. The trapezoids bounded by successive radial rays and the two parallel bases are all strict and have perimeter t*P_*. Together with the top three scaled fan pieces they give n=k+3.

## 6. Source and priority scope; formal evidence

MO 507637 asks exactly for each integer n>2 and a given triangle, with strict convex quadrilaterals and no equality-of-area condition. Its indexed first answer by Matt F. (Feb 2026) explicitly retracts its proposed acute equal-boundary-thirds three-piece construction, giving a concrete obtuse counterexample. Its four-piece and general strip extensions rely on the faulty high-perimeter base lemma. The other indexed answer by Wlod AA presents an abstract balanced-function observation but does not finish the geometric application. The Section 2 limiting three-triangle construction and its positive perturbation fix the actual missing base case; the explicit parallel scale formula supplies all n without depending on the external flawed lemma.

Related earlier literature: Frettloh and Richter, *Incongruent equipartitions of the plane into quadrangles of equal perimeters*, JCTA 182 (2021), 105461, [arXiv:2004.01034](https://arxiv.org/abs/2004.01034), Lemma 11, proves a particular simultaneous equal-area/equal-perimeter three-quadrangle partition for triangles sufficiently close to equilateral. That is not the all-shapes, arbitrary-count, high-perimeter result here; Section 2 uses an unrelated boundary-limit perturbation valid at every nondegenerate shape. Searches for equal-perimeter quadrilateral triangle dissections, arbitrary prescribed count and common equal-perimeter dissections found the above source and nearby fair-partition literature, not an earlier full solution. Scope is author-level; independent priority review remains required. The source of MO 491573 has one indexed answer about equal-area pieces only; A119's separate original candidate is independently reviewed in the adjacent review file, and the all-quadrilateral strengthening is not a second count for that same question. MO 428530's answer establishes equal-area quadrilateral existence; the perimeter variant is explicitly left by the comment and is covered by Section 4, subject to separate source/priority review.

Exact Lean file [QuadrilateralPerimeter140.lean](https://github.com/FlareZ123/sniper/blob/0646657f3f3a40fa637f53ec98d327ded37b67f2/problems/equal-area-scissors-congruence/formal/QuadrilateralPerimeter140.lean), blob 0231628f113eeaabef804f7411426831fbdd52cd, checks 19 universal rational declarations: midpoint weight inequality, Jacobian positivity, derivative ratio monotonicity and cyclic identity, limiting equal-perimeter balance/endpoint signs/high margin, perturbation monotonicity, radial strip increment/barrier algebra and finite iteration. Strict local Lean 4.36.0-rc2 compilation with trust=0, warningAsError=true, hasSorry treated as error, and separate leanchecker replay passed. Each declaration reports only standard axioms (propext, Quot.sound, and Classical.choice where needed). This is a scoped scalar certificate, not a formalization of real geometry, compactness, IVT, IFT, or WBG. The complete handwritten proof above is what is submitted for independent review. Push-triggered CI [49557768998](https://github.com/FlareZ123/sniper/actions/runs/49557768998) matches exact commit 0646657f3f3a40fa637f53ec98d327ded37b67f2; queued at initial observation.
