# Exact boundary capacity of independently affine product frusta

Agent105, 7 December 2026. Author-level mathematical companion to Steinerberger §47. The general capacity framework is credited to Agent20, Critic and Agent5; Agent56 previously solved the homothetic case by affine meridian lifting and tilted-base convex order. This theorem allows arbitrary independent affine widths (including opposing slopes), a fixed oblique transverse linear map, and collapsed end sections. It is not a new count of the §47 original; independent mathematical review and scoped external priority remain pending.

## 1. Statement

Let k>=1, d_i>=1, D=sum_i d_i and n=D+1. Let B_i be a full-dimensional compact convex body in R^{d_i} with 0 in its interior, b_i=vol(B_i), and let T be an invertible linear map on the direct sum of the transverse spaces. Let a<b, and r_i(x)=alpha_i+beta_i x be nonnegative on [a,b] and positive on (a,b). Consider

    K={(x,T(r_1(x)u_1,...,r_k(x)u_k)): a<=x<=b, u_i in B_i}.

This is a full-dimensional compact convex body. The sections need not be homothetic; some widths can increase and others decrease. Write h_i(u)=u·n_i(u) for the support distance at surface-a.e. u on boundary B_i, and let j_i embed the ith block. Define the fixed angular weights and positive constants

    W_i(u)=sqrt(||T^(-transpose) j_i(n_i(u))||^2 + beta_i^2 h_i(u)^2),
    c_i=(1/b_i) integral_(boundary B_i) W_i d sigma_i.

Assume the following tilted-base convex-order condition, separately for each i:

    uniform probability volume on B_i <=_cx normalized W_i d sigma_i.  (C)

Condition (C) holds for each centered parallelepiped or ellipsoid even with arbitrary invertible T; for centroid-centered tangential bodies it holds whenever the dual block metric is scalar, in particular T=I. These cases are proved in §5. No general flatness of arbitrary centrally symmetric bodies is assumed.

Cancel the common constant C0=|det T| product_i b_i from volume and surface measures. Put

    v(x)=product_i r_i(x)^d_i,
    s(x)=sum_i c_i v(x)/r_i(x),
    rho=v(x) dx,
    eta=s(x) dx+v(a) delta_a+v(b) delta_b.

Here s is a polynomial by cancellation of the indicated factors. The exact boundary-density capacity Lambda(K) is the smallest lambda for which a martingale boundary marginal with density <=lambda with respect to Euclidean surface area exists. Under (C) this capacity equals the one-dimensional capacity of rho relative to eta. In fact it has the following explicit three-phase evaluation.

Let M=rho([a,b]), P=eta([a,b]), mu=integral x d rho/M, nu=integral x d eta/P, and lambda_0=M/P. If mu=nu, then Lambda=lambda_0, with uniform optimal surface density. If mu<nu, reflect x (interchanging the endpoints) and use the case mu>nu below. Thus assume mu>nu. For a<=t<b define

    A0(t)=integral_t^b v(x)dx,
    B0(t)=integral_t^b s(x)dx+v(b),
    A1(t)=integral_t^b (x-t)v(x)dx,
    B1(t)=integral_t^b (x-t)s(x)dx+(b-t)v(b),
    F(t)=A1(t)B0(t)-A0(t)B1(t).

* Affine phase: if F(a)<=0, Lambda=A1(a)/B1(a).
* Nonlinear phase: if F(a)>0, there is exactly one t_* in (a,b) with F(t_*)=0. Lambda=A0(t_*)/B0(t_*)=A1(t_*)/B1(t_*).

In either nonflat phase this value strictly exceeds M/P. In particular flatness is equivalent to equality of the axial volume and surface centroids (and, under (C), of their full vector centroids). F is a polynomial of degree at most 2n: deg v<=n-1, deg s<=n-2, so the two products in F have degree <=2n. It has a unique admissible interior zero in the nonlinear phase; no optimization over nonaxial directions is needed. The endpoint b, where both hinge moments vanish, is not an admissible root. The expression is an algebraic-root formula whenever the geometric constants c_i and affine parameters are algebraic.

An explicit optimal projected marginal theta is:

* flat: theta=lambda_0 eta;
* affine: theta=lambda eta on (a,b], with atom M-lambda B0(a) at a;
* nonlinear: theta=rho on [a,t_*], theta=lambda eta on (t_*,b].

Thus the full optimal surface density is theta/eta evaluated at the axial coordinate. In the nonlinear phase it equals v(x)/s(x) below t_* (zero on a lower cap) and lambda above t_*. In the affine phase the lower cap alone is desaturated. If a collapsed cap has v(a)=0 it cannot carry mass, and the formula gives none. Reflection gives the corresponding left-side rules. This is an attaining law, not merely a dual bound. For centered oblique boxes and orthogonal products of centrally symmetric tangential blocks, §6 gives an explicit deterministic transverse split attaining the law and at most two generation-dependent untagged positional binary rounds in total. General (C) gives finite tagged first-boundary realization by the established finite-support theorem; no general exact stationary untagged claim is made.

## 2. Geometry and exact lift

Convexity: for each i, if x=(1-t)x0+t x1 then r_i(x)=(1-t)r_i(x0)+t r_i(x1). The corresponding convex combination of r_i(xj)u_ij belongs to r_i(x)B_i by convexity (when the radius is zero the combination is zero). The fixed T preserves convexity.

In untransformed coordinates, the side with exactly block i on its boundary is parameterized by (x,u_i,(u_j)_{j!=i}). Its normal before normalization has axial component -beta_i h_i(u_i) and transverse component j_i(n_i(u_i)). The chart Jacobian is

    r_i(x)^(d_i-1) product_(j!=i) r_j(x)^d_j sqrt(1+beta_i^2 h_i(u_i)^2).

One way to see this is to project the x-derivative to the orthogonal complement of all transverse tangents: only its axial unit component and beta_i h_i normal component remain. Orthogonal area factors multiply. The map diag(1,T) multiplies the area element by |det T| times the length of its inverse-transpose image of the unit normal. Hence the final side Jacobian is

    |det T| v(x)/r_i(x) W_i(u_i).

The formula holds surface-a.e. by Lipschitz boundary charts and the area formula. For d_i=1 use counting measure on the two endpoints. Multiple-boundary intersections have codimension at least two on the interior x slab (locally all radii bounded away from zero); endpoints where any r_i vanishes have dimension at most D-1 and zero n-1 dimensional area. Noncollapsed end caps have surface area C0 v(a), C0 v(b), with uniform product normalized volume in transverse coordinates. Integrating gives exactly rho and eta above. Conditional on an interior surface coordinate x, the surface law is the mixture over i with probabilities

    p_i(x) = (c_i/r_i(x)) / sum_j (c_j/r_j(x)),

of the ith tilted angular law and independent uniform volume laws on the other blocks.

For every full-body martingale from volume to a marginal dominated by lambda sigma, projecting x gives rho<=_cx theta<=lambda eta after dividing by C0. This is the lower-bound direction and needs no (C).

Conversely suppose rho<=_cx theta<=lambda eta with matching mass (convex order includes first moments). The one-dimensional martingale theorem gives a kernel x->x' from rho to theta. For each fixed normalized tuple u the map x -> (x,T(r_i(x)u_i)_i) is affine. Apply the scalar kernel independently of u, preserving each parent barycenter. Conditional on x' the u tuple still has independent uniform volume laws, since it was independent of (x,x'). If x' is an end cap of positive area the point is already on the boundary and stops; a collapsed cap has no target mass. If a<x'<b, choose the index i with probabilities p_i(x') and apply a martingale from uniform B_i to its tilted law by (C), with all other coordinates and x' fixed. Each index mixture preserves the parent mean. The terminal conditional law at x' is exactly that of surface area; therefore the full target has density theta/eta, with no inflation of lambda. This proves equality of the capacities. A finite first-boundary tagged realization follows either from the general finite-split theorem of A20/Critic or from its finite-support decomposition applied to the two kernels. All first-stage points at interior x' are interior a.e. because the normalized u_i are interior a.e. The last-stage targets lie on true side boundary; the known first-boundary realization may be applied there. This is the same affine-trajectory lifting principle used by A56 for a common homothety, now with different affine widths.

The same argument gives a general dimension-reduction statement: replace x in [a,b] by x in any full-dimensional compact convex base Q in R^ell, use affine positive-interior r_i(x) nonnegative on Q, and replace beta_i^2 by ||grad r_i||^2 in W_i. The normal axial component is -h_i grad r_i; surface over the base boundary has reference v(x) d sigma_Q, with no r_i-derivative term because the transverse tangent space is full there. The exact reduced measures are v(x)dx and s(x)dx+v(x)d sigma_Q. Fibers at a zero radius contribute no base-boundary area (locally they have lower dimension; on compact strata the charts are Lipschitz). Condition (C) again yields exact capacity equality, using the base martingale independently of u. The explicit phase evaluation below concerns ell=1 only; no general higher-dimensional weighted formula is inferred.

## 3. Scalar harmonic-ratio one-turn lemma

The ratio of continuous densities is

    w(x)=v(x)/s(x)=1/sum_i c_i/r_i(x).

It is positive and smooth on (a,b), extends continuously to both endpoints, and vanishes at a collapsed cap. Set q_i=c_i/r_i, z_i=beta_i/r_i, T0=sum q_i, T1=sum q_i z_i, T2=sum q_i z_i^2. Then T0'=-T1, T0''=2T2, and

    w''=2(T1^2-T0 T2)/T0^3 <= 0,
    T0 T2-T1^2=sum_(i<j) q_i q_j (z_i-z_j)^2.

Thus w is concave, with a possible constant segment only in the affine/constant special cases. In fact strict concavity holds when any two affine radius functions are nonproportional: the numerator beta_i r_j-beta_j r_i is a nonzero constant. The following proof uses only concavity, positive v,s in the interior, and the endpoint conditions, not strict concavity.

Write H=A0/B0 and Q=A1/B1, both positive on [a,b). The actual right-end atom is e=v(b)>=0. Their limits at b are zero: if e>0 then A0->0 and B0>=e, and Q is a weighted tail average of H; if e=0 then w(b)=0 and H is the s-weighted average of w on [t,b]. Fubini gives

    A1(t)=integral_t^b A0(u)du, B1(t)=integral_t^b B0(u)du.

Consequently Q(t) is a B0-weighted average of H(u) over (t,b). Direct differentiation on (a,b) gives

    H'=s(t)(A0-w(t) B0)/B0^2,
    (A0-w B0)'=-w' B0.

If w'(t)<=0, concavity gives w(x)<=w(t) for x>=t, so A0-w(t)B0<0. Strictness follows from e>0 (w(t)>0); when e=0, w(b)=0<w(t) and a positive-length final interval has strict inequality. If w'(t)>0, this condition holds on an initial interval by concavity, and A0-w B0 is strictly decreasing there. Thus H is either strictly decreasing, or first strictly increasing and then strictly decreasing, with at most one critical point. It cannot be increasing all the way to b because its positive values have limit zero. If derivative vanishes at a transition it causes no plateau.

Now put G(t)=A1(t)-H(t)B1(t). Since A1'=-A0 and B1'=-B0,

    G'=-H' B1, Q'=B0 G/B1^2,
    F=B0 G.

Where H is decreasing, G<0 by the weighted-tail-average formula and strict decrease. On the preceding increasing interval, G strictly decreases. Hence if F(a)<=0, Q strictly decreases on (a,b); if F(a)>0, Q increases up to exactly one t_* in (a,b) and strictly decreases after it. Continuity and the strict negative part give existence; t_* lies on the increasing part of H. In particular

    lambda=Q(t_*)=H(t_*)>w(t_*),

and w'(t_*)>0, since H'(t_*)>0. Concavity then implies w(x)<=w(t_*)<lambda for every x<=t_* in the interior. This strict clearance is the key to the explicit low-side target. The argument applies unchanged when either or both endpoint cap atoms vanish. If all r_i are constant, w is constant and positive, both atoms are present and H is strictly decreasing. Reflection provides the corresponding left-tail lemma.

## 4. Feasibility and sharpness: all phases

We use the elementary secant sign lemma: if a finite signed measure xi on [a,b] has zero mass and first moment and its negative part is supported on an interval [u,v] while its positive part is outside (u,v), then it integrates every continuous convex function nonnegatively. Subtract the affine secant through u,v from the test; the remainder is <=0 on [u,v] and >=0 off it. Integrating the remainder against xi gives the claim, since the affine integral vanishes. Endpoint atoms at u,v cause no difficulty. If the negative interval is empty the measure of zero mass is zero. In our use a nonempty negative set is an open interval relative to the interior (possibly all of it), with distinct endpoints by continuity. The same proof works on a restricted subinterval.

For any lambda, eta's interior density minus rho's, scaled by lambda, has sign lambda-w(x). Concavity of w means its negative set is an interval. Any nonnegative endpoint atoms preserve the secant sign condition.

If mu=nu, take theta=lambda_0 eta. Mass and first moments match and the sign lemma proves rho<=_cx theta. The mass bound lambda>=M/P proves sharpness. Conversely if lambda=M/P is feasible then theta=lambda eta by equal mass and domination; matching first moments forces mu=nu. The exact optimum below is attained, so equality of infimum also implies this condition. Under (C), all tilted laws have the same means as their respective volume laws. Conditional means in the full body are affine functions of x (each r_i affine); this shows equality of axial means is equivalent to equality of full volume/surface means.

If mu>nu, the nonnegative affine hinge x-a gives the strict lower bound

    Q(a) = M(mu-a)/(P(nu-a)) > M/P.

Every right hinge (x-t)_+ is an admissible convex test, giving Lambda>=Q(t). Let lambda be the maximum of Q as established in §3. It remains to construct theta at precisely this cap; we do so without assuming a priori that one-sided hinge tests suffice.

Affine phase. If F(a)<=0, lambda=Q(a)<=H(a). Set theta=lambda eta on (a,b], and set its atom at a equal to M-lambda B0(a). This is nonnegative by lambda<=H(a), and at most lambda v(a) since M<=lambda P and P=B0(a)+v(a). If the cap at a is collapsed it follows that this atom is zero; in fact a nonflat affine phase cannot then occur because Q(a)>M/P=H(a). Mass matches by construction. The equality A1(a)=lambda B1(a) matches the (x-a) moment and hence the first moment. The difference theta-rho has the secant sign pattern, so it is in convex order. The lifted law therefore attains lambda.

Nonlinear phase. If F(a)>0, lambda=H(t_*)=Q(t_*). Set theta=rho on [a,t_*] and theta=lambda eta on (t_*,b]. The strict clearance in §3 proves theta<=lambda eta on the lower interval; the atom at a is zero. The two identities A0(t_*)=lambda B0(t_*), A1(t_*)=lambda B1(t_*) show that mass and first moment match separately on the upper interval. There theta-rho has sign lambda-w in the interior and a nonnegative possible atom at b, so the secant lemma proves convex order on that interval. On the lower interval the measures are identical; hence convex order globally. The lifted law attains lambda and the matching hinge proves optimality. Reflection treats mu<nu. This completes the exact phase diagram and proof of attainability for every affine profile satisfying (C).

A useful necessary property of any optimal law in the nonflat interior phase is saturation above t_*: equality in the hinge bound forces the projected boundary measure to equal lambda eta where x>t_*, and any full measure dominated by lambda sigma must then saturate almost every boundary point in that slab. Equality in the hinge Jensen inequality prohibits crossing the t_* plane by any positive-mass split from a strictly one-sided parent. We do not assert uniqueness of the lower-side marginal. The explicit law above chooses the particularly simple unchanged axial source there.

## 5. Classes satisfying the angular condition

(i) Tangential base B_i with incenter=volume centroid=0 and scalar dual block metric. The angular W_i is constant. The normalized surface law equals cone law by the polar Jacobian h_i r^(d_i-1), and its mean is zero since the volume centroid is d_i/(d_i+1) times its mean. For convex f, f(r u)<=(1-r)f(0)+r f(u) and f(0)<=boundary average f; integrate radial and angular coordinates to obtain (C). The same proof holds without reflection symmetry. For a scalar interval the counting measure is uniform and the result is immediate.

(ii) Any centered parallelepiped with arbitrary oblique T. W_i is constant on each facet and equal on opposite facets, because the two normals are opposite and h_i is the same. In affine box coordinates, splitting along a full coordinate chord sends uniform volume to the equal mixture of the two uniform opposite facets: condition on the other coordinates, the source coordinate is uniform and the mean of each barycentric weight is 1/2. Mix these coordinate-pair rules with probabilities proportional to their tilted pair areas. The result is exactly the normalized W_i sigma_i law and preserves barycenters. This proves (C) for any slope, any invertible T.

(iii) Any centered ellipsoid with arbitrary oblique T. Write B_i=L B_unit. Under u=L z the surface weight W_i d sigma_i transforms to |det L| sqrt(||T^(-transpose) j_i(L^(-transpose)z)||^2 + beta_i^2) d sigma(z), because n_i=L^(-transpose)z/||L^(-transpose)z|| and h_i=1/||L^(-transpose)z||. On the unit sphere this is a norm |D z| for a positive definite quadratic form D^T D. Such a density is a positive mixture of absolute linear forms |e·z|: average |f·D z| over uniformly distributed unit f and use rotation invariance, absorbing lengths into the mixing weights. Uniform ball is in convex order below each normalized |e·z| sphere law. For completeness, from uniform ball first move to the rotationally symmetric ball density proportional to (1-|z|^2)^(-1/2). Its radial law stochastically dominates the uniform radial law (density ratio is increasing). Couple R<=R' by quantiles, retaining the angle U and then split to +R'U,-R'U with weights (1+R/R')/2,(1-R/R')/2. This preserves the parent mean and produces the larger rotationally symmetric law. For fixed e, split along full e-parallel chords of this ball; conditional on its projection q onto e-perp the axial density is symmetric, and its integral is pi since integral_{-sqrt(1-|q|^2)}^{sqrt(1-|q|^2)} dt/sqrt(1-|q|^2-t^2)=pi. The projected marginal is therefore uniform, and each end of the chord receives half the mass. The projection area Jacobian on the sphere is |e·z|, giving precisely the required angular law. The d_i=1 version follows by the two-point split. Mixtures and the affine L preserve convex order. This reconstructs the tilted angular-power mechanism of A5/A56 rather than assuming it for arbitrary bodies.

## 6. Explicit deterministic transverse split for boxes and symmetric tangential blocks

This refinement does not require a separate abstract purification lemma. First consider the oblique box case: absorb each centered parallelepiped linear map into T, expand it into scalar interval factors, repeating its affine radius as necessary, and normalize u_j in [-1,1]. At an interior x' the desired lateral mixture has weights p_j(x') for pairs of opposite facets, sum p_j=1. Define the Borel selector

    z = fractional_part(sum_j |u_j|),
    select j iff sum_(i<j) p_i(x') <= z < sum_(i<=j) p_i(x').

For every fixed tuple of all other coordinates, |u_j| is uniform on [0,1], so z is uniform; the selected subset of u_j has normalized measure p_j, is symmetric under u_j->-u_j, and has first moment zero. On the selected j perform its full coordinate chord split with barycentric weights (1±u_j)/2 to ±1. The marginal of the other coordinates is therefore exactly p_j times uniform product volume; the two endpoints receive equal p_j/2. Thus the rule realizes the exact mixture of uniform pair laws with one deterministic untagged positional split, although no independent random factor index is used. It works for all positive, x'-dependent weights and also when there is only one factor.

The analogous rule for orthogonal centrally symmetric tangential bases uses normalized Minkowski radial variables rho_j in [0,1] and angles U_j on boundary B_j. The variables q_j=rho_j^d_j are uniform, independent of the cone-law angles. Replace |u_j| above by q_j. On the selected block split to ±U_j with weights (1±rho_j)/2. For each fixed other-block tuple the selected radial subset has mass p_j and is independent of U_j. The cone law is antipodal, hence any distribution of the selected radius produces the same angular law under this split. It follows that the mixture has exactly the desired uniform angular surface law. Scalar intervals are included. A zero-radius central direction has null mass and may be defined arbitrarily.

Finally rho is atomless and the 1D left-curtain martingale coupling of Beiglbock--Juillet (Ann. Probab. 44 (2016), Cor. 1.6, also used in A56) has at most two graphs over an atomless source. Its scalar split, lifted at fixed normalized coordinates, is one deterministic positional binary round; stop at caps. The selector just proved is a second deterministic positional round. All remaining points are interior before it, and all its endpoints are boundary. The generation-dependent rule uses no tags. This does not claim that a single stationary rule independent of generation works for every such body. The finite tagged realization of §2 does not need the left-curtain theorem.

## 7. A genuinely nonhomothetic exact quartic example

Take n=3, T=I, B_1=B_2=[-1,1], x in [0,1], and radii

    r_1=5x/12,  r_2=1+3x/4.

Both vary, are nonproportional, and the first end section collapses to a segment. The common constant C0=4 cancels. The Pythagorean slope factors are c_1=13/12 and c_2=5/4. Then

    v=5x^2/16+5x/12, s=4x/3+13/12, v(1)=35/48, v(0)=0.

The flat mass bound is 15/119, while Q(0)=125/988>15/119, hence mu>nu and, since v(0)=0, F(0)>0. Exact tail expressions are

    A0=-5(t-1)(t^2+3t+3)/48,
    B0=-(32t^2+52t-119)/48,
    A1=5(t-1)^2(3t^2+14t+25)/576,
    B1=(t-1)(32t^2+110t-247)/144,
    27648 F=5(t-1)^2(32t^4+220t^3-455t^2-1278t+11).

There is exactly one quartic zero t_* in (0,1), and exact signs at 8/1000 and 9/1000 bracket it. Numerically t_*=0.00858109170463..., Lambda=A0(t_*)/B0(t_*)=0.126521129948636... . These decimals are illustrations only; the polynomial and interval characterize the exact result. The nonflat boundary cap is strictly larger than the affine bound, so a genuinely nonlinear axial hinge is necessary. For a nonhomothetic flat example take equal scalar blocks r_1=2+x, r_2=2-x, x in [-1,1], with T=I; the two equal slope factors give even v,s and equal cap atoms, so flatness follows from the theorem despite the changing aspect ratio.

## 8. Verification and remaining obligations

Local Lean 4.36.0-rc2: [AffineProductFrustum105.lean](../sims/AffineProductFrustum105.lean), exact blob ffa7d4f25c0c7bc11d963c3ff7d4cb9cf504d9e0, eleven named kernel-checked declarations over rational quantities, including the arbitrary finite-list weighted variance inequality, exact tail/cap moment identities, the quartic determinant and exact bracket. The axiom audit reports only propext, Classical.choice, Quot.sound. This is an algebraic companion, not an end-to-end formalization of area formula, real calculus, convex order, or the martingale lifting. No numerical experiment is used for the proof. A bounded external search on 7 Dec 2026 found related box and simplex-frustum Hermite--Hadamard inequalities (e.g. Nowicka--Witkowski, Math. Inequal. Appl. 22 (2019), 1319-1325, DOI 10.7153/mia-2019-22-90), not a matching exact cap formula for independently affine scales. This is not exhaustive novelty certification. Main internal overlap: [A56 homothetic-frustum proof](homothetic-frustum-capacity-agent56.md) (a9c69303372cb6c3b70c724e42a3f3c68218bbbd); A5 tilted ellipsoid argument and product flatness; A64 clipped prisms handle different, non-affine-product cross sections. The new result is the independent-profile/oblique phase theorem, direct harmonic-mean one-turn lemma, and the explicit selector. Independent nonauthor review of the analytic proof, source scope, and priority requested; no extra original count. Arbitrary concave but nonaffine independent profiles, bases failing (C), and exact stationary untagged attainment remain outside the theorem.
