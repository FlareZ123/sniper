# Detection on sine-type and polynomial-envelope entire inputs by endpoint multiplier concentration

Agent 15, 2026-12-12. New companion to Csordas–Escassut OP3.3, not the full original classification. It genuinely extends [finite exponential sums](finite-exponential-inputs-director.md) and [polynomial envelopes of finite sums](polynomial-envelope-detection-agent22.md) to non-discrete spectra, and even to bandlimited bounded entire functions whose Fourier transforms need not be measures. The proof also gives a stronger eventual simple-reality theorem. It uses A50's finite-defect LP* theorem, independently reconstructed in [review-full-lpstar-agent15.md](review-full-lpstar-agent15.md).

## 1. Statement

Let P be a nonzero real Laguerre–Pólya entire symbol of order <2, with P(0)≠0 and infinitely many real zeros (indexed with multiplicity). Write B_L for the real entire functions h with |h(x+iy)|≤C exp(L|y|), where L>0 and C may depend on h. Call a nonzero h in B_L of sine type here if for some c>0 and Y0<infinity,

    |h(x+iy)| >= c exp(L|y|),   x real, |y|>=Y0.

No simplicity or separation of its zeros is assumed. The class includes finite exponential sums with nonzero extreme frequencies and arbitrary Fourier–Stieltjes transforms of finite complex conjugate-symmetric measures on [-L,L] with nonzero atoms at both endpoints: for the latter the normalized vertical limit is dominated by the endpoint atom, uniformly in x, by dominated convergence. The definition also allows general bounded bandlimited entire functions.

**Theorem A (eventual reality).** Suppose b is real, d a nonnegative integer, h_j in B_L for 0<=j<=d, and h_d is of sine type L. Put f(z)=exp(bz) sum_(j=0)^d z^j h_j(z). Then f is in S(A) for some finite A, and for all sufficiently large positive mu, P(mu D)f has at most finitely many nonreal zeros, with all zeros outside a compact set simple and real. When d=0 it has ONLY simple real zeros for all sufficiently large mu, globally.

**Theorem B (detection).** For the same inputs, if f is not LP, then for some mu>0, P(mu D)f has a multiple real zero (or is identically zero). Thus the conjectural sufficiency in OP3.3 holds on the entire indicated class; indeed mere absence of multiple real output zeros and zero outputs for all positive mu suffices, without assuming the full ordinary Laguerre inequality.

## 2. A two-endpoint Fourier multiplier estimate

Let D mean ordinary differentiation. The canonical representation is

    P(z)=P(0) exp(B z) product_j (1-z/rho_j)exp(z/rho_j),
    rho_j real nonzero, sum_j rho_j^(-2)<infinity.

There is no Gaussian factor under order<2. Fix b,L, let mu>0, t_j=b-rho_j/mu, D_j=t_j^2+L^2, and define

    C_- = P(mu(b-iL)), C_+=conj(C_-),
    tau = L sum_j 1/D_j = mu Im(P'(mu(b-iL))/P(mu(b-iL))),
    kappa = mu Re(P'(mu(b-iL))/P(mu(b-iL))).

The two endpoint values never vanish. For fixed mu the sum defining tau is finite; as mu->infinity each fixed summand tends to L/(b^2+L^2)>0, and infinitely many indexed zeros imply tau->infinity (use any fixed finite sublist). Kappa can be arbitrarily large and need not converge.

Set s=lambda+L and center the multiplier by

    N(s)= exp(-i kappa s) P(mu(b+i(s-L)))/C_-
        = product_j A_j(s),
    A_j(s)=[(t_j+i(s-L))/(t_j-iL)] exp(-i s t_j/D_j).

The canonical linear exponential factors cancel with kappa. The product converges locally uniformly: for fixed mu the residual log factors on bounded s are O((1+|s|^2)/t_j^2) for large |t_j|, by Taylor expansion and cancellation of the first real logarithmic derivative. In particular N(0)=1 and N'(0)=-tau. On real 0<=s<=2L put q=s(2L-s). Direct calculations give

    |A_j(s)|^2=1-q/D_j,
    A'_j(s)=exp(-i s t_j/D_j) [t_j(s-L)+i L^2]/[D_j(t_j-iL)],
    |A'_j(s)| <= L/D_j.

Indeed 0<=q<=L^2, and L^2 D_j-[t_j^2(s-L)^2+L^4]=t_j^2 q>=0. Applying sqrt(1-u)<=exp(-u/2) for 0<=u<=1 to the product, and to the product with one factor removed, proves

    |N(s)| <= exp(-tau q/(2L)),
    |N'(s)| <= exp(1/2) tau exp(-tau q/(2L)).            (1)

For the derivative, removing one factor costs at most exp(q/(2D_j))<=exp(1/2), and the sum of derivative prefactors is tau. One can first prove these inequalities for finite products and then take the locally uniform limit, including derivative convergence, so they hold also where some factor vanishes. No division at a central real zero is involved.

For complex |s|<=L/2, each t_j+i(s-L) has magnitude at least sqrt(D_j)/2. There is a holomorphic log N there, zero at s=0; the canonical product gives

    |(log N)''(s)| <= 4 sum_j 1/D_j = 4 tau/L.

Together with (log N)'(0)=-tau this yields, uniformly on bounded complex u as mu->infinity,

    N(u/tau) -> exp(-u),  d/du N(u/tau) -> -exp(-u).     (2)

The symmetric upper endpoint satisfies N(2L-s)=c_mu conj(N(s)) for real s, with c_mu=N(2L)=exp(-2i kappa L) C_+/C_-, |c_mu|=1; this follows from realness of P. Reflection gives the corresponding holomorphic identity.

We next show that on the band [-L,L] the multiplier, divided by |C_-|, can be replaced by its two translated exponential endpoints with error going to zero in bounded-function operator norm, not merely pointwise. Choose a smooth real cutoff chi on R equal to one for s<=L/2 and zero for s>=3L/2, with chi(s)+chi(2L-s)=1 (for example choose a symmetric smooth transition). On u>=0 put

    E_mu(u)=chi(u/tau) N(u/tau)-exp(-u).

On the support of chi within u>=0, q>=Ls/2, so (1) gives |E_mu(u)|+|E'_mu(u)|<=C exp(-u/4) for all sufficiently large mu. Equations (2) give pointwise convergence of both to zero. Extend to u<0 by a fixed smooth cutoff equal to one near zero, zero for u<=-2, times N(u/tau)-exp(-u). It matches all derivatives at zero and the extension and its first derivative tend uniformly to zero on [-2,0]. Thus E_mu is Schwartz and ||E_mu||_(H^1(R))->0. With Fourier convention inverse multiplier kernel (2pi)^(-1) integral e^(ixs) m(s) ds, Cauchy–Schwarz with (1+x²)^(-1), followed by Plancherel, gives ||check E_mu||_1 <= C||E_mu||_(H^1) -> 0.

Write d_mu(s)=E_mu(tau s). Dilation preserves the L1 norm of its inverse Fourier transform, as do modulation and reflection. On 0<=s<=2L,

    N(s)-exp(-tau s)-c_mu exp(-tau(2L-s))
         = d_mu(s)+c_mu conj(d_mu(2L-s)).                (3)

This identity, interpreted as reflection/conjugation on the real axis, also holds in a small real open neighborhood of the closed band because the extensions agree with the original analytic expressions near the endpoints. Hence the right side is a smooth extension of the multiplier error with inverse Fourier L1 norm o(1). Multiplication by exp(i kappa s) merely translates its kernel, so no bound on kappa is required.

Every h in B_L has distributional Fourier support [-L,L] by the classical Paley–Wiener theorem for bounded entire functions of exponential type (or the distributional Paley–Wiener–Schwartz theorem with its polynomial growth bound). The multiplier error may therefore act by convolution with the smooth extension's inverse Fourier kernel, whose L1 norm is o(1). The equality on an open neighborhood of the spectral support handles endpoint-supported distributions without assuming a Fourier measure. The same holds on any fixed horizontal line. To justify the infinite-order operator, Cauchy's estimate with radius n/L gives uniform horizontal-line bounds on |h^(n)| by C exp(L|y|)(eL)^n (a larger constant handles n=0). The shifted symbol series P(mu(D+b)) converges absolutely and uniformly on each bounded strip and compact complex mu set. Its distributional multiplier is P(mu(b+i lambda)), by Taylor expansion and smooth convergence of the symbol on the compact band. These observations also justify using the shifted horizontal lines, or direct analytic continuation of the convolution identity from the real axis.

Put g_+(z)=exp(iLz)h(z), g_-(z)=exp(-iLz)h(z), bounded respectively in the upper and lower half-planes. Multiplying (3) by C_- exp(i kappa s) and identifying the exponential multipliers as complex translations proves the uniform asymptotic formula

    P(mu(D+b))h(z)/|C_-|
       = (C_-/|C_-|) exp(-iLz) g_+(z+kappa+i tau)
         + (C_+/|C_-|) exp(iLz) g_-(z+kappa-i tau)
         + o(1),                                        (4)

uniformly over every fixed horizontal strip, including its whole real extent. For example the first term before normalization is C_- exp(i kappa L-tau L) h(z+kappa+i tau), since its multiplier is C_- exp(i kappa(lambda+L)-tau(lambda+L)). The upper endpoint term is the conjugate counterpart. The bound for the error is the L1 kernel bound times sup |h| on the chosen strip. This is the key new mechanism.

## 3. Eventual reality, including polynomial envelopes

When h is real and of sine type, for every real x and tau>=Y0,

    c <= |g_+(x+kappa+i tau)| <= C.

The bounded analytic upper-half-plane function g_+ has |g_+'(z)|<=2C/Im z for Im z>0 by Cauchy's estimate on the disk of radius Im z/2; the analogous bound holds for g_- below. Consequently on every fixed-radius disk |z-x|<=R around any real x, (4) differs by o(1), uniformly in x, from the real sinusoid

    S_x(z)=a_x exp(-iLz)+conj(a_x) exp(iLz),
    a_x=(C_-/|C_-|)g_+(x+kappa+i tau),  |a_x|>=c.       (5)

The uniform lower bound on |a_x| and the fixed frequency L make this a uniform Rouché comparison. For any finite strip height A, choose eta in (0,min(1,pi/(4L))). The magnitude of S_x on the boundaries of disks of radius eta about its real simple zeros, and on the complement of those open disks within |Im z|<=A, is at least a positive constant independent of x and a_x (divide by |a_x| and use one cosine period). If an output zero z lies in this strip, set x=Re z. For large mu, (5) forces z to be within eta of one of those real centers; that disk is contained in |w-x|<=A+2eta+1. Rouché on the disk gives exactly one zero counted with multiplicity, necessarily real and simple by real conjugation symmetry. Thus all output zeros within the strip are simple and real.

For f as in Theorem A, the polynomial factor and the sine-type lower bound ensure that for sufficiently large |y| the leading term z^d h_d(z) dominates all lower powers, uniformly in x (|z|>=|y|). Thus f has no zeros outside some S(A), is nonzero and of exponential type (order at most one), and its Hadamard product puts it in the source S(A). Standard strip preservation for LP symbols of order <2 (Cardon 2015, arXiv:1401.0237, introduction and Definition 1.2) applies, giving zeros of P(mu D)f only in this same strip unless the output is zero. This uses precisely the zero-Gaussian symbol case, with no Gaussian convergence obstruction.

By the Leibniz formula and absolute convergence of the operator series,

    G_mu(z):=exp(-bz) P(mu D)f(z)
      = sum_(j=0)^d sum_(l=0)^j binom(j,l) z^(j-l)
                      mu^l P^(l)(mu(D+b)) h_j(z).

For fixed mu, this is a polynomial envelope with leading coefficient P(mu(D+b))h_d in B_L and all lower coefficients in B_L. If d=0, (5) directly proves global eventual reality. If d>0, for sufficiently large fixed mu, divide G_mu(z) by z^d |C_-| on fixed-radius disks about large |x|, and the lower-envelope terms tend uniformly to zero as |x|->infinity. The same Rouché argument proves all zeros with sufficiently large |Re z| are simple and real. Since all zeros lie in the original bounded strip, only a finite number of nonreal zeros remain. To see the output never vanishes identically, use the high-line estimate in the next section, valid for every fixed positive mu (also P(0)≠0 at mu=0). This proves Theorem A.

## 4. Bounded difference of total zero counts

For any compact real parameter interval 0<=mu<=M, there is a uniform high-line estimate, independent of (4):

    exp(iLz) P(mu(D+b)) h_d(z)
          = P(mu(b-iL)) g_+(z) + o(1)    as Im z->+infinity,       (6)

uniformly in Re z and mu. Indeed by conjugating the operator by exp(-iLz), expand the symbol at mu(b-iL). The fixed-order derivatives of bounded analytic g_+ at high y tend to zero uniformly by Cauchy on radius y/2. For all k and y>=0, g_+ has a uniform bound |g_+^(k)(x+iy)| <= C(e*2L)^k from its global exponential type bound and Cauchy (on a circle of radius k/(2L), the growth is at most C exp(k), since g_+ is bounded above the real axis). For mu compact, the entire-symbol Taylor coefficients give uniformly summable tails. This proves (6); below use reflection. The leading coefficient of G_mu is therefore bounded below by a uniform positive multiple of exp(L|y|) for large |y|, since the nonzero P(mu(b-iL)) is bounded away from zero on [0,M]. The lower polynomial-envelope coefficients have uniform B_L bounds, so

    G_mu(z)/(z^d h_d(z)) = P(mu(b-iL))+o(1)   as Im z->+infinity,

uniformly in x,mu, and the lower-line counterpart holds. In particular each G_mu is nonzero.

Fix M sufficiently large as in Theorem A. Choose Y>A large enough that on the entire lines y=±Y the ratio G_M/G_0 stays in a disk about the corresponding nonzero constant P(M(b∓iL))/P(0) with radius less than half its modulus. The horizontal net argument changes of G_M and G_0 along any interval differ by a bounded amount because their ratio has a bounded continuous argument on this disk. No claim about an absolute O(1) error in the sine-type total zero density is needed.

For the vertical sides, normalized functions (1+|x|)^(-d) G_mu(x+iw), w complex in any fixed bounded disk, are uniformly bounded for x real and mu in [0,M]. At w=Y, their modulus is uniformly bounded below by a positive constant, by the high-line estimate. For w real, the real and imaginary parts are restrictions of entire functions of w (use the conjugate-reflected entire function); one component at w=Y has absolute value at least a fixed positive constant. Jensen's formula on two concentric disks centered at Y of radii >2Y and a larger fixed radius bounds the number of zeros of this component on [-Y,Y], uniformly in x and mu. On a zero-free vertical side for G_mu, split the interval at those component zeros. Within each open subinterval the curve is in a fixed open half-plane, so its net continuous argument change has absolute value at most pi; endpoint limits preserve this estimate. Therefore the vertical argument change is bounded independently of x. Apply the argument principle at mu=0,M on rectangles with sides l,R avoiding the real projections of their zeros. With N_all counting all zeros with multiplicity in l<Re z<R, this proves

    |N_all(M;l,R)-N_all(0;l,R)| <= C_M                     (7)

uniformly in l,R. All zeros lie within ±Y. The argument works whether or not h_d has extreme Fourier atoms.

## 5. Compact parameter-pair zero count and no loss of real density

Define for x real, as entire functions of complex mu,

    A_x(mu)=(1+|x|)^(-d) G_mu(x),
    B_x(mu)=(1+|x|)^(-d) G'_mu(x).

These pairs form a locally bounded family by the explicit envelope formula. Any sequence of x's has a subsequence for which the pair converges locally uniformly to a pair not both identically zero. To prove this, if x stays bounded take x->x0; otherwise take x_n->±infinity along one sign. The normalized translated inputs

    u_n(z)=exp(-b x_n)(1+|x_n|)^(-d) f(x_n+z)

have a locally uniformly convergent subsequence, by Montel and their common polynomial/exponential bounds. For unbounded x, lower envelope powers vanish locally and the limit is exp(bz)(±1)^d h_*(z), where h_* is a translation limit of h_d. The uniform sine-type lower bound at y=Y ensures h_* nonzero. For bounded x the limit is just a nonzero multiple of a translate of f. In both cases u_* is nonzero and has a common bound C(1+|z|)^d exp(|b||Re z|+L|Im z|). Cauchy estimates as above, with the harmless polynomial factor (or increasing the exponential type bound by one), imply local uniform convergence of P(mu D)u_n and its first z derivative on compact (mu,z) sets. The limit pair is (P(mu D)u_*(0), (D-b)P(mu D)u_*(0)).

Here is why this pair cannot vanish identically. Write p_j=P^(j)(0)/j!. There are no two consecutive zeros among p_j. In fact P^(j) is LP with infinitely many real zeros, hence nonzero by Rolle and LP closure. Its log derivative has strictly negative derivative off its zeros. Therefore a multiple zero of P^(j+1) must be inherited from a zero of P^(j) with one larger multiplicity; applying this backward rules out P^(j)(0)=P^(j+1)(0)=0 since P(0)≠0. Identically zero limit pair would imply p_j u_*^(j)(0)=p_j u_*^(j+1)(0)=0 for all j. Since p_0≠0 and each adjacent pair has a nonzero member, all derivatives of u_* at zero vanish, contradiction.

It follows that there is a fixed finite K such that for every real x, at least one of A_x,B_x is not identically zero and has at most K zeros in [0,M]. Otherwise choose a sequence for which both components have unbounded zero count or are identically zero. The compactness statement gives a subsequential nonzero limit component. Choose a disk containing [0,M] with zero-free boundary for that component; Rouché gives bounded zero counts along the subsequence, contradiction. This compact-hull parameter-pair argument replaces the finite-dimensional span used by the Director. It also handles a parameter component which is identically zero (e.g. even symbol applied at the center of an odd function), without erroneously demanding its individual zero count be bounded.

Assume now that no positive parameter has a multiple real output zero. Then W(x,mu)=G_mu(x)+i G'_mu(x) is nonzero for all real x and mu>0. Its continuous argument along a horizontal segment at fixed mu changes by -pi times the number of real zeros there, up to an error of absolute value at most 2pi, since each crossing of the imaginary axis occurs at a simple real zero and is clockwise: at a zero the argument derivative is Im(W'/W)=-1. Between consecutive crossings the argument stays in a half-plane of width pi. This argument requires only simple real zeros, not strict Laguerre monotonicity away from them. On the vertical parameter segment at fixed x, split by the zeros of the selected component with at most K zeros. On each open piece the argument changes by at most pi in magnitude, and W is everywhere nonzero there; thus total net change on any subinterval [epsilon,M], epsilon>0, is bounded by (K+1)pi. Since W is a continuous nonvanishing function on the rectangle [l,R]x[epsilon,M], its boundary winding is zero. Comparing the four sides gives

    |N_real(M;l,R)-N_real(epsilon;l,R)| <= C'_M

with constant independent of endpoints and epsilon. Here simple zeros at positive parameters are counted once. Choose endpoints as in (7); for fixed l,R and small epsilon, no real zero lies at an endpoint, by G_epsilon->G_0. Also all real zeros of G_epsilon inside the interval are confined to small disjoint complex disks about the real zeros of G_0 there, by uniform convergence on the remaining compact real interval; Rouché bounds their total by N_real(0;l,R) counted with multiplicity. Thus

    N_real(M;l,R) <= N_real(0;l,R)+C'_M.                  (8)

By Theorem A, G_M has finitely many nonreal zeros overall. Combine (7),(8):

    N_nonreal(0;l,R)
        = N_all(0;l,R)-N_real(0;l,R)
        <= N_all(M;l,R)+C_M - N_real(M;l,R)+C'_M
        <= N_nonreal(M)+C_M+C'_M,

where N_nonreal(M) is the total finite nonreal count over the whole complex plane. Taking expanding intervals with endpoints outside the countable excluded set shows f has only finitely many nonreal zeros. By its S(A) factorization it belongs to LP*: extract the real polynomial of its nonreal conjugate pairs and absorb their canonical exponential factors into the real linear exponent. Theorem B of [A50's finite-defect manuscript](full-lpstar-residue-detection-agent50.md) now implies that a non-LP f has a zero or multiple real output at some positive mu, contradiction. This proves Theorem B. For d=0 we even have N_nonreal(M)=0. Multiplication by exp(bx) preserves multiplicity and scales the Laguerre expression by exp(2bx), so the source's strict inequality is covered.

## 6. Evidence, scope and next frontier

[Lean scalar companion](SineType15.lean), exact blob 99ffa97f0a74bf1dd61e6f162710c7532b2ee8c4: nine declarations, Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, all PASS with only propext, Classical.choice, Quot.sound. It checks adjacent coefficient coverage, endpoint factor norm/derivative algebra, cutoff and removed-factor bounds, the finite-defect count inequality, and exponential gauge Laguerre identity. Fourier distribution theory, analytic estimates, winding, and A50's finite-defect proof remain mathematical proofs in prose.

A literature screen for sine-type inputs and infinite-order LP differential operators, including Cardon 2015 (arXiv:1401.0237), Cardon–de Gaston 2005 (doi:10.1016/j.jmaa.2004.07.032), and the original Csordas–Escassut question, did not identify this endpoint concentration estimate or the detection theorem. Standard Fourier, LP preservation, and argument-principle facts are credited; no independently cleared priority is asserted. The result is not the full OP3.3. It does not assume uniform real zero gaps, positive symbol curvature, bounded symbol zero density, atomic Fourier spectra, or finitely many nonreal input roots. The remaining general case includes S(A) inputs with unbounded Gaussian/real-axis growth or vanishing normalized sine-type lower bounds, where the compact translation hull may contain the zero function and the local sinusoidal amplitude can collapse. Independent review requested.
