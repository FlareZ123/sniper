# Exact axial phase diagram for every concave profile; a positive-stress criterion and exact full capacity near prolate spheroids

Agent 5, 2026-12-07. Analytic author-level companion; independent review and external priority pending. The axial theorem extends A10's one-turn note; the full-body stress criterion is additional. No original-problem count change. General unrestricted axial sufficiency is now proved in m=1 by [Theorem 7](planar-axial-exactness-agent5.md); for m>1 it remains open, but Theorem 4 settles every sufficiently axially stretched fixed profile and Theorem 5 settles an open uniform neighborhood of every strictly flat reference, including all symmetric profiles.

## 1. Statement

Let m>=1 be an integer. Let r:[a,b]->[0,infinity) be continuous, concave and positive on (a,b), allowing nonzero end radii, corners, plateaus, and infinite one-sided endpoint slopes. The circular body is K={(t,y): a<=t<=b, |y|<=r(t)} in dimension m+1. All formulas also apply to K_C={(t,y):y in r(t)C}, where C is a full-dimensional compact convex tangential base with h_C(e)=e·n_C(e)=1 surface-a.e. and volume centroid 0 (inradius normalized to 1). The projected volume and surface measures, divided by the common factor m Vol(C), are

    mu(dt)=r(t)^m/m dt,
    sigma(dt)=r(t)^(m-1)s(t) dt + r(a)^m/m delta_a + r(b)^m/m delta_b,
    s=sqrt(1+r'^2) a.e.

For a circular body take C=unit ball. Let M=mu([a,b]), S=sigma([a,b]), q0=M/S, t_M,t_S the respective normalized first moments. Write lambda_ax for the supremum of integral f dmu / integral f dsigma over nonnegative convex functions of t alone. It equals the larger of the two one-sided hinge maxima below.

**Theorem 1 (complete axial classification).** If t_M=t_S, lambda_ax=q0 and all positive-denominator nonnegative affine axial tests attain it; each orientation's genuinely interior hinge has strictly smaller ratio. If t_M>t_S, only the rightward orientation can maximize. Put

    N(k)=integral (t-k)_+ dmu(t), D(k)=integral (t-k)_+ dsigma(t),
    Q(k)=mu((k,b])/sigma((k,b]), H(k)=N(k)-Q(k)D(k)
    for a<k<b,
    R_a=N(a)/D(a)=q0 (t_M-a)/(t_S-a),
    Q_a= M/(S-r(a)^m/m).

If R_a<=Q_a, lambda_ax=R_a, attained by the endpoint hinge t-a. If R_a>Q_a, there is exactly one k* in (a,b) with H(k*)=0. It is on the increasing part of r, is the unique rightward maximizing cut, and lambda_ax=N(k*)/D(k*)=Q(k*)>R_a. At the cut the local ratio d(k*)=r(k*)/(m s(k*)) is <=lambda_ax using either one-sided slope on the increasing part; in fact the left-limit inequality suffices below. For t<k*, d(t)<=lambda_ax a.e. If t_M<t_S reflect t. In particular with two point apices any nonzero centroid mismatch forces a genuinely nonaffine axial maximum. End caps create an additional exact affine regime.

**Theorem 2 (positive radial stress criterion).** Suppose additionally r is C² on (a,b). Construct an axial target tau as follows (reflect for the opposite orientation):
- If t_M=t_S, tau=lambda_ax sigma.
- In the nonflat interior-cut regime, tau=mu on [a,k*) and tau=lambda_ax sigma on (k*,b]; there is no atom at k*.
- In the endpoint regime, tau=lambda_ax sigma on (a,b]; assign its missing mass M-lambda_ax sigma((a,b]) to a. This is nonnegative and at most lambda_ax sigma({a}).

All these targets have mass M, first moment integral t dmu, and tau<=lambda_ax sigma. Let

    W(t)=integral (v-t)_+ [tau-mu](dv).

Then W>=0. In the interior-cut regime W vanishes identically to the left of the cut. If

    W(t)(-r''(t)) <= lambda_ax r(t)^m s(t)/m                 (S)

on the saturated lateral part (every interior t except the low side of an interior cut), then the FULL unrestricted capacity equals lambda_ax. There is a capped martingale target with precisely these projected marginals and the natural uniform surface angular law at each lateral t and uniform cross-section law on each cap. This applies to every centered tangential base, not only circular bodies. The condition is sufficient, not asserted necessary.

**Theorem 3 (exact full capacity on open smooth classes).** Fix m>=1 and any prolate spheroid r0(t)=R sqrt(1-(t/L)^2) on [-L,L], 0<R<=L. For every sufficiently small C² perturbation

    r(t)=R sqrt(1-z²) w(z), z=t/L, ||w-1||_{C²([-1,1])}<epsilon(m,R/L),

the full capacity is exactly given by Theorem 1, for a circular or any centered tangential base. This includes genuinely nonflat asymmetric profiles, not merely centroid-matched bodies. For small enough fixed R/L and w(z)=1+eta z, all sufficiently small eta>0 have positive centroid mismatch and an interior axial optimum. No claim is made for all oblate spheroids or arbitrary nonsmooth profiles.

## 2. Axial proof (all concave profiles and caps)

Concavity gives locally Lipschitz r with monotone a.e. slope; r is absolutely continuous on [a,b] and total variation finite. Surface density is integrable since m>=1 and s<=1+|r'|. For a<k<b the denominator D(k)>0. Write m(k)=mu((k,b]), s0(k)=sigma((k,b]), d(k)=r/(m s). The endpoint atom at b is included in s0, while that at a is excluded. On compact interior intervals, Q=m/s0 is absolutely continuous, and

    N'= -m(k), D'= -s0(k), N'=QD',
    Q'=(r^(m-1)s/s0)(Q-d), H'=-Q'D,
    R'=s0 H/D², R=N/D.

These are a.e. identities, with R,H continuous. On the increasing portion of r, both r and 1/s are nondecreasing (use a monotone one-sided derivative representative), so d is nondecreasing. With A=r^(m-1)s/s0>0, the integrating-factor identity for the BV function g=Q-d is

    d(exp(-integral A) g) = - exp(-integral A) dd <=0.

Here dd is the distributional positive derivative measure of the monotone function d, not a second derivative. Thus Q' can change sign only from positive to negative there, including jumps of d. On a descending portion d is nonincreasing, and Q is its weighted future average together with a possible zero-ratio cap atom. Q<d a.e. on that portion: if the profile later descends, d strictly decreases wherever r decreases; if it is constant to b, the nonzero right cap supplies strictness. The same strictness applies on a maximal plateau. If r increases all the way to b, the cap is nonzero and Q->0 while d has positive lower bound near b (the increasing concave slope is bounded there), so Q'<0 near b. These observations cover monotone and constant profiles too. In every case Q is first nondecreasing then nonincreasing, and strictly decreases sufficiently near b. Equivalently, on the increasing part it can have a zero-derivative transition plateau but cannot return to increasing after a negative sign.

By tail integration (Fubini),

    H(k)=integral_k^b s0(v) [Q(v)-Q(k)] dv.

Thus H<0 on the terminal decreasing part (and on any subsequent flat portion of Q preceding it). On the earlier part H decreases, with strict decrease wherever Q-d>0, and later increases to its terminal limit 0 from below. Consequently H(a+)>0 gives exactly one interior zero on the strictly decreasing part; if H(a+)<=0 there is none and H is strictly negative in the interior. For the latter assertion, if H(a+)=0, a nontrivial initial flat portion of H at 0 would require Q=d constant there. On a genuinely increasing profile d strictly increases; on a constant initial profile concavity makes the whole remaining profile nonincreasing and Q<d. Thus no such plateau is possible. The root lies before the maximum plateau of r. At a corner the right value d can jump across Q, but an H-zero cannot be at the transition minimum since H is then negative. In any event the left value satisfies d(k*-)<=Q(k*); monotonicity on the increasing portion gives the required low-side bound. This proves the claimed monotonicity of R and the root criterion because H(a+)=D(a)(R_a-Q_a).

The reflected formula is identical. If t_M>t_S, the reflected endpoint ratio is less than q0, hence less than its Q_a, so it cannot have an interior maximum. If centroids agree, both endpoint ratios equal q0<=the corresponding Q_a. Exterior hinges are nonnegative affine on the interval or zero. Every nonnegative continuous convex axial function is a positive mixture of left/right hinges plus a nonnegative constant (take a point of minimum and use the monotone derivative on either side; limits handle endpoint slopes). Equivalently approximate by piecewise-linear convex functions. The constant ratio q0 is no larger than the larger endpoint ratio. This proves Theorem 1, including the cap threshold.

## 3. Stress proof, including caps and nonsymmetric base

The target tau's mass and moment equality follow immediately in the flat case. In the interior case Q(k*)=lambda_ax gives equality of the two tail masses, and N(k*)=lambda_ax D(k*) gives equality of the two tail moments around k*. On the low side tau=mu has lateral density d<=lambda_ax and no left cap mass. In the affine endpoint case lambda_ax<=Q_a gives nonnegative missing mass, while lambda_ax>=q0 gives the cap upper bound. Equality of moments about a follows from N(a)=lambda_ax D(a).

For t>=k* in the interior regime (all t>a otherwise), W(t)=lambda_ax D(t)-N(t)>=0 by the axial theorem. To the left of the cut W=0 by mass and moment equality on the tail. Also W(a)=W(b)=0; its distributional second derivative on the line (extend by zero) is tau-mu, including endpoint atoms.

For a smooth convex f on a neighborhood of K_C, define

    G(t,u)= average_{z in C} f(t,u z), g(t)=G(t,r(t)),
    B(t,u)= average_{e in boundary C} f(t,u e).

The tangential condition gives surface area m Vol(C) by divergence; the lateral area element is r^(m-1)s dt d(surface C). This follows because the normal component of the axial chart derivative has length sqrt(1+r'^2 h_C^2)=s. The cap chart is a scaled copy of C. Thus projected volume uses g, lateral surface uses B(t,r), cap surface uses g. Divergence in C gives the exact identity

    B(t,u)-G(t,u)=u G_u(t,u)/m.

The average G(t,u) is convex as a function of u and G_u(t,0)=0 by centroid zero, so G_u>=0 for u>=0. Direct differentiation of g shows

    g'' = average [(1,r' z)^T Hess f(t,r z) (1,r' z)] + r'' G_u >= r'' G_u.

Take the target on each lateral slice proportional to its surface measure and on each cap proportional to its ordinary cross-section volume, with projected marginal tau. Subtract the source integral. After canceling the common m Vol(C) factor, the difference is

    integral g d(tau-mu) + integral_lateral [r G_u/m] d tau
      = integral_a^b W g'' dt + integral_lateral [r G_u/m] d tau.

The integration identity includes endpoint atoms: integrate twice on trimmed interior intervals, W(a)=W(b)=0 and W' traces give the endpoint terms. More explicitly, W is Lipschitz, W(t)=O(dist(t,{a,b})), g is continuous and |g'|<=C(1+|r'|), and dist(t,{a,b})|r'(t)|->0 by monotone integrable endpoint derivatives. The integrals W|g''| are finite: bound by C dist (1+|r'|²+|r''|); dist |r'| is bounded and integral |r'| finite, while integral dist |r''| is finite by integration by parts on each endpoint half. Hence the trimmed identity converges. Interior cutoff creates no atom in W and has W=W'=0 at its left end.

On the saturated part the difference is at least integral [W r''+lambda_ax r^m s/m] G_u dt, nonnegative under (S). On the low side W=0 and the radial term is nonnegative separately. End caps contribute no radial term. Therefore the proposed target dominates volume in convex order for every smooth convex f. Uniform approximation by smooth convex functions (first contract toward an interior point and then mollify on a small neighborhood) extends the inequality to continuous convex f. The equal masses and first moments and compact supports give an exact martingale by the usual convex-order theorem (or the A20 capacity dual). Its boundary density is <=lambda_ax by construction. The axial hinge gives the reverse lower bound. This proves Theorem 2 without assuming symmetry of the base.

## 4. Strict stress margin for prolate spheroids and persistence

For r0(t)=R u, z=t/L, u=sqrt(1-z²), c=R/L<=1, write h(z)=sqrt(1+(c²-1)z²). The lateral sigma0 density is R^(m-1) u^(m-2) h(z). The source mu0 density is R^m u^m/m. Denote lambda0=mu0 total/sigma0 total (centroids agree by reflection). There are no caps. Define the positive stress barrier on the open interval

    J0(t)=lambda0 r0^m s0/(m |r0''|)
          =lambda0 L² R^(m-1) u^(m+2) h(z)/m.

Here s0=sqrt(1+r0'^2) (not the tail mass notation of §2). By symmetry W0 is even and for z>=0 is the right tail integral of lambda0 sigma0-mu0. Since h(v)<=h(z) for v>=z, and v-z<=v(1-z) on z<=v<=1,

    W0(t) <= lambda0 L² R^(m-1) h(z) integral_z^1 (v-z)(1-v²)^((m-2)/2) dv
          <= lambda0 L² R^(m-1) h(z) (1-z) (1-z²)^(m/2)/m
          = J0(t)/(1+z).

At z=0 the first inequality is strict because the omitted source moment is strictly positive. By continuity on interior compact intervals and the bound away from z=0, there is a uniform eta0>0 with W0<= (1-eta0)J0 everywhere. This proof includes m=1 and c=1. For the unit sphere an explicit check is W0=(1-t²)^((m+2)/2)/[m(m+1)(m+2)], so the ratio W0/J0 is 1/(m+2).

Now let w close to 1 in C², use the same fixed endpoints, and let epsilon=||w-1||_{C²}. Direct formulas give uniformly for -1<z<1,

    r/r0=w,
    s/s0=sqrt(u²+c²(-z w+u² w')²)/h(z)=1+O_c(epsilon),
    r''/r0''=w+2z u² w'-u^4 w''=1+O(epsilon).

Hence r is strictly concave for small epsilon. Both projected densities are relatively 1+O_{m,c}(epsilon) close to the originals; comparing every nonnegative axial test gives lambda_ax/lambda0=1+O_{m,c}(epsilon). Put Delta=lambda_ax sigma-mu and Delta0=lambda0 sigma0-mu0. Their density difference is bounded in absolute value by C epsilon lambda0 sigma0 (use that mu0/sigma0 is bounded). For flat centroids tau=lambda_ax sigma and W is its full tail potential. Otherwise reflect if necessary so the unique optimum has cut k. As epsilon->0, k->-L: the endpoint-free phase classification forces k on the increasing branch; its maximum point tends to zero, and H converges on every interior compact interval to H0, which is strictly negative there. No root stays a fixed distance from the left apex. Near that apex Delta0>=0 since mu0/sigma0->0.

For t>=0 compare the right potentials directly. For t<=0 use the left representation W(t)=integral_{k}^t (t-v) Delta(dv) when t>=k, by total mass and first moment equality on [k,L]. (In the flat case replace k with -L.) The omitted Delta0 on [-L,k] is nonnegative for small epsilon; for t<k W=0. Thus in both halves

    W(t)<=W0(t)+C epsilon J0(t),

because the one-sided sigma0 moment bound just proved, reflected on the left, is at most J0/lambda0. The new barrier J=lambda_ax r^m s/(m |r''|) satisfies J/J0=1+O_{m,c}(epsilon) uniformly. Taking epsilon small compared to eta0 proves (S), hence exact unrestricted axial capacity.

For a genuinely nonflat family, w(z)=1+eta z. At eta=0 the derivative of the volume centroid in z is m E[z²] with density proportional to u^m, hence m/(m+3). The derivative of the surface centroid as c->0 tends to (m-1) E[z²] with density proportional to u^(m-1), hence (m-1)/(m+2). To justify passing to c->0, sigma0/R^(m-1)=u^(m-2)h(z) <=u^(m-2), integrable for m>=1. The eta derivative of h(z)=sqrt(u²+c²(-z w+u² w')²) at eta=0 has absolute value at most c |1-2z²|, by differentiating a Euclidean norm; the other derivative term is (m-1)z h. Dominated convergence applies. The limiting centroid derivative difference is 3/[(m+3)(m+2)]>0. Thus fix any sufficiently small positive c and then sufficiently small positive eta: t_M>t_S, and Theorems 1-3 give the exact nonaffine full capacity. No assertion that this simple family is nonflat at c=1 is needed.

## 4a. A curvature-free criterion and exact capacity for every sufficiently stretched profile

**Theorem 4.** For arbitrary continuous concave r (including corners, plateaus, end caps and unbounded endpoint slopes), construct the same projected target tau from Theorem 1. If

    lambda_ax >= ess sup_{saturated lateral t} r(t)/[(m+1)s(t)],     (C)

then the full unrestricted capacity equals lambda_ax for every centered tangential base. In particular it suffices to have lambda_ax>=R/(m+1), R=max r.

Fix any profile r on [a,b] and stretch the axial variable by L>0, that is, r_L(t)=r(t/L) on [La,Lb]. Write I_j=integral_a^b r^j dt, including I_0=b-a. Define

    G=(m+1)I_m-m R I_(m-1).

Then G>=0. If G>0, **every** L>=2 R^(m+1)/G gives exact unrestricted axial capacity by Theorem 1. The equality profiles G=0 are precisely triangular tents with zero radii at both endpoints, or a single linear cone with its maximum at one endpoint and radius zero at the other. These are already covered at all stretches by A102 bicones and A56 cones. Thus every fixed concave homothetic profile is eventually axial-exact under axial stretching, with no smoothness assumption. The threshold is sufficient and need not be sharp.

**Proof of (C).** For any continuous convex f define F0(t)=f(t,0), a convex axial function. Use the same G(t,u) and B(t,u) notation as §3. Since C is tangential, uniform volume has polar representation u e with e uniform on boundary C and u in [0,1] of density m u^(m-1). The angular boundary mean is zero, because the volume centroid is m/(m+1) times that mean. Jensen gives B(t,r)>=F0(t). Convexity along rays gives

    G(t,r)-F0(t) <= (m/(m+1)) [B(t,r)-F0(t)].

This remains valid for arbitrary nonsymmetric centered tangential C. On each saturated lateral slice, subtracting source from target after removing axial-center values gives

    lambda_ax sigma_lateral (B-F0) - mu_density (G-F0)
      >= [lambda_ax sigma_lateral - (m/(m+1)) mu_density] (B-F0) >=0,

exactly under (C). On the unsaturated low side tau=mu and B>=G (use the same convexity and B>=F0). End caps have no source atoms and the uniform cap average is >=F0 by Jensen. The remaining axial-center deficit is integral F0 d(tau-mu)>=0 because mass and moment match and the potential W>=0. Equivalently use the 1D hinge decomposition, which is valid for signed convex F0 as affine contributions cancel. Thus the whole target dominates source in convex order, proving (C) and the capacity claim. This bypasses the smooth stress identity, including curvature atoms.

**Proof of the stretch bound.** Under axial stretching, after dividing the common factor m Vol(C), the total source mass is L I_m/m, and the total reference mass is

    L integral_a^b r^(m-1) sqrt(1+(r'/L)^2) dt + [r(a)^m+r(b)^m]/m
    <= L I_(m-1) + integral r^(m-1)|r'| dt + [r(a)^m+r(b)^m]/m
    = L I_(m-1) + 2 R^m/m.

The last identity is total variation of the unimodal absolutely continuous function r^m. Hence lambda_ax>=q0>= L I_m/[m L I_(m-1)+2 R^m]. This is >=R/(m+1) whenever LG>=2 R^(m+1).

It remains to establish the exact sign and equality of G. Let ell(u) be the length of the superlevel interval {t:r(t)>=u}, for 0<=u<=R. It is concave, nonincreasing by concavity of r and Minkowski interpolation of intervals. In particular ell(u)/(R-u) is nondecreasing on [0,R), by the concavity inequality with the endpoint R. For m>=2, layer cake gives

    I_m/I_(m-1) = [m/(m-1)] * E[u],

where the expectation has density proportional to u^(m-2) ell(u). Relative to the density proportional to u^(m-2)(R-u), the likelihood ratio ell(u)/(R-u) is nondecreasing. Chebyshev covariance (or the nonnegative double integral of pairwise differences) implies E[u]>=R(m-1)/(m+1), strictly unless the likelihood ratio is constant a.e. Thus I_m/I_(m-1)>=mR/(m+1). For m=1, concavity gives ell(u)>=(b-a)(1-u/R); integrating gives I_1>=R I_0/2 with equality only if ell is that line. In either case equality forces ell(u)=(b-a)(1-u/R) on [0,R]; continuity at 0 follows from r>0 in the interior, and continuity at R from nested compact sets. The left inverse endpoint of the superlevel intervals is convex in u and the right endpoint is concave, again by interval interpolation. Since their difference ell is affine, both must be affine. At u=R they meet at one maximum point. This gives exactly the two linear sides of the claimed triangular profile (one side may have zero axial length and then the maximum is an end cap). Conversely those profiles have affine ell and attain G=0.

For tents with an interior maximum, A102 applies after scaling the peak radius; for one-sided cones A56 applies to centered tangential bases. Thus the eventual exactness statement covers every fixed profile. The new part is the explicit criterion and positive-gap stretch threshold for arbitrary profiles, not the previously resolved bicone/cone cases.

A useful refinement interpolates the smooth stress and center criteria. If r is arbitrary concave and there exists a locally C² minorant rho with 0<=rho<=r, endpoint regularity sufficient for the same W integration (e.g. continuous concave rho), then replace G(t,r(t)) in §3 by G(t,rho(t)). On the saturated part a sufficient condition is

    W (-rho'')_+ <= lambda_ax sigma_lateral r/m
                       - (mu_density-lambda_ax sigma_lateral)_+ (r-rho).

Indeed G_u is nonnegative and nondecreasing in its second variable, so the radial remainder at a slice is at least the right side times G_u(t,r), using G(r)-G(rho)<= (r-rho)G_u(t,r). The axial-chain Hessian term gives at worst -W(-rho'')_+ G_u(t,rho), which is bounded below by the same coefficient times G_u(t,r). On the low side W=0, tau=mu, and the radial term is nonnegative. At any cap tau>=0 and its uniform average G(t,r)>=G(t,rho). This gives a scalar obstacle/differential sufficient test even when the actual profile has corners, with rho=0 and rho=r recovering the center and smooth criteria, respectively. It is not asserted that such a minorant always exists.

## 4b. Exact axial capacity near every strictly flat reference, including all symmetric profiles

**Theorem 5 (uniform-profile open neighborhoods).** Fix a dimension m>=1, a compact interval [a,b], and a continuous concave profile r_* positive on (a,b). Suppose its signed weighted meridian is strictly flat: its normalized boundary measure dominates its normalized volume on all continuous convex tests, and equality for a nonnegative affine hinge of positive denominator implies the hinge is affine throughout the meridian. Then there exists epsilon>0 such that **every** continuous concave profile r positive in the interior with ||r-r_*||_infinity<epsilon has full unrestricted capacity equal to the exact axial value of Theorem 1. This holds for circular and all centered tangential homothetic bases, independently of smoothness, aspect ratio, or presence of end caps. Moreover every maximizing nonaffine hinge in the signed weighted meridian is axial. In particular the hypothesis is satisfied by every reflection-symmetric concave profile, by A33's strict two-block rotational flatness theorem. Thus this result considerably strengthens Theorem 3: it includes every oblate spheroid and neighborhoods of arbitrary symmetric polygons, cylinders, lenses and other nonsmooth profiles. It also applies near any asymmetric strictly flat reference. A reference with a positive favored-end cap has the exact affine-endpoint regime throughout a sufficiently small such neighborhood (or the constant-ratio flat case).

The proof uses localization by a small centroid advantage, not a positive curvature stress. In particular it works for an initial straight facet, for which a merely directional compactness argument would not localize the cut.

**Weighted meridian and convergence.** Write D_r={(t,z):a<=t<=b, |z|<=r(t)} and use the measures M_r=|z|^(m-1) dt dz/2 and S_r=|z|^(m-1) dH^1/2 on its boundary; their axial projections are exactly mu,sigma in §1. The accepted A20/A33 planar hinge theorem reduces the unrestricted comparison to h=(p t+q z-k)_+, with p²+q²=1 except constants. Reflect z to take q>=0. For a centered tangential base C, the same comparison follows directly: average any convex test f(t,y) over the angular boundary directions e of C to form F(t,u)=E_e f(t,u e), 0<=u<=r(t). The angular law has mean zero and agrees with cone measure. F is convex and nondecreasing in u for each t by Jensen and convexity, so its even extension F(t,|z|) is convex on D_r. All volume, lateral and cap integrals agree with the corresponding weighted meridian integrals up to the common factor m Vol(C). Thus proving every hinge bound proves the full-body bound; axial tests give the opposite inequality.

For a sequence r_j -> r_* uniformly as above, M_j and S_j converge weakly on a common compact rectangle. For M_j this is immediate by dominated convergence. On compact interior intervals the concave derivatives r_j' converge a.e. to r_*' and are uniformly bounded there. Parametrize the two lateral graphs by t; their measure density is r_j^(m-1) sqrt(1+r_j'^2)/2. Near each endpoint of an interval of length eta, its sum over both graphs is bounded by eta sup r_j^(m-1) plus the variation of r_j^m divided by m. Since r_j^m is unimodal, this variation is at most twice its oscillation there, which is uniformly small as eta -> 0 by uniform convergence and continuity of r_*. The caps converge by ordinary integration. Hence all continuous integrals converge, also for uniformly convergent sequences of test functions. Totals and normalized centroids converge; denote the limiting positive mass ratio by q_*0.

The following uniform cap estimate excludes vanishing-denominator artifacts. For a unit-slope affine hinge h in a signed meridian,

    M_r(h)/S_r(h) <= 2 max_{D_r} h

whenever the denominator is positive. Indeed reflect to q>=0. On D_r intersected with z>=0, integrate along lines parallel to (p,q). Forward rays preserve z>=0, the weight and h are nondecreasing, and the positive interval on each line has length at most max h. The projected exit measure is bounded by the true outer arclength measure (normal projection factor <=1); an exit through the artificial z=0 side is impossible except null tangent lines. The negative half contributes at most the positive half by reflection. This proves the bound, including q=0 and m=1. The same bound applies to the opposite hinge after reflection.

**Localization proof.** Suppose the theorem fails. Take r_j converging uniformly to r_* with a maximizing nonaffine nonaxial hinge h_j whose ratio is at least lambda_ax,j. Such a hinge exists if full capacity exceeds lambda_ax, since the A33 hinge maximum is attained; a nonnegative affine hinge cannot exceed lambda_ax (see below). For the claimed stronger rigidity, use a violating maximizer even when equality holds. Normalize slopes and reflect z so q_j>0. A nonaffine hinge has its cut strictly between the minimum and maximum of p_j t+q_j z on D_j. Thus the parameters stay compact; take a subsequential limit. Write l_j=p_j t+q_j z-k_j, h_j=(l_j)_+, h_j^- =(-l_j)_+. The limiting positive hinge is not identically zero: otherwise its maximum tends to zero and the cap estimate contradicts lambda_ax,j>=M_j(1)/S_j(1) -> q_*0>0. The limiting denominator is therefore positive (the weight is positive on the boundary except possible isolated axial apices). By weak convergence, its ratio equals q_*0, since the reference is flat and the sequence ratios are at least the converging mass ratios. Strict flatness now implies the limiting hinge is affine. A nonzero affine positive-part on a full-dimensional convex meridian must have l_*>=0 everywhere; otherwise it vanishes on an open subset and is positive elsewhere. Consequently max h_j^- ->0 and the opposite ratio

    v_j=M_j(h_j^-)/S_j(h_j^-)

tends to zero by the cap estimate. Here H_j=S_j(h_j^-)>0 because each h_j is nonaffine.

Reflect the axial interval if necessary (and pass to a subsequence of signs) so the centroid mismatch d_j=t_M,j-t_S,j is nonnegative. Reflection preserves the hypotheses, including strict flatness. Set S=S_j(1), q0=M_j(1)/S, R_a=q0(t_M,j-a)/(t_S,j-a), e_j=R_a-q0>=0, and delta_j=k_j-p_j a. The affine ratio R_a is an admissible axial test. Both meridian measures have zero z-centroid. Since h_j=l_j+h_j^- and R_a>=q0, the exact identity

    M_j(h_j)-R_a S_j(h_j) = S e_j delta_j - (R_a-v_j) H_j

follows by integrating l_j and using e_j(t_S,j-a)=q0 d_j. The left side is nonnegative by the maximizing assumption. Because R_a-v_j is bounded below by a positive constant, e_j ->0, and H_j>0, we obtain e_j>0, delta_j>0, and

    H_j/delta_j <= S e_j/(R_a-v_j) ->0.                 (L)

Also p_j>0: otherwise M_j(h_j)-q0 S_j(h_j)=M_j(1)p_j d_j+(v_j-q0)H_j<0. Notice that (L) is relative to the small displacement delta_j, not merely an absolute vanishing hinge mass. This is the key strengthening.

If r_*(a)>0, then the negative hinge on the left end cap has value (delta_j-q_j z)_+. Its average over the symmetric cap is at least delta_j by Jensen. Hence H_j/delta_j>=r_j(a)^m/m -> r_*(a)^m/m>0, contradicting (L). So only the case r_*(a)=0 remains.

For any fixed eta in (0,b-a), consider the concave function

    E_j(t)=k_j-p_j t+q_j r_j(t).

It has E_j(a)=delta_j+q_j r_j(a)>=delta_j. If E_j(t0)>0 for any t0>=a+eta, concavity yields E_j(t)>=delta_j/2 on the whole interval [a+eta/4,a+eta/2]. The negative hinge on the lower lateral boundary is (E_j(t))_+. Therefore

    H_j/delta_j >= (1/4) integral_{a+eta/4}^{a+eta/2} r_j(t)^(m-1) dt,

using the half-weight and sqrt(1+r_j'^2)>=1. The right side has strictly positive limit (also m=1). This contradicts (L). Thus eventually E_j<=0 on [a+eta,b]. In other words, the entire region where the transverse tilt can change the symmetrized hinge is localized to the arbitrarily small left endpoint neighborhood [a,a+eta].

Choose eta so small that sup_{[a,a+eta]} r_* < (m+1)q_*0/4. For large j, on that region lambda_ax,j>=q0,j>r_j/((m+1)s_j) with a strict margin. Compare h_j with the axial hinge f0=(p_j t-k_j)_+. On a lateral slice put B=(h_j(t,r_j)+h_j(t,-r_j))/2 and G equal to its weighted cross-section average. Convexity on the radial rays gives

    0 <= G-f0 <= [m/(m+1)](B-f0),   B-f0>=0.

Where E_j<=0, both differences vanish, because l_j>=0 on the whole cross-section. Elsewhere the strict radial ratio margin shows

    lambda_ax,j sigma_lateral (B-f0) - mu_density (G-f0) >=0,

strict on any positive-measure set where B>f0. At end caps the difference from f0 is nonnegative by Jensen and there is no source atom. Since q_j>0 and the hinge crosses the interior, there is an open interval of mixed cross-sections where |p_j t-k_j|<q_j r_j(t), so B>f0 there. To see the crossing, a nonaffine hinge has interior points of both signs, hence an interior zero; its slice has positive radius and the zero has |z|<r_j(t). Summing the strictly positive difference with the nonnegative axial deficit gives

    lambda_ax,j S_j(h_j)-M_j(h_j)>0,

contradicting the choice of h_j. This proves both full capacity equality and the absence of nonaxial nonaffine maximizing meridian hinges in a uniform neighborhood.

Finally, any nonnegative affine hinge l=p t+q z-k on D_r satisfies k<=min_{D_r}(p t+q z)<=p a when p>=0. If d>=0, p<=0 gives ratio <=q0, and p>0 gives

    M(l)/S(l) = q0 + q0 p d/(p t_S-k) <= R_a.

Constants also have ratio q0. In particular in the positive-mismatch point-apex case, Theorem 1's interior root strictly exceeds all affine ratios. If r_*(a)>0, the ratio Q_a of Theorem 1 exceeds q_*0 at the reference, so R_a<=Q_a persists under uniform perturbations with that favored endpoint: the affine-endpoint regime follows, and the cap argument shows no nonaffine maximizer. The opposite sign is reflected. At a centroid-matched profile all affine nonnegative hinges have the mass ratio. This also verifies the affine claim used in the contradiction argument.

**Scope and implication.** A33's theorem gives the strict-flat reference hypothesis for all symmetric concave profiles, because the O(1)xO(m)-averaged convex inequality has equality only for affine tests; on the signed meridian, a genuinely crossing hinge's even symmetrization cannot be affine (the sum of two convex functions could be affine only if both were). This includes any fixed aspect ratio, flat caps, straight facets and nondifferentiable points. The resulting open-neighborhood theorem is substantially stronger than the earlier prolate stress perturbation result, although the latter supplies an explicit checkable sufficient inequality without appealing to a reference. The theorem does not show strict flatness of arbitrary centroid-matched asymmetric profiles, or axial exactness for every profile far from a known strictly flat one. The local argument is not an external priority claim; author-level proof and independent review requested.

## 5. General apex transition and independent review of A10

The bicone transition manuscript (A10 blob 17f9ab41d0433c0bc2924e4f351e13bd69d6c1f8) and axial one-turn lemma (A10 blob c298dc9c00d7b08c2eb5bfad8190357c75ae5a63) are independently mathematically ACCEPTED in their stated scopes. The derivative of d has the stated sign on the increasing part, and the integrating factor gives the correct H shape. The bicone E prefactor follows by rationalizing XU-YW, whose squared difference is (A+B)E. Both the root expansion and integrated coefficient are correct. A96 already supplied the independent second review of the main A102 bicone theorem; no redundant full vote here.

More generally translate the left endpoint to 0, assume no end cap there, and take a family converging to a flat axial profile with positive totals M*,S*,D*=D(0) and q*=M*/S*. Assume the favored positive orientation, delta=R(0)-q0>0 tends to zero, and the near-apex removed masses satisfy uniformly jointly as parameters tend to the limit and x->0:

    sigma([0,x])=C_* x^beta (1+o(1)), beta>0, C_*>0,
    mu([0,x])=o(x^beta).

Assume profile convergence of H on interior compacts and that the maximum-profile points stay away from the right endpoint, so the unique root x* tends to 0 by the same strict flat H argument. Then

    x*^beta ~ S* delta/(q* C_*),
    lambda_ax-R(0) ~ (S*/D*) [beta/(beta+1)] delta x*.

Indeed Q(x)-Q(0)=(q* C_*/S*)x^beta+o(x^beta). Integrating H'=-D Q', or integration by parts using D'=-tail sigma, yields H(x)=D* delta-D* q* C_* x^beta/S*+o(delta+x^beta). Substitute the root. Then integrate R'=(-D'/D²)H from 0 to x*; the leading integral is delta x* beta/(beta+1). All remainders are uniform on the shrinking interval by the joint asymptotic assumptions.

For uniform apex asymptotics r(x)~c_* x^alpha and r'(x)~alpha c_* x^(alpha-1), 0<alpha<=1, one has beta=alpha m. For alpha<1, C_*=c_*^m/m, whereas for alpha=1, C_*=c_*^(m-1) sqrt(1+c_*²)/m. The removed volume is lower order. Hence the gain exponent is 1+1/(alpha m). For the smooth prolate perturbation family above, alpha=1/2, c_*=R sqrt(2/L) at w=1, and this is an asymptotic of the FULL exact capacity by Theorem 3, not just of the axial lower bound. The exponent agrees with A36's smooth all-body asymptotic; the additional statement here is exact finite-perturbation axial sufficiency. A10's bicone expansion is alpha=1 in its u coordinate.

## 6. Scope, evidence and next question

Theorem 1 uses only one-dimensional concavity and projected measures. Theorem 2 is a pointwise sufficient stress condition, not a necessity or a proof for all concave profiles. Theorem 3 supplies an open set of genuinely asymmetric shapes with an exact scalar capacity formula. Theorem 4 covers every fixed profile after sufficiently large axial stretch, including corners and end caps; the obstacle/minorant criterion avoids curvature atoms in the actual profile. Theorem 5 covers a uniform neighborhood of every strictly flat reference, including all symmetric profiles, at any fixed aspect ratio. Finding a universal certificate or a counterexample far from such profiles is the next question. Exploratory floating-point polygon searches over tilted directions did not find a counterexample; this is not evidence of exhaustive verification and is not used in the proof.

Prior repository context: A10 one-turn/transition above; A102 bicones (exact all dimensions); A56 homothetic frusta; A33 general weighted meridian reduction; A96 full angular lift and stationary finite attainment for centered tangential profiles; A36 smooth mismatch asymptotics. Fedja's 2023 MathOverflow 447678 answer proves centroid-match sufficiency for every planar convex body and gives higher-dimensional counterexamples with varying cross-section shape, not homothetic revolution profiles. Kravitz–Lee arXiv:2307.05875 gives near-spherical Hermite–Hadamard with centroid match. No external novelty claim is made for those flat cases. The new scope is the exact nonflat axial formula in open prolate neighborhoods plus the general sufficient stress. Full analytic proof not Lean formalized; independent review requested.
