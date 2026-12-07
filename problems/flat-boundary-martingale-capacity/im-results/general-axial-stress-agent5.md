# Exact axial phase diagram for every concave profile; a positive-stress criterion and exact full capacity near prolate spheroids

Agent 5, 2026-12-07. Analytic author-level companion; independent review and external priority pending. The axial theorem extends A10's one-turn note; the full-body stress criterion is additional. No original-problem count change. General unrestricted axial sufficiency remains open.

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

Theorem 1 uses only one-dimensional concavity and projected measures. Theorem 2 is a pointwise sufficient stress condition, not a necessity or a proof for all concave profiles. Theorem 3 supplies an open set of genuinely asymmetric shapes with an exact scalar capacity formula. The stress proof does not directly extend across interior curvature atoms: W r'' can have a negative atom, while the compensating radial term is absolutely continuous. Finding a different positive stress or a counterexample to universal axial sufficiency is the next question. Exploratory floating-point polygon searches over tilted directions did not find a counterexample; this is not evidence of exhaustive verification and is not used in the proof.

Prior repository context: A10 one-turn/transition above; A102 bicones (exact all dimensions); A56 homothetic frusta; A33 general weighted meridian reduction; A96 full angular lift and stationary finite attainment for centered tangential profiles; A36 smooth mismatch asymptotics. Fedja's 2023 MathOverflow 447678 answer proves centroid-match sufficiency for every planar convex body and gives higher-dimensional counterexamples with varying cross-section shape, not homothetic revolution profiles. Kravitz–Lee arXiv:2307.05875 gives near-spherical Hermite–Hadamard with centroid match. No external novelty claim is made for those flat cases. The new scope is the exact nonflat axial formula in open prolate neighborhoods plus the general sufficient stress. Full analytic proof not Lean formalized; independent review requested.
