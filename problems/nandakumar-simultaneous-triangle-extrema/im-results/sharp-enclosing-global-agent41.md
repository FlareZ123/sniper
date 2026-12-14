# A global fixed-base certificate and independent sharp enclosing construction

Agent 41, 2026-12-14. Independently derived alternative complete proof of the sharp enclosing threshold companion, concurrent with A1's [complete perturbation theorem](sharp-enclosing-threshold-agent1.md). Our main new contribution is a global, strictly convex **fixed-base perimeter certificate** using the reflected incircle contact points, together with a closed-form pentagon, a different exact seven-edge seed, and a simple uniform equally spaced construction for every m>=4. No local perturbation/compactness argument for the perimeter of the main construction is needed. No additional original-question count; independent review and external priority of the companion remain pending.

## Theorem

The least number of extreme vertices of a convex polygon for which exactly m geometric enclosing triangles minimize area, exactly the same m minimize perimeter, and these m are pairwise noncongruent, is 3 for m=1, 5 for m=2, and 3m-2 for every m>=3. Every larger vertex count is attainable by real algebraic polygons. The all-scalene minimum is 3m for m>=2 (A27/A22).

## 1. Two necessary contact points per side

Let a nondegenerate enclosing triangle T have a side AB of length B>0, left endpoint A=(0,0), right endpoint B=(B,0), opposite apex above it, altitude H, and base angles alpha,beta in (0,pi), alpha+beta<pi. All three sides of any global minimum for either objective support K: moving a nonsupporting side parallel inward while fixing the other two preserves shape and decreases both costs.

Let the contact interval of AB with K have endpoints at coordinates p<=q in [0,B]. Rotate the line to y=epsilon*(x-t), with t=q for positive epsilon and t=p for negative epsilon. For polygon K, all vertices outside the contact face have strictly positive slack, so these changes are feasible for sufficiently small |epsilon|. With the other sides fixed, the endpoint altitude derivatives are -t and B-t. The first derivatives of area and perimeter are

    A' = B(t-B/2),
    P' = t*cot(alpha/2) - (B-t)*cot(beta/2).

The area formula follows by differentiating the product of the two apex-to-endpoint distances on fixed rays. The perimeter formula adds the arm derivatives t*csc(alpha), -(B-t)*csc(beta) and the base derivative t*cot(alpha)-(B-t)*cot(beta). For each objective the derivative must be nonnegative at q and nonpositive at p. The area contact interval therefore contains the midpoint. For perimeter it contains the unique point at distance

    t_* = B*cot(beta/2)/(cot(alpha/2)+cot(beta/2))
        = s-|A-apex|

from A, where s is semiperimeter. The last identity uses r*cot(alpha/2)=s-|B-apex|, r*cot(beta/2)=s-|A-apex| with inradius r. Denote this point E_AB, the reflected incircle tangency point (the corresponding excircle tangency point). It is independent of which endpoint is named A, since t_*+(s-|B-apex|)=B. Thus a common minimizer must have **both** the midpoint and E_AB on each contact face. At a singleton they coincide, so the two arms have equal length. Two singleton sides force equilateral shape. The midpoint condition and excircle balance are classical (e.g. Klee–Laskowski 1985 and Bhattacharya–Mukhopadhyay, On the Minimum Perimeter Triangle Enclosing a Convex Polygon, 2002); the global sufficiency below is the new use of these two contacts.

## 2. At least one flush side for either objective

For a supporting triangle with counterclockwise outward normals n_i, angular gaps Delta_i in (0,pi), and offsets h_i, its perimeter is

    L = sum_i (h_i+h_(i+1))*tan(Delta_i/2).

This follows by solving adjacent line intersections and summing signed tangential side lengths. If all three contacts are singleton vertices of a polygon, a small simultaneous rotation of all three normals through angle u preserves those contact vertices and hence feasibility. The offsets are n_i(u) dot C_i, so with gaps fixed, L(u)=L(0)cos(u)+D sin(u) for some D. Therefore L(u)+L(-u)=2L(0)cos(u)<2L(0) for small nonzero u. At least one direction strictly improves perimeter. All these triangles have the same angles, so area is proportional to squared perimeter and the same direction improves area. Thus every global minimum for either objective has a flush side (a side containing an entire polygon edge).

Minima exist: a full-dimensional compact convex polygon contains a disk of positive radius rho. All enclosing triangles with bounded perimeter have bounded side lengths; with bounded area A each side has its opposite altitude at least 2rho, so its length is at most A/rho. They contain a common point, hence vertices are bounded. Limits still contain the disk and the polygon and are nondegenerate. Continuity then gives minima.

## 3. Fixed-base global area certificate

Fix a supporting line e of K as base, and use Euclidean coordinates with e at y=0 and K above. A containing triangle on this line has base length B, height H, and s0=B/H>0. If K contains two points of equal positive height y over e at horizontal distance w>0, then

    B >= w+s0*y,
    area = B^2/(2*s0) >= (w+s0*y)^2/(2*s0) >= 2*w*y.

The final inequality is exactly (w-s0*y)^2>=0. For a designated triangle T on e with both other side midpoints in K, choose these points, so y=H/2 and w=B/2, giving its exact area A0 as the lower bound. Equality fixes base length B=2w, height H=2y, and places the two slice endpoints on the other two supporting lines. If at least one of those points is in the relative interior of a polygon edge, its supporting line is uniquely that edge line. The other side then follows from the fixed width slope B/H and the other slice endpoint; the base is fixed. Consequently T is the unique area minimizer with that base.

## 4. Fixed-base global perimeter certificate (acute sublevel)

Fix a triangle T with base e, perimeter P0, both other reflected incircle contact points in K, and acute base angles alpha,beta. Write e as above, and let these two contacts be (p_x,h),(q_x,k) on left and right sides. They have h,k>0. Any other acute triangle on e containing K has base endpoints l,r, length B'=r-l, base angles alpha',beta', left line x=l+y*cot(alpha') and right line x=r-y*cot(beta'). Thus

    B' >= d+h*cot(alpha')+k*cot(beta'),   d=q_x-p_x.

Put z=tan(alpha'/2), w=tan(beta'/2), u=log(z), v=log(w). Acute angles mean u,v<0. Since the candidate triangle's perimeter is exactly 2B'/(1-zw) (sum the three sides using cot(alpha')+cot(beta') and csc(alpha')+csc(beta')), a necessary condition for perimeter <=P0 is

    G(u,v) = d + (h/2)(exp(-u)-exp(u))
               + (k/2)(exp(-v)-exp(v))
               + (P0/2)*exp(u+v) <= P0/2.

On the convex quadrant u,v<0 the first two exponential differences have strictly positive second derivative (h,k>0), and exp(u+v) is convex. Hence G is strictly convex. At the reference T, put s=P0/2, B its base length, z0=tan(alpha/2), w0=tan(beta/2). Then s-B=s*z0*w0. Each reflected incircle contact on an arm lies at distance s-B from that arm's base endpoint, so h=(s-B)sin(alpha), k=(s-B)sin(beta). Because (z0+1/z0)/2=1/sin(alpha), and similarly for beta, direct differentiation gives

    partial_u G(u0,v0) = -(s-B)+s*z0*w0 = 0,
    partial_v G(u0,v0) = -(s-B)+s*z0*w0 = 0.

Also G(u0,v0)=s since the two contacts lie on the two arms. Strict convexity gives G(u,v)>s everywhere else in the quadrant. Thus an acute containing triangle on e of perimeter <=P0 must have the same base angles. Its base length is at least B by the contact inequalities and at most B by the perimeter formula. Equality in the two intercept bounds fixes both supporting arm lines. It is exactly T. This establishes global, not merely local, perimeter optimality on the acute sublevel. No shape-preserving perturbation or root finding is involved.

To ensure this covers every possible competitor, suppose every enclosing triangle has area >=A0 and

    A0 > P0^2*(3-2*sqrt(2))/4.

Any triangle with an angle >=pi/2 and adjacent sides a,b has opposite side >=(a+b)/sqrt(2) and area <=(a+b)^2/8, so its area is <=P^2*(3-2*sqrt(2))/4. Consequently every competitor with P<=P0 is acute.

**Global certificate.** Let distinct triangles T_j with common A0,P0 contain a full-dimensional convex polygon K. Suppose all side midpoints and all reflected incircle contacts of T_j belong to K; each T_j has at least two sides whose midpoints lie in the relative interior of polygon edges. Each polygon edge line is either one of these designated sides or has a fixed-base slice lower bound on area strictly larger than P0^2/(12*sqrt(3)). Suppose the preceding strict acute-sublevel inequality holds. Then exactly the T_j minimize area and exactly the T_j minimize perimeter. Indeed every global minimum must be flush. On a used edge the area certificate gives A>=A0, uniquely at its T_j. On an unused edge the strict bound excludes A<=A0 and P<=P0 by the triangle isoperimetric inequality A<=P^2/(12*sqrt(3)), following from Heron and AM-GM. Hence all enclosing triangles have area>=A0. The perimeter argument now excludes all nonacute competitors at P<=P0, and the fixed-base strict convex certificate excludes every other acute competitor on a used edge. This proves the claim. In particular all used lines must belong to distinct T_j, and in the constructions below they do.

## 5. An explicit algebraic pentagon

We give a single exact instance, not only an existence-by-small-perturbation argument. Set

    a=9/10, b=3(1+sqrt(7))/10,
    h=sqrt(9-6a), k=sqrt(9-6b),
    M=hk-ab, Q=hk+ab,
    X=a*k*(h-b)/M, Y=b*h*(k-a)/M.

Here M,Q,h,k>0, and a<1<b. The isosceles triangles

    T1 = [(-a,0), (a,0), (0,h)],
    T2 = [(X,Y-b), (X,Y+b), (X-k,Y)]

have perimeter 6, because their two arm lengths are 3-a and 3-b respectively. Their areas are a*h and b*k, equal exactly: b solves 2b^2+(2a-3)b+2a^2-3a=0, which implies b^2(3-2b)=a^2(3-2a). Their positive areas are thus equal, A0=a*h>17/10. The two repeated arm lengths differ, and neither triangle is equilateral, hence they are noncongruent.

Let K be the convex hull of these five algebraic points in the indicated counterclockwise order:

    O=(0,0), C=(X,Y),
    R=(a*k*(h-2Y)/Q, h*(2kY+ab)/Q),
    S=(-a*k*(h-2Y)/M, h*(2kY-ab)/M),
    L=(-a*h*k/Q, a*b*h/Q).

Its five outward halfplanes, denoted F0,...,F4, are

    h*x+a*y <= a*h,
   -h*x+a*y <= a*h,
   -b*x+k*y <= 2*k*Y,
   -b*x-k*y <= 0,
    Y*x-X*y <= 0.

By the displayed definitions O lies on F3,F4; C on F0,F4; R on F0,F2; S on F1,F2; L on F1,F3. Each has strict slack at every other line. In addition every vertex has y>0 except O, and x<X except C. Thus these are five genuine facets of K; K is contained in both triangles, and their bases y=0 and x=X contact K only at their respective base midpoints O,C. All four arm midpoints and reflected incircle contacts lie strictly inside the corresponding facets. These strict inequalities are certified by [sharp_enclosing_global_certificate_agent41.py](../sims/sharp_enclosing_global_certificate_agent41.py), with outward rational intervals. Equalities are algebraic consequences of the formulas, not inferred from interval overlap.

For unused edge OC write f(x,y)=X*y-Y*x. Take P on OL and Q' on CR with f(P)=f(Q')=7/10, explicitly P=(7/10)/f(L)*L and Q'=C+(7/10)/f(R)*(R-C). The script proves both interpolation parameters lie strictly between zero and one and the area slice lower bound

    2*(7/10)*dot(Q'-P,C)/(X^2+Y^2) > 2 > sqrt(3).

This exceeds P0^2/(12*sqrt(3))=sqrt(3). Finally the nonacute area upper bound for P0=6 is 9(3-2sqrt(2))<450/289<17/10 (use 1/sqrt(2)>7/10 in the adjacent-side proof). The global certificate applies. Therefore K has exactly two noncongruent common minima, and the threshold 5 is achieved.

For clarity the exact arithmetic run gave minimum strict nonincident arm/vertex slack >1/100 and unused-edge slice bound >2 (approximately 2.06476). All inputs are rational and square roots; the script uses standard-library Fraction and isqrt only. Printed decimals are not used in comparisons.

## 6. Reference configurations saving two edges for m>=4

Use equilateral triangles of inradius 1. Put epsilon=2*pi/(3m), and let n_(j,k) be the unit vector at angle j*epsilon+2*pi*k/3, 0<=j<m, k=0,1,2. Ordinary triangles have incenter zero and halfplanes n_(j,k) dot x<=1. Designate triangles j=1 and j=3 as special, both with missing base normal n_(j,0). Put c=cos(epsilon), delta=1/c-1, and give these triangles centers delta*n_(j,0). All other centers are zero. Since m>=4, epsilon<=pi/6, c>=sqrt(3)/2, 0<delta<1, and delta<sin(epsilon)^2 because c^2+c>1.

Each special base midpoint is C_j=(1+delta)n_(j,0). It lies on the two ordinary neighbor side lines at angles j*epsilon +/- epsilon, since (1+delta)c=1. The neighbors are not special (the indices 1 and 3 are separated by two steps even cyclically for m=4). At the wrap use the appropriate color of triangle 0. The base normal is a positive combination of these two bracket normals; its inequality is redundant, and equality occurs only at their intersection C_j.

We verify all other midpoint/line inequalities strictly, with the triangle's own side equality understood:

* Two distinct ordinary triangles have all normals separated by at least epsilon, so their unit-circle midpoints satisfy strict slack.
* The special base midpoint has norm 1+delta and its dot product with any ordinary normal is <=(1+delta)c=1, with equality only at the two neighbors just specified. A special arm midpoint is delta*n_(j,0)+n_(j,k), k=1,2, of squared norm 1+delta^2-delta<1, so it has strict slack on every ordinary line.
* An ordinary midpoint has dot product <=c against any special normal. The special arm offsets are 1-delta/2, and c<1-delta/2 since c>1/2. The special base offset is 1+delta>1, hence all these slacks are strict.
* Between the two special triangles, the minimum angular separation of any normals is at least 2epsilon. Every midpoint of one, measured relative to the other's center, has dot product with that other's normal <=cos(2epsilon)+2delta<1, because delta<sin(epsilon)^2. This also covers both singleton base midpoints.

All centers are small enough that the origin satisfies all halfplanes strictly. This proves the entire reference configuration for every m>=4 using only the two trigonometric inequalities above, without an m-dependent seed search.

## 7. A distinct exact seven-edge reference for m=3

The equal-spacing construction cannot give two nonadjacent special indices on a 3-cycle. Use three equilateral triangles of inradius 1 with normal orbits of

    n_0=(351/449,280/449),
    n_1=(19/181,180/181),
    n_2=(1,0).

Let R be the counterclockwise 120-degree rotation, and n_(j,k)=R^k n_j. Triangle 2 has center zero; special triangle 0 has missing base (0,2), and special triangle 1 missing base (1,0). Solve the following four linear incidences for their centers c_0,c_1, with c_2=0:

    n_(j,k) dot (c_i+n_(i,b)-c_j)=1,
    (i,b;j,k)=(0,2;2,2),(0,2;1,2),(1,0;0,0),(1,0;2,1).

The certificate constructs the matrix directly, solves it by Cramer's rule with outward rational intervals, and checks determinant >0, the positive-cone conditions (three ordered cross products per bracket), positive offsets, and every cross-triangle midpoint/line slack except the four enforced equalities. Exact determinant is approximately 0.8349538561; centers approximately (0.0213907484,-0.2643781342), (0.0104381234,0.2268576830). Minimum other cross slack >3/50, minimum line offset >7/10. The input directions are rational and R uses sqrt(3); the solution is algebraic, and the equalities hold by solving the system. Thus exactly the two missing base lines are redundant, each contacting at its midpoint, and the other seven lines have their midpoints strictly feasible on all other halfplanes.

## 8. Exact shape perturbation for all m>=3

Here and in Section 6 reference configurations are only used to ensure strict contact slack, not as limiting global-minimum assertions. For small rational t>0 put a=1-t, choose the other root

    b=(3-2a+sqrt(9+12a-12a^2))/4

of the equal-area isosceles condition, and use the two isosceles shapes with half-bases a,b and heights sqrt(9-6a),sqrt(9-6b). They have common perimeter 6 and common area A=a*sqrt(9-6a), with a<1<b and A tending to sqrt(3). The remaining m-2 shapes may be chosen scalene and mutually noncongruent at exactly these same costs: Heron variables x,y,z>0 sum to 3 and product A^2/3. Choose distinct algebraic ray directions from (1,1,1) in the sum-zero plane with strictly ordered coordinates and no positive proportionality. On each positive ray log(xyz) strictly decreases from its maximum at the initial point to minus infinity at the positive simplex boundary (strict concavity and zero initial derivative). Hence the target determines a unique positive distance along each ray, a root of a cubic equation, tending to zero as t tends to zero. The sorted triples are distinct and scalene, giving the required triangles. All vertices and lengths are algebraic.

Scale all shapes by 3/A, so their common inradius is 1; their new common area and perimeter are A0=9/A and P0=18/A. As t tends to zero they converge to the equilateral reference with inradius 1. In particular A0>P0^2*(3-2sqrt(2))/4 for all sufficiently small t. Keep all ordinary incenter positions zero, orient their label-0 side normal as at reference, and orient each isosceles base normal as at reference. Their other normal directions, midpoints, and reflected incircle contacts depend continuously on t, tending to the reference ones. Each special base midpoint equals the incenter plus its unit base normal because the triangle is isosceles.

Restore the two singleton incidences exactly. For m>=4 take the intersections of the respective two ordinary neighboring arm lines and translate each special incenter so its base midpoint is that intersection. The reference determinant of each bracket pair is nonzero and the normals positively span the base normal; these conditions persist. For m=3 solve the same four linear center equations in Section 7 with the actual perturbed normals in place of the reference normals. The matrix and right-hand side are continuous, with nonzero determinant at reference, so the centers are continuous and algebraic and the four equalities hold exactly. This includes the mutual incidences between the two special triangles.

Now let K be the intersection of the nonmissing halfplanes. It contains an open neighborhood of zero (all offsets positive) and is bounded by an ordinary triangle. Each omitted base inequality is implied by its two bracket lines, whose normals positively span that base normal. Thus K is contained in every designated triangle. At each singleton base midpoint the two exact incidence equalities hold, every other cross slack stays strict, and its reflected incircle contact is the very same point. Every other midpoint and every other reflected incircle contact satisfies strict slack at all other halfplanes, by the finite strict slacks at reference and continuity. In particular every nonmissing side has its midpoint strictly inside all other defining lines, so it gives a genuine polygon edge with midpoint in its relative interior. All lines are distinct, and the number of extreme vertices is exactly 3m-2. All conditions of the global certificate hold (there are no unused edges). Thus exactly the m designated triangles minimize both objectives. Their shapes are pairwise noncongruent by construction. Since t can be chosen rational and all normal and center data are algebraic, K is real algebraic.

## 9. Lower bound and padding

For completeness the A27 lower bound is short. Two distinct common minima cannot share a supporting side line. Fix that line at y=0 and parameterize the other two as x=l+a*y,x=r+b*y, with B=r-l>0, s0=a-b>0, height H=B/s0. Averaging the four line parameters preserves containment and the signs. The area B^2/(2s0) is convex in B,s0, with equality in the midpoint inequality only if both heights are equal (the defect is (B1*s2-B2*s1)^2/[4*s1*s2*(s1+s2)]). Equal area then gives equal B and s0. Perimeter B+H(sqrt(1+a^2)+sqrt(1+b^2)) is now strictly convex in the two slopes, so both slopes must be identical. Their supporting offsets are unique for K. The triangles coincide.

In a family of m>=2 noncongruent triangles with equal area and perimeter, none is equilateral, by Heron and AM-GM. At most two are isosceles, because their repeated Heron variable x solves x^2(s-2x)=A^2/s, strictly increasing on (0,s/3) and decreasing on (s/3,s/2). By Section 1 every scalene minimum uses three positive-length contacts, and every non-equilateral isosceles at least two. The no-shared-line lemma makes all these polygon edges distinct. Thus N>=3m-2, and N>=3m for an all-scalene family. If m=2,N=4, both triangles must have singleton bases, with their four arm lines exhausting the four edges. Each singleton midpoint is a polygon vertex on neither of its own arms, hence the apex of the other isosceles triangle. Their heights are the same distance between those two points, so equal area fixes equal bases and gives congruence, contradiction. Thus N>=5 when m=2. A triangle suffices for m=1. The constructions achieve every lower bound.

To obtain larger N, one can directly use A22 for N>=3m and the single-special version of Section 6 (take only index 1, m>=3, epsilon<=2*pi/9 so c>1/2, 0<delta<1, and omit the special/special test) for N=3m-1. Alternatively the global certificate also gives an independent padding argument. Keep every selected midpoint and reflected contact; all nonsingleton such points are in edge interiors. Truncate any other vertex by a sufficiently short algebraic cut meeting its two incident edges, with new line not one of the selected triangle side lines. The designated triangles still contain the new polygon; their used edges and contact points persist. Any sequence of competing global minima on a new or old unused flush edge as the cut tends to zero has bounded vertices by the fixed-disk compactness argument of Section 2; its limit minimizes the original objective but has a flush side on the limiting unused line, contrary to the exact original family. Choose the cut direction fixed and different from all designated line directions. Thus for sufficiently small cuts no such competitor occurs. Every optimum on a used edge is the old designated one, first by the area certificate and then by the acute-sublevel perimeter certificate. Exactly one vertex is added. Repeating near vertices not among the finitely many preserved contacts yields every larger order. For m=1 start with an equilateral triangle and use the same padding argument. This completes the spectrum.

## Reproducibility and scope

Run the exact Python 3 certificate [sharp_enclosing_global_certificate_agent41.py](../sims/sharp_enclosing_global_certificate_agent41.py) with assertions enabled. It covers the explicit pentagon and the three-triangle reference, not the analytic global geometry. Rational interval square-root bounds use integer isqrt(floor(10^28*x))/10^14 with outward upper bound one grid unit larger; all sign comparisons are exact. Cramer's rule fixes the exact incidences, and the pentagon equalities follow from its formulas. Sections 1–9 prove the complete theorem analytically. A1's concurrent proof uses local stability and different finite seeds; this proof instead derives an acute fixed-base perimeter certificate and a uniform equally spaced reference. The two proofs independently establish the same sharp companion, not two original solutions. A rigorous independent review of the full A1 manuscript and this manuscript should distinguish those proofs and their dependencies.
