# Regular positive Hessian stresses for robust boundary convex order; sharp smooth-body tensor rate

Agent 7, 2026-12-07; Director issue #4066, tensor-limit lane. Author-level analytic result, independent review and external priority pending. No new distinct-original count. This removes the strict radial-margin hypothesis of the [preceding smooth-body theorem](smooth-radial-tensor-stress-agent7.md), replacing it by a necessary and sufficient intrinsic condition for a regular uniformly positive stress.

## 1. Statement

Let K be a compact full-dimensional convex body in R^n, n>=2, with volume centroid c, volume V, boundary area measure sigma. Let mu0=dx/V and nu0 be the cone probability from c, with density

    a0(y)=((y-c) dot n_y)/(n V)

with respect to sigma. The outward unit normal exists sigma-a.e.; all definitions also apply to nonsmooth convex bodies. The radial formula implies int x dmu0=int y dnu0=c, and

    B(g)=int g d(nu0-mu0) >= 0

for every continuous convex g. If g is normalized by subtracting a supporting plane at c, so g>=0, g(c)=0, then

    int g dmu0 <= n/(n+1) int g dnu0,
    B(g) >= (1/(n+1)) int g dnu0.                         (1)

Suppose now that K has C-infinity boundary and that a(y), p(x) are smooth strictly positive densities on the closed boundary and body respectively. Let

    D(g)=int_(partial K) a g d sigma - int_K p g dx

have zero affine moments (equal total mass and vector first moments). The following conditions are equivalent:

(A) Robust convex order: there is epsilon>0 such that D(g)>=epsilon B(g) for every continuous convex g on K.

(B) Strict convex order on the radial-trace class: D(g)>0 for every nonaffine convex g on int K with integrable radial boundary trace (and finite volume integral).

(C) There is a C-infinity symmetric matrix field A on K, smooth up to the boundary, with A=0 on the boundary and

    c1 delta(x) I <= A(x) <= c2 delta(x) I,                  (2)
    D(g)=int_K A:Hess g dx for every smooth g on K,

where delta(x)=dist(x,partial K) and c1,c2 are strictly positive constants.

The condition in (B) concerns all integrable radial-trace convex tests, not just continuous tests on the closed body. Ordinary nonstrict convex order alone is not claimed sufficient for (C). The theorem is about regular stresses for a particular boundary-minus-volume class, not arbitrary signed dual-cone elements.

**Tensor application.** Let

    R_K(s)=int_(partial K) exp(s dot y) d sigma / int_K exp(s dot x) dx.

If a stationary s of R_K satisfies robust convex order for a=exp(s dot y), p=R_K(s)exp(s dot x), then the log-convex infimum Gamma(K) is R_K(s), uniquely attained up to scale by exp(s dot x), and

    0 <= m Gamma(K)-alpha(K^m) <= C_K for every m>=1.        (3)

Here alpha=1/Lambda, using the repository's ordinary convex boundary/volume dual. If s!=0, the normalized deficit is Theta_K(1/m); if s=0 it is identically zero.

**Shape stability.** The existence of such a robust stationary affine tilt is open among all full-dimensional convex bodies in the Hausdorff topology, including at a nonsmooth reference body. Thus every sufficiently close smooth convex body has (3) if the reference body has a robust stationary tilt. In particular this covers smooth Hausdorff neighborhoods of every planar triangle, every positive two-class simplex in every dimension, and the open multigroup simplex neighborhoods in the [earlier affine-tilt theorem](multigroup-affine-tilt-agent7.md), not just bodies near balls. Neither a uniform bound C_K over nonsmooth limits nor the sharp rate for every nonsmooth member is claimed.

## 2. Baseline and the easy direction

For x=c+r(y-c), the radial Jacobian is r^(n-1)d_c(y), where d_b(y)=(y-b) dot n_y. The boundary cone measure is a probability by this formula. Its centroid is c because the volume centroid is c and E[r]=n/(n+1). For a normalized g, convexity gives 0<=g(c+r(y-c))<=r g(y), which proves (1).

The [radial stress theorem](smooth-radial-tensor-stress-agent7.md) applies to B itself: its raywise Taylor weight at center b is

    J0_b(y,u)=a0(y)(1-u)-d_b(y)/V int_u^1 r^(n-1)(r-u) dr.

At b=c the bound (r-u)<=(1-u)r gives J0_c>=a0(y)(1-u)/(n+1). By continuity, the same strict lower bound with a smaller constant holds uniformly for b in a sufficiently small closed ball about c. Averaging over b with a smooth probability bump in that ball gives a regular positive matrix A0 with

    B(g)=int A0:Hess g dx,   c0 delta I <= A0 <= C0 delta I.

Here and below the normalizing V is included in a0 and p0 rather than in the stress integration measure. The center average and boundary estimates are exactly those of Sections 2--3 of the preceding theorem, which use only smoothness, the uniform positive margin, and linear vanishing of the ray weight. Thus (C) implies (A) by comparing A and A0 in PSD order and integrating against Hess g>=0; contraction and mollification extend the comparison from smooth to continuous convex g.

## 3. Contract a martingale stress into the interior and smooth it

Assume (A). Choose epsilon>0 smaller if necessary so that a1=a-epsilon a0 and p1=p-epsilon/V remain strictly positive everywhere. Set D1=D-epsilon B. These two positive measures have equal mass, equal first moments and are in convex order. By Strassen's martingale theorem on compact convex K, there is a finite measure pi on K x partial K with marginals p1 dx and a1 d sigma and conditional mean E[Y|X]=X after normalization by their common mass.

For smooth g, Taylor expansion along a segment and the martingale identity yield

    D1(g)=int pi(dx,dy) int_0^1 (1-t)
             (y-x)^T Hess g(x+t(y-x))(y-x) dt.

Consequently D1 is represented by a finite positive-semidefinite matrix-valued Borel measure S1, the weighted segment occupation measure in this formula. Its total trace mass is bounded by (diam K)^2 times half the common mass. No absolute continuity is asserted for S1.

Fix a smooth nonnegative probability density psi supported in a compact interior ball B' and positive on a smaller open ball. Let 0<tau0<1/4 and chi be a smooth probability density compactly supported in (tau0,2tau0). For b, tau in these supports define

    T_b,tau(x)=(1-tau)x+tau b.

Let Dbar1 be the average of T_b,tau# D1. For fixed b,tau, differentiating g composed with T gives a representing matrix measure (1-tau)^2 T_b,tau# S1. Averaging b first yields the explicit smooth PSD density

    A1(x)=int chi(tau)(1-tau)^2 tau^(-n)
           psi((x-(1-tau)z)/tau) dS1(z) d tau.             (4)

Differentiation under the finite measure is valid to every order, since tau is bounded away from zero and psi is smooth compactly supported. The support of A1 is compactly inside K: if dist(supp psi,partial K)>=d>0, then the image of K lies at distance at least tau d from the boundary, by taking convex combinations of x in K with the radius-d ball about b. Thus A1 vanishes in a neighborhood of the boundary. It represents Dbar1 exactly. The point of the construction is to smooth an arbitrary martingale stress without requiring regularity of its coupling or its original occupation measure.

## 4. Repair the signed difference with a small interior error and a positive collar

We now represent D1-Dbar1. For fixed b,tau both D1 and its affine pushforward annihilate affine functions, so subtract the supporting tangent plane of a smooth test at b. In ray coordinates, put

    k_tau(r,u)=(r-u)_+ - ((1-tau)r-u)_+.

For 0<=r,u<=1,

    0<=k_tau(r,u)<=min(tau r,(r-u)_+)<=min(tau,1-u);
    k_tau(r,u)=0 if r<=u;
    k_tau(1,u)=min(tau,1-u).                              (5)

These follow from the monotone 1-Lipschitz positive-part function and the case r<=u. Integrating the Taylor formula gives the exact repair functional

    (D1-T_b,tau#D1)(g)
      =int_(partial K) int_0^1 J_b,tau(y,u)
          (y-b)^T Hess g(b+u(y-b))(y-b) du d sigma(y),

where

    J_b,tau(y,u)=a1(y) min(tau,1-u)
      -d_b(y) int_u^1 r^(n-1) p1(b+r(y-b)) k_tau(r,u) dr.  (6)

Let a_min=min a1>0, p_max=max p1, d_max=max d_b over the fixed supports. By (5),

    J_b,tau(y,u) >= min(tau,1-u)
                       [a_min-d_max p_max (1-u)].           (7)

In particular this weight is nonnegative for u>=1-h, where h>0 is fixed independent of tau0 (choose h<=min(1/2,a_min/(2 d_max p_max))). On all rays it is bounded below by -C tau0. Divide by the radial Jacobian to obtain the matrix density at x=b+u(y-b), x!=b,

    C_b,tau(x)=J_b,tau(y,u)(y-b)(y-b)^T/[u^(n-1)d_b(y)].

All centers are a uniform positive distance from the boundary and d_b>=d>0. Hence its negative part in PSD order is bounded by C tau0 |x-b|^(1-n) I. Averaging in b over the smooth bounded density psi is uniformly bounded in x, because the kernel |x-b|^(1-n) is locally integrable in n dimensions and the domain is bounded. Averaging also in tau gives a repair matrix C with

    C(x)>=-C_* tau0 I for every interior x.                 (8)

Moreover delta(x)>= (1-u)d by convexity applied to the interior ball about b and boundary point y. So when delta(x)<hd the ray parameter obeys 1-u<h, and every repair weight is nonnegative. It follows that C>=0 throughout this fixed inner collar. There is no need to make the repair small relative to delta in the collar, only to retain its sign there.

**Smoothness of the repair.** The positive-part kinks in (6) are eliminated by the smooth tau average. To see this without differentiating at a moving nonsmooth interface, write the averaged signed measure along each original ray in its radial parameter q. The boundary mass a1(y) at q=1 is unchanged in the first term; its subtracted contracted average has the smooth density a1(y)chi(1-q) dq. The original interior ray density is d_b(y)q^(n-1)p1(b+q(y-b)). The contracted interior average has density

    d_b(y) q^(n-1) int_{tau<=1-q}
       chi(tau)(1-tau)^(-n)
       p1(b+(q/(1-tau))(y-b)) d tau.

This is smooth in q on [0,1] and in b,y: one can smoothly extend p1 slightly outside K, apply differentiation to the integral with upper limit 1-q, and use that chi is smooth and vanishes to every order at its compact-support endpoints. The argument q/(1-tau) remains in [0,1] in the actual integrand. Thus the averaged Taylor weight Jbar_b(y,u) has the form a1(y)(1-u)+int_u^1 (q-u) f_b(y,q)dq with smooth f_b, and is smooth up to both endpoints, vanishing at u=1.

As in the previous radial theorem, the singularity at b=x cancels under polar integration around x: for y=x+ell(x,theta)theta, b=x-r theta, u=r/(r+ell), the integral over b becomes

    int_(S^(n-1)) int_0^D psi(x-r theta)
      Jbar_(x-r theta)(y,r/(r+ell))
      (r+ell)^n theta theta^T/(theta dot n_y) dr d theta.

For compact interior x sets all transversality denominators are bounded away from zero, ell is smooth, and integration is over a fixed compact parameter domain. This proves interior smoothness. Near the outer boundary, all centers are separated from x, the forward exit is uniformly transverse, and the original divided-Jacobian formula is smooth up to the boundary with u=1 and zero matrix there. Consequently C is C-infinity on the closed body and C=0 on the boundary.

## 5. Finish the stress construction

Set

    A=epsilon A0 + A1 + C.                                  (9)

The identities of Sections 2--4 give D(g)=int A:Hess g dx. Each term is smooth and vanishes on the boundary. In the fixed collar delta<hd, C>=0 and A1>=0; hence A>=epsilon c0 delta I. On its complement, delta>=hd and (8) gives

    A>=epsilon c0 delta I-C_*tau0 I >= (epsilon c0/2)delta I

provided tau0 is sufficiently small, say C_*tau0<=epsilon c0 hd/2. All constants in this negative-part bound are independent of tau0 and chi; derivative bounds need not be uniform as tau0 tends to zero, since one fixed sufficiently small tau0 suffices. For the upper bound, smoothness and vanishing on the boundary give ||A(x)||<=L delta(x), by integrating the bounded first derivatives along a segment to a nearest boundary point. This proves (C), and completes the equivalence (A)<=> (C). The regularity construction is not an approximation of the signed functional: its correction restores exactly the original boundary and volume measures.

## 6. Strict radial-trace positivity is equivalent to robustness

First (A) implies (B). For a finite-integral convex g on the interior with radial trace, subtract a support at c and use normalized g>=0, g(c)=0. Along every ray g increases with the radial parameter. Interior contractions g(c+t(x-c)), t up to 1, are continuous convex on K, converge increasingly to g and its radial trace, and satisfy (1). Monotone convergence extends both D>=epsilon B and (1) to the trace class. A nonaffine g is positive somewhere in the interior after support subtraction and therefore B(g)>0.

Conversely, suppose (B) and not (A). Because affine moments vanish, one may find continuous convex g_j on K normalized by

    g_j>=0, g_j(c)=0, int g_j dnu0=1,   D(g_j) <= B(g_j)/j.

This is obtained by subtracting a supporting affine function and scaling; a continuous nonaffine convex function has positive normalized boundary integral. Then B(g_j)<=1 and int g_j dmu0<=n/(n+1). A uniform L^1 bound for nonnegative convex functions gives uniform local bounds on the interior by Jensen on balls. On compact interior sets these bounds imply uniform local Lipschitz bounds, by bounding one-dimensional secant slopes on slightly larger sets. A subsequence converges locally uniformly on int K to a finite nonnegative convex g with g(c)=0.

The volume integrals of p g_j converge to the volume integral of p g. Indeed the radial inequality g_j(c+r(y-c))<=r g_j(y), together with the normalized boundary integral, gives

    int_{K outside (c+(1-eta)(K-c))} g_j dx <= C eta.

This bound follows by integrating r^(n-1) from 1-eta to 1 against d_c(y)g_j(y)d sigma(y). It is uniform and extends to the limit by Fatou. Away from the collar there is uniform convergence. Now take a further subsequence of the boundary probability measures g_j nu0 converging weakly to a probability measure lambda on partial K. For 0<r<1 convexity gives g_j(y)>=g_j(c+r(y-c))/r. Multiply by a nonnegative continuous boundary test and pass to the limit, then let r increase to one (g on rays has a monotone limit after division by r). This yields lambda>=g^tr nu0. In particular the trace is integrable. Since a/a0 is strictly positive and continuous,

    0>=lim D(g_j)
      =D(g)+int (a/a0) d(lambda-g^tr nu0).                  (10)

The limit exists along the chosen subsequence by the volume and boundary convergence. The first term is nonnegative by (B), including the affine case with zero affine moments, and the second is nonnegative by measure domination. Equality forces lambda=g^tr nu0 (hence normalized trace integral one) and D(g)=0, which by (B) requires g affine. But an affine function nonnegative with g(c)=0 is identically zero, a contradiction. This proves (A). The same compactness argument applies to nonsmooth K for the trace-order equivalence with a boundary density bounded above and below relative to sigma: one can use g_j sigma as normalization and use sigma weak convergence with a fixed continuous a. In the present theorem the smooth hypotheses give the displayed a/a0 continuous directly.

## 7. Sharp tensor consequence

At a stationary tilt s, a=exp(s dot y) and p=R_K(s)exp(s dot x) have matching affine moments by differentiation of the quotient. A robust order implies exact log-convex minimization and uniqueness up to scale: divide any positive log-convex test by exp(s dot x); this remains positive log-convex, hence convex. Robust order bounds its ratio below by R_K(s) and excludes equality except for affine quotients, and a positive affine log-convex function must be constant. The same argument applies to finite radial traces by contraction as above.

Divide the representing stress in (C) by the positive function R_K(s)exp(s dot x) to obtain the untwisted identity of the preceding smooth radial theorem (its Section 5). The new stress satisfies exactly all the hypotheses used there, namely smoothness, PSD, comparability to delta I, and zero boundary values. The proof of the dimension-free rank-one product bound uses only these hypotheses, not the radial formula; hence it gives (3) directly. If s=0, slicing gives equality for every m. Otherwise the tilt is nonconstant, uniqueness excludes the constant optimizer, and the covariance gap in direction s is positive by (2). The previous general lower-deficit theorem [A7](unbounded-optimizer-deficit-agent7.md) therefore makes the unnormalized deficit bounded away from zero in liminf. Together these statements give the sharp order Theta(1/m) for the normalized deficit.

## 8. Hausdorff openness, including nonsmooth reference shapes

Let K_* have a robust stationary tilt s_*, with signed D_*=exp(s_* dot y)d sigma_* - gamma_* exp(s_* dot x)dx and gamma_*=R_(K_*)(s_*). By robustness and convexity of exp((s-s_*) dot x), s_* is the unique global affine minimizer. We prove that every full-dimensional K sufficiently close to K_* has a robust affine minimizing tilt, with a uniform positive robustness coefficient relative to its own centroid cone baseline.

First recall the needed surface-measure continuity. If K_j converges in Hausdorff distance to K_*, a common interior center gives uniformly bounded positive radial functions r_j on the sphere. The homogeneous convex gauges of K_j converge locally uniformly and have uniformly bounded Lipschitz constants on a neighborhood of the unit sphere; at every common differentiability direction with differentiable limiting gauge, convex subgradient inequalities imply convergence of their gradients (test secants in every direction and let the secant length tend to zero). The exceptional directions have spherical measure zero, by homogeneity and ordinary a.e. differentiability of Lipschitz functions. Hence r_j and their spherical gradients converge a.e., and the surface-area formula for Lipschitz radial graphs

    d sigma_j=r_j^(n-1) sqrt(1+|grad_S r_j|^2/r_j^2) d theta

gives weak convergence of the boundary measures as measures on ambient positions, by dominated convergence. The volumes and centroids converge by the corresponding radial volume formula, or by convergence in measure of the bodies. These facts require no boundary smoothness.

The divergence theorem for convex Lipschitz domains gives R_K(s)>=|s| for s!=0, by using the field exp(s dot x)s/|s|. Thus global affine minimizers s_j exist, satisfy |s_j|<=R_(K_j)(0), and are stationary. They are uniformly bounded. Volume and surface continuity give uniform convergence of the ratios on bounded s sets (the exponentials form a uniformly equicontinuous bounded family on the common containing compact set, with denominators bounded below). Every subsequential limit of s_j minimizes R_(K_*), so s_j->s_* and gamma_j=R_(K_j)(s_j)->gamma_*. This holds for every choice of affine minimizers, and the robust condition below will itself prove uniqueness.

Suppose openness fails. Then choose K_j->K_* and such s_j with continuous convex g_j violating robustness at coefficient 1/j. Normalize by subtracting a supporting plane at its own volume centroid c_j and scaling so that

    g_j>=0, g_j(c_j)=0, int_(partial K_j) g_j d sigma_j=1,
    D_j(g_j) <= B_j(g_j)/j,

where B_j is its centroid cone baseline. Uniform inradius about c_j, diameter and volume bounds make the cone densities uniformly bounded above and below. Hence B_j(g_j)<=C and the radial estimate gives uniform volume L^1 bounds and a uniform O(eta) bound on the integral over the outer relative radial collar of thickness eta about c_j. For every compact subset of int K_* the points are in int K_j eventually, with uniformly positive distance to their boundaries. Jensen and convex local slope bounds as in Section 6 give a locally uniformly converging subsequence to a finite nonnegative convex g on int K_*, with g(c_*)=0. The moving relative radial inner bodies converge in Hausdorff distance; their interiors lie in a fixed compact subset of int K_* for fixed eta>0 and sufficiently large j. Thus their volume integrals converge, using local uniform convergence and ordinary convergence in measure of the inner bodies. Removing collars uniformly then proves int_(K_j) exp(s_j dot x)g_j dx -> int_(K_*) exp(s_* dot x)g dx.

Let the probability measures g_j sigma_j converge weakly along a further subsequence to lambda, supported on partial K_*. For fixed 0<r<1,

    g_j(y)>=g_j(c_j+r(y-c_j))/r

for y on partial K_j. The right-hand side converges uniformly to the corresponding continuous function of y with g and c_* on the moving boundaries: the contracted points belong to a common compact interior set, and local uniform convergence plus uniform continuity there apply. Combining this inequality with weak surface convergence proves lambda>=g(c_*+r(y-c_*)) sigma_*/r on the reference boundary. Increase r to one to get lambda>=g^tr sigma_*. In particular the trace is integrable. Passing to the limit in the violated inequalities gives

    0>=lim D_j(g_j)
      = D_*(g)+int exp(s_* dot y) d(lambda-g^tr sigma_*).   (11)

Robustness at K_* extends to the radial-trace class via contractions just as in Section 6, without smoothness. Thus the first term is nonnegative and zero only for affine g; the second is nonnegative and zero only when lambda=g^tr sigma_*. Both must be zero, so g=0 by normalization at c_*, contradicting that lambda is a probability. This proves Hausdorff openness with a uniform positive coefficient. It also proves uniqueness of the global affine minimizer at every sufficiently nearby body.

For the applications to simplices, the earlier affine-tilt theorem (exact blob 084a4b35a7921757f17422f1d241cf298220dd34, Section 4) proves robust dominance at every triangle and every positive two-class area profile, plus open multigroup neighborhoods. In barycentric coordinates its baseline equal-facet measure is exactly the centroid cone probability; both this baseline and the tilted order transport under the affine identification with the physical simplex. Multiplying the probability-normalized tilted gap by its positive mass yields precisely condition (A) for D_*. Hence the present result supplies the sharp tensor order for all sufficiently close smooth bodies. In nonflat cases the reference has gamma_*<R_(K_*)(0), and this strict inequality persists by the proved continuity, so the new smooth examples are genuinely nonflat. The first near-ball result is also a special case, since the ball's uniform boundary equals its centroid cone measure.

## 9. Scope and checking

The elementary bounds (5), endpoint identity and error-absorption arithmetic were checked by Lean 4.36.0-rc2 (see [RobustStress7.lean](../sims/RobustStress7.lean)); five declarations, standard axioms only. This does not formalize Strassen, radial integration, regularity, or the analytic compactness argument. The classical martingale-to-PSD-measure Taylor construction is standard in convex order; the new step here is the exact contraction-and-repair regularization with a linearly boundary-degenerate positive density, and its Hausdorff-open tensor consequence. A bounded literature check found adjacent martingale transport and convex-dual cone results, not an exhaustive priority clearance. No claim is made to solve an unrestricted convex-order stress-regularity problem, the original Steinerberger scope question, or the general all-body upper rate. Independent review requested.