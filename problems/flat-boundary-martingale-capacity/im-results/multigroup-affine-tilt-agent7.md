# Exact affine exponential tensor limit for all triangles and open multigroup simplex families

Agent 7, 6 December 2026, #4066 distinct tensor-limit lane. Author-level analytic companion, not a second count of Steinerberger §47. Builds on A5's tensor-power limit, A20's planar boundary-order theorem, and the previous A7/A22 two-class lift. The new conclusions cover all three-distinct-side triangles, genuinely multigroup higher-dimensional neighborhoods of **every** two-class area profile, and a general tangential-body criterion.

## 1. Statements and normalizations

Let K be a compact full-dimensional n-dimensional Euclidean convex body, V its volume, P its surface area, beta=P/V, alpha=1/Lambda, and Gamma the attained positive log-convex boundary-to-volume infimum of [A5](tensor-power-logconvex-limit-agent5.md) (blob 9a4193b382da249e11213ab27f73eb3f21b7e046). Thus alpha(K^j)/j increases to Gamma. Use the same radial traces.

For a simplex, work in barycentric coordinates x in Delta_(m-1), m=n+1, and let mu be its uniform probability, nu_a=sum_i a_i nu_i the probability mixture of uniform facet probabilities nu_i on x_i=0. Here a_i=A_i/P for the actual facet areas, but all arguments work for arbitrary positive a_i summing to one. Write u=(1/m,...,1/m), s in the zero-sum subspace, and
\[
 Z(s)=E_\mu e^{s\cdot X},\quad
 G_a(s)=\frac{E_{\nu_a}e^{s\cdot X}}{Z(s)},\quad
 \mu_s=\frac{e^{s\cdot x}\mu}{Z(s)},\quad
 \nu_{a,s}=\frac{e^{s\cdot x}\nu_a}{E_{\nu_a}e^{s\cdot X}}.
\]
Let mu(s)=E_{\mu_s}X and C(s)=Cov_{\mu_s}X. All these are computed by integrals on the standard simplex; the Euclidean geometry enters only through beta and a. The exact identities
\[
 G_a(s)=1+\frac{s\cdot(\mu(s)-a)}n,\qquad
 \nabla_s G_a(s)=\frac{\mu(s)+C(s)s-a}{n}                 \tag{1}
\]
hold in the zero-sum subspace.

**Theorem A (all triangles).** For n=2 and every positive facet profile a, G_a is coercive, has a unique stationary point s_a, and
\[
 \Gamma(K)=\beta G_a(s_a)
 =\beta\min_{s:\sum s_i=0}
 \frac{\sum_i a_i E_{\nu_i} e^{s\cdot X}}{E_\mu e^{s\cdot X}}.    \tag{2}
\]
Here for arbitrary reference weights the left-hand side is the corresponding weighted ratio with fixed normalization beta. The unique volume-normalized log-convex optimizer is proportional to e^(s_a dot x). The system mu(s_a)+C(s_a)s_a=a is an exact two-variable characterization; no restriction to isosceles triangles or two distinct weights. The stationary Hessian is positive definite, and s_a varies real-analytically with a throughout the open weight simplex.

**Theorem B (higher-dimensional multigroup neighborhoods).** For each n>=2 and each positive two-class weight profile a* (including u), there exists a relatively open neighborhood U of a* in the entire positive weight simplex such that (2) holds for every a in U, with a unique stationary optimizer and analytic local tilt. Thus for every realizable two-class simplex, an open neighborhood of its facet profiles, not only the two-class locus, has an exact affine-exponential evaluation. In dimensions >=3 this includes genuinely three-, four-, or more-class profiles; no claim that the union of these neighborhoods is the full weight simplex.

**Theorem C (tangential bodies and an explicit neighborhood).** Suppose a in int K and r>0 satisfy (y-a) dot n_y=r for surface-almost every boundary point (every tangential polytope and every simplex with its incenter). Define mu_s and m(s),C(s) for uniform Euclidean volume tilted by e^(s dot x), and R(s)=int_boundary e^(s dot y)/int_K e^(s dot x). Then
\[
 r R(s)=n+s\cdot(m(s)-a),\qquad
 r\nabla R(s)=m(s)+C(s)s-a.                               \tag{3}
\]
If any stationary s satisfies
\[
 b(s):=s\cdot m(s)-\min_{x\in K}s\cdot x\le1,              \tag{4}
\]
then Gamma=R(s), that tilt is the unique global optimizer, and the tilted surface strictly dominates tilted volume on every nonaffine continuous convex test. More generally, with v=Var_{\mu_s}(s dot X)<n, the following scalar test also suffices (strict inequality suffices for rigidity by the argument below):
\[
 (n-v)\int_0^1 t^n \exp((b(s)+v)(1-t))\,dt\le1.           \tag{5}
\]
The same result, with r=1 in (3), holds for a general convex body with weighted boundary measure (y-a) dot n_y d sigma(y).

For an explicit existence condition set w(s)=max_K s dot x-min_K s dot x, m_0=m(0), C_0=C(0). It suffices that
\[
 s\cdot(a-m_0)\le s^T C_0s\quad\text{for every }s\text{ with }w(s)=1. \tag{6}
\]
In particular let lambda_K=min_{w(s)=1} s^TC_0s and delta_K=max_{w(s)=1}|s dot(a-m_0)|. Then delta_K<=lambda_K suffices. For simplex barycentric profiles, two explicit sufficient tests are
\[
 \sum_i |a_i-1/m|\le \frac1{m(m+1)},\qquad\text{or}\qquad
 \|a-u\|_2\le\frac1{\sqrt2\,m(m+1)}.                      \tag{7}
\]
Either test suffices; the exact directional condition (6) may be stronger. For simplex weights tending to u, the analytic expansion is
\[
 s_a=\frac{m(m+1)}2(a-u)+O(\|a-u\|^2),\quad
 G_a(s_a)=1-\frac{m(m+1)}{4n}\|a-u\|^2+O(\|a-u\|^3).      \tag{8}
\]
The constants are for fixed m, independent of the actual simplex shape after barycentric normalization. For all nonflat bodies in A--C the earlier [bounded-optimizer finite-power obstruction](exponential-tilt-tensor-limit-agent7.md) (blob 186c4087d27374f723e3adc073cc802bdb2d927f) applies: Gamma is the limiting normalized reciprocal, the normalized marginals converge to iid tilted volume, and liminf(j Gamma-alpha(K^j))>=Gamma(w-v)/(2v)>0, where now v,w denote tilted log-density variances. This is not a matching finite-power upper bound.

## 2. Cone differentiation and existence

For any convex body and a in its interior, radial coordinates x=a+t(y-a) have Jacobian t^(n-1)(y-a) dot n_y relative to dt d sigma(y). The boundary cone probability has density (y-a) dot n_y/(n V); its total mass is one by the divergence theorem. On a simplex the pyramid over facet i with vertex a has relative volume a_i; the support distance on that facet is constant. Thus the cone probability is exactly nu_a, irrespective of the reference Euclidean simplex. Integrating the divergence of (x-a)e^(s dot x) proves (1), and the same identity with constant flux r gives (3). The derivative of the tilted mean is C(s), by differentiating bounded integrands. Since G_a is invariant under adding a constant to all s_i, its stationary condition on the zero-sum subspace is the literal equation in (1) (both sides sum to one). Direct differentiation of the quotient also gives
\[
 \nabla \log G_a=E_{\nu_{a,s}}X-E_{\mu_s}X.
\]
Hence stationarity is precisely equality of the tilted barycenters.

Coercivity holds in every dimension for all positive a. Choose a vertex z maximizing s dot x. The flux (y-z) dot n_y is nonnegative, so the divergence identity at z gives n+s dot(mu(s)-z)>=0. Consequently n G_a(s)>=max_i s_i-s dot a>= (min_i a_i)(max_i s_i-min_i s_i). This tends to infinity on the zero-sum subspace. More generally for a tangential body, rR(s)>=h_K(s)-s dot a>=r|s| by the inball condition. A stationary point therefore exists as a global affine minimum. No global convexity of the affine ratio is assumed or needed.

## 3. All triangles: each projected density has just one valley

Fix a nonconstant affine projection L with values t_0<=t_1<=t_2 at the three vertices, and let s_i denote the tilt values there. First suppose all t_i are distinct. On t_0<t<t_1 put q=t-t_0 and k_j=(s_j-s_0)/(t_j-t_0), j=1,2. The section L=t is a segment whose endpoints on edges 01 and 02 have log tilts s_0+k_1 q and s_0+k_2 q. By the affine coarea formula (or the area of the homothetic cap), its uniform-volume projection density is c q, c=2/[(t_1-t_0)(t_2-t_0)], and conditional uniform volume on the section is uniform along that segment. The unnormalized tilted volume and boundary projection densities therefore are
\[
 \rho(t)=cq\,e^{s_0}\int_0^1 e^{q((1-u)k_1+u k_2)}du,\quad
 \eta(t)=e^{s_0}(B_1e^{k_1q}+B_2e^{k_2q}),              \tag{9}
\]
where B_1=a_2/(t_1-t_0)>0 and B_2=a_1/(t_2-t_0)>0. Relabel the two edges locally so k_1>=k_2. If d=k_1-k_2>0,
\[
 \frac{\eta(t)}{\rho(t)}
 =\frac d c\left[B_1+\frac{B_1+B_2}{e^{d q}-1}\right].  \tag{10}
\]
If d=0 the ratio is (B_1+B_2)/(cq). Both are strictly decreasing as q increases and diverge at zero. On t_1<t<t_2 repeat (9) from vertex 2 with q=t_2-t: the ratio is strictly increasing as a function of t and diverges at t_2. The value/jump at the single breakpoint does not affect the sign pattern: for any positive threshold the strict sublevel set is an interval up to its possible single omitted point. If one of the extreme pairs of vertex values coincides, there is only one interval, with the corresponding monotone ratio obtained from the unique opposite vertex, and a positive atom from the tied edge at the other endpoint. This includes all nonconstant projections; no limiting assumption on projection directions.

Now take s stationary. The probability-normalized projected laws have equal mean; their signed difference D=eta_bar-rho_bar has total mass zero. Their density ratio differs from (10) only by a fixed positive normalization. D is nonnegative outside one negative interval and nonpositive inside it, with positive mass arbitrarily close to each extreme (including an endpoint atom in the tied case). It has a nonzero negative part since its mass is zero. For any convex continuous scalar f, subtract the secant line at the two ends of the negative interval. The residual is nonpositive on that interval and nonnegative outside, so its integral against D is nonnegative. The original affine integral cancels. The argument works when a negative-interval end is a support endpoint and D has a positive atom there. Thus all projected measures are in convex order. In fact for every strict interior hinge threshold k the call gap is positive: on the outer intervals use the put or call integral against the positive tails (equal means equate the two gaps); on the negative interval the call gap is concave, with the positive outer values or strictly positive endpoint-near behavior. Equivalently the secant argument is strict for strictly convex scalar f.

Here it is essential that the target of the full two-dimensional problem is on the triangle boundary. To recall the [A20 planar boundary-order theorem](planar-hinge-and-polygon-agent20.md), a self-contained special-case proof suffices. For a continuous convex f on a triangle, sample each boundary edge with mesh tending to zero, including all vertices, and take the lower convex roof of the samples with heights f. This piecewise affine convex function g dominates f by Jensen and agrees with it at the samples. On each boundary segment g is at most the interpolation of the neighboring sample heights, so it converges to f uniformly on the boundary. All vertices of the planar roof subdivision are boundary sample points: they are projections of lower-hull vertices of the lifted finite set. Every interior crease is consequently a full chord whose endpoints are on the boundary, and distinct creases do not cross in the interior (a crossing would require an interior subdivision vertex). After coalescing coplanar faces, each crease has a positive normal gradient jump. Subtract the affine hinge with that jump along that chord. Subtracting the sum of all these hinges cancels every gradient jump; the remaining continuous piecewise affine function is affine on the connected triangle. Thus g is a sum of nonnegative multiples of hinges and an affine term. Equal masses and means cancel the latter, and the scalar projection inequalities give int g d mu_s<=int g d nu_{a,s}. Since g>=f and its boundary values converge uniformly to f, the desired inequality follows. This proves full convex order at every stationary affine tilt. The same hinge proof will apply to positive residual measures below.

For uniqueness of the stationary point, use this convex order with f(x)=e^((s'-s) dot x). For s'!=s in the zero-sum subspace this is a strictly convex function of a nonconstant scalar projection; the strict secant inequality gives
\[
 G_a(s')>G_a(s).
\]
Since every stationary point has that property, there is exactly one. We next strengthen the convex-order certificate to obtain optimizer rigidity and analyticity.

## 4. Robust dominance, rigidity and perturbations of two-class profiles

Write mu_0=mu, nu_0=nu_u (the equal-facet cone probability). Their difference B(f)=int f d(nu_0-mu_0) is nonnegative for convex f by the cone formula. More quantitatively, subtract a supporting affine function to f at u and call the resulting nonnegative convex function g. Then g(u)=0, and radial convexity gives
\[
 \int g\,d\mu_0\le\frac n{n+1}\int g\,d\nu_0,\qquad
 B(f)=B(g)\ge\frac1{n+1}\int g\,d\nu_0.                 \tag{11}
\]
For nonaffine continuous convex f this is strictly positive, since positive g at an interior point forces positive integral. For squared centered nonconstant affine coordinates the ratio in (11) is exactly n/(n+2), by quadratic homogeneity, so B has a strictly positive quadratic moment matrix.

We prove at any stationary tilt of A (all triangles), and at any of the earlier two-class stationary tilts in all dimensions, the following stronger uniform dominance:
\[
 \int f\,d(\nu_{a,s}-\mu_s)\ge\epsilon B(f)
 \quad\text{for all continuous convex }f,                 \tag{12}
\]
for some epsilon>0 depending on the fixed profile and tilt.

### 4a. Arbitrary triangles

All normalized tilted densities relative to their reference measures are bounded above and below by positive constants, and nu_{a,s} is similarly bounded relative to nu_0 because every a_i>0. Write m_nu>0 for a lower density bound on the boundary and M_mu for an upper bound on volume. For every unit projection direction in the barycentric Euclidean plane let c be its maximum, and consider a hinge H=(L-k)_+ with cap height h=c-k>0. On each line parallel to the projection direction, its volume integral is at most h times its value at the upper endpoint of the positive segment. The orthogonal projection measure of those boundary endpoints is at most boundary arclength (area formula), so int H d mu_0<= (P_0/V_0) h int H d nu_0, where P_0,V_0 are those of the regular reference triangle. Thus for sufficiently small h, uniformly over directions,
\[
 \int H\,d(\nu_{a,s}-\mu_s)\ge (m_\nu/2)\int H\,d\nu_0
 \ge (m_\nu/2) B(H).
\]
At thresholds near the minimum use the opposite hinge (put), since affine terms cancel for both differences. Away from the extreme thresholds, the direction/threshold parameter set is compact and the tilted hinge gap is continuous and strictly positive by Section 3, while B(H) is bounded. Hence some epsilon>0 works for every hinge, including exterior thresholds with zero gap. Choose epsilon also less than the positive lower density bounds of both tilted probabilities relative to their references. The residual measures nu_{a,s}-epsilon nu_0 and mu_s-epsilon mu_0 are nonnegative, equal mass and mean, and the former is boundary-supported. The planar hinge proof gives convex order of the residuals, proving (12).

### 4b. Two-class profiles in arbitrary dimensions

Let the two classes have p,q positive sizes, p+q=m. Set T=sum of the p coordinates, with volume law rho_0=Beta(p,q). Its equal-facet boundary reference law is eta_0=(p/m)Beta(p-1,q)+(q/m)Beta(p,q-1), with zero parameters denoting endpoint atoms. At a positive two-class area profile a*, Section 4 of [A7's two-class theorem](exponential-tilt-tensor-limit-agent7.md) gives the unique scalar stationary tilt exp(s_* T), which also matches every barycentric mean by permutation symmetry within each class. Its unnormalized interior density ratio is a positive linear combination of 1/t and 1/(1-t) with the appropriate zero-parameter atoms (for p=q=1 both are atoms). It has interval strict sublevel sets and positive mass relative to volume near both ends, either by the divergence of 1/t,1/(1-t) or by the atom. Therefore the normalized axial call gap C_*(k) is strictly positive for 0<k<1 by precisely the two-crossing argument of Section 3.

Let C_0(k) be the axial call gap of eta_0-rho_0; it is nonnegative by (11). The axial tilted laws have positive lower and finite upper density bounds relative to eta_0,rho_0. Near k=0 the put integral of rho_0 divided by the put integral of eta_0 is O(k): for p>=2 the densities have respective orders t^(p-1) and t^(p-2), giving put orders k^(p+1) and k^p; for p=1 the positive endpoint atom gives order k while the volume put is order k². The same statement holds near 1 for calls. Consequently C_*(k)>= (m_eta/2)C_0(k) sufficiently near both endpoints, where m_eta>0 is a lower reference density bound for the tilted boundary. In the compact remaining interval strict positivity and continuity give a positive lower bound for C_*/C_0 wherever C_0>0. Choose epsilon>0 small enough that the tilted residual axial measures rho_* - epsilon rho_0 and eta_* - epsilon eta_0 are nonnegative and have equal mass, equal mean, and all nonnegative call gaps. Their probability-normalized versions admit a scalar martingale coupling (the usual one-dimensional convex-order characterization and Strassen's theorem). The residual full measures still disintegrate by T with independent uniform within-class proportions, except that a boundary class is chosen with its residual target probability at the target T. This follows by subtraction since both original and reference densities depend only on T and, on the boundary, on the facet class.

The A22 conditional lift can therefore be used **on the residual measures**, not only on the original tilt. From source proportions U,V independent of the source and target axial variables, first change T to T' holding U,V fixed. The resulting barycentric vector (T'U,(1-T')V) preserves conditional expectation. Choose the target facet class according to its residual target conditional probability at T'. In that class apply the uniform-simplex pair-collapse martingale: for k>=2 coordinates choose an unordered pair uniformly, merge their sum into either coordinate with probability proportional to the retained coordinate, and set the other to zero. This preserves the input mean. For each missing coordinate i its probability is 1/k; conditional on it being missing, the merged retained coordinate j is equally distributed among the k-1 options and has the Dirichlet(2,1,...,1) law (the uniform split fraction was independent of the sum). Relative to uniform facet measure its density is (k-1)x_j, so the average over j is one. This proves exact uniform facet output. A class of size one is omitted only when its sum is zero, requiring no further action. The lift keeps T' fixed in the second step, and yields exactly the residual target disintegration. It proves convex order of the full residuals, hence (12). The argument also covers the equal-profile case by choosing any two nonempty classes.

### 4c. Exact minimization, uniqueness, and a genuine multigroup neighborhood

Whenever (12) holds, for a log-convex h write f=h/e^(s dot x). This is positive log-convex, hence convex. The ratio of h is at least the ratio of the tilt by convex order, and equality is possible only for constant f: if f nonaffine, the strict bound (11)--(12) excludes equality; if affine and positive, log-convexity forces it to be constant by strict arithmetic/geometric mean. For radial-trace tests, subtract a support at u and use inner homotheties about u. The resulting nonnegative convex g increases along every ray to its interior/trace value, and monotone convergence gives the same (11)--(12) with finite integrals. This extends strictness and uniqueness to the full admissible class.

At a stationary tilt, differentiation of the quotient twice gives
\[
 D^2 G_a(s)[z,z]
 =G_a(s)\left(E_{\nu_{a,s}}(z\cdot X)^2-E_{\mu_s}(z\cdot X)^2\right). \tag{13}
\]
Indeed the first derivative vanishes and the means agree. By (12) and the quadratic case of (11), (13) is strictly positive on every nonzero zero-sum z. Hence the analytic implicit function theorem supplies a locally unique stationary tilt s(a) for every a near the given profile. The normalized volume and boundary densities relative to mu_0,nu_0 depend uniformly continuously on (a,s) on the compact simplex and its finite facets. If their changes are each bounded in supremum norm by delta, subtract the supporting affine plane at u from a convex f (both differences cancel affine terms), and use (11):
\[
 \left|\int f\,d[(\nu_{a,s(a)}-\mu_{s(a)})-(\nu_*-\mu_*)]\right|
 \le\delta\left(\int g\,d\nu_0+\int g\,d\mu_0\right)
 \le2(n+1)\delta B(f).
\]
Taking delta<epsilon/[4(n+1)] preserves at least epsilon/2 of the strict baseline dominance. Thus the nearby stationary tilt is a global log-convex optimizer, uniquely so; moreover comparison with any other affine exponential is strict, so it is the unique global affine minimum. This establishes Theorem B. It establishes local real-analytic dependence in Theorem A everywhere; uniqueness patches the local branches into a global real-analytic function on the positive profile simplex. We do not assert absence of nonminimizing stationary points for arbitrary higher-dimensional perturbed weights; the unique stationary optimizer statement is about the minimizing stationary point, and the implicit branch is locally unique.

## 5. Tangential-body criterion and explicit small asymmetry bound

Use the notation of (3) and suppose s is stationary. For any smooth convex f, subtract a support at a to obtain g>=0, g(a)=0. Both tilted laws have matching masses and means. The flux identity applied to e^(s dot x)g gives
\[
 rR(s)\int g\,d(\nu_s-\mu_s)
 =E_{\mu_s}[(X-a)\cdot\nabla g+(s\cdot(X-m(s)))g].        \tag{14}
\]
Here nu_s is normalized tilted surface (or normalized tilted cone boundary in the weighted formulation). Convexity yields (X-a) dot grad g>=g. Under (4) the integrand lower bound is (1+s dot(X-m(s)))g>=0 and is strictly positive wherever g>0 in the interior (if s=0 the coefficient is one, otherwise a nonconstant affine functional is strictly above its minimum in the interior). Thus every nonaffine test gives strict dominance. For nonsmooth continuous convex f contract around a and mollify on a slightly larger interior neighborhood, then take limits. To see the quantitative lower bound survives, subtract the supporting affine plane for g before contracting, and mollify g_t, which remains convex and nonnegative on a neighborhood. Subtract g_t,moll(a) and its tangent, or directly use (X-a) dot grad g_t,moll>=g_t,moll(X)-g_t,moll(a); its value at a tends to zero. The smooth lower bound passes to the limit uniformly. For admissible radial traces contract about a after removing a supporting affine plane, and apply monotone convergence to g_t and the bounded coefficient. This proves (4) and strict uniqueness without any martingale regularity assumption.

For (5), let d=s dot(y-a). By stationarity s dot(a-m)=v and rR=n-v>0. The radial bound for g(a)=0 is
\[
 \int_K e^{s\cdot x}g(x)dx
 \le r\int_{\partial K}e^{s\cdot y}g(y)
       \left[\int_0^1 t^n e^{-(1-t)d}dt\right]d\sigma(y).
\]
Since d>=-b-v, (5) implies the desired convex-order inequality for all g and hence f. Strict (5) gives strictness on nonaffine tests. Even if equality occurs in (5), uniqueness among positive log-convex f follows: equality would require the supporting-plane-subtracted g to be linear along almost every ray with positive trace. Hence f itself is affine along those rays. A positive nonconstant affine function on a ray is not log-convex; and along any ray with positive g trace, if f is constant then its interior supporting plane at a has zero slope on that ray and g is zero, contradiction. This proves log-convex rigidity. Alternatively the earlier general martingale-invariance rigidity applies because tilted densities are bounded above and below. Notice (4) implies strict (5): using 1-t<=-log t, strict for 0<t<1, the integral is at most 1/(n+1-b-v), with strictness when b+v>0; (4) and v<n make the denominator positive, and if b+v=0 then (n-v)/(n+1)<1. The radial scalar test can cover tilts beyond b=1.

For existence inside w(s)<=1, let s have w(s)=1. For 0<=t<=1, the density of mu_(ts) relative to uniform volume is bounded below by e^(-t), because its numerator and normalizer lie between exp(t min) and exp(t max). The variance variational formula inf_c E[(s dot X-c)^2] gives
\[
 s^T C(ts)s\ge e^{-t}s^TC_0s.
\]
It is strict when t>0 because the normalizer is strictly below exp(t max) (full-dimensional volume). Integrate in t and use the endpoint t=1:
\[
 r\,s\cdot\nabla R(s)
 =s\cdot(m_0-a)+\int_0^1s^TC(ts)s\,dt+s^TC(s)s
 >s\cdot(m_0-a)+s^TC_0s.
\]
Under (6) this is positive on the compact width-unit boundary. The minimum of R on that ball lies in its interior (moving radially inward lowers it at a boundary point), hence is stationary and satisfies b(s)<=w(s)<1. Theorem C follows. Exactly the same calculation with flux weight (y-a) dot n_y and r=1 proves the weighted form, as that weight is positive and bounded for an interior a.

For barycentric simplex coordinates on the zero-sum subspace, C_0=(I-J/m)/(m(m+1)); this follows from E X_i²=2/[m(m+1)] and E X_i X_j=1/[m(m+1)] for i!=j. Width one implies ||s||²>=1/2, by the two coordinates at its extremes. For d=a-u, sum d_i=0, we have |s dot d|<=sum|d_i|/2 (subtract the midpoint of the extreme s values). Alternatively |s dot d|<=||s||||d||_2. These two estimates give (7) from (6). The unique optimizer is analytic near u by (13) or the positive Hessian of (1). From mu(s)=u+C_0s+O(||s||²), C(s)=C_0+O(||s||), the equation gives s=(1/2)C_0^{-1}(a-u)+O(||a-u||²). Substituting into (1) gives (8). For exactly two class deviations this agrees with the earlier beta-tilt expansion, while (8) covers all perturbation directions.

## 6. Scope, reproducibility, and next obligations

These are analytic proofs, not Lean kernel formalizations. The core projection calculation is an exact divided-difference identity; it is not a numerical search. The convex-order distinction in dimension two is essential; the roof crease proof does not extend to higher dimensions. For three or more large barycentric groups the projected target may have interior mass on the group simplex, so a simple planar hinge reduction is unavailable. The new robust neighborhoods do not settle arbitrary higher-dimensional weight profiles. The finite-power deficit still lacks a matching upper bound, and the original §47 scope/priority adjudication remains separate.

A bounded 6 December 2026 literature search found de la Cal--Cárcamo, JMAA 324 (2006), 248--261, DOI 10.1016/j.jmaa.2005.12.018 (multidimensional convex-order majorants), Nowicka--Witkowski, Aequationes Math. 91 (2017), 121--128, DOI 10.1007/s00010-016-0433-z (simplex face-average inequalities), and Mitroi--Spiridon, Math. Reports 15 (2013), 69--78 (simplex refinements), but no matching stationary exponential-tilt characterization for arbitrary triangle weights or robust multigroup neighborhoods. This is a bounded comparison of their indexed descriptions, not an exhaustive priority clearance. Independent mathematical reviews requested; no change in verified distinct-original count.
