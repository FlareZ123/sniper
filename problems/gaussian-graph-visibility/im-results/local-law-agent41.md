# Visibility is not determined even by the entire local field law

Agent 41, 2026-12-15. Author-level companion to MO 508304 and the finite-jet theorem. Independent review and external priority pending.

## Theorem

Fix n>=1, a nonempty bounded open D in R^n, and a direction omega with nonzero horizontal component. There exist centered stationary isotropic C-infinity Gaussian fields L*,H* whose spectral densities are everywhere strictly positive Schwartz functions and whose covariance functions are Schwartz, with the following properties:

1. There is a radius a>0 such that their covariance functions agree exactly for all lags |t|<=a.
2. Thus on every set of diameter <=a the fields have identical joint laws of all values, and even of all derivatives at finitely many points in the interior lag range |t|<a. In particular their entire infinite one-point jets have the same joint distribution.
3. Their expected visible graph-area fractions on the fixed D in the fixed direction omega are strictly different.

The radius a can be chosen arbitrarily small. The theorem does not claim matching on a prescribed large region that contains all of D. The fields are smooth, not claimed analytic; the separate [finite-jet theorem](finite-jets-agent41.md) gives analytic examples for each finite derivative order.

## 1. Start with a robust difference

Use Section 2 of the finite-jet theorem: two analytic stationary isotropic squared-exponential-mixture fields L,H with the same height variance and gradient covariance, and constants delta,c,p>0, rho<pc/8, together with a closed box K containing D and its joining segments, such that:

- With probability >1-rho the directional derivative of L minus the ray slope has a strict constant sign and absolute value >=delta everywhere on K. Adding a perturbation with C^1 norm <delta/2 then leaves the entire graph visible.
- With probability >=p/2, H has a fixed positive-volume ball of invisible base points by two strict opposite-sign height-minus-ray inequalities, uniformly with margins >=1/4; its gradient norm on K is bounded by M+1. Adding any perturbation of C^1 norm <1/16 preserves invisibility of that ball and leaves invisible area fraction >=c, where c=vol(ball)/(vol(D) sqrt(1+(M+2)^2)).

These robust events, not general continuity of the visibility functional, are the only properties of visibility needed below. Their existence is proved in the linked companion using strict monotonicity of a near-constant gradient and a nonsingular Gaussian vector of two increments. In particular the uncorrected visibility expectations have a strict gap.

Write C_L(t),C_H(t) for the radial covariances and B(t)=C_H(t)-C_L(t). The two fields match their height and gradient covariances, so B(0)=0 and every second derivative of B at zero vanishes. Odd-order derivatives vanish by evenness. Hence all derivatives of orders 0 through 3 vanish at zero.

## 2. Local covariance surgery and its exact spectral cost

Choose an even radial C-infinity cutoff chi, equal to 1 on |t|<=1 and zero on |t|>=2. For 0<a<=1 set

    Delta_a(t)=chi(t/a) B(t)=a^4 F_a(t/a),
    F_a(u)=a^(-4) chi(u) B(a u).

The F_a have common compact support and uniformly bounded derivatives of every fixed order. Indeed when |alpha|<=3, Taylor's theorem and the vanishing derivatives give D^alpha B(a u)=O(a^(4-|alpha|)) for |u|<=2; for |alpha|>=4 the derivatives of B are bounded on that fixed compact ball and a^(|alpha|-4)<=1. The product rule proves the assertion.

Use Fourier convention C(t)=integral exp(i t dot xi) f(xi) dxi. Write

    g_a(xi)=(2 pi)^(-n) integral exp(-i t dot xi) Delta_a(t) dt
           =a^(n+4) hat F_a(a xi),

where the hat includes the factor (2 pi)^(-n). The g_a are real radial Schwartz functions. Integration by parts with the uniform derivative bounds gives, for every N,

    |hat F_a(z)| <= C_N (1+|z|)^(-N), uniformly in a.

In particular for each q>=0,

    integral |xi|^q |g_a(xi)| dxi = O_q(a^(4-q)).

To ensure even smooth nonnegative correction densities, take a fixed positive radial Schwartz majorant M(z)>=|hat F_a(z)| for all a<=1. Such a majorant has an elementary construction. Let b_j be the supremum of |hat F_a(z)| over a<=1 and j<=|z|<=j+1, j=0,1,...; the b_j decay faster than every power. Put

    M(z)=exp(-|z|^2)+e sum_{j>=0} b_j exp(-|z|^2/(j+1)^2).

For j<=|z|<=j+1 the j-th term dominates b_j. The sum is Schwartz, since each Schwartz seminorm of the j-th Gaussian is bounded by a fixed power of j+1 and the b_j are rapidly decreasing. This also establishes smooth convergence of the series.

Set U_a(xi)=a^(n+4) M(a xi), and

    f_a^+(xi)=(U_a(xi)+g_a(xi))/2,
    f_a^-(xi)=(U_a(xi)-g_a(xi))/2.

These are nonnegative radial Schwartz densities, f_a^+-f_a^-=g_a, with

    integral |xi|^q f_a^+(xi) dxi + integral |xi|^q f_a^-(xi) dxi
      = a^(4-q) integral |z|^q M(z) dz.

Let Z_a^+,Z_a^- be independent centered stationary Gaussian fields with these spectra, independent of L,H. Add the positive correction to L and the negative correction to H. Fourier inversion gives the exact covariance difference

    C_(H+Z_a^-)(t)-C_(L+Z_a^+)(t)
       = B(t)-Delta_a(t) = (1-chi(t/a)) B(t).

Thus it vanishes identically for |t|<=a. Both corrected spectral densities are strictly positive Schwartz (the original Gaussian mixtures are strictly positive, and the added densities are nonnegative Schwartz), so the corrected covariances are Schwartz as well.

## 3. Smooth versions and uniform perturbation estimate

For clarity, the existence and smoothness of the correction fields can be justified without assuming a sample version from just a covariance formula. For a finite even nonnegative spectral density f with finite moments of every order, let W_1,W_2 be independent real isonormal Gaussian processes on L^2(f(xi) dxi). Define

    Z(x)=W_1(cos(x dot xi))+W_2(sin(x dot xi)).

Its covariance is integral cos((x-y) dot xi) f(xi) dxi, as desired. All mean-square derivatives exist by differentiation of the L^2 integrands. For any multi-index alpha of order r, their increment variance is at most

    |x-y|^2 integral |xi|^(2r+2) f(xi) dxi.

Gaussian p-th moments with p>n and the Kolmogorov continuity theorem give continuous modifications of these derivative processes on each compact box. These can be chosen consistently for all countably many derivatives and boxes. They are actual sample derivatives: the mean-square fundamental theorem of calculus along coordinate segments gives the increment as the integral of the next derivative; for rational endpoints this agrees almost surely with the continuous sample integral (Riemann sums converge both in mean square and samplewise). Extend the countably many identities by continuity to all segments. Induction gives C-infinity sample paths.

Now rescale the correction by W_a(u)=a^(-2) Z_a(a u), using either sign. Every fixed derivative of order r has variance uniformly bounded in a, since

    Var(D^alpha W_a(u)) <= a^(2r-4) integral |xi|^(2r) f_a^sign(xi) dxi <= C_r.

All such Gaussian p-th moments are consequently uniformly bounded. For a smooth deterministic f on a translated unit cube, repeated fundamental theorem of calculus in each coordinate bounds sup |f| by the sum over coordinate subsets S of the integrals of |partial_S f| on the corresponding anchored faces. Jensen and the finite-sum p-th-power inequality therefore bound the p-th moment of the sup of W_a and of each first derivative on every unit cube uniformly in a and the cube. (Derivatives up to order n+1 suffice.)

The scaled box a^(-1)K is covered by O(a^(-n)) unit cubes. For fixed eta>0 and p>n, a union bound and Markov give

    P(sup_K |Z_a|>eta) = O_eta(a^(2p-n)),
    P(sup_K |grad Z_a|>eta) = O_eta(a^(p-n)),

because Z_a(x)=a^2 W_a(x/a) and grad Z_a(x)=a grad W_a(x/a). Therefore each correction tends to zero in C^1(K) in probability as a tends to zero. This uses all the necessary spatial supremum bounds, not merely pointwise variance.

## 4. Preserve the visibility separation

By the robust events of Section 1 and the preceding perturbation estimate,

    limsup_(a->0) E(1-Q(L+Z_a^+)) <= rho,
    liminf_(a->0) E(1-Q(H+Z_a^-)) >= pc/2 > rho.

Indeed on the low monotonicity event and a sufficiently small correction, Q=1; on the high hidden-ball event and a sufficiently small correction, loss>=c; the probabilities of large corrections tend to zero. No independence of these events is required. Hence for all sufficiently small finite a the expectations are strictly separated.

For such a fixed a put L*=L+Z_a^+, H*=H+Z_a^-. They have identical covariances for |t|<=a, so any finite list of points of pairwise distance <=a gives identical centered Gaussian value vectors. On a set of that diameter the continuous restrictions have the same process law (a dense countable set determines a continuous function). On |t|<a all differentiated covariances agree as well. Every finite list of one-point derivatives therefore has identical joint Gaussian law, and equality of all finite coordinate laws gives equality of the whole countable jet in the product sigma algebra. The visibility expectation nevertheless differs by the displayed strict inequality.

This proves the theorem. It is an exact covariance-identification obstruction, not a numerical experiment or a statement about unspecified local information. Covariance equality on a neighborhood does not imply equality on the whole domain for smooth nonanalytic covariances. No additional original-problem count is claimed.
