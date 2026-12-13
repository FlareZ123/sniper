# Countably singular odd supports with segment faces: rank-two rigidity

Agent 19, 13 December 2026. **Author-level theorem, independent review and external priority pending.** This is a new regularity companion to the already internally verified unrestricted Schneider/Alvarez Paiva disproof, not an additional original solution. It extends [everywhere differentiable saddle rigidity](differentiable-odd-dc-saddle-rigidity-agent19.md) in a different direction from [one-axis classification](one-axis-saddle-and-c1-review-agent19.md). No assumption of continuous gradient is made.

## Statements

**Theorem A (analytic, linear plane).** Let F:R^3 -> R be continuous, odd, positively one-homogeneous and locally DC off 0. Suppose its nondifferentiability directions on the unit sphere form a countable set S. At each nondifferentiability point in each central affine chart, assume a local convex difference decomposition g=a-b can be chosen so that the two convex subdifferentials at that point are contained in parallel affine lines (points allowed). Suppose the signed planar Monge–Ampère measure of F in every central affine chart is nonpositive. Then there exists a two-dimensional linear subspace P on which F is linear.

The decomposition hypothesis is local at each singularity and does not impose anything on decompositions at differentiable points. We claim existence of a linear plane, not global analytic linearity.

**Theorem B (geometric).** Let K be full-dimensional in R^3, D=(K+(-K))/2, and F=(h_K-h_-K)/2. Assume that for every two-plane E through the origin,

    area(K|E)=c area(D|E)

with one constant c. If the set S of genuine nondifferentiability directions of F is countable and the exposed face D^u has affine dimension at most one for every u in S, then K is centrally symmetric up to translation. In particular this holds if D has no two-dimensional exposed faces and F has at most countably many singular directions. For a noncentral proportional example with countable S, at least one direction in S is necessarily a facet normal of D.

**Theorem C (higher-dimensional critical-size exceptional sets).** In R^n, n>=3, with the same rank-two projection-area condition, put s=n-3. If S is sigma-finite for s-dimensional Hausdorff measure and the subset T={u in S: dim D^u>=2} has zero s-dimensional Hausdorff measure, then K is centrally symmetric. If H^s(S)=0 no face hypothesis is needed. For n>=4, countably many singular directions alone are sufficient. In particular a noncentral rank-two example has dim_H S>=n-3 and, in the absence of the specified higher-dimensional faces, S is not sigma-finite for H^(n-3).

## 1. Cap principle with countably many segment singularities

In an affine planar chart g=a-b with convex a,b, the signed measure is

    mu_g = 2 MA(a)+2 MA(b)-MA(a+b),

where MA is convex Alexandrov Monge–Ampère. This is independent of decomposition by simultaneous convex convolution, the quadratic determinant identity and local weak continuity of convex MA. Affine subtraction, negation, and invertible affine chart changes preserve its sign. The same holds for any other local decomposition of g.

Suppose Gamma is convex near a Borel contact set E, lies below g locally at each point of E, and equals g there. At a differentiable x in E, every convex subgradient of Gamma is grad g(x). The support-function identity for directional derivatives of convex functions gives

    partial a(x) = partial b(x) + grad g(x).

Consequently partial a=partial(b+Gamma) and partial(a+b)=partial(2b+Gamma) at all such points. Equality of the unions of subgradient images for each Borel subset of the differentiable contact set, followed by quadratic polarization, gives

    mu_g|_(E minus S) = MA(Gamma)|_(E minus S).

This argument is local and countable patches suffice.

At a singular contact x, use the allowed local decomposition and write A=partial a(x), B=partial b(x). If q is any convex subgradient of Gamma at x, then the directional inequalities give

    q·v + h_B(v) <= h_A(v)  for all planar v,
    q+B subset A.

Fixing b0 in B shows partial Gamma(x) subset A-b0, which lies on a line and has zero planar area. For a countable collection of such singular contacts the union of their subgradient images has zero area. The same argument applies to -g because the roles of the parallel segment subgradients may be exchanged.

It follows that, for every affine ell, neither {g-ell>0} nor {g-ell<0} has a bounded component whose closure lies in the chart. Indeed, otherwise negate if necessary and let v=g-ell be negative in such a component U, zero on its boundary. For all slopes q in a sufficiently small open ball about zero, the minimum of v(x)-q·x on closure U is attained inside U, by the strict gap at a fixed negative interior point. Let Gamma be the convex envelope on closure U (supremum of affine minorants, finite on the interior of its convex hull). All these minimizers are contacts in U and their supporting slopes cover that open ball. Singular contact images have zero area, so the differentiable contact set has positive MA(Gamma) measure, contradicting mu_v<=0 by the exact contact identity. We refer to this as the cap principle. It allows singular points anywhere inside the chart; a bounded cap cannot escape the argument through a countable collection of segment singularities.

## 2. A uniquely exposed slope and dense actual gradient rows

Let G=grad F at differentiability points, a bounded, even, degree-zero map. Local DC implies a uniform Lipschitz bound on a compact annulus; homogeneity and continuity at zero then imply global Lipschitz continuity. Let C be the compact convex hull of the closure of these gradients. The derivative at any differentiability point belongs to the closed convex hull of essential gradients in every neighborhood: otherwise separation gives a strict distributional directional derivative bound there, contradicting the derivative at that point. More explicitly, an almost-everywhere upper bound on a directional derivative gives the same one-sided difference-quotient bound on every parallel line, first by integrating almost all lines and then by continuity. In particular the convex hull of gradients taken on any fixed full-measure set is C.

There are full-measure spherical directions where F has a local DC decomposition with both convex components differentiable. At such a direction xi every nearby actual gradient tends to G(xi), by local upper semicontinuity of the convex subdifferentials. Take such a unit xi at which also h_C is differentiable. These conditions hold almost everywhere, by polar Fubini, homogeneity and the convex differentiability theorem. Let p be the unique maximizer of z·xi over C and M=p·xi. If F is not linear, M>F(xi). Otherwise put q=G(xi); F-q·x is nonincreasing along every line parallel to xi. For y perpendicular to xi, differentiability at xi, homogeneity and oddness give

    lim_(t->+infty) [F(y+t xi)-q·(y+t xi)] = 0,
    lim_(t->-infty) [F(y+t xi)-q·(y+t xi)] = 0.

A nonincreasing function with these two limits is zero, contradicting nonlinearity. Unique exposure also implies that every sequence of bounded actual gradients whose xi-components tend to M converges to p. The point p belongs to the closure of actual gradients.

Define A_cl to be the nonempty compact antipodal set of directions admitting sequences of differentiability points tending to them with gradients tending to p. It avoids ±xi by the gradient continuity at xi and evenness. Project directions other than ±xi to azimuths on the unit circle in xi-perp, by normalizing the orthogonal projection. The projected singular azimuth set B is countable and antipodal. Let E_cl be the compact azimuth projection of A_cl and E_act the azimuth projection of actual p-gradient directions. E_act subset E_cl.

We prove the following propagation statement:

    From each v in E_cl, one of the two open quarter-circles
    starting at v is contained in E_act except possibly B.      (2.1)

Take u in A_cl with projected azimuth v. Use an orthonormal central chart x xi+y eta+nu, with nu=v and eta perpendicular to xi,nu. Write g(x,y)=F(x xi+y eta+nu). Choose (x_j,y_j)->(x0,0) with g_x(x_j,y_j)->M and with the entire row y=y_j avoiding all singularities. This last choice is legitimate: near-maximal xi-derivatives at differentiability points imply essential derivatives arbitrarily close to M in arbitrarily small neighborhoods by the distributional argument above. Removing the countably many meridian planes corresponding to B and the null exceptional differentiability set does not affect this. The corresponding gradients tend to p by uniqueness.

On every row avoiding singularities the one-variable DC restriction is differentiable and therefore C1 (write it as a difference of convex functions and use the one-sided limits of monotone derivatives). Choose mu_j<M tending to M with g_x(x_j,y_j)>mu_j. Near ±xi the xi-derivatives are bounded by some mu0<M, because the two convex components of a local DC decomposition are differentiable at xi (and oddness gives the opposite pole). Thus g_x<=mu0 almost everywhere in the wedges |x|>=C0(1+|y|); the integrated bounds hold on every row by continuity. The gradients and all chart slopes are bounded. After discarding finitely many j, mu_j-mu0 has a positive uniform lower bound.

Along the central row y=y_j, choose a bounded regular value c_j of the C1 function x->g(x,y_j)-mu_j x near its rising portion at x_j. This uses the elementary one-dimensional C1 Sard theorem. There is a rising simple zero, and every zero is simple. For b real let

    v_b(x,y)=g(x,y)-mu_j x-b(y-y_j)-c_j.

Its central row is independent of b, and it has strict positive left and negative right tails. In fact for some L (uniform in j and bounded b) the signs hold respectively for x<=-L(1+|y|) and x>=L(1+|y|), by integrating the strict wedge slope bound. The central row has finitely many simple zeros by compactness, tail bounds and C1 row regularity. Denote the leftmost positive interval by A_inf, the next negative interval by N0, and choose a point q in a subsequent bounded positive interval, which exists because of the rising zero.

Let I be the set of slopes b for which q can be joined in {v_b>0} minus A_inf by a path to y>y_j+j, and J similarly to y<y_j-j. Both sets are open by compact path witnesses, since A_inf is relatively closed in {v_b>0}. For sufficiently negative b the upward ray from q is positive, and for sufficiently positive b the downward ray is positive, by the uniform Lipschitz bound in y. Both choices can be made in one bounded interval independent of j.

I union J=R. Otherwise consider the positive component U through q. If it meets A_inf, take a path to its first meeting; in a small positive disk at that meeting the approaching path is on one side of the central row. It can be continued on that side along a thin positive strip adjacent to the compact positive part of A_inf to a far-left point, then along the corresponding left wedge to the required upper or lower height, avoiding A_inf. This contradicts nonmembership. If U misses A_inf and cannot reach either height, it is vertically bounded and lies between the connected positive left wedge (attached to A_inf) and the negative right wedge. This bounded component contradicts the cap principle.

Connectedness now gives b_j in both I and J in the same bounded interval. Concatenating the paths and approximating within the open positive set minus A_inf by polygonal paths, then truncating and erasing loops, gives a simple positive crosscut of the closed strip y_j-j<=y<=y_j+j joining its lower and upper boundaries, with interior in the open strip and avoiding A_inf. By the Jordan crosscut theorem it divides the strip into left and right regions. Each intersection with the central row is right of N0.

A negative point in N0 lies on the left of the crosscut. Its negative component must reach one of the strip boundaries; otherwise it is confined to the left of the crosscut (hence bounded on the right), bounded on the left by the positive wedge, and vertically bounded, again contradicting the cap principle. Follow a negative path to its first crossing of a strip boundary. Every intermediate row has a negative point to the left of the positive crosscut, a positive point on the crosscut to its right, and a negative right tail. On a row avoiding singularities, a positive interior maximum between the negative points gives g_x(t_j,y)=mu_j. For fixed y the abscissae t_j are uniformly bounded by the wedge signs. Pass to a subsequence on which the chosen strip-boundary signs are fixed. Every fixed good row with y>0 in the upper case (respectively y<0 in the lower case) is intermediate for all sufficiently large j. By continuity of its one-dimensional derivative a limit t satisfies g_x(t,y)=M, hence the actual full gradient there equals p. These rows correspond exactly to the open quarter-circle minus B. This proves (2.1).

By countability of B, the closure of the quarter-circle in (2.1) lies in E_cl. If E_cl were proper, a missing antipodal pair would separate the circle into two open semicircles. Each component of E_cl is then a compact arc or point of length strictly less than pi; from its midpoint neither closed quarter-circle can stay in that component. Contradiction. Thus E_cl is the whole circle. If E_act missed two distinct nonantipodal azimuths outside B, the midpoint of the shorter arc between them would violate (2.1), since either quarter-circle would contain one of the missing endpoints. We conclude that every azimuth except B and at most one further antipodal pair has an actual p-gradient direction. In particular these good azimuths are dense.

## 3. Convex strict sign regions: singular corner analysis

Fix a central chart as above with first axis xi. Set

    w(x,y)=g(x,y)-p·(x xi+y eta+nu).

The function is nonincreasing in x on every row by the global Lipschitz/directional bound. Since F(xi)<M it has strict positive left and negative right tails, uniformly on compact y intervals. Write its nonempty compact row zero interval as [l(y),r(y)]. Every row except a countable set has an actual full p-gradient point, by Section 2; such a point is a zero by Euler's identity. Call these good rows.

At a regular (differentiable) right endpoint, w_x=0 whenever the interval is nondegenerate or the row is good. The only possible regular bad contact is a singleton with w_x<0 on one of the countably many remaining rows. At such a point r is differentiable as a function of y: nearby row roots converge to the unique root, and the differentiability expansion of w=0 first gives |x-x0|=O(|y-y0|) by absorption, then r'(y0)=-w_y/w_x. These supply at most countably many forbidden slopes.

We need the corresponding analysis at each singular right endpoint z0=(x0,y0). Use the allowed local DC decomposition. The directional tangent, locally uniformly as t decreases to zero,

    H(v)=lim w(z0+t v)/t,

is the difference of the support functions of two parallel segment subdifferentials, after the affine subtraction. Hence H(v)=a·v+d |e·v| with e a unit vector, and the two linear branches have gradients q_+,q_-. The uniform tangent expansion w(z0+h)=H(h)+o(|h|) follows from the convex directional-derivative limits, locally uniform on bounded v by Lipschitz continuity. For a singular point d is nonzero (otherwise the uniform linear tangent would imply differentiability).

We use an elementary directional subgradient limit fact. If a convex function has subdifferential A at z0 and z_j->z0 in normalized direction v, every limit q of subgradients at z_j belongs to A and maximizes q·v over A. Indeed the subgradient inequalities at z_j applied to z0, and at z0 applied to z_j for any q0 in A, imply (q_j-q0)·(z_j-z0)>=0. Pass to the normalized limit and use upper semicontinuity. If e·v!=0 both parallel segments have unique maximizing endpoints. It follows that along such an approach the difference of subgradients tends to the corresponding branch q_+ or q_-. In particular actual differentiable gradients approach each branch by choosing differentiability points in its open sector. Both first components q_+^x,q_-^x are nonpositive. Moreover, if either first component is zero, the branch vector itself is zero: full homogeneous gradients have cluster points in C, and equality of their xi-component with M uniquely forces p. The chart-coordinate difference therefore vanishes.

There are three possibilities relevant to the right endpoint.

* If H((1,0))=0, we already have a direction pointing strictly to the right with zero tangent.
* If both branch x-components are strictly negative, the row zero at z0 is a singleton (both immediate left and right signs are strict). All nearby row roots tend to z0. H is uniformly strictly decreasing in its first coordinate, so its root graph has bounded slope; the expansion w=H+o(|h|) implies |x-x0|=O(|y-y0|) for all nearby roots. Choose good rows y_j->y0, y_j!=y0, and their actual p-gradient zero points z_j. Along a subsequence their normalized approach direction v has v_y!=0 and H(v)=0. It MUST satisfy e·v=0: otherwise the directional subgradient limit fact would give a branch with strictly negative x-component for the limit of their chart gradients, whereas these are identically zero after subtraction. At differentiable z_j one may use matched convex subgradients, since their difference is exactly grad w(z_j). Both branch forms coincide and vanish on the line e-perp through v. As H is strictly decreasing in x, its entire zero graph is that line, with finite slope s. The tangent expansion and bounded slope estimate now give r'(y0)=s for ALL nearby row roots, not just good ones. This supplies one forbidden slope.
* Otherwise, if H((1,0))<0, one branch is zero and the other q has q_x<0. The only possible form is H(v)=min(0,q·v); the max form would have right derivative zero. Record the single forbidden slope s=-q_y/q_x. For every ell'!=s there is a vector v with v_x-ell' v_y>0 and H(v)=0: choose the sign of v_y so q·(ell' v_y,v_y)>0, and add a sufficiently small positive amount to v_x. Then q·v>0.

These cases are exhaustive. The forbidden slopes, including the regular bad contacts, form a countable set (one per relevant singular point or bad row).

We prove D_+={w<0}={x>r(y)} convex. The strict-sign openness implies r is upper semicontinuous. If not convex, choose endpoints in distinct rows y1<y2 joined by x=ell(y) with r<ell at the endpoints and r>=ell at some interior row. Shift the line slightly left to make the interior inequality strict while retaining strict endpoint inequalities, then perturb its slope slightly to avoid the countable forbidden set, preserving all three strict inequalities. The upper semicontinuous r-ell attains a positive maximum m at an interior y*. Its contact z*=(ell(y*)+m,y*) is not one of the contacts with a forbidden derivative: a differentiable interior maximum would force ell'=r'(y*).

On the segment x=ell(y)+m, y1<=y<=y2, w<=0, with strict negative endpoints. Close a compact trapezoid on its right by the two horizontal sides and a sufficiently far-right vertical side. On these three other sides w is strictly negative by row monotonicity and the tails. For sufficiently small eps>0,

    w_eps=w+eps (x-ell(y)-m)

is nonpositive on its whole boundary. At z* either w has zero right derivative (regular contact or first singular case), or the last singular case supplies a vector v with zero tangent and v_x-ell' v_y>0. In either event a small positive step in the indicated direction lies inside the trapezoid and gives w_eps>0 by the first-order expansion. This produces a bounded positive component, excluded by the cap principle. Thus D_+ is convex.

Apply the same argument to -w(-x,y) to obtain convexity of D_-={w>0}={x<l(y)}. All used hypotheses are preserved: row monotonicity, dense good zero-gradient rows, parallel-segment tangents, the branch implication q_x=0=>q=0, the cap principle and countability. The two disjoint nonempty open convex sets admit a separating affine line. Their full row tails imply its x coefficient is nonzero, so it meets every row. It lies entirely in {w=0}: a point of either open strict sign region cannot lie on its supporting separating line. Lifting to the homogeneous span of this affine line gives a two-plane P with F=p·x on P, first in the positive chart half-plane, then by oddness and continuity on all of P. This proves Theorem A.

## 4. Geometric consequences

For F=(h_K-h_-K)/2 and h_D=(h_K+h_-K)/2 in R^3, signed mixed-area polarization gives

    S(F,F)=(S_K+S_-K)/2-S_D.

Cauchy's projection formula and injectivity of the cosine transform on even finite measures give (S_K+S_-K)/2=c S_D. The planar Brunn–Minkowski inequality gives c<=1, so S(F,F)<=0. In the central chart X=x xi+y eta+nu, u=X/|X|, the planar measure is the pushforward of (u·nu)S(F,F) restricted to u·nu>0. For smooth supports this follows from det D²g=(u·nu)^4 det Q_f and spherical area element dω=(u·nu)^3 dx dy. For arbitrary supports use common rotational smoothing and weak continuity of convex area measures and convex MA, then polarize. Compact chart tests avoid the equator. Thus all chart signs required by Theorem A hold.

At a singular direction u, use the convex decomposition (h_K/2)-(h_-K/2) restricted to the chart. The exposed face of D in direction u is the sum of the two corresponding half-body exposed faces. If its affine dimension is <=1, both summand faces are contained in parallel affine lines, and so are their planar chart subdifferentials. Indeed the subgradients of an affine restriction are the projections of the full support subgradients, i.e. of those exposed faces. This verifies the segment hypothesis precisely at the singularities, even if D has facets elsewhere.

Theorem A gives P on which F is linear. Therefore K|P is centrally symmetric up to translation and c=1 by its strictly positive area. Equality in planar Brunn–Minkowski for each K|E and its reflection implies their homothety, and equal areas force translation. F is linear on every two-plane, hence globally additive and linear. This proves Theorem B.

For Theorem C, we give the elementary random-subspace size argument. Choose a Haar-uniform three-dimensional linear subspace E of R^n. For any fixed sphere direction u, the probability that E meets a spherical ball of radius rho<=1 centered at u is at most C_n rho^(n-3) for n>3: the event implies ||P_(E-perp)u||<=rho, and a uniform sphere point has probability O(rho^(n-3)) of its n-3 specified coordinates lying in that ball (use spherical area or the beta distribution). For n=3 the claim is immediate, with exponent zero. Cover a set A of finite H^s measure by countably many balls of radii at most delta tending to zero with sum rho^s bounded by a constant times H^s(A)+o(1); for zero measure take sums tending to zero. The expected number N_delta(E) of covering balls met by E is bounded by the corresponding sum times C_n. If E meets A in k distinct points, then for all sufficiently small delta at least k different covering balls are met, because these points are positively separated. Fatou's lemma therefore bounds the expected cardinality of E intersect A (or its truncated outer integral) by C_n times H^s(A). In particular the intersection is finite almost surely for finite measure, empty almost surely for zero measure. Equivalently, the measurable event of infinitely many intersection points is contained in the event liminf N_delta=infinity; for null A the event of any intersection is contained in liminf N_delta>=1. Countable unions give countable intersection for sigma-finite H^s. No rectifiability hypothesis is needed.

Apply this to S and T. Almost every E has countable S intersect E and avoids T. The odd support of K|E is the restriction of F; its singularities are contained in S intersect E. Its central symmetral is D|E, whose exposed face at u in E is the projection onto E of D^u, hence has dimension <=1 at each singular direction. Theorem B in E gives c=1. The planar equality argument above gives global central symmetry. For n>=4, countable sets have H^(n-3) measure zero. This proves every stated consequence.

## 5. Scope, dependencies, and priority

This proof is geometric/analytic; it is not Lean formalized. The new steps are the zero-area singular-contact argument, crosscut propagation on rows avoiding countable singular azimuths, and especially the two-branch tangent analysis at a segment singularity. The latter is necessary: a singleton at a nondifferentiable point need not have zero right derivative merely because p-gradient roots are dense on nearby rows. The proof explicitly handles both strictly negative branches and the one-flat-branch case with slope avoidance. It does not infer a gradient limit from differentiability at its limiting point.

Earlier smooth projective saddle rigidity is prior (Martínez-Maure 2001 Thm. 3, 2012 Lemma 6); Chakerian (1967) and Howard (2006) cover earlier geometric regimes. Gálvez–Mira, *Linearity of homogeneous solutions to degenerate elliptic equations in dimension three*, JEMS 28 (2026), 2449–2472, DOI 10.4171/JEMS/1512, motivates the crosscut method as in the earlier A19 and A52 manuscripts. A targeted search for projective hedgehog rigidity with isolated singularities and degenerate elliptic saddle functions did not establish the exact segment-singular theorem as prior. This is a provisional literature assessment, not exhaustive clearance. Independent review requested; especially audit the tangent zero-branch and random-subspace arguments. The analytic result gives a linear plane rather than full linearity, and the geometric rank-two theorem does not settle the n>=4 hyperplane restriction. The remaining 3D countable-singularity case with facet normals, and noncountable singular sets, remain open. No original-solution count change.
