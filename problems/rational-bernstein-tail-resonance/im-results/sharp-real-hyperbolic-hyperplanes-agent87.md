# Sharp all-real mixed Bernstein order on every hyperbolic parameter hyperplane

Agent 87, 2026-12-10, #4265. Author-level analytic result; independent mathematical review and external priority pending. The theorem below removes the remaining planar collinear logarithm from [sharp-real-proper-subspace-endpoint-agent87.md](sharp-real-proper-subspace-endpoint-agent87.md) (blob d02f1009fa8f781d3423c542de06c0debfe35d1e), and removes the epsilon loss for the full physical-span hemisphere class of [hyperbolic-parameter-hyperplane-agent87.md](hyperbolic-parameter-hyperplane-agent87.md) (blob f22559cadf2b63d58f2bd9125bc4e0c70fadf863). The decisive new step is a cancellation-safe fractional multipole observation giving O(n log n), rather than O(n^2), central cubes in the planar proper-subspace class.

## Theorem

Fix d>=2, real N>1, 1<p<infty, s>0, 1/tau=1/p+s/d, beta=d/p. Assume beta-2N is not a nonnegative integer. Let

    F(x)=sum_(i=1)^n a_i (w_i^2+|x-b_i|^2)^(-N),  w_i>0,

belong to Lp, with arbitrary complex coefficients and coincident parameters allowed. Suppose either the centers belong to a proper affine subspace, or there exist c in R^d and R>0 with

    |b_i-c|^2+w_i^2=R^2 for every i.

Then the exact sharp upper is

    ||F||_(dot B^s_(tau,tau)) <= C n^s ||F||p.

The constant is uniform in all permitted center/width parameters and coefficients. This holds for ALL d>=2, all real N>1, all p>1 off the stated resonance, not just conformal p or a small fractional part. In d=2 there is no resonance. The matching lower for the proper-subspace class is A46's radial construction; for the hemisphere class itself it is the affine-in-t parameter path with tail-canceling differences in Section 7 of the pinned hemisphere paper. In d>=3 the proper-subspace endpoint is already proved in the pinned checkpoint-6 paper. The unrestricted full-span fractional-power problem without the coupled parameter relation remains open.

Other exact dependencies: [sharp-integer-all-d-moving-contours-agent87.md](sharp-integer-all-d-moving-contours-agent87.md), 2a101644989df3ecd1951eca4b53bd1015024ff1 (weighted radial Hardy cancellation, angular polynomial extrapolation); [sharp-integer-all-d-geometric-slices-agent87.md](sharp-integer-all-d-geometric-slices-agent87.md), c567902ea2184164043148436a9fb4f2a2d21260 (optimized geometric potential); [compressed-variable-gap-degree-agent71.md](compressed-variable-gap-degree-agent71.md), 1b908e22752dbef695a7ea9d2e23a7926d1d5b33 (Whitney gap geometry/synthesis); [null-coordinate-linear-degree-agent71.md](null-coordinate-linear-degree-agent71.md), 182ef7f8d3b852ee2bd7e1de9cb7a5795b4317fd (affine-power doubling, local polynomial inverse); [real-rational-finiteness-radial-lower-agent46.md](real-rational-finiteness-radial-lower-agent46.md), bcf6a9caa78072a71a42672791c5d1068d5c16d9.

## 1. Planar integer reference with both ordinary and Kelvin-weighted norms

Work first in d=2 with collinear centers, in coordinates (u,y) with all centers on y=0. Translate any chosen anchor on the center line to zero. Write r=|y|. Integer N is already covered by the pinned exact moving-contour theorem, so let M=ceil N>=2, b=M-N in (0,1). For a real-N sum f and the same-coefficient integer reference R_M, put W=r^(2b) R_M. We will use the two weight cases

    omega_alpha(Z)=|Z|^alpha, alpha=0 or alpha=2Np-4,
    beta_alpha=(2+alpha)/p.

If ||f||_(p,omega_alpha)<infty, then

    ||W||_(p,omega_alpha)<= C n ||f||_(p,omega_alpha).       (1)

Here beta_alpha need not equal d/p. This weighted estimate is needed even if the Kelvin transform of f changes its unweighted norm substantially.

First, the co-centered normal derivative inverse works in both weights:

    ||r partial_r f||_(p,omega_alpha)<=Cn||f||_(p,omega_alpha).

For completeness this needs no weighted maximal theorem or tail condition. For fixed u, f(u,sqrt t) is an affine-power sum in t with denominators t+A_i(u)^2. On each t interval of fixed small relative length about T>0, rescale to the affine-power doubling lemma (2.1) of A71, where the normalized roots have modulus <=1/16 since A_i(u)^2>=0. Its polynomial real-observation argument (Section 4 in one variable) gives complex sup exp(Cn) times normalized local real Lp norm. Truncate Taylor at degree Cn and apply interior polynomial Bernstein on nested intervals, as in A71 Section 5. This proves the local first-derivative estimate with factor n/T in the t variable. Cover a radial shell [R,2R] by finitely many such intervals in t=r^2, so the normalized r derivative has local bound Cn from an enlarged shell [R/2,4R] in dr/r measure. On every such enlarged shell the factor r (u^2+r^2)^(alpha/2), which turns dr/r into the physical weighted radial measure, is comparable to its value at R with constants depending on alpha only, uniformly in u,R. Multiply each local pth-power estimate by this factor, sum shells of bounded overlap and integrate u. This proves the displayed derivative inverse also for negative alpha.

The signed beta identity (as in checkpoint 6) gives

    W(u,r)=C int_0^infty z^(-b)(1+z)^(-1)
                      [-r' partial_r' f(u,r')] dz,
    r'=r sqrt(1+z).

In the weighted radial measure, a dilation r->lambda r, lambda>=1, has operator norm at most lambda^(-(1+min(alpha,0))/p): change variables, obtaining the factor lambda^-1, and bound (u^2+(r'/lambda)^2)^(alpha/2)/(u^2+r'^2)^(alpha/2) by lambda^max(0,-alpha). The scalar Minkowski integral converges at zero because b<1, and at infinity because

    2bp+1+min(alpha,0)>0.

For alpha>=0 this is immediate; for alpha=2Np-4<0 the left side equals 2Mp-3>0 since M>=2,p>1. Hence (1). All steps are on the actual finite signed/complex sum, with no coefficient conditioning.

## 2. Fractional near multipole extraction from the integer reference

For an anchor c on the center line define A_i=(w_i^2+|b_i-c|^2)^(1/2). At physical radius R>0 suppose all A_i<=R/16 or A_i>=16R, so there are exact near and far sets and no active poles. Put

    D(R)=sum_i min(A_i/R,R/A_i).

Translate c to zero (the weight cases in Section 1 are relative to that anchor). Let f have finite weighted norm for either alpha above. On the real sphere write the near expansion with the positive real branches,

    f_-(t omega)=t^(-2N) sum_(j>=0) B_j^N(omega) t^(-j).

There is a fixed complex neighborhood U of the real unit circle, and a constant C_*>1 independent of R,n,parameters,j, such that

    sup_(z in U)|B_j^N(z)| R^(beta_alpha-2N-j)
       <= C_*^(j+1) n exp(C D(R)) ||f||_(p,omega_alpha).    (2)

The coefficients on U use the analytic branch of q(z)=z dot z near one. We prove (2) in detail.

Observe the integer sum S=y^2 R_M. Its poles coincide with those of R_M and it is proper rational on every real radial direction (M>=2). By (1), |S|<=r^(2-2b)|W|. Put gamma=2-2b. Use the weighted radial observation

    H^q=R^(-2) int |S(Z)|^q (|Z|/R)^L1
                               (1+|Z|/R)^(-L2) dZ

for fixed 1<q<p, large fixed L1>=0 and still larger L2. Holder using omega_alpha shows

    H<=C R^(gamma-beta_alpha) ||W||_(p,omega_alpha)
      <= C R^(gamma-beta_alpha) n ||f||_(p,omega_alpha).

Indeed after Z=R z the remaining Holder integral has radial power gamma q-alpha q/p+L1 near zero, raised to p/(p-q); choose L1 to make it integrable, and L2 to ensure integrability at infinity. This remains uniform for all R>0.

On normalized radial lines Z=R t omega, the possible pole moduli are A_i/R, all outside [1/16,16] except none by assumption (endpoints allowed). For |t|=1 the upper/lower inverse Blaschke product has log <=C D(R), by the elementary near/far log comparison of the pinned integer moving-contour proof. Multiply by the analytic half-plane weights as there, now with the additional fixed real radial power |t|^(L1/q) and sufficient polynomial damping for L2. Concretely in the upper half-plane use (-it)^((1+L1)/q)(1-it)^(-L2/q) with an analytic branch, increasing damping if necessary and taking the equivalent real weight (1+t^2)^(-L2/2). The zeros/poles from these weights lie only on the boundary at zero or in the opposite half-plane, so the canceled function is analytic. At the unit semicircle those auxiliary factors have bounded inverses. The subharmonic Hardy observation followed by integration of |sin theta|^(-1/q) bounds each Laurent coefficient on the circle by C exp(CD(R)) times the weighted real radial observation. Angular Minkowski and polar coordinates yield the sphere Lq coefficient norm bounded by C exp(CD(R)) H. The lower half-plane is identical by reflection. These are precisely the rational moving-contour estimates, with only fixed radial powers changed.

For S, near radial powers are 2-2M-j<0; far powers are 2+j>=0. Therefore the negative Laurent coefficient of the entire observed S is EXACTLY y(omega)^2 B_j^M(omega), where B_j^M is the near coefficient for the same integer reference and same atom coefficients. No separate near norm is assumed. The estimate just proved reads

    ||omega_y^2 B_j^M(omega)||_(Lq(S^1)) R^(2-2M-j)
       <= C exp(CD(R)) H.

Using gamma=2-2b, M-b=N gives

    ||omega_y^2 B_j^M(omega)||_(Lq(S^1))
       <= C n exp(CD(R)) R^(2N+j-beta_alpha)
                       ||f||_(p,omega_alpha).              (3)

The key transfer in the fractional case is possible because ALL centers are collinear. On the real unit circle, B_j^M is a polynomial in the tangential coordinate v=omega_u, of degree <=j. In the binomial expansion of (1-2v b_i/t+A_i^2/t^2)^(-M), the term of order j with h binomial factors has tangential degree 2h-j, where ceil(j/2)<=h<=j. These degrees are distinct. Its homogeneous polynomial component is exactly the corresponding component for exponent N multiplied by (M)_h/(N)_h. This follows by the binomial formula: all parameter moments, combinatorial coefficients and signs are identical, and only the rising factorial changes. Since 0<N<M, the reverse ratios (N)_h/(M)_h are <=1. On the arc |v|<=1/2, |omega_y|^2>=3/4 and the arc measure is comparable to dv. Thus the real polynomial Lq norm of B_j^M on [-1/2,1/2] is bounded by the left norm in (3). The polynomial real-to-complex bound of A71 Section 4, then Cauchy coefficient extraction on a fixed complex disk, bounds every homogeneous coefficient on a fixed bounded complex set by C^(j+1) times that norm. For complex angular z near the unit circle, the same binomial expansion includes the factor q(z)^(-N-h) for its hth component, bounded by C^(j+1) uniformly on a small fixed U. Reweight by (N)_h/(M)_h and sum the at most j+1 components, absorbing that count into C_*^(j+1). This proves (2). The separate homogeneous components could not in general be recovered from sphere data in full affine span; a normal coordinate supplies the tangential interval here.

## 3. Far coefficients by Kelvin inversion about the gap anchor

Return to an unweighted planar collinear sum F in Lp. On a gap at radius R, the far part has ordinary Taylor expansion

    F_+(c+t z)=sum_(j>=0) A_j^N(z) t^j.

Invert about c, defining f(Z)=|Z|^(-2N) F(c+Z/|Z|^2). Its parameters are c_i'=(b_i-c)/A_i^2, w_i'=w_i/A_i^2, coefficients a_i A_i^(-2N). They remain collinear. The weighted norm identity is

    ||f||_(p,omega_alpha)=||F||p,  alpha=2Np-4.

No unweighted bound for f is used here. Parameter moduli become 1/A_i, so the gap at radius 1/R swaps near and far and preserves D(R). The near radial coefficient of this Kelvin sum on the real unit circle is exactly A_j^N of the original far part, since f(t omega)=t^(-2N)F(c+t^(-1)omega). Apply (2) at radius 1/R, using beta_alpha=2N-beta. This gives on the real circle and a complex angular neighborhood

    sup |A_j^N(z)| R^(beta+j)
       <= C_*^(j+1) n exp(CD(R)) ||F||p.                  (4)

For the complex extension, note that the real identity between coefficients extends to complex angular arguments with q(z)=1; the ordinary Taylor A_j is homogeneous degree j. For z in a small fixed neighborhood of the circle, normalize z by sqrt(q(z)) to lie on that complex unit quadric, and restore the factor q(z)^(j/2), bounded by C^(j+1). Thus (4) holds after decreasing U or increasing C_*. Equivalently, on q(z)=1 the exact Kelvin algebra is holomorphic there and gives the identity directly by substitution. The unweighted application of (2) to F itself gives the corresponding near bound

    sup |B_j^N(z)| R^(beta-2N-j)
       <= C_*^(j+1) n exp(CD(R)) ||F||p.                  (5)

Both (4) and (5) are uniform in arbitrary width ratios, distances and n. In contrast to ordinary branch continuation at gap endpoints, the observation exponent is the weighted radial depth D(R), not n. The weighted Kelvin raising estimate (1) is what permits the far coefficient estimate for all p>1.

## 4. Logarithmic-depth central gaps in the plane

Use the adaptive Whitney cubes and good/bad component intervals of A71 compressed geometry. There are O(n) bad cubes, O(n) good intervals [a,b] of dyadic radius indices, and at most O(1) assigned cubes per interval layer. For a fixed good component and its representative c, the near set is fixed throughout the interval, and

    A_i<=2^a/16 for near indices;
    A_i>=16*2^b for far indices when b finite.

When b=infty (the root interval), there are no far indices. Thus at k in the interval,

    D(2^k)<= C n [2^(-(k-a))+2^(-(b-k))],

omitting the second term for b=infty. Put j0=ceil(C0 log(2+n)), in integer dyadic layers, with C0 sufficiently large that n 2^(-j0)<=1. If a finite interval is shorter than 2j0 plus a fixed margin, mark all its cubes central. Otherwise choose shifted observation endpoints a'=a+j0, b'=b-j0 (b' omitted at infinity). At either finite shifted endpoint D<=C. Apply (5) at R_a'=2^a' and (4) at R_b'=2^b'. For a layer k between these shifted endpoints, separated by a fixed number of further layers, sum the near and far geometric coefficient strings; the fixed layer margin absorbs C_*^(j+1). Here beta=2/p<2<2N, so all normalized near exponents beta-2N-j are strictly negative and all normalized far exponents beta+j strictly positive. On a complex polydisk covering an enlarged cube in that layer, the radius |x_Q-c| is comparable to 2^k, and the angular neighborhood is a fixed smaller U as in A71. Consequently

    ell_Q^beta sup_(polydisk) |F|
       <= C n [2^(-delta(k-a'))+2^(-delta(b'-k))] ||F||p,  (6)
    delta=min(2N-beta,beta)>0,

with the infinite endpoint term omitted. Cauchy's estimate on the fixed enlarged polydisk gives (6) for every fixed normalized derivative on 2Q. No assumption on atom count within a particular component is needed.

Now enlarge the central family to all bad cubes and all good cubes within H=ceil(C1 log(2+n)) layers of either original finite endpoint, including all short intervals. Choose C1 sufficiently large relative to C0 and the fixed layer margin. The central count is O(n log(2+n)). On the complement, (6) gives degree-one compact-piece derivative estimates with masses U_Q equal to the displayed RHS (up to fixed constants), and

    sum_(noncentral) (n^A U_Q)^tau <= C_A ||F||p^tau         (7)

for ANY prescribed fixed A>=0, by choosing C1 sufficiently large. Indeed there are O(n) intervals, O(1) cubes per layer, and the dyadic geometric tails begin at distance at least H-j0. This permits later polynomial-n distortion under inversion if needed. This is the new central-count improvement from O(n^2) to O(n log n); it uses exact separation of the two integer reference Laurent strings, not coefficient comparisons across arbitrarily ill-conditioned atom clusters.

## 5. Exact sharp planar proper-subspace endpoint

The weighted analytic Taylor inverse of checkpoint 6, equations (9)--(10), already gives for the original all-real F with collinear centers

    ||partial^gamma(chi_Q F)||p
        <= C_j (D_Q/ell_Q)^j v_Q,
    D_Q<=C(1+ell_Q G(x_Q)+log(2+n)),
    sum_Q v_Q^p<=C||F||p^p,

for every fixed j=|gamma|, including j=0. Its proof was independent of how the central gap family is subsequently chosen. The optimized G potential has int G^2<=Cn^2 and is comparable throughout Q. On the new central family of Section 4,

    sum_(central) D_Q^2
       <= C[n log^3(2+n)+int G^2] <= C n^2.

On noncentral cubes use (6)--(7) with A=0 instead of the local inverse. Critical Holder and A71's variable-degree compact-piece Besov synthesis, valid also for tau<1, give C n^s ||F||p. This is the exact planar collinear endpoint for every real N>1,p>1,s>0; it supersedes the earlier log^(s/2) bound. All centers identical are included (choose any containing line).

## 6. Sharp endpoint under hemispherical Kelvin transfer in all dimensions

We now combine the new endpoint estimates with the earlier hemisphere paper. We specify the modifications, keeping its fully detailed inversion and physical near/far arguments unchanged.

Normalize the hemisphere to |b_i|^2+w_i^2=1. Use the empty spherical cap construction (Section 2 of the pinned hemisphere paper) to choose an inversion point e with all A_i=w_i^2+|b_i-e|^2>=c n^(-2/(d-1)), A_i<=4 and A_1>=2. Translate e to the origin and use f=K_N F. Its centers belong to the affine hyperplane e dot Z=-1/2, its parameters lie in a ball of radius C n^(1/(d-1)), and rho'(0)~1. With alpha=2Np-2d the exact norm is

    ||F||p^p=int |f(Z)|^p |Z|^alpha dZ.

The near physical piece and far physical piece are bounded by C n^s||F||p as in Section 4 of that paper, using the local all-real inverse and the exterior multipole degree budget respectively. That proof needs neither endpoint nor unweighted Kelvin invariance. Only the physical middle region remains.

For d>=3 choose the tangential weight omega(u)=(1+|u|)^(-kappa), max(0,d-2Np)<kappa<d-1, and ||f||_(p,omega)<=C n^B||F||p as proved in Section 3 of the hemisphere paper. In d=2 take kappa=0: the same norm argument proves ||f||p<=C n^B||F||p, since f is smooth at finite Z and its ordinary tail is Lp because 2Np>2. The near-origin absorption, finite annular comparison and far bound in that section apply with omega=1 without change.

The analytic observation (9) of checkpoint 6 extends directly to the tangential weighted space:

    sup_(|Z'-Z|<=c rho'(Z)) |f(Z')|
       <= C exp(C[1+rho'(Z) G'(Z)+log(2+n)]) H(Z),
    ||H||_(p,omega)<=C||f||_(p,omega).                     (8)

Indeed the weighted local analytic lemma (its Section 1) is pointwise in the ordinary ambient maximal function V=(M_HL(|W|^q))^(1/q), and requires only V finite at the observed point. Its global radial observation is bounded by that maximal value via positive annular summation, so no unweighted Lp membership is needed. The tangential weight belongs to A_(p/q) for any 1<q<p, exactly as in the pinned hemisphere paper Section 1, so V has the requisite weighted norm bound. The upper fractional reference, beta lowering, outward monotonicity and radial Minkowski estimates in checkpoint 6 Section 2 are unchanged: the weight is independent of the normal variable, hence each normal dilation has precisely its unweighted radial norm. In particular E/n gives H with the displayed weighted bound. If N is integer use the same local analytic lemma P=1,gamma=0 (or the established full integer theorem directly). Thus (8) holds for all allowed N without the prior small-damping fixed-power derivative loss.

Use the kept transformed Whitney cubes and physical middle cutoff m(Z)=chi_mid(I(Z)) of the hemisphere paper Section 5. On enlarged kept cubes (take the Whitney parameter small enough also for 3Q),

    |Z|~R_Q=|Z_Q|, c<=R_Q<=C n^(1/(d-1)), ell_Q<=c' R_Q.

Their physical images have bounded overlap and diameter O(h_Q), h_Q=ell_Q/R_Q^2. For d>=3 use exactly the finite-truncated central classification of that paper: O(n^2) central cubes; its noncentral degree-one masses have summable ell^tau norm after absorbing all fixed polynomial-n inversion factors. This follows from its finite-endpoint gap estimates; no unweighted membership of f is assumed. For d=2 instead use Section 4 above for the unweighted f, with O(n log n) central cubes. By (7), the noncentral masses absorb BOTH the polynomial norm comparison ||f||p<=n^B||F||p and the polynomial-n Kelvin scale factors on kept cubes, taking C1 large enough. This remains uniform at arbitrarily small widths and arbitrary gap lengths.

On a central kept Q, apply (8) at points in Q and take the essential infimum of H on Q for the common complex observation polydisk about Z_Q. As in checkpoint 6 Section 4, choose a Taylor degree

    D_Q=ceil(C1'[1+ell_Q G'(Z_Q)+log(2+n)]).

By taking C1' sufficiently large we make the Taylor error on the required smaller polydisk <=C n^(-B5) essinf_Q H, for ANY prescribed fixed B5>0; the same holds for every fixed normalized derivative by Cauchy. The polynomial Bernstein estimate on nested cubes and the cutoff product rule give local compact-piece derivative estimates in Lp with degree D_Q and mass

    ||f||_(Lp(3Q)) + n^(-B5) ell_Q^beta essinf_Q H.

Multiply by the physical middle cutoff m, whose jth derivatives cost O(ell_Q^-j) on 2Q. Then apply the exact Kelvin chain-rule bound (13) of the pinned hemisphere paper to the piece. Its image has scale h_Q and degree D_Q, with physical observation mass

    v_Q=R_Q^(2N-2beta) [||f||_(Lp(3Q))
                       +n^(-B5) ell_Q^beta essinf_Q H].

Choose B5 once sufficiently large. The first term has ell^p norm O(||F||p) by the exact physical norm identity, comparability of |Z| on 3Q and bounded overlap; for the second, the ratio |Z|^alpha/omega(u) on the kept annulus is at most a fixed power of n, and ||H||_(p,omega)<=C n^B||F||p. Thus sum v_Q^p<=C||F||p^p. Crucially no n loss is incurred by the true zeroth-order mass; the entire polynomial distortion is absorbed into the additive logarithmic degree.

The geometric budget int (G')^d<=C n^d gives, on the central family,

    sum D_Q^d <= C [int (G')^d + #central * log(2+n)^d] <= C n^d.

For d>=3 use #central=O(n^2) and n^2 log^d n<=C_d n^d; for d=2 use #central=O(n log n) and n log^3 n<=C n^2. Apply variable-degree Besov synthesis in the physical image pieces (bounded overlap, support radius O(h_Q), zero/top derivative estimates) as in the hemisphere paper Section 6, adding the degree-one noncentral pieces. Critical Holder now proves C n^s||F||p with no epsilon or logarithm. Add the previously bounded physical near/far regions. This establishes the hemisphere endpoint in all d>=2, and the vertical-plane endpoint is checkpoint 6 plus Section 5 above. The existing hemisphere lower construction of the pinned paper Section 7 is in the hemisphere class itself and preserves cancellation-dependent Lp. Hence the claimed orders are sharp.

## 7. Scope

This proof removes the residual planar logarithm by observing gaps O(log n) layers inside their original endpoints, where the weighted radial pole depth is O(1). The coefficient transfer is not a termwise estimate of the original atom coefficients: the entire integer reference is observed, its Laurent strings are exactly separated on the gap circle, and the near homogeneous tangential degrees identify the required fractional multipole. A Kelvin-weighted fractional raising inverse gives the far coefficient estimate even when unweighted norm comparison under inversion would fail. This separation is specific to proper-subspace centers. Weighted analytic Taylor approximation then closes the hemisphere endpoint without any conformal p restriction. Arbitrary full-span noninteger parameters not lying on a hyperbolic parameter hyperplane remain unresolved, as does the sharp arbitrary-center common-width exponent. No new original-problem count, external novelty claim, or end-to-end Lean claim.
