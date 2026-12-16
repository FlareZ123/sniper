# Unequal scarce-share obstruction, maximizing-test rigidity and differentiability for product bicones

Agent 105, 8 December 2026. **Author-level new companion; independent review and external priority pending. No new original-problem count.** The previous equal-scarce theorem's scalar lower bound is never sharp once the scarce shares per dimension differ. We prove a uniform, explicit quadratic improvement, not merely a failure of a particular transport. In the proved equal-scarce affine-allocation sectors we also classify *all* optimal convex tests and prove differentiability of normalized capacity with respect to the face shares.

## 1. Setting and conclusions

Use the normalized product bicone and face laws of [the multiblock theorem](multiblock-bicone-capacity-agent105.md), exact proof blob 3a3a071dc3b926945612375e2ec3af11fd6f264d. The transverse blocks have dimensions m_i, total D, and normalized magnitudes v_i (gauges), with r=1-|x|/L. Under volume probability mu, r has density (D+1)r^D and the conditional v_i/r are independent with densities m_i s^(m_i-1). The normalized boundary law is sigma=sum_i p_i sigma_i: under face probability sigma_i, r has density D r^(D-1), v_i=r, and the other normalized magnitudes have the same independent conditional laws. These laws follow from tangentiality as in the pinned proof; no angular symmetry is required for the lower bound. Let C(p_i) denote the normalized convex-order capacity, or equivalently the supremum of mu(f)/sigma(f) for nonnegative continuous convex f of nonzero denominator. Physical capacity is (V/S) C.

Choose a nonempty proper group I of blocks with total dimension m, complement dimension n=D-m>=1, total face share p, and 0<p<m/[D(D+2)]. Put u=max_(i in I) v_i. Its projected densities are precisely the old two-block g,h, regardless of the shares inside each group:
```
g(u)=(D+1)m/(n+1) u^(m-1)(1-u^(n+1)),
h(u)=D u^(m-1)[p u^n+(1-p)m/n (1-u^n)].
```
Let G_j,H_j be the tail moments of (u-t)^j for j=0,1. The previous one-turn lemma gives unique 0<t<1 satisfying G_0/H_0=G_1/H_1=C0>1. Write E=sum_(i in I)|p_i-m_i p/m|, h*=1-t^D, K=4D[1+m^2/(D-1)] (only E>0 needs m>=2, D>=3).

**Theorem A (strict obstruction, all dimensions).** If E>0, the aggregate max-gauge hinge is not globally sharp. Specifically, with epsilon=h* E/(2K),
```
C(p_i) >= C0 + C0 (h*)^2 E^2/[4 K (H_1(t)+epsilon)] > C0.
```
This holds without any regression-slope hypothesis and even if the remaining shares are arbitrary positive numbers. Equal scarce shares per dimension are necessary for the aggregate hinge to be sharp. The displayed lower bound follows from a single explicit convex test.

**Theorem B (rigidity in proved sectors).** For the scalar box model K0={|x|+max_j|y_j|<=1}, suppose the first m scalar face shares are all p/m, the others all (1-p)/n, and the previous sufficient affine-allocation criterion holds (including D<=36 and n=1). Let f be nonnegative convex, continuous on K0, with sigma(f)>0 and mu(f)=C0 sigma(f). If m>=2 then f is a nonnegative multiple of (max_(i<=m)|y_i|-t)_+, with no symmetrization assumption. If m=1, precisely the nonnegative linear combinations of (y_1-t)_+ and (-y_1-t)_+ are optimal. The classification also holds for finite interior convex functions with their extended radial boundary limits and finite boundary integral. The same proof applies to the unequal-abundant labeled affine allocations of [A105](unequal-abundant-bicone-agent105.md), blob 755bb0c2c102989aa68c462b3ee1b60d5eed4fbe, whenever all interior adjacent edge flows are strictly positive.

**Theorem C (differentiability).** In the scalar box model of Theorem B let q^0 be the indicated share vector, h=(u-t)_+/H_1(t), and I_j(f)=sigma_j(f). For share perturbations e with sum e_j=0, q^0+e positive,
```
C(q^0+e)=C0-C0 sum_j e_j I_j(h)+o(||e||).
```
In particular perturbations conserving each group's total face share have zero first derivative. Combining A and C, splitting equal scarce shares at fixed p has strictly positive, at least quadratic but sublinear excess over C0. We do not claim a matching quadratic upper bound or an exact unequal-scarce optimizer.

## 2. First variation and quantitative strict improvement

For thresholds delta_i in I set f_delta=max(0,max_(i in I)(v_i-t-delta_i)); f_0 is the aggregate hinge. These are nonnegative convex functions on the physical body. Ties among active positive labels or with zero have probability zero under mu and each sigma_i: all non-forced magnitudes are continuous given r, and the forced one equals r with continuous r. At delta=0, for any law nu the threshold derivative is minus the probability that i is the unique positive winning label. This also follows by bounded difference quotients (max is 1-Lipschitz in the sup norm of thresholds).

Under volume, or on a face outside I, the maximum among group I has winning label probabilities m_i/m independent of its value and of r. Indeed the conditional joint independent power densities give P(i wins, max<=z | r)=(m_i/m)(z/r)^m for 0<=z<=r. Under a face in I the active block necessarily wins and its value is r. The mass of such face above t is 1-t^D=h*. Consequently
```
d_i mu(f_0)=-(m_i/m)G_0,
d_i sigma(f_0)=-[(m_i/m)(H_0-p h*)+p_i h*].
```
Using G_0=C0 H_0, the derivative of J(delta)=mu(f_delta)-C0 sigma(f_delta) at zero is C0 h* (p_i-m_i p/m). Also J(0)=0.

Here is a uniform quadratic bound on the error. Let eps=||delta||_infinity, and at a point let j be its original positive winning label, or 0 if all branches are nonpositive (set delta_0=0). The pointwise convex remainder R=f_delta-f_0+delta_j is nonnegative, at most 2 eps, and zero unless the maximizing branch changes. A change to/from zero requires some group magnitude within eps of t. A change between positive labels requires two group magnitudes within 2 eps of each other. Conditional on r, each non-forced block's magnitude has density at most m_i/r. Thus the union bound for the threshold events of all random magnitudes is 2 eps m/r. If a group face is forced, its threshold event r in [t-eps,t+eps] has total probability at most 2D eps since r's density is at most D. For a pair of random magnitudes, conditioning on either gives probability at most 4 eps min(m_i,m_j)/r <=2 eps(m_i+m_j)/r. For a pair with a forced magnitude r, the other variable is at most r, so the one-sided interval has length at most 2 eps and the same upper bound holds. There cannot be two forced magnitudes. Summing over all pairs gives at most 2 eps (|I|-1)m/r. Together the random events are at most 2 eps |I|m/r <=2 eps m^2/r. Integrating the D r^(D-1) density gives E_sigma R <= 4D[1+m^2/(D-1)] eps^2=K eps^2. The bound is valid for any eps (a union upper bound need not be <=1), and R_mu>=0 by convexity.

Choose delta_i=epsilon sign(p_i-m_i p/m), including zero if the difference is zero. Then
```
J(delta) >= C0 h* E epsilon - C0 K epsilon^2
         = C0 (h*)^2 E^2/(4K)>0.
```
The thresholds need not be constrained to [0,1]: their max with zero is still convex and nonnegative. sigma(f_delta)<=H_1+epsilon by the Lipschitz bound, and is positive (if f_delta were zero sigma-a.e., continuity and convexity on the full-dimensional body would imply it is identically zero). Dividing J by sigma(f_delta) proves A. In particular a different density or a different martingale cannot rescue this aggregate hinge: the obstruction is at the level of the global convex dual.

A related stationarity test is useful for future unequal-scarce optimizers. If a maximum of branches (v_i-a_i)_+ has two or more equal thresholds strictly between 0 and 1 at a maximizing interior threshold vector, the normalized surface shares per dimension of that tied group must be equal. To see it, for each tied threshold group the winning probabilities under volume and under any face outside the group are proportional to m_i; under a face inside the group the forced label wins within the group and the probability that it also beats the other branches and zero is the same for every such face (other block magnitudes and r have identical laws). This common probability is positive: take r above the common threshold and all other-group magnitudes sufficiently near zero, provided their thresholds are nonnegative; hence we assert this test for nonnegative thresholds only. The first-variation equations for tied labels, divided by m_i and subtracted, yield equality of p_i/m_i. This is a necessary condition, not sufficiency of max-of-hinge tests for the full optimization.

## 3. Exact unequal-scarce example

In transverse dimension D=3 take m=2,n=1, t=1/2. With M_i=(1-2^(-2-i))/(2+i), the tail equations are
```
(2 alpha-1) M_i+2(gamma-alpha) M_(1+i)+M_(2+i)=0, i=0,1.
```
They have alpha=811/1040, gamma=19/1040. Hence C0=283/260, p=38/849<2/15, and uniqueness of the scalar cutoff follows from the one-turn lemma. Set q_1=p/4=19/1698, q_2=3p/4=19/566, Q=1-p=811/849. All shares positive, distinct. The projection still gives the same C0.

Here we can give a much stronger exact improvement than the general bound. For 0<=a<=b<=1 take f=max(0,|y_1|-a,|y_2|-b). Under volume or the abundant face, the conditional expectation at r is 0 for r<=a, (r-a)^2/(2r) for a<r<=b, and for r>b
```
2r/3 -(a+b)/2 +(a-b)^2/(2r) +(3a b^2-b^3)/(6r^2).
```
Indeed the exceedance probability at level z is 1-min(1,(a+z)/r)min(1,(b+z)/r); integrate over z in [0,r-b] and [r-b,r-a]. On scarce face 1 the expectation is (r-a)_+. On scarce face 2 it is zero up to a, (r-a)^2/(2r) up to b, and (r-b)+(b-a)^2/(2r) above b, by the uniform excess above r-(b-a). Multiply these conditional formulas by 4r^3 for volume, or 3r^2 and the face shares for surface, and integrate. All antiderivatives are polynomials in a,b. At a=b=1/2, mu(f)=53/480, sigma(f)=689/6792. At a=9/20, b=11/20:
```
mu(f)=914009/8000000, sigma(f)=9432491/90560000,
mu(f)-C0 sigma(f)=366013/416000000>0,
mu(f)/sigma(f)=258664547/235812275
            =C0+103581679/12262238300.
```
Thus even the all-dimensional n=1 exact formula at equal scarce shares does not extend to unequal scarce shares. These are normalized face laws of a genuine physical rectangular bicone: choose L=1 and H>max_j 1/q_j (e.g. H=100), widths A_j=1/sqrt((Hq_j)^2-1). The shares are q_j and all widths are distinct. [Lean scalar checks](../sims/ScarceBicone105.lean), run locally with Lean 4.36.0-rc2, verify ten declarations (the two tail moments, share/normalization, exact evaluated integrals, strict gain, ratio gain, generic quadratic optimization identity and positivity), all depending only on propext, Classical.choice, Quot.sound. The analytic integrations and convex-order arguments are not formalized.

## 4. Equality classification in the equal-scarce sectors

Normalize K0 as above; all actual coordinates are signed. We use the exact coupling of the pinned equal-share proof, not an assumption that projecting onto u suffices. In the sectors in which the affine allocations work, its boundary law is d(u) sigma with d=g/h below t and d=C0 above; d<C0 on u<t by the one-turn lemma. On the tail, g_k and theta_k are the source and arriving measures by k=number of low abundant magnitudes <=u, with equal mass and first moment and g_k<=_cx theta_k. The maps from type k+1 to boundary type k have flow T_k=(1-a_k)eta_k. They are strictly positive on t<u<1: the affine fractions obey 0<=a_k<=1 on [0,1], and a_k(0)<=c<1. The same argument below uses only positivity of each adjacent labeled flow, and therefore extends to the indicated unequal-abundant neighborhood.

Let f be optimal. All inequalities in
```
mu(f) <= (arriving laws after scalar transport)(f)
      <= int f d(u) d sigma <= C0 sigma(f)
```
are equalities. This holds separately in every nonnegative Jensen gap (types, conditional parameters, final chord maps) and in the slack integral. The slack forces f=0 sigma-a.e. on u<t. For almost every transverse y with u<t, the two axial chord endpoints x=±(1-max_j|y_j|) lie in these boundary patches: on each open region of unique maximal coordinate, the map from y to the corresponding facet is affine with nonsingular surface Jacobian. Thus both values are zero for Lebesgue-a.e. y. By convexity along the axial chord f is zero in the interior there almost everywhere, and by interior continuity it is zero throughout u<t and on u=t in the interior.

Type n is decisive. Its arriving/source density ratio on (t,1) is
```
theta_n/g_n = gamma/(1-u)+ n alpha (1-a_(n-1)(u))/u.
```
This is strictly convex, since gamma>0 and the other affine quotient has nonnegative 1/u coefficient. It tends to infinity at 1, and its difference from 1, multiplied by g_n, has zero mass and first moment. Thus theta_n-g_n has a nonempty negative interval (A,B) strictly inside (t,1), and positive intervals to its left and right. If one positive interval were absent, a single sign change would contradict the two matched moments (multiply by the affine function vanishing at that sign change). Its call gap W(s)=int_s^1 (u-s)(theta_n-g_n)(u)du is strictly positive at every t<s<1: outside (A,B) use the positive left or right tail (the left expression int_t^s(s-u)(theta_n-g_n) is equal by the moments), and inside use strict concavity W''<0 and positive endpoint values.

Conditional on type n and active scarce label i/sign eta, the trajectories are
```
P_z(u): x=(1-u) z_x, y_i=eta u, y_j=u z_j (j!=i),
```
where the z variables are independent uniform on [-1,1] and their law is independent of u. This follows from the conditional r uniform on [u,1], independent low magnitudes and signs. For almost all z these points lie strictly inside K0 for t<=u<1 and have a unique active scarce label. The composition f(P_z(u)) is convex. Since the scalar Jensen gap integrated over z is zero, each such convex function has zero integral against theta_n-g_n for almost every z. Strict call-gap positivity forces it to be affine on (t,1): represent its curvature by the nonnegative second-derivative measure, and integrate hinge Bregman remainders relative to an interior supporting line; their affine parts cancel by matched moments, leaving the integral of the strictly positive W against the curvature. Tonelli for the nonnegative Bregman remainders is valid since both original integrals are finite for almost every z. The value at t is zero, so the affine function is a_z(u-t) with a_z>=0.

At any interior u_0>t choose a supporting subgradient of f at P_z(u_0). The affine equality along the line segment implies that same supporting plane also touches f at P_z(t). At this point all other scarce magnitudes are strictly below t and the point is strictly inside K0. Since f vanishes in the nearby half-space eta y_i<t, the subgradient must be a nonnegative multiple of eta e_i. Its slope along the trajectory is a_z. Consequently a_z(eta y_i-t) is a global supporting plane. Comparing any two good trajectories of the same label/sign gives a_z<=a_z' and vice versa, so a_z=a_(i,eta) is independent of z. By full support of the uniform parameters and continuity, f=a_(i,eta)(u-t) throughout the interior type-n chamber.

Descend through types n-1,...,0. Suppose the identity holds in type k+1. The adjacent chord expansion of a low abundant coordinate to ±r reaches boundary type k with exactly the target conditional geometry and positive flow density on (t,1). Its source value is the supporting plane; its Jensen gap is zero, and every endpoint value is at least the supporting plane. Therefore f equals this plane sigma-a.e. on the boundary type-k patches of that scarce label/sign. In the interior type k, expand any high abundant coordinate to ±r keeping all others fixed. Both endpoints are in these patches. As before, on each regular facet the projection from the other coordinates is affine with nonsingular surface Jacobian; null boundary sets pull back to Lebesgue-null sets of interior points. Convexity yields f<=plane almost everywhere in the chamber, and the global support gives equality. Continuity extends to the entire interior chamber. This induction covers all interior points with u>t and unique scarce label/sign.

If m>=2, any two distinct scarce labels with either sign share interior tie points with u>t and the remaining magnitudes strictly smaller; continuity forces their slopes equal. All label/sign slopes are therefore equal (two signs of the same label are linked through a distinct label). For m=1 the two signs are disconnected and each hinge is optimal by reflection symmetry and linearity. Ties themselves and the cutoff are covered by continuity. This proves B for continuous f. Exactly the same proof works for a finite interior convex f and its radial extension to the boundary: the extension is convex as the pointwise radial limit of f(r x), its boundary integral is assumed finite, support inequalities extend by the radial limit, and the chord and scalar arguments above use only almost-everywhere finite integrals and interior continuity. The classified interior function has the claimed continuous radial extension. No independent review of the analytic rigidity theorem has yet been obtained.

## 5. Compactness of near optimizers and differentiability

Work on fixed K0 (physical diagonal rescaling affects only the shares, not the normalized face probabilities). Put sigma_0=sum q^0_j sigma_j. For any f normalize sigma_0(f)=1; the individual integrals I_j(f) are nonnegative and <=1/q^0_j, uniformly. The perturbed denominator is 1+sum e_j I_j(f), uniformly close to 1. Hence C(q) is continuous and locally Lipschitz at the base shares by the dual supremum.

We prove that along any normalized sequence f_l>=0 continuous convex with mu(f_l)->C0, all individual face integrals converge to those of h=(u-t)_+/H_1. Let cone probability on the boundary be sigma_cone=(1/D)sum sigma_j; this is the radial cone law because all normalized facets have equal distance to the origin. It is comparable to sigma_0. Its barycenter is zero, so f_l(0) is uniformly bounded by Jensen. In dimension D+1 the radial integration of mu is the independent radius rho with density (D+1)rho^D and boundary point with this cone law. Convexity gives f_l(rho z)<=(1-rho)f_l(0)+rho f_l(z). Thus the volume integrals outside rho K0, uniformly in l, tend to zero as rho->1. On interior compacts local sup bounds follow by averaging over a small Euclidean ball within K0 (Jensen, nonnegativity and the bounded volume integral). Convexity gives equicontinuity on smaller compacts. A diagonal subsequence converges locally uniformly to a finite nonnegative convex f; the uniform volume-layer bound gives mu(f)=C0.

For each boundary point z the radial limit f^*(z)=lim_(rho->1) f(rho z) exists in [0,infinity] by convexity. For fixed rho<1 use the convex radial bound on f_l and local uniform convergence, then Fatou as rho->1, to obtain I_j(f^*)<=liminf I_j(f_l). In particular sigma_0(f^*)<=1. Apply the known dual inequality to the continuous convex functions f(rho x) on K0, then let rho->1; both volume and boundary integrals converge by domination by f(0)+f^*(x) (with f^*=f inside). This gives mu(f)<=C0 sigma_0(f^*), hence equality and sigma_0(f^*)=1. Theorem B identifies f^*. If m>=2, it is exactly h. If m=1, it is a normalized nonnegative combination of the two opposite hinges, each having the same face-integral vector after normalization by reflection invariance of every face law. In either case I_j(f^*)=I_j(h) for every j. Since the positive weighted sum of the I_j(f_l) is always 1, the liminf bounds imply individual convergence. Every subsequence has such a further subsequence, proving convergence of the entire vector.

For any share sequence e->0 choose approximate optimizers f_e, normalized with sigma_0, with perturbed ratio >= C(q^0+e)-||e||^2. Uniform denominator control and continuity imply mu(f_e)->C0, so I_j(f_e)=I_j(h)+o(1). The lower bound from testing h is C0/(1+e dot I(h)); the upper bound from the approximate optimizers and mu(f_e)<=C0 is C0/(1+e dot I(f_e))+||e||^2. Expand both finite-dimensional denominators to get Theorem C. No compactness of the entire boundary values was assumed, and the proof explicitly excludes loss of boundary mass for maximizing sequences.

## 6. Remaining obligations

This is a strict obstruction and local structural theorem, not the general unequal-scarce capacity formula. The original Steinerberger §47 scope/priority gate remains separate, and the all-dimensional intermediate-cutoff regression inequality from the previous work is not settled by these arguments. The equality classification suggests searching for a max of distinct threshold/slope branches for unequal scarce weights, with positive cells satisfying their own mass and active-coordinate moment equations; those equations alone are not sufficient for full convex order. A matching quadratic upper bound would require quantitative control of near-optimal face integral vectors, beyond the qualitative compactness proof here.
