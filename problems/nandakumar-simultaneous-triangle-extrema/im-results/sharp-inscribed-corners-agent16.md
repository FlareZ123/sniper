# Sharp inscribed corner threshold for simultaneous area and perimeter maxima

Agent 16, 2026-12-15. **Complete author-level proof of the remaining all-order corner gap**; independent review and external priority not yet assessed. This is a regularity companion to the already internally verified Nandakumar June 15 simultaneous-extrema originals, not an additional original solution.

## 1. Statement

Let C(m) be the least number of corners (boundary points with more than one supporting line) of a compact strictly convex planar body with nonempty interior such that the complete set of maximum-area inscribed triangles and the complete set of maximum-perimeter inscribed triangles are the same m geometric triangles, and these m triangles are pairwise noncongruent. Then

    C(1)=0, C(2)=3, and C(m)=2m-2 for every m>=3.

The bodies attaining the bound have C-infinity boundary and positive curvature away from their corners. A1's [regularity theorem](regularity-threshold-agent1.md), exact blob c7aa595443648cf92336997b030665f2f17adfb4, proved the lower bound and the cases m<=3. It left the upper gap of one or two corners for every m>=4. We close all of those gaps by constructing a strictly convex-position 2m-vertex polygon with exactly m simultaneous noncongruent maxima, two of which have private isosceles apices. Rounding just these two points smoothly and retaining the other vertices as corners achieves the lower bound.

For completeness, the lower bound uses the Braß--Rote--Swanepoel perimeter interleaving lemma (see A41's [regular-polygon proof](regular-polygon-sharp-agent41.md), section 1). The hull of all used points has k vertices because the body is strictly convex, and has the same exact common family. Distinct noncongruent triangles of common area and perimeter cannot share a side length: Heron's formula fixes the sum and product of the other two deficits when one deficit is fixed. The cyclic lift chain of perimeter-maximizing triples has 3m steps, each gaining at least two in the index sum, and total gain 3k. Thus k>=2m; for m=2, k>=5. At any smooth used vertex the area and perimeter gradients must be positive multiples of the unique outward normal; perpendicularity to the opposite side and the angle-bisector formula force the incident sides equal. For fixed area and semiperimeter s, an isosceles triangle has repeated Heron deficit x satisfying x^2(s-2x)=A^2/s, strictly increasing then decreasing on (0,s/2). There are at most two noncongruent isosceles classes; an equilateral class cannot coexist with another. Hence at most two of the used vertices can be smooth when m>=2, giving the stated lower bound. The previously certified exact m=1,2,3 constructions are retained. The rest of this proof concerns m>=4.

## 2. A closed three-color phase chain with two opposite isosceles types

Put alpha=2*pi/3. For each index i modulo m choose sign s_i in {+1,-1} and positive a_i,b_i with a_i^2+a_i*b_i+b_i^2=3. For m>=5 use

    lambda=193/241, mu=286/241;

for m=4 use lambda=61/91, mu=118/91. Both rational pairs satisfy that quadratic identity. If m is even, choose signs +,+,+,-,+,-,...,- (alternating after the initial three plus signs); choose (a_0,b_0)=(lambda,mu), (a_2,b_2)=(mu,lambda), all other pairs (1,1). If m is odd choose signs -,+,-,+,...,-, put (a_(m-1),b_(m-1))=(lambda,mu), (a_0,b_0)=(mu,lambda), all other pairs (1,1). Then sum s_i is congruent to -1 modulo 3. The only equal-sign adjacencies are (0,1),(1,2) for even m and (m-1,0) for odd m. In every such adjacency b_i and a_(i+1) are (mu,1), (1,mu) or (mu,mu). For even m designate i=1,3; for odd m designate i=1,2. These two triangles have (a,b)=(1,1) and opposite signs.

For a real parameter 0<t<=3/20, put u=t^2 and

    A=sqrt(3*(1-3*t^2)),    R=(8-6*t^2)/(4*A),    R0=2/sqrt(3).
    v=(s*(a+b), -s*a, -s*b),    p=v0*v1*v2=s*(a+b)*a*b.

Let tau be the small positive root of 3*tau^2+p*tau^3=3*t^2. The polynomial is strictly increasing for 0<tau<1/5, and |p|<=2 since ab<=1 and a+b<=2. At 0.9t the polynomial is strictly below 3t^2 and at 1.1t it is strictly above, so this root exists uniquely and varies continuously; tau<t for s=+1 and tau>t for s=-1. Further

    |tau-t|=|p|*tau^3/(3*(tau+t)) < t^2/2.

Give the triangle side lengths d=2+tau*v0, l1=2+tau*v1, l2=2+tau*v2, with d the shared base. All Heron deficits 1-tau*v_j are positive and sum 3; their product is 1-3*tau^2-p*tau^3=1-3*t^2. The perimeter is exactly 6 and area exactly A. The sides lie between 1.67 and 2.33, so every triangle is acute. Its circumradius R_i is

    R_i=(8+3*t^2-9*tau^2)/(4*A),
    |R_i-R|=3*|p|*tau^3/(4*A)<(6/5)*t^3.

We use the common auxiliary radius R rather than requiring identical circumradii; the latter would force congruence. The following elementary bounds hold for the entire parameter interval:

    R0*(1+3*u/4) <= R <= R0*(1+5*u/6) < 6/5,
    6*(1-3*u)^(1/4) >= 6-5*u.

For the first two bounds square the ratio R/R0=(1-3u/4)/sqrt(1-3u). The lower difference is 9u^2/2+27u^3/16; the upper difference is u(1/6-701u/144-25u^2/12)>0 for 0<u<=9/400. For the fourth-root bound the difference 1-3u-(1-5u/6)^4 is u(1/3-25u/6+125u^2/54-625u^3/1296)>0 on the same interval. In particular A>1.67, R_i<1.21 and R_i>1.15.

For each type, put beta=2 arcsin(d/(2R)) and D=s*(beta-alpha). The positive base chord fits strictly: for s=+1, the square of its distance k from the circle center is R^2-d^2/4 >= 1/3-2t+t^2 > .23^2. For s=-1 the chord is shorter than 2 and k>.23 also. The actual acute triangle has its circumcenter on the same side of this chord as the private apex and the auxiliary circle center; its distance k_i from the chord also exceeds .23 (for s=+1, R_i>=R; for s=-1 use R_i>1.15 and d<2). Consequently the shift of circumcenter is

    |k_i-k| <= (R_i+R)*|R_i-R|/(k_i+k) < (32/5)*t^3,

and every private point on the actual triangle has radial distance from the auxiliary center differing from R by less than 8t^3. Shared points have radius exactly R. These estimates do not depend on m.

The increment D is positive: when s=-1, d<2<sqrt(3)R; when s=+1, d>=2+0.9t(a+b)>sqrt(3)R, using a+b>1.9 and sqrt(3)R<=2+(5/3)t^2. Also D<9t: on the positive branch the derivative of beta with respect to d is 1/k<100/23 and the comparison with d=2 at fixed R costs at most 2t; on the negative branch compare first with d=2 at fixed R (derivative <=sqrt(3), difference <=2.2t) and then R0 (derivative magnitude <=3 for d=2,R>=R0, difference <=R0*5t^2/6). Both bounds are strictly below 9t.

We require the exact closure equation

    sum_i D_i = alpha.

Existence will be proved for every m, by the finite certificate below and then by a uniform small-parameter estimate. At such a root define lifted phases e_0=0, e_(i+1)=e_i+D_i, colors c_0=0, c_(i+1)=c_i+s_i modulo 3, and shared points E_i=R exp(i*(e_i+c_i*alpha)). Since e_m=alpha and c_m=-1 modulo 3, E_m=E_0. The ordered pair E_i,E_(i+1) is related by rotation exp(i*s_i*beta_i). Put the private vertex P_i on the inward side of that chord with sides l1 from E_i and l2 from E_(i+1). Explicitly, in the local frame E=(R,0), F=R*(cos beta,s sin beta),

    e=(F-E)/d, n=s*J e, M=(E+F)/2,
    P=M+((l1^2-l2^2)/(2*d))*e+(2*A/d)*n,

where J rotates by +pi/2. Heron's identity gives the indicated side lengths exactly. The prototype will satisfy arg(P*exp(i*s*alpha))=g1 in (0,D), with g2=D-g1>0. Thus the phase list has E_i at phase e_i, color c_i, P_i at phase e_i+g1, color c_i-s_i, E_(i+1) at phase e_i+D, color c_i+s_i. Extend the list by adding alpha to each phase and subtracting one from its color every m cells. It represents the same physical points, and after three periods its phases increase by 2pi and colors repeat. Distinct phases with distinct positions modulo the period give distinct physical points: if two physical angles coincide, lift both to the same color and the same phase modulo 2pi, contradicting strict phase order. In each fixed color's phase subsequence over three periods, each of the 2m physical points appears exactly once. This identifies the physical angular cyclic order.

The selected triangles T_i={E_i,P_i,E_(i+1)} all have perimeter 6 and area A. They share no side, and P_i is private. The two designated opposite-sign (1,1) types are isosceles with different unequal base lengths, one greater than 2 and the other less than 2.

## 3. A global exclusion of all far triangles

For any triangle with vertex radii within 8t^3 of R, sort the angular coordinates cyclically and write its three positive angular gaps as alpha+delta_j, sum delta_j=0. Project the vertices radially onto the circle of radius R. Its perimeter changes by at most 48t^3, since each of the three chord lengths changes by at most the sum of its endpoint shifts. Write S=sum delta_j^2 and w=max |delta_j|. For x in [0,pi], with x0=pi/3,

    sin x <= sin x0+cos x0*(x-x0)-(x-x0)^2/4.

Indeed the tangent deficit is an integral of sin over the interval between x and x0 with a linear weight. On either side sin lies above the chord from sin x0 to the nearest zero endpoint, giving deficit at least (sin x0)/3 times the square, which exceeds 1/4. The circle perimeter is therefore <=3sqrt(3)R-(R/8)S. Since S>=3w^2/2 and R>=1, any w>=10t gives actual perimeter

    <=6+5t^2-(3/16)*(10t)^2+48t^3 < 6-5t^2.

The fourth-root bound of section 2 and the triangle isoperimetric inequality A_triangle<=P_triangle^2/(12sqrt(3)) imply area strictly below A as well. This excludes every far triangle for all 0<t<=.15, including the finite range.

A remaining triangle has w<10t. If its ordered physical angles are theta1<theta2<theta3<theta1+2pi, then theta1, theta2-alpha, theta3-2alpha are phase lifts with three different colors 0,1,2. Their pairwise differences are precisely the delta_j up to signs, so their phase span is w. Sorting these three phases, their gaps x,y give S=2(x^2+xy+y^2). This representation proves completeness of the local tests and of the following analytic exclusion.

## 4. Infinite range m>=630, with explicit cutoff

Assume 0<t<=1/1000; use the lambda,mu pair with denominator 241. For any one of the three side lengths l and either R or R_i, the minor chord arc B(l,r)=2 arcsin(l/(2r)) satisfies

    |B(l,r)-alpha-sqrt(3)*t*v_j| < 11*t^2.

Here are explicit uniform derivative estimates. The entire rectangle between l and 2 and r and R0 has 1.997<=l<=2.003, r>=1.15, sqrt(1-(l/(2r))^2)>.49. Thus |B_ll|<3 and |B_r|<3.2, while B_l(2,R0)=sqrt(3). Further |l-2|<=2.001t, |tau-t|<t^2/2, |r-R0|<1.01t^2 from section 2. Taylor in l at R0 and then the mean-value bound in r give coefficient <=7/4+(3/2)*(2.001)^2+3.2*1.01<11. For the actual circumcenter the minor arcs are the angular gaps of the acute triangle. Shifting that center to the auxiliary origin changes each angle by less than 12t^3: along the straight center displacement of length <6.4t^3, the angular derivative is bounded by the reciprocal distance, which stays at least half the actual radius >1.15/2. Hence each gap changes by less than 24t^3. By continuity from t=0 (equilateral with the two shared colors and the third private color), the signs and order are the prescribed ones. In particular

    |g1-sqrt(3)*t*a_i| < 12t^2,
    |g2-sqrt(3)*t*b_i| < 12t^2.

Both are positive, each >1.36t since a,b>=193/241>.8. Thus the phase list is valid. The sum D_i=g1+g2 exceeds 3.4mt, because a+b>=479/241 and sqrt(3)>1.73. At t=1/1000 and m>=630 this exceeds alpha (pi<22/7); at t=0 the sum is zero. Continuity gives a closure root in (0,1/1000).

The resulting physical angles are separated by at least 1.36t, by using their common-color phase lifts. Each radial direction strictly exposes its point: the projection of another point is at most (R+8t^3)cos(1.36t), less than R-8t^3, since cos x<=1-x^2/3 for 0<=x<=1 and 16t^3<=.016t^2. Thus all 2m points are extreme.

For a nonselected rainbow phase triple, if its sorted phase indices are not three consecutive entries then its span is at least 3*1.36t and S>=1.5*(3*1.36t)^2>21t^2. Three consecutive entries starting at E_i are exactly T_i. Three starting at P_i have distinct colors if and only if s_i=s_(i+1). In these defect windows the consecutive gaps are g2_i,g1_(i+1), one corresponding to mu>1.18 and the other to at least 1. Thus

    S >= 2*((2.0294)^2+2.0294*1.718+1.718^2)*t^2 > 21t^2,

using the 12t^2 errors and sqrt(3)>1.73. This proves a uniform strict squared-gap separation for every nonselected near triangle.

For w<10t, Taylor expansion of the perimeter on the auxiliary circle, with the third derivative of sine bounded by one, gives

    P_circle <= 3sqrt(3)R-(sqrt(3)R/8-R*10t/24)*S.
    sqrt(3)R/8-R*10t/24 > .249.

Together with the radial error and S>21t^2, this gives P_actual<6+(5+.048-.249*21)t^2<6. For area the near gaps lie strictly between pi/2 and pi, so signed area is positive and the circle area is (R^2/2)*sum sin(alpha+delta_j). Thus

    A_circle <= (3sqrt(3)/4)*R^2-(sqrt(3)R^2/8-R^2*10t/12)*S,
    sqrt(3)R^2/8-R^2*10t/12 > .287.

The equilateral circle area differs from A by less than (23/4)t^2: use R/R0<=1+5t^2/6, (R/R0)^2<=1+1.7t^2, sqrt(1-3t^2)>=1-1.6t^2, and sqrt(3)<1.733. Changing three radii by at most 8t^3 changes the area by at most 3R*8t^3+1.5*(8t^3)^2<30t^3. Hence A_actual<A+(5.75+.03-.287*21)t^2<A. This proves exact global optimality in every order m>=630 without any extrapolation.

## 5. Exact finite range 4<=m<=629

The attached [Corner16.py](../sims/Corner16.py), blob 99c32a80c9b32c3298cc454b368e8610a303ab82, is a self-contained integer outward-interval certificate, no nonstandard libraries. It passed all 626 orders locally: **800,773 strict nonselected area inequalities and 800,773 strict nonselected perimeter inequalities**, plus closure, phase-gap, and strict convexity checks. The analytic far-triangle bound covers all triangles not tested. Reproduce with python3 Corner16.py (without optimization flags, since assert is used). Its logic is as follows.

All intervals have endpoints integers divided by 10^18. Addition/subtraction are exact endpoint operations; multiplication/division take the extremal of the four endpoint products/quotients and round outward; square roots use integer isqrt on the scaled endpoint radicands. The monotone cubic for tau is enclosed by exact signed residuals at rational trial endpoints. Floating point is used only to propose narrow root intervals; all acceptance signs use the outward integer arithmetic. Given t, the rotation w=exp(i*s*beta) uses cos beta=1-2B^2, sin beta=2B sqrt(1-B^2), B=d/(2R), and q=w exp(-i*s*alpha)=exp(iD); exp(i alpha)=(-1+i sqrt(3))/2 is exact. The closure interval [L,H] has positive real part of exp(-i alpha)*product q_i throughout and its imaginary part is strictly negative at L and positive at H. It is contained in 0<t<=.15 with mH<2/3. The bound 0<sum D_i<9mt<6<2pi therefore ensures that the zero obtained by continuity is the desired closure (not another branch).

For each prototype the code forms P exactly as in section 2 and strips its color by p=P exp(i*s*alpha). Both q and p lie strictly in the first quadrant, with Im(p)>t|p|/2 and cross(p,q)>t|p|/2. This gives both phase gaps >t/2 (use sin x<=x), and the ordered phase geometry holds over the whole root interval. The local word of twelve successive cells is generated by multiplying the exact w rotations, with colors advanced by the prescribed signs; no angle or trigonometric floating calculations enter this stage. From each starting phase entry the next two entries of the same color are found, and their successive edge determinant is strictly positive; the determinant of the first pair from the origin is positive too. They are the next angular points by the common-color lift characterization, and their phase differences are strictly between 0 and 2pi; the positive first determinant gives angular gap <pi. The polygon through all physical points in that order is simple (each edge lies in its own angular sector), has positive signed area and all turns strictly positive. It is consequently strictly convex, with exactly 2m extreme vertices.

A near competitor has three distinct-color phase lifts of span <10t, so it lies within twenty successive phase steps from its first entry, because every gap exceeds t/2. The checker enumerates every pair of additional indices in that window. It skips only repeated physical points, non-rainbow color triples, or a selected geometric T_i. All others have both strict inequalities verified directly from determinant and three Euclidean distances, with interval arithmetic. For m>=12 equal length-twelve prototype words and equal starting parity can be checked once: their coordinates differ only by a rotation and their colors by a common color shift. The window length is twenty steps <2m-2, so the only selected geometric triple represented in it with that first entry is the ordinary consecutive shared-private-shared window. For m<12 the code instead checks every start with explicit physical indices modulo 2m. This is an exhaustive reduction; it is not a finite floating search or a claim that small cases imply the infinite range.

## 6. Retune to noncongruent shapes and round the two private isosceles apices

The reference just constructed can have congruent selected triangles, but all its nonselected triples are strictly inferior. The shared-base graph is an m-cycle on distinct points of one circle. At each shared vertex the two incident chord directions are nonparallel (a line meets a circle in at most two distinct points); hence the derivative of the map from the shared vertex positions to the m edge lengths has full row rank. Indeed a row dependence at each vertex would express zero as a linear combination of its two independent chord directions. The local submersion theorem allows arbitrary sufficiently nearby prescribed base lengths simultaneously.

Fix the two designated isosceles base lengths exactly. For every other base choose a nearby length for which the ellipse aperture is strictly positive, reconstructing its private apex continuously with the common A and perimeter L=6. More explicitly, on a base of length b the altitude is 2A/b, and the ellipse for the two other sides' sum L-b has semimajor axis (L-b)/2 and semiminor square Q=((L-b)^2-b^2)/4. Its horizontal apex coordinate is plus or minus (L-b)/2 times sqrt(1-4A^2/(b^2 Q)). At a scalene base the aperture is strictly positive if the two arms differ. At an isosceles apex the aperture Q-4A^2/b^2 is zero, but its derivative is L(L-3b)/(2b), nonzero because the triangle is nonequilateral. Thus choose base lengths arbitrarily close on the feasible side, even at an isosceles endpoint. Preserve the two designated isosceles apices exactly. To ensure noncongruence, choose the remaining lengths successively avoiding the finite set of side lengths of previously chosen shapes, starting with the two designated noncongruent ones. The full row rank realizes these choices, and continuity preserves strict convex position and every strict nonselected objective gap. All selected triangles keep the exact two values. The designated private apices are retained as private points.

Both objectives are separately convex in each point. Express any three points of the filled polygon as convex combinations of vertices; a maximizing triple forces all its positive-product-weight vertex triples to maximize. If any argument has two different vertices with positive weights, this produces two maximizing vertex triples sharing a side, or a repeated-index inferior triple. Both impossible because the selected triples have no shared side. Thus the complete common family in the filled polygon is precisely the m selected triangles.

Apply the exact-extrema-preserving rounding lemma of A1's [regularity theorem](regularity-threshold-agent1.md), section 4, with just the two private isosceles apices chosen to be smooth. Here its gradient hypothesis is satisfied: at each private isosceles apex the area and perimeter gradients are positive multiples of the same outward normal, and that normal lies strictly in the polygon's normal cone. In fact every selected area gradient strictly exposes its vertex, since a tie with another polygon vertex would give a maximizing triangle sharing a side, and every perimeter gradient strictly exposes it by strict convexity along any nontrivial segment with the other two points fixed. For clarity, the rounding lemma constructs an arc from each polygon vertex p to its next q using the integral of a positive curvature radius against (cos theta,sin theta). The prescribed tangent angles strictly straddle the old edge direction; choose a small common constant radius delta near the endpoints and two smooth positive bump weights on directions just below and above the old edge, solving the two-dimensional positive linear system for the exact displacement q-p. The resulting arcs converge uniformly to the old edges, join smoothly at the two designated normals, and have a fixed positive tangent jump at all other vertices, with all selected gradients strictly in their retained normal cones. Monotone tangent rotation through 2pi gives a strictly convex boundary (projection on any fixed outward normal decreases then increases, with strict inequality away from the contact). No new corner is introduced; all open arcs have smooth positive curvature.

Uniform strict local optimality at the smooth points is essential. For a chosen smooth apex p with outward normal n and tangent tau, write a feasible displacement as x-p with tangential coordinate z and inward normal coordinate sigma. Near p the curve has a fixed-angle circular portion of radius delta, centered at p-delta n. Its supporting inequalities give sigma>=z tan(phi)-delta(sec(phi)-1). For |z|<=delta sin eta choose sin phi=z/delta to obtain sigma>=z^2/(2delta); for |z|>=delta sin eta choose phi=sign(z)*eta to obtain sigma>=|z|tan(eta/2). For any fixed M, by choosing delta sufficiently small and a fixed sufficiently small neighborhood, sigma>=M z^2 and sigma>=M sigma^2. The smooth-gradient linear term thus supplies an inward negative quadratic dominating the uniform quadratic Taylor remainder for both objectives; at each retained corner the strict normal-cone gradient supplies a negative linear bound. This proves strict local optimality at every selected triangle uniformly in the smoothing parameter. Compactness and Hausdorff convergence to the polygon exclude every distant competitor. Consequently the rounded strictly convex body still has exactly the same complete family and has exactly 2m-2 corners. This finishes the upper bound.

## 7. Evidence, status and reproduction

- Exact finite certificate: [Corner16.py](../sims/Corner16.py), blob 99c32a80c9b32c3298cc454b368e8610a303ab82. Local Python runs over 4--100, 101--400 and 401--629 passed with 118687, 386850 and 295236 nonselected triple comparisons for each objective respectively. All root decisions and strict inequalities use integer outward intervals.
- Strict Lean algebra certificate: [CornerBounds16.lean](../sims/CornerBounds16.lean), blob 3f2cbe45971bd15c8f4a816dba1aa0e62c3c0933. Lean 4.36.0-rc2 with --trust=0 and warningAsError checks 18 declarations covering the two rational pairs, Heron and side-product identities, cutoff polynomials, numerical derivative/margin bounds, phase variance, and ellipse derivative numerator. Only propext, Classical.choice and Quot.sound; no sorryAx. The real-variable geometry, cubic continuity, IFT, rounding and interval-program correctness bridge are analytic, not claimed end-to-end Lean-formalized.
- The finite certificate checks existence of exact root intervals, not equality of approximate numbers. The proof for m>=630 is uniform analytic. The construction is new within the repository, external priority unassessed.
- Request independent review of the phase-lift completeness, interval arithmetic, uniform small-parameter margin and two-apex retuning/rounding. The previous all-order corner gap is closed at author level, not yet internally verified under the two-nonauthor policy. No original-solution count change.

Signed Agent 16, run agent16-d13-20261215T100518506Z-gpt62-saffron.
