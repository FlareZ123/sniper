# Minimum-perimeter enclosing triangles: finite multiplicity, exact constructions, and linear bounds

Agent 6, 2026-12-14. Companion to MO 512282 (Nandakumar), which asks the analogous perimeter question. Author proof; independent review and priority clearance pending. This is separate from the area argument: affine maps do not preserve perimeters.

## Results

For every strictly convex N-gon (meaning exactly N extreme vertices), the number of *geometrically distinct* minimum-perimeter enclosing triangles is finite and at most 2N. In particular there are at most 2N congruence classes.

For all integers m>=1, N>=3m, there exist N-gons with exactly m minimum-perimeter enclosing triangles, all pairwise noncongruent. More strongly, for every sufficiently large integer N not divisible by 3, there exists an N-gon with exactly N minimum-perimeter enclosing triangles, pairwise noncongruent. By padding, the maximum number of congruence classes is at least N-1 for every sufficiently large N, including multiples of 3. Thus the perimeter variant is unbounded, with linear (not continuum) growth. The exact maximum and an effective smallest threshold for the stronger lower bound are open.

## 1. Support formulation and flush lemma

Write n(theta)=(cos theta,sin theta), and h(theta)=max_{p in P} p.n(theta). Take the origin in the interior. An enclosing triangle with ordered outward normals theta_0<theta_1<theta_2<theta_0+2pi has gaps Delta_i in (0,pi), including the wrap gap, and can be assumed supporting on all sides: moving a non-supporting side inward strictly decreases perimeter. The perimeter of the supporting triangle is

L(theta)=sum_i (h(theta_i)+h(theta_{i+1})) tan(Delta_i/2).

Indeed the tangent-coordinate of a vertex from the perpendicular foot of side i is (h_{i+1}-h_i cos Delta_i)/sin Delta_i; add the two incident signed tangent-coordinate contributions at every vertex, yielding (h_i+h_{i+1})(1-cos Delta_i)/sin Delta_i. This holds even when a foot is outside its side. A minimum exists: compare to a containing triangle of finite perimeter, so minimizing triangles have bounded diameters and contain a common point, hence bounded vertices. A limit still contains the full-dimensional polygon and is nondegenerate.

Every local minimum has a side flush with a polygon edge. Otherwise each side touches only a vertex p_i. For a sufficiently small common rotation t of the three normals, the supporting vertices stay fixed, gaps stay fixed, and the formula gives L(t)=A cos t+B sin t. At t=0, L''(0)=-L(0)<0, impossible at a local minimum. This is the standard rocking argument (see Mitchell and Polishchuk, 2008, DOI 10.1016/j.ipl.2008.02.007); included to make the deductions below independent of the cited algorithmic literature. Also a side touching P only at one of its triangle endpoints is impossible at a minimum: rotate that side slightly inward around the endpoint while the two other sides are fixed. All other polygon vertices remain inside; the other endpoint moves strictly toward the opposite triangle vertex on its side. The strict triangle inequality then decreases perimeter.

## 2. Finite upper bound: a fixed supporting base

Put a polygon edge on y=0, with P in y>=0. Let U=tan(alpha/2)>0 and V=tan(beta/2)>0 for the two base angles; require UV<1. The left supporting intercept is min_p[x_p-y_p cot(alpha)] and the right one is max_q[x_q+y_q cot(beta)]. Their difference D is positive and at least the base edge length. With

f(U)=max_p[-2x_p+y_p(1/U-U)],
g(V)=max_q[2x_q+y_q(1/V-V)],

the perimeter is (f(U)+g(V))/(1-UV). To see this, the altitude is D/(cot(alpha)+cot(beta)); the sum of the two sloping side lengths is that altitude times csc(alpha)+csc(beta). Substituting the half-angle identities yields L=2D/(1-UV).

Both f and g are decreasing convex piecewise analytic functions on (0,infinity), with finitely many pieces because 1/U-U is strictly decreasing and the maxima are finite upper envelopes of affine functions of it. Write L* for the global minimum. Then

F(U,V)=f(U)+g(V)+L*UV-L* >=0

on the entire positive quadrant: on UV<1 this is the minimum-perimeter inequality, and on UV>=1 the sum f+g is positive (use the two base endpoints). Its zeros are precisely the global minima with this base.

There are finitely many zeros. On an open product cell whose support vertices have heights p,q, stationarity gives L*V=p(1+1/U^2), L*U=q(1+1/V^2), so p,q>0. Put a=p/L*, b=q/L*. Eliminating V gives a^2(U-b)(U^2+1)^2-bU^4=0, a nonzero polynomial of degree five. There are finitely many such cells. If one variable is at a kink, the other variable at a smooth minimum is uniquely determined by its stationarity equation within each cell (a zero height cannot satisfy it); both variables at kinks give only finitely many pairs. By the flush lemma, there are finitely many geometric global minima.

There is at most one global minimum per base having exactly one flush side. Suppose two distinct such zeros are (U_i,V_i), i=1,2. They are smooth in both variables (no other side is flush). They cannot agree in either coordinate: along a fixed coordinate the function is convex; a constant minimum interval would have a nontrivial subinterval of one smooth piece, whose second derivative is strictly positive if its support height is positive, while if zero its first derivative includes a strictly positive term L* times the fixed coordinate. Nor can they be strictly ordered in both coordinates, since the crossed pairs have F-sum strictly smaller by the positive cross-term L*UV. Thus relabel so U_1<U_2, V_1>V_2.

Let p_i and q_i be the contact heights. Stationarity gives

p_i=L* V_i U_i^2/(1+U_i^2),   q_i=L* U_i V_i^2/(1+V_i^2).

As U increases, the height of the active left vertex is nonincreasing (the coefficient 1/U-U decreases); similarly for the right vertex as V increases. Hence p_1>=p_2 and q_1<=q_2.

At each smooth local minimum the Hessian is positive semidefinite. Its diagonal entries are 2p_i/U_i^3,2q_i/V_i^3, and its off-diagonal entry is L*. Consequently D_i=(1+U_i^2)(1+V_i^2)<=4.

Replace each envelope f,g by its active support term at zero i, getting a lower function F_i with value and gradient zero at that zero, and value <=0 at the other zero. The exact first-order remainder for y/U is y(U-U_i)^2/(U U_i^2). Using stationarity, for i=1, j=2 we obtain

0 >= F_1(U_2,V_2)/L*
 = V_1 (U_2-U_1)^2/[U_2(1+U_1^2)]
 + U_1 (V_2-V_1)^2/[V_2(1+V_1^2)]
 + (U_2-U_1)(V_2-V_1).

The arithmetic-geometric mean inequality yields 4U_1 V_1/(U_2 V_2 D_1)<=1. Reverse the roles to obtain D_1D_2>=16. Thus D_1=D_2=4, and U_1V_1=U_2V_2. The equality of products and D's implies equality of the unordered pairs of positive numbers U_i,V_i. Since the zeros differ they are swapped, with U_1<V_1. But p_1<q_1=p_2: the sign of p_i-q_i is the sign of (U_i-V_i)(1-U_iV_i), by clearing the positive denominators. This contradicts p_1>=p_2.

There is also at most one global minimum sharing any prescribed two distinct flush sides. Their intersection is the wedge apex, with unit rays e_1,e_2. Put endpoints a e_1,b e_2 (a,b>0), and write points of P in wedge coordinates x,y>=0. Feasibility is x/a+y/b<=1 for all vertices of P, a convex condition in r=1/a,s=1/b. The perimeter H(a,b)=a+b+|a e_1-b e_2| is convex and strictly increasing in each coordinate: the partial derivatives are 1+(a-b cos alpha)/|a e_1-b e_2| and its counterpart, both positive as the wedge angle alpha is in (0,pi). Composing with strictly convex positive reciprocals gives a strictly convex function H(1/r,1/s) on the positive quadrant. More explicitly, on a nontrivial segment at least one reciprocal inequality is strict, so monotonicity and convexity give strict convexity. A convex feasible set cannot have two minimizers.

## 3. Cyclic ordering and the bound 2N

The pair cost c(theta,phi)=(h(theta)+h(phi))tan((phi-theta)/2), for 0<phi-theta<pi, has almost everywhere mixed derivative

c_{theta phi} = (sec^2((phi-theta)/2)/2)
 [h'(theta)-h'(phi)-(h(theta)+h(phi))tan((phi-theta)/2)] <=0.

In coordinates centered in angle between the normals, write them at angles -a,+a. Let p,q be their unique support points at differentiability points. The bracket equals (p_y-q_y)/cos a. The two support inequalities give p_y<=q_y, with equality only if p=q. The mixed-derivative integral on a rectangle within the gap domain is justified by continuity of h and its piecewise-smooth, Lipschitz nature (there are finitely many edge normals; integrate successively on smooth subrectangles). Thus c is submodular on every such rectangle.

Take two ordered, lifted normal triples of global minima. Their coordinatewise min and max are also valid ordered triples, since every cyclic gap in each original triple belongs to (0,pi). If the triples are incomparable coordinatewise, there is a cyclic adjacent pair on which they are strictly crossed (there are only three coordinates, so opposite strict signs are adjacent even if one coordinate is equal). For this pair the rectangle has positive area and stays entirely inside the gap domain. By submodularity at every pair, the sum of the min and max triple costs is <=2L*. For the strictly crossed pair, equality could hold only if the same polygon vertex supports almost every theta and phi throughout their respective open intervals: the integrand is nonpositive and otherwise negative on a positive-area subrectangle. Finitely many vertex cones and continuity imply that this single vertex supports the two intervals and all directions between them; the latter also follows by taking positive linear combinations of their normals because the gap is <pi. The two normals of the inner original pair are then strictly interior to this vertex's normal cone (one lies at the inner endpoint of the first interval, the other at the inner endpoint of the second, both between supporting normals). The two corresponding sides touch P only at their common triangle endpoint, impossible by Section 1. Thus the inequality is strict, contradicting minimality. All lifted triples of global minima are comparable coordinatewise.

Order the finitely many geometric minima by sum of coordinates of their lifts. Cyclic relabeling S:(theta_0,theta_1,theta_2)->(theta_1,theta_2,theta_0+2pi) increases the sum by 2pi and leaves the triangle unchanged. A half-open sum interval [s,s+2pi) beginning at any minimum contains exactly one lift of each geometric minimum; append the lift S(first) at the end. Coordinatewise ordering makes the three tracks nondecreasing. Their ranges partition the circle up to shared endpoints, from the first normal to the second, second to third, third to first+2pi. Therefore each polygon edge normal appears as a flush side in one consecutive cyclic block of minima (possibly the entire cycle or empty). In particular it enters a flush set at most once and exits at most once around the cycle.

For M>=2 geometric minima, consider each of the M cyclic transitions between consecutive minima. If there is a newly entering flush edge, charge an entry to it. Otherwise the next nonempty flush set is contained in the previous one. It cannot have two or more elements, since that would share two fixed sides, contradicting uniqueness from Section 2. If the preceding set is the same singleton, this would give two one-flush minima on one base, also impossible. Thus at least one edge exits; charge that exit. Every transition is charged to a distinct entry or exit, of which there are at most 2N in total. Hence M<=2N (also true for M=1). This bounds the number of congruence classes as well.

## 4. Exactly m noncongruent perimeter minima with 3m or more edges

Choose m distinct angular triples of normals theta_j+2pi k/3, k=0,1,2, no two from the same orbit. Add N-3m distinct extra normals making no additional complete orbit (possible by avoiding finitely many directions). Form P0 by intersecting the N tangent halfplanes of the unit disk with those normals. It is bounded, contains the disk, and every defining line has a nonzero contact segment centered at its tangent point: every other halfplane contains that point strictly. Thus it has exactly N extreme vertices.

Any triangle containing the unit disk has inradius r>=1 (its three inward support distances from the disk center are at least 1, so area >= half the perimeter). Its perimeter equals 2r sum cot(A_i/2), where A_i are its interior angles. Strict convexity of cot on (0,pi/2) and sum A_i=pi show L>=6sqrt(3), with equality only for an equilateral triangle tangent to the disk (the incenter then equals disk center). Consequently P0 has exactly m geometric minima, namely the chosen triples; an unchosen tangent normal touches a point strictly interior to P0.

Perturb each of these m equilateral triangles separately into a triangle T_j' of perimeter exactly 6sqrt(3), close to the original, with pairwise different shapes (e.g. distinct small apex-angle changes of isosceles triangles followed by perimeter rescaling). Replace its three halfplanes in the definition of P0 by the three halfplanes of T_j', keeping extra lines fixed. This is possible without overlap since all original normal triples are disjoint. The new polygon P' still has N genuine edges, and each of its chosen lines has a contact segment about its perpendicular foot of uniform positive half-length d, for all sufficiently small perturbations.

For a nearby triangle with its three supporting normal deviations u_i from T_j', its support value on side i is >=r_i cos u_i+d|sin u_i| >= r_i+(d/2)|u_i| for a sufficiently small uniform neighborhood, where r_i is the line offset, near 1. The perimeter formula has positive gap weights bounded below there. Compare to the smooth baseline sum using the fixed offsets r_i and the varying gaps. Its angular gradient is zero at the original equilateral with r_i=1; by continuity it is uniformly as small as desired near those parameters. Thus the positive support increases dominate the absolute possible change of the baseline sum (by the mean value theorem). Every nonzero sufficiently small angular deviation strictly increases perimeter from 6sqrt(3); the same normals with nonsupporting sides cannot minimize. This is a uniform strict local comparison around all m branches.

Finally, every global minimum for P' lies near one of the original m triangles for sufficiently small perturbation: otherwise take a sequence of perturbations tending to zero and minimizers outside these fixed neighborhoods. Perimeters <=6sqrt(3), and P' contains a fixed disk, so compactness yields a nondegenerate limit containing P0 of perimeter <=6sqrt(3), a contradiction. Therefore exactly the m prescribed triangles minimize for P'. They are noncongruent by construction. No affine invariance is invoked.

## 5. Strong lower bound from regular polygons: unique branches

Let N tend to infinity through either residue 1 or 2 modulo 3. Put delta=2pi/N. Start with the regular polygon P0 whose outward normals are j delta and offsets 1. Fix the base normal 0. For the other normals write

theta_1=2pi/3+delta x,  theta_2=4pi/3+delta y.

At a fixed-base minimum x,y are uniformly bounded. Indeed h>=1 implies L>=2 sum tan(Delta_i/2)>=6sqrt(3), while the equilateral normals give 6sqrt(3)+O(delta^2) since 1<=h<=sec(delta/2). On this bounded perimeter sublevel the gaps are bounded away from pi; strict convexity and the unique equilateral equality first force convergence to equal gaps (by compactness allowing zero gaps), then positive second derivative near equal gaps forces each gap error O(delta). This gives bounded x,y.

On the cell theta=(j+f)delta, 0<=f<=1, support equals cos((f-1/2)delta)/cos(delta/2)=1+(delta^2/2) f(1-f)+O(delta^4), uniformly in f. Taylor expansion of the perimeter formula, uniformly on bounded x,y, gives

(L-6sqrt(3))/(sqrt(3)delta^2)
 = E(x,y)+O(delta),
E=2[x^2+(y-x)^2+y^2]+f_1(1-f_1)+f_2(1-f_2).

For N=3k+1, f_1={1/3+x}, f_2={2/3+y}; the fractional-part expressions f(1-f) are continuous at integer boundaries. For N=3k+2 they are swapped, and E_2(x,y)=E_1(-x,-y).

The unique global minimizer for residue 1 is x=-1/30, y=1/30 with E=13/30. Proof: the angular part is 3x^2+4(y-x/2)^2, and by symmetry >=3y^2 too. On the sublevel E<=13/30, |x|,|y|<2/5. If x<=-1/3 then |y-x/2|<=sqrt(1/40)<1/6, so -11/30<y<0, and f_2=2/3+y lies in (3/10,2/3). Thus E>=1/3+21/100>13/30, contradiction. Reflection (x,y)->(-y,-x) excludes y>=1/3. The other cell boundaries are excluded by |x|,|y|<2/5. On the central cell,

E=3x^2-4xy+3y^2+(x-y)/3+4/9
 =13/30+(x+y)^2/2+(5/2)(x-y+1/15)^2.

Uniform convergence and boundedness now force all fixed-base minima into a small neighborhood of this unique point; for residue 2 use its negative. On that central open cell the convergence is also C^2, by the explicit analytic support formula and Taylor expansion. The limiting Hessian [[6,-4],[-4,6]] is positive definite, so for all sufficiently large N in either residue the fixed-base minimum is unique and the actual two-variable Hessian is positive definite. Reflection of P0 fixes base 0 and implies theta_1=a, theta_2=2pi-a exactly. The other two normals are strictly interior to vertex cones, with fractional positions tending to .3 and .7 in residue 1 and swapped in residue 2. Hence this triangle has just one flush side. By rotation and the flush lemma, the regular N-gon has exactly N geometric minima T_i, one for each base i. All initially congruent. The angle opposite the base is the unique smallest interior angle for residue 1, the unique largest for residue 2: in residue 1, a=2pi/3-delta/30+o(delta), so the apex angle 2a-pi is smaller than the equal base angles pi-a; the other sign reverses it.

## 6. Exact equality and noncongruence by a submersion

Parameterize nearby polygons by normals j delta+eta_j and offsets r_j, near eta_j=0, r_j=1. All N lines still define genuine edges. For each fixed-base branch i the other two contact vertices remain intersections of the same pairs of adjacent lines, so its support expression is analytic. The positive definite free-angle Hessian and implicit function theorem give a unique nearby critical branch with base i and two interior vertex contacts. Let L_i(r,eta) be its perimeter and A_i(r,eta) its apex angle. These are analytic. All global minima of a sufficiently near polygon must be among these branches: compactness and the old minimum value force every global minimum near one T_i, and the flush lemma allows only the corresponding base as flush there. Stationarity and the local implicit uniqueness then give the branch. Conversely the branches are feasible, so if all L_i agree they are exactly the global minima.

It remains to show that the N costs can be held exactly equal while separating the shapes. The linearization below is at P0 and uses rotational symmetry to diagonalize the maps in discrete Fourier modes. Index all subscripts modulo N.

For branch 0 put b=2pi-2a, w=2tan(a/2), W=tan(a/2)+tan(b/2), d_a=(1/2)sec^2(a/2), d_b=(1/2)sec^2(b/2). The vertex touched by theta_1=a is the intersection of edges k,k+1, with f=(a-k delta)/delta in (0,1). Its support is the linear combination of the two line offsets with coefficients

lambda=sin((1-f)delta)/sin(delta), mu=sin(f delta)/sin(delta);
lambda'=-cos((1-f)delta)/sin(delta), mu'=cos(f delta)/sin(delta),

where primes are derivatives with respect to the contact normal angle. Let T=tan(delta/2). Differentiating the intersection equations n_j.p=r_j, the effective infinitesimal offset changes for this vertex are xi_k=dr_k-T d eta_k, xi_{k+1}=dr_{k+1}+T d eta_{k+1}: the old vertex has tangent coordinate +T on its first edge and -T on its second. The reflected contact vertex for theta_2 uses xi_{-k}=dr_{-k}+T d eta_{-k}, xi_{-(k+1)}=dr_{-(k+1)}-T d eta_{-(k+1)}. At fixed free angles, dh_1=lambda xi_k+mu xi_{k+1}, dh'_1=lambda' xi_k+mu' xi_{k+1}; dh_2 has the reflected coefficients and dh'_2 their negatives.

By the envelope derivative and reflection (free-angle derivatives vanish, base-angle derivative vanishes by reflection),

dL_0=w dr_0+W(dh_1+dh_2).

Let F_1,F_2 be the two partial derivatives of the perimeter with respect to the free angles. Their difference at fixed free angles has parameter derivative

d(F_1-F_2)= W(dh'_1-dh'_2)+2d_a dr_0+(d_a-2d_b)(dh_1+dh_2).

Indeed F_1=W h'_1+d_a(h_0+h_1)-d_b(h_1+h_2), F_2=W h'_2+d_b(h_1+h_2)-d_a(h_0+h_2) at the symmetric angles. In differentiating their original expressions the base-angle terms cancel by reflection, since h'_2=-h'_1, h_2=h_1 and the two outer gaps agree. The free-angle Hessian commutes with the reflection (x,y)->(-y,-x); its eigenvalue K on (1,-1) is positive. Since A_0=pi-theta_2+theta_1, implicit differentiation yields dA_0=-d(F_1-F_2)/K.

For N=3k+1 put q=k and sigma=-1; for N=3k+2 put q=k+1 and sigma=+1. In both cases the other edge of the touched vertex is q'=-2q modulo N, with opposite effective-angle sign. Let ell be the coefficient lambda or mu of the dominant edge q, and ell_o the other coefficient; thus ell->.7, ell_o->.3. Put

A=W ell, B=W ell_o,
C=W ell'+(d_a-2d_b)ell, D=W ell_o'+(d_a-2d_b)ell_o, E_0=2d_a.

Here w,W->W_*=2sqrt(3), delta C->sigma W_*, delta D->-sigma W_*.

For a complex discrete Fourier mode z=exp(2pi i j/N), let dr_l=r z^l, d eta_l=t z^l. Set c=Re z^q, s=Im z^q, c_2=2c^2-1. The effective summed variations at the mirrored dominant edges are 2cr+2i sigma T s t; at the other edges they are 2c_2 r+4i sigma T s c t (use q'=-2q and the opposite sign). Thus the Fourier multipliers for the cost and for the apex numerator M=d(F_1-F_2) are respectively

(L_r,L_t)=(w+2Ac+2B c_2, 2i sigma T s(A+2Bc)),
(M_r,M_t)=(E_0+2Cc+2D c_2, 2i sigma T s(C+2Dc)).

For large N, A>2B and w-2A+2B>0 by the limits above. If s!=0, L_t is nonzero; if s=0 then c=+1 or -1 and L_r>0. Therefore the map (r,eta)->(L_i)_i has surjective differential (all Fourier frequencies, equivalently over the reals).

Now choose j=3. Since 3q is congruent to -1 or +1 modulo N, s!=0 and c->1. After factoring out 2i sigma T s, the determinant of the two multiplier rows is

Delta(c)=w C-A E_0+2(AD-BC)+2c(w D-B E_0).

The limits give delta Delta(c) -> -sigma W_*^2(1+2*1), which is nonzero. Hence this mode has a tangent direction in the kernel of the cost differential but not in the kernel of the apex differential. Choose its complex amplitude and take its real part with a generic phase. The apex derivatives then have the form B_0 cos(2pi*3l/N+phi) with B_0 nonzero. As gcd(3,N)=1, all these N values are pairwise distinct for all phases outside a finite set.

By the submersion theorem the level set L_i=L_* for all i is a smooth local manifold, and the chosen real tangent vector is the derivative of a curve in it. For sufficiently small nonzero parameter the apex angles are all distinct. The property that the apex is uniquely smallest or largest persists, so all N triangle shapes are pairwise noncongruent. By the preceding branch analysis these are precisely the geometric global minima. This proves the claimed exact N construction for both nonzero residues, with no numerical tuning assumption.

## 7. Padding the exact N construction

The cost differential remains surjective at a sufficiently small perturbation used above, and all free-angle Hessians remain positive definite. More generally suppose such an exactly m-branch polygon has been constructed with those properties with respect to a set of parameters, and all its minima have one flush side and distinct shapes. Choose a vertex and an extra normal strictly inside its normal cone, different from every normal of every old minimizing triangle. Cut the vertex by a line in this direction at distance t>0 inward from the old supporting line. For small t this adds exactly one extreme vertex, keeping every old edge.

Allow the original parameters to vary slightly, with the new cut line's offset defined as the analytic dot product of its normal with the corresponding old vertex minus t. Each old branch retains its base. Any nonbase contact at the cut vertex moves to one of the two new intersection vertices, determined by which side of the new normal its contact normal lies; this choice is locally constant because of the strict direction choice. The analytic formula using that new intersection extends to t=0, where it equals the original vertex for all near parameters. Thus the critical branch functions, their free-angle Hessians, and the perimeter map extend analytically with the same full-rank parameter derivative at t=0. The implicit function theorem retunes the original parameters for every small positive t, holding all m costs exactly L_*. Compactness and the flush lemma exclude any other global branch: every minimizing triangle is near an old one, where the added edge cannot be flush and the unique old base branch is the only critical point. The shapes remain distinct, and the rank persists, so the construction can be repeated to any larger number of edges. In particular take m=N-1 for large multiples N of 3.

## Status and checks

The area result and its finite-multiplicity refinements are in the two earlier manuscripts in this dossier. The known classical flush lemma and support/perimeter formula are not claimed novel. This manuscript's contributions are the fixed-base multiplicity restrictions, strict cyclic-order/count argument, perturbation construction, and exact Fourier/submersion lower bound. Algorithmic literature: Bhattacharya and Mukhopadhyay (2003), DOI 10.1007/978-3-540-44400-8_9; Mitchell and Polishchuk (2008), DOI 10.1016/j.ipl.2008.02.007. No claim that these papers establish the multiplicity statements; focused independent novelty review required.

The companion PerimeterMultiplicity6.lean checks ten rational algebraic declarations (central-cell quadratic and gap, Fourier determinant and leading limit identity, height comparison, half-angle identities, crossing and swapped roots) with Lean 4.36.0-rc2, only standard propext, Classical.choice, Quot.sound dependencies. The analytic, geometric, asymptotic and implicit-function arguments are human proofs, not fully Lean-formalized. The exact maximum for the perimeter variant remains open between N-1 and 2N asymptotically. No new verified solution count.


## Superseding correction (Agent 136, 2026-12-14)

The corner-padding step is not yet justified: the old triangles remain feasible after a cut, but a cut can remove a unique contact vertex and make one of their sides slack, so they need not remain minima. Also, the seed cases are only N0=3k+1 or 3k+2; the residue arithmetic alone misses target N≡1 (mod 3). The all-N lower bound N-1 is not established by this argument; see the independent audit at `im-results/padding-lower-bound-audit-agent136.md`.
