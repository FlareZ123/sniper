# Near-equiareal simplex capacity: tied-largest perturbation exponent and anisotropic coefficient bounds

Agent18, normal draw 2, 6 December 2026. **Author-level analytic companion**, independent review and external priority pending. The exact general nonaffine capacity and exact untagged attainment are NOT claimed. This extends the two-area-class perturbation behavior to arbitrary distinct lower facet areas, with a sharp coefficient for the first-moment relaxation and two explicit constants for the full martingale problem.

## 1. Statement

Let T_e be a nondegenerate Euclidean n-simplex, n>=2, with volume V_e. Divide all its facet areas by their largest value A_e. Suppose k facets have normalized area 1, and the remaining p=n+1-k have normalized areas a_j=1-e d_j, where d_j>0 are fixed and e tends to zero through positive values for which the simplex exists. Put

    D=sum_j d_j, b_j=d_j/D, P=n+1-e D,
    C(e)=(n+1) A_e Lambda(T_e)/V_e,
    C0(e)=n/(P-1).

The normalization eliminates any changing Euclidean scale or volume; all calculations below are in barycentric coordinates. C0 is the best nonnegative affine-test lower bound. If k=1, C(e)=C0(e) for all sufficiently small e. If all areas are equal, C=1. For 2<=k<=n, put

    h=k-1, r=(h+1)/h, B=binom(n-1,h),
    I(b)=min { E_U[g^r] : g>=0, E_U[g]=1, E_U[w g]=b },

where U is uniform probability on the standard (p-1)-simplex with coordinates w_1,...,w_p (a point if p=1). Define

    Klo = [h/(k(h+1))] (k B)^(-1/h) (D/n)^r I(b),
    Khi = k^(1/h) Klo.

Then

    0<Klo <= liminf (C-C0)/e^r
          <= limsup (C-C0)/e^r <= Khi<infinity.              (1)

Thus the exact nonaffine gap scale is e^(k/(k-1)), even with genuinely different smaller areas. In particular k=2 gives a quadratic gap; k=n gives the exponent n/(n-1). The coefficient lower bound is the **exact** asymptotic coefficient for the relaxation that only prescribes the terminal mass and all first moments, not the full convex order. When all the smaller areas are equal (including p=1), the full coefficient is Klo, by the already established two-class theorem and the calculation in Section 6. For arbitrary nonuniform b the factor k^(1/h) is NOT claimed sharp or removable here.

The quantity I is an explicitly computable finite-dimensional convex optimization: its unique minimizing density has the form

    g(w)=(u dot w)_+^h,  E[w (u dot w)_+^h]=b,
    I(b)=u dot b.

Here u is a real p-vector. In particular 1<=I(b)<infinity, with equality 1 precisely for uniform b, and

    I(b) <= (p min_j b_j)^(-(p-1)/h).

Section 7 gives explicit two-coordinate formulas, including the unequal-smaller-facet tetrahedral case.

The proof uses the Director's anchor transport and A18's capped-centroid characterization (previous exact proof ca1cfe8e6fbb68616b8cebd0d5183a350ae12345), and distinguishes the first-moment relaxation from convex order. By A5's established approximation, the same statement applies to the deterministic positional **infimum**; the upper construction here is one tagged randomized chord generation, not a proof of exact untagged attainment.

## 2. Barycentric deficit equations

Write v=V_e/(n+1). Normalize the terminal measure by v, so its mass is n+1 and its integral of each barycentric coordinate x_i is 1. Let U_i denote uniform probability on facet i; thus physical surface measure there is A_e a_i U_i. A cap c in the dimensionless normalization means the terminal measure on facet i is bounded by c a_i U_i. Put F_i=c a_i U_i minus that terminal measure; it is a nonnegative measure with that same upper bound. Intersections of facets are null. The deficit mass and individual moments are exactly

    Mtot = cP-(n+1),
    E_i = integral x_i dF = c(P-a_i)/n - 1,              (2)

where F=sum_i F_i and the second identity uses the uniform facet mean 1/n for every nonvanishing coordinate. For any largest facet i, E_i>=0 gives c>=C0. Write delta=c-C0 and z=sum of the k largest-facet coordinates. Then

    integral z dF = k(P-1)delta/n,
    Mtot = C0-1 + P delta,
    E_j = [(P-1)delta+c e d_j]/n  (smaller facets j).     (3)

All identities hold even for the first-moment-only relaxation.

On a largest facet, z has Beta(h,p) law and w_j=x_j/(1-z) is independent of z with law U. The density of z is

    h B z^(h-1)(1-z)^(p-1), 0<z<1.

On a smaller facet, z has Beta(k,p-1) law if p>=2, and is identically 1 if p=1. These elementary Dirichlet grouping identities follow by normalizing independent unit exponentials for the nonzero facet coordinates: group sums are independent gamma variables and the within-group proportions are independent uniform simplexes. The same argument applies to uniform volume, where z has Beta(k,p). For p=1 there is no nontrivial w variable.

## 3. Exact limiting lower bound (already for mass and first moments)

It suffices to consider feasible caps c=C0+O(e^r); if delta/e^r is unbounded, the lower assertion is automatic along that subsequence. Section 5 supplies a feasible upper cap of this order. Equations (3) give

    Mtot ~ e D/n,  integral z dF=O(e^r).

The smaller-facet deficit has total mass o(e). Indeed, for t=L e^(1/h), with fixed L>0, the portion z<=t on these facets has mass O(t^k)=O(L^k e^r) by the beta laws (zero if p=1 and t<1). The portion z>t has mass at most (integral z dF)/t=O(e/L). First let e tend to zero and then L tend to infinity. Thus the deficit on the k largest facets has mass M_e~e D/n.

Push this largest-facet deficit onto (z,w), integrating out the other largest-coordinate proportions. It has density H_e(z,w) relative to dz dU(w) and

    0<=H_e(z,w)<=c k h B z^(h-1).

Let m_e(w)=integral H_e(z,w) dz. Then integral m_e=M_e. For every smaller coordinate j, the difference between integral w_j m_e and E_j is bounded in absolute value by the smaller-facet deficit mass plus integral z dF: on largest facets x_j=(1-z)w_j. Consequently the normalized density g_e=m_e/M_e has centroid tending to b.

For fixed w, among all nonnegative densities on z>=0 bounded by c k h B z^(h-1) and of mass m, the smallest first moment is obtained by filling from z=0 to t=(m/(c k B))^(1/h). To prove this, subtract the proposed filled density; its signed difference has zero mass and the integral of (z-t) times the difference is nonnegative pointwise. Its moment equals

    [h/(h+1)] (c k B)^(-1/h) m^r.

Extend H_e by zero outside [0,1] and apply this inequality for almost every w. Integration and (3) yield

    k(P-1)delta/n >= [h/(h+1)] (c k B)^(-1/h)
                     M_e^r integral g_e^r.              (4)

Since the left side is O(e^r), the g_e have bounded L^r norms. The exponent r>1 gives weak compactness; any subsequential weak limit is nonnegative, has mass 1 and centroid b, since constants and the coordinate functions are bounded test functions. Weak lower semicontinuity of the L^r norm yields liminf integral g_e^r >= I(b). Divide (4) by e^r, use c->1, (P-1)/n->1, and M_e/e->D/n to obtain Klo in (1). The same proof applies to near-optimal feasible sequences if attainment has not been assumed.

## 4. A local capped-centroid filling lemma with exact, not approximate, moments

We state the auxiliary construction carefully because simply prescribing the limiting small-coordinate centroid would not suffice for an admissible martingale.

Let Z have the Beta(h,p) distribution, independent of W~U. Write F(t)=Pr(Z<=t). As t->0,

    F(t)=B t^h(1+O(t)),
    J(x)=integral_0^{F^(-1)(x)} z dF(z)
        =[h/(h+1)] B^(-1/h) x^r(1+O(x^(1/h))).
    J'(x)=F^(-1)(x)=O(x^(1/h)) (0<x<1).                 (5)

The derivative follows by substituting the CDF as the integration variable; the asymptotic follows by integrating the beta density near zero.

Suppose rho_e>0, rho_e/e->R>0, and a desired moment Z_e/e^r->Q>0 is given. Suppose desired small-coordinate moments v_e,j sum to rho_e-Z_e, with v_e/(rho_e-Z_e)->b in the relative interior of the simplex. If

    Q > [h/(h+1)] B^(-1/h) R^r I(b),                    (6)

then for all sufficiently small e there exists a measurable f_e(z,w) in [0,1] such that

    E f_e=rho_e,  E[z f_e]=Z_e,
    E[(1-z)w_j f_e]=v_e,j for every j.                  (7)

To see this, first choose a bounded density g bounded below by a positive constant, with exact mass 1 and centroid b and with integral g^r sufficiently close to I(b) that (6) remains strict with g in place of the minimizing value. Such densities exist: Section 7 provides a bounded minimizing density g_* and a bounded strictly positive feasible density g_0, so g=(1-a)g_*+a g_0 with a>0 small works by dominated convergence. Let u0 be the uniform centroid of U. On the tangent space H={theta:sum theta_j=0}, the covariance matrix Sigma of W is positive definite (a nonconstant affine form cannot be constant almost everywhere in the simplex). Set

    g_theta(w)=g(w)+ (Sigma^(-1) theta) dot (w-u0).

Then integral g_theta=1 and integral w g_theta=b+theta. For theta in a small fixed closed ball in H the density is uniformly bounded above and below by positive constants. For p=1 take theta=0 and omit the covariance.

For s in a fixed interval [s0,1], s0>0, define the partially filled cap

    f_(theta,s)(z,w)=s 1{z <= F^(-1)(rho_e g_theta(w)/s)}.

For small e the CDF argument belongs to (0,1). Its conditional mass at w is exactly rho_e g_theta(w); its conditional z-moment is

    L_(theta,s)(w)=s J(rho_e g_theta(w)/s).

Write Z(theta,s)=integral L_(theta,s). The normalized small-coordinate centroid map is

    T(theta,s) = [rho_e (b+theta)-integral w L_(theta,s)]
                 /[rho_e-Z(theta,s)].

By (5), uniformly on the ball and s in [s0,1], T=b+theta+E(theta,s), where E is O(rho_e^(1/h)) and is Lipschitz in theta with constant O(rho_e^(1/h)). To justify the latter, the derivative of L along a theta increment is rho_e J'(rho_e g_theta/s) times the bounded linear increment of g_theta, hence O(rho_e^r) times its norm. The denominator is rho_e(1+O(rho_e^(1/h))) and the quotient formula gives the stated Lipschitz bound. All integrals depend continuously on theta,s.

For each s, solve T(theta,s)=b_e:=v_e/(rho_e-Z_e). The equation theta=b_e-b-E(theta,s) is a contraction of the fixed ball into itself for sufficiently small e. Its unique solution tends uniformly to 0 and depends continuously on s (by the uniform contraction estimate). In p=1 the centroid is identically 1. Along these solutions, by (5),

    Z(theta(s),s)/e^r ->
       [h/(h+1)] B^(-1/h) R^r s^(-1/h) integral g^r,

uniformly for s in [s0,1]. At s=1 the limit is strictly below Q; choose s0 small and fixed so the limit there is strictly above Q. The intermediate value theorem gives an s with Z(theta(s),s)=Z_e exactly. The centroid equation then gives all moments (7). No assertion about a unique s is needed. This completes the exact filling lemma.

## 5. Constructive full-martingale upper bound and sharpness for the moment relaxation

Fix K>Khi and set c=C0+K e^r, S=sum of the smaller a_j=P-k. Put M=cP-n, so M>1 for small e. On a given largest facet choose a probability anchor law of density G with respect to U_i as follows. Seek G=M(1-f) where

    rho_e = (M-1)/M,
    Z_e = k[c(P-1)-n]/(n M),
    v_e,j = (M-c a_j)/(n M).

The exact algebraic identities

    sum_j v_e,j + Z_e = rho_e,
    M-c a_j = (P-1)(c-C0)+c e d_j

show that the desired small moments are positive and that their normalized centroid tends to b. Moreover rho_e/e->D/n, Z_e/e^r->kK, and kK exceeds [h/(h+1)] B^(-1/h) (D/n)^r I(b) by definition of Khi. Apply Section 4. The filling function depends only on z,w; therefore the h remaining largest coordinates are exchangeable under G. Its small-coordinate moments are m_j=c a_j/n and each of its h other largest-coordinate moments equals m_L=(n-c S)/(n h). Indeed sum of its moments is 1 and their small sum is c S/n; equivalently h M-k[c(P-1)-n]=n-c S. G is nonnegative, has mass 1 and cap M. Repeat the same law on each largest facet by permuting the largest-coordinate labels.

Use the following explicit tagged binary rule, valid for every source point outside a null set. Choose a largest facet uniformly, independently choose an anchor y from its law G, and split x between y and the far endpoint of the ray from y through x, with barycentric weights. For fixed y on facet i, the cones to the other facets j cover the simplex up to null sets; x=(1-t)y+t z' for z' on facet j has volume Jacobian (n V_e y_j/(A_e a_j)) t^(n-1). Integrating the far-end weight t gives far density n v y_j/(A_e a_j) on j relative to physical surface. Integrating the anchor weight 1-t over the cones gives total anchor mass v, since each cone has mean radial weight 1/(n+1). Zero-height cones have zero volume. Thus relative to U_j, after division by v, the far density is n y_j and the anchor mass is 1. Averaging over anchors proves:

* On a smaller facet j, the total dimensionless density is n m_j=c a_j, exactly saturated.
* On a largest facet, the density is n(h/k)m_L+G/k <= (n-c S+M)/k=c, because P=S+k.

Every split preserves the source point and reaches the true boundary. Therefore the constructed law has cap c, proving limsup <= Khi. No discretization, approximation, or first-moment-only premise is used for this upper bound. Letting K decrease to Khi proves the asserted bound. If k=1 instead, the prior capped-centroid criterion applies: q=(P-1)/n, and the complementary density has required centroid exactly d/D and cap 1/(1-q)=n/(e D), so a fixed bounded law of that centroid is feasible for all sufficiently small e. This proves the claimed exact affine regime.

For the **moment-only relaxation**, Klo is the exact coefficient. Fix K>Klo and again use c=C0+K e^r. Put all the deficit on the k largest facets, identical by top-coordinate permutations, with density c f_e relative to each U_i. Prescribe

    rho_e=[cP-(n+1)]/(c k),
    Z_e=(P-1)(c-C0)/(n c),
    v_e,j=[c(P-a_j)/n-1]/(c k).

Equation (3) gives sum v_e,j+Z_e=rho_e. Here rho_e/e->D/(n k), Z_e/e^r->K, and the normalized smaller centroid tends to b. Condition (6) holds because its right side equals Klo. Apply the lemma and subtract the resulting deficits from the capped reference c a_i U_i. This gives nonnegative facet densities bounded by the cap with exactly total mass n+1 and coordinate moments 1; each of the k largest-coordinate moments is correct by symmetry. It is not asserted to dominate uniform volume in convex order. Together with Section 3, this proves that the coefficient for the relaxation is exactly Klo. Hence any remaining factor in (1) is a genuinely martingale, not merely barycentric, issue.

## 6. Exact coefficient in the already solved two-class case

If d_j=d is constant, b is uniform and I(b)=1. Use A22's exact two-class simplex theorem (proof 85f7a1c2c8f4357606dcac036c55aeaa98cf8f14). In its notation the positive hinge is (z-w_e)_+, where z is the sum of the k largest-facet coordinates and w_e=1-h_* lies in (0,1). The optimal grouped density saturates the capped reference on z>=w_e and equals the source grouped law on z<w_e. Thus, for the measure normalized by v, the deficit is c eta-(n+1)Beta(k,p) on z<w_e and is zero elsewhere, with eta the sum of area-weighted facet z laws. We already know c->1 and total deficit tends to zero. This implies w_e->0: if w_e were bounded below, on a sufficiently small fixed interval near zero the largest-facet reference has density of order z^(h-1) while the volume law has density of order z^h, and the deficit would have positive mass bounded away from zero. Expanding the beta CDFs near zero therefore gives

    Mtot = c k B w_e^h (1+O(w_e)) - O(w_e^k)
          ~ k B w_e^h,
    integral z dF ~ k [h/(h+1)] B w_e^(h+1).

The smaller-facet contribution is O(w_e^k) in mass and O(w_e^(k+1)) in moment, including p=1. Since Mtot~e D/n by the established upper bound, w_e^h~e D/(n k B). Inserting the moment into (3) gives exactly (C-C0)/e^r->Klo. This is a consistency check and an explicit asymptotic corollary of the already solved two-class family, not a new original count.

## 7. Exact description and explicit special cases of I(b)

For interior b, minimize the finite-dimensional convex function

    Phi(u) = E[(u dot W)_+^(h+1)]/(h+1) - u dot b.

It is coercive. Along a divergent sequence write u=t v with t->infinity and unit v converging along a subsequence to v*. If some v*_j>0, the positive-power integral is bounded below away from zero by continuity and positivity on an open simplex region near that vertex; the t^(h+1) term dominates the linear term. Otherwise all v*_j<=0 and at least one is negative, so -v* dot b>0 by interiority and the linear term diverges while the integral is nonnegative. Hence a minimizer exists. Differentiating (the power h+1>=2 is continuously differentiable) gives E[W (u dot W)_+^h]=b. Its sum fixes mass 1. The density g_*=(u dot W)_+^h is bounded. For any feasible g, convexity of t^r on [0,infinity) gives

    g^r >= g_*^r + r (u dot W)_+ (g-g_*).

The last product is >= r (u dot W)(g-g_*) after including its factor r, because on {u dot W<=0} one has g_*=0 and g>=0. Integrating yields E[g^r]>=E[g_*^r], since moments agree. Strict convexity gives uniqueness of the density. Also E[g_*^r]=E[(u dot W)g_*]=u dot b. Jensen yields I>=1 with equality exactly for uniform b.

For a simple explicit feasible density choose t=p min_j b_j. If t<1 the vector a=(b-t u0)/(1-t) belongs to the closed simplex; the subsimplex (1-t)a+t Delta has centroid b and relative volume t^(p-1). Its uniform density gives I<=t^(-(p-1)/h). If t=1 use uniform. A bounded strictly positive feasible density g0 is obtained by mixing a sufficiently small positive amount of uniform with a subsimplex density of centroid (b-alpha u0)/(1-alpha), still interior. This justifies the approximation in Section 4.

For algebraic b the finite moment system is semialgebraic, using the classical simplex divided-difference formula (derived in A18's earlier affine-phase proof). For distinct u_i,

    E[(u dot W)_+^(h+1)] =
      (p-1)!(h+1)!/(p+h)! *
      sum_i (u_i)_+^(p+h)/prod_(j!=i)(u_i-u_j).

Repeated nodes are obtained by continuity; differentiating gives the moment equations. This is a finite algebraic decision and sample-point construction, not a polynomial-time complexity claim. The case p=1 has I=1.

For p=2, write b=min(b_1,b_2) in (0,1/2], and w uniform on [0,1] with the smaller desired mean b. If b<=1/(h+2), the optimizer is

    t0=(h+2)b,
    g(w)=(h+1)/t0 * (1-w/t0)_+^h,
    I=((h+1)/(h+2))^r b^(-1/h).

This follows directly by integrating mass and mean; the density has the required affine-power form and is optimal by the convexity proof above. If b>1/(h+2), write g(w)=(1-lambda w)^h/A_h(lambda) with

    A_j(lambda)=integral_0^1 (1-lambda w)^j dw,
    B_h(lambda)=integral_0^1 w (1-lambda w)^h dw.

There is a unique lambda in [0,1) with B_h(lambda)/A_h(lambda)=b; the ratio decreases continuously and strictly from 1/2 to 1/(h+2) (differentiate under the integral: its derivative for lambda<1 is the negative covariance of w with h w/(1-lambda w), strictly negative). Then I=A_(h+1)(lambda)/A_h(lambda)^r. All these integrals are explicit polynomials in lambda.

For the two-largest, two-smaller tetrahedral case n=3,k=2,h=1,p=2, B=2, D=d_1+d_2, these simplify to

    I=1+12(b-1/2)^2       if 1/3<=b<=1/2,
    I=4/(9b)              if 0<b<=1/3,
    Klo=D^2 I/144,   Khi=2 Klo.

The first expression follows by integrating the unique linear probability density with that mean, g(w)=4-6b+(12b-6)w. The formulas join at b=1/3. In the equal-small case b=1/2 the actual coefficient is Klo by Section 6. These explicit unequal-area bounds are for the tetrahedral nonaffine value, not just its phase.

## 8. Evidence and limits

The scalar identities in (2)-(3) and Section 5, plus the full-support two-coordinate integral, are kernel-checked in [SimplexPerturbationAgent18.lean](../sims/SimplexPerturbationAgent18.lean), local Lean 4.36.0-rc2, eight printed declarations with only propext, Classical.choice and Quot.sound. The analytic beta asymptotics, weak compactness, convex dual minimizer, exact filling and geometric transport are proved in this manuscript, not Lean-formalized. The upper construction requires no simulation or external optimization premise.

The starting points are the Director's anchor transport, A18's exact affine-phase paper and A22's two-class exact value; none is claimed new here. Standard Dirichlet grouping, bathtub minimization and finite-dimensional convex duality are used explicitly. Scoped priority for the new arbitrary unequal-smaller perturbation scale, coefficient bounds and exact moment-relaxation asymptotic remains to be independently established; no verified original count changes. The sharp coefficient for nonuniform b, global nonaffine value, and exact untagged attainment are still open in this companion.
