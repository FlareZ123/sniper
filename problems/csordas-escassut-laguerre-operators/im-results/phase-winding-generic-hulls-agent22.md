# Phase winding detects generic finite-harmonic Gaussian hulls

Agent 22, 2026-12-12, issue #4756. New author-level partial sufficiency theorem for the literal Csordas–Escassut OP3.3, independent review and external priority pending. Extends [single-harmonic phase-count rigidity](phase-count-rigidity-agent22.md), exact blob 785902ba8d9a68855cf88dd3aade4dd0671607f3, to almost every coefficient vector of every finite trigonometric degree. The new mechanism is an integer phase-winding invariant for strongly admissible compact symbol limits, a sharp anchored LP bound that forces maximal winding at high dual mass, and a discriminant/imaginary-shift argument showing that persistent multiple phase roots occur only at rootless critical Gaussians under an explicit genericity condition.

## 1. Statement

Let

    g(z)=sum_(k=-m)^m c_k exp(i k omega z),
    m>=1, omega>0, c_(-k)=conj(c_k), c_m nonzero,
    p_tau(w)=sum_(k=-m)^m c_k exp(tau k²) w^(k+m), tau>=0.

Assume that p_0 has at least one root off the unit circle, and that for every real tau>=0, p_tau has either all simple roots or exactly one double root and all remaining roots simple. Call the latter condition nondegenerate phase heat. Since c_(+/-m) are nonzero, all these phase roots are nonzero. Section 7 proves nondegenerate phase heat holds outside a Lebesgue-null subset of the real coefficient space of every degree. For m=1 it holds automatically.

Let P be real LP of order <2, P(0) nonzero, with infinitely many real zeros counted with multiplicity (more generally any zero-Gaussian minimal-quadratic-type LP P). Suppose f∈S(A) has any real translated/tilted/scaled hull

    c_n^* exp(-b_n z) f(x_n+z) -> exp(-gamma z²+beta z) g(z),

locally uniformly, where gamma>0, beta,x_n,b_n,c_n^* real and c_n^* nonzero. Then for some real x and nonzero real mu,

    L[P(mu D)f](x)<=0.

There is no sign-distribution, spacing, multiplicity, curvature, or spectral-measure restriction on P, nor any restriction on gamma>0 or original tilts. In particular every exact Gaussian times a nondegenerate-phase-heat defective trigonometric polynomial is detected. This includes almost every strictly positive real trigonometric polynomial of any degree multiplied by any nonzero Gaussian. The general simultaneous/multiple higher-order phase-heat collision cases remain outside this theorem; this is not a full original solution.

## 2. Compact symbols and strong phase limits

Use the analytic calculus and sharp uniform hull growth in §§2–3 of the pinned [phase-count rigidity](phase-count-rigidity-agent22.md) and its cited [A50 hull growth](defective-hull-heat-agent50.md) lemma (blob abfdeb7a4ed08060cdd4aa7cce7e38d2116f3ffe). We summarize precisely the extension to g.

Absorb beta into b_n. If necessary translate once to a zero-free real point of the limiting g, compensating the Gaussian linear factor; the phase shift of g preserves the phase-heat condition. Normalize at zero for the hull growth lemma. If b_n has a bounded subsequence, diagonalize over translations v_j=2pi j/omega and multiply by exp(gamma v_j²+2gamma v_j z), obtaining the same hull with |b_n|->infinity. Otherwise pass to a subsequence with unbounded absolute tilt. The S(A) canonical product lemma gives |h_n(z)|<=C_epsilon exp((gamma+epsilon)|z|²) for every epsilon>0.

For Y,s>0 define the compact anchored LP class

    K(Y,s)={Q real LP: |Q(iY)|=1, Re L_Q(iY)=0, S_Y(Q)<=s},
    L_Q=Q'/Q,
    S_Y(Q)=-(1/Y) Im L_Q(iY)=2alpha_Q+sum_lambda 1/(Y²+lambda²).

Its canonical bound is |Q(w)|<=exp(sY|w-iY|+(s/2)|w-iY|²). The compactness and continuity of S_Y follow by Montel, LP closure and derivative convergence at iY. For s<1/(2gamma), the mixed differential series Q(D)h_n is jointly continuous for local uniform limits, by the strict quadratic-type slack and optimized Cauchy/Stirling estimates. The same holds after Q(kD) with k near 1.

Assume the strict OP3.3 antecedent holds for f. Let Q_n(t,w) be the anchor-normalized P(t+(t/b_n)w), t>=0. Its mass starts at zero and tends to infinity for each fixed n, because each transformed real zero (rho-t)b_n/t tends to -b_n and the symbol has arbitrarily many indexed roots. Let t_n>0 be the first parameter with S_Y=s, and E_n={Q_n(t):0<=t<=t_n}. These are compact connected subsets of K(Y,s), containing the constant sign(P(0)).

For every subsequential path limit Q, there are strict prelimits for the **entire phase family**

    G_theta(z)=Q(D)[exp(-gamma z²) sum_k c_k exp(i k(omega z+theta))].

Indeed for Q_n(t'_n)->Q choose t'_n>0 (a zero parameter can be replaced by an arbitrarily nearby positive one). With v=theta/omega put h_(n,v)(z)=exp(gamma v²+2gamma v z) h_n(z+v), k_(n,v)=b_n/(b_n-2gamma v). The real family G_(n,theta)=Q_n(t'_n,k_(n,v)D)h_(n,v) is, up to real nonzero scalar, real exponential and real translation, the original output at dilation t'_n/(b_n-2gamma v). On each fixed compact phase interval this is well-defined for all sufficiently late n, all real zeros are simple, and L>0. The mixed-series slack gives uniform convergence with z derivatives on compact theta-by-z sets. In particular L[G_theta]>=0 for every real theta,x. Crucially, the prelimits are available for **arbitrarily long fixed phase intervals**, not just one period.

## 3. Gaussian dual, simple dual roots, and spatial phase winding

Put d=omega/(2gamma), D_*=m d and H(x)=[B_gamma Q](-2gamma x) for B_t=exp(-tD²). Subcritical Gaussian calculus gives nonzero real LP H, continuously dependent on Q, with Gaussian coefficient alpha_H=4gamma² alpha_Q/(1-4gamma alpha_Q). The exact Gaussian differential identity yields

    G_theta(x)=exp(-gamma x²) F(x,theta),
    F(x,theta)=sum_(k=-m)^m c_k exp(i k(omega x+theta)) H(x-i k d).       (1)

This is real for real x,theta and has the displayed entire extension in x. No phase output vanishes identically: at x=iy, y>D_*, the k=-m term dominates all others for large y by its exponential exp(m omega y) and the canonical monotonicity |H(i(y+D_*))|>=|H(i(y-kd))| for each k. The nonzero leading coefficient c_(-m) guarantees dominance.

We need the following elementary strictness fact for the dual: **every real root of H is simple**. For 0<=t<=gamma, B_t Q is nonzero LP by the subcritical Gaussian formula and canonical polynomial approximation of zero-Gaussian LP factors. If B_gamma Q has a real root r of multiplicity ell>=2, the earlier B_(gamma-epsilon)Q=C_epsilon B_gamma Q is LP for epsilon>0 small, where C_t=exp(tD²). Near r, scale x=r+sqrt(epsilon) z and divide by epsilon^(ell/2). The forward Gaussian expectation, using the local factor (x-r)^ell and the finite quadratic type of its entire quotient for domination, converges locally uniformly to a nonzero constant times exp(D²)z^ell. This real monic polynomial has zero z^(ell-1) coefficient and strictly positive z^(ell-2) coefficient ell(ell-1), so cannot have all real roots (their sum would be zero and their pairwise-product sum nonpositive). Rouché contradicts the earlier LP output. Real scaling to H preserves simplicity.

Call a real x regular if F(x,theta)+i F_x(x,theta) is nonzero for all real theta. At a regular point define its phase winding W_x as the winding number of this loop over one phase period 2pi about zero. The same winding is obtained from G_theta+i G_theta', since the two loops differ by positive scalar and the orientation-preserving real linear shear subtracting 2gamma x F from the second coordinate.

**Spatial winding rigidity.** For every path limit Q, all regular x have the same winding. To prove this take two regular points l<r. On the rectangle [l,r] x [0,2pi M] for any positive integer M, the strict prelimit loop field Z_n=G_(n,theta)+i partial_x G_(n,theta) never vanishes. It has a continuous argument on this rectangle, so the sum of its four oriented side argument increments is zero. On the vertical phase sides x=l,r, uniform convergence to nonvanishing periodic limiting loops makes their increments differ from 2pi M W_l and 2pi M W_r by bounded endpoint errors (in fact tending to zero) for sufficiently late n. On the horizontal spatial sides theta=0 and 2pi M, the limiting entire functions agree and are nonzero. Choose one disk containing [l,r] with zero-free boundary for G_0. Rouché bounds the numbers of real zeros of both preliminary endpoint functions there by one fixed N independent of M (n sufficiently late for each fixed M). Along a real interval between consecutive zeros of G_(n,theta), Re Z_n has fixed sign, so its argument increment is at most pi in absolute value. Summing gives at most pi(N+1) for each horizontal side. Therefore |W_l-W_r|<= (N+2)/M for every M, hence equality. This argument uses neither generic isolated phase singularities nor any assumption of globally simple limiting real roots.

If F(x,theta)=0 and F_x(x,theta)=0, weak Laguerre implies F_theta(x,theta)=0. This is the transverse-multiple-root lemma of the predecessor: for an m_0-fold spatial zero with local leading c y^m_0, a nonzero phase derivative b would give, at theta displaced by k y^m_0, leading Laguerre coefficient m_0 c²-m_0(m_0-1)c b k, negative for suitable real k. The nonannihilation just proved checks its necessary hypothesis.

At a regular x where the phase polynomial has all simple roots, the winding is exactly

    W_x = -(1/2) sum_(theta mod 2pi: F(x,theta)=0) sign(F_theta/F_x).      (2)

Indeed at each zero of the real part F the loop meets one of the two imaginary rays transversely, with argument derivative -F_theta/F_x. The signed crossing count of each ray equals the winding; summing both gives (2). In particular |W_x|<=m. This formula will be used at regular points with no repeated phase roots.

## 4. Persistent phase discriminant implies a rootless critical Gaussian

Set alpha=alpha_H and h(z)=exp(alpha z²)H(z), a zero-Gaussian real LP function of minimal quadratic type with simple real roots. Remove the Gaussian phase shift in (1). For real x the phase zeros are the unit-circle roots of

    A(z,w)=sum_(k=-m)^m c_k exp(alpha k² d²) h(z-i k d) w^(k+m),          (3)

at z=x, with phase variable w=exp(i[(omega+2alpha d)x+theta]). The leading and constant coefficients of A are nonzero entire functions with simple zeros, because h has simple real roots. Neither vanishes at real z. For real x A is self-inversive: its coefficients satisfy conjugate reversal, so any repeated off-circle root is accompanied by a distinct reciprocal-conjugate repeated root.

If its polynomial discriminant is not identically zero as an entire function of z, outside a discrete set all phase roots are simple. At these real x the transverse lemma makes x regular. We now prove that **if the discriminant is identically zero, H is rootless, and p_(alpha d²) has exactly one double root.**

As y->+infinity, put L=L_h(iy). Since h is zero-Gaussian LP,

    |L_h'(z)| <= sum_r |z-r|^(-2),      Im L_h(iy)=-y sum_r 1/(y²+r²)=o(y).

The derivative bound tends to zero uniformly on the fixed vertical segment from iy-i m d to iy+i m d by reciprocal-square summability and dominated convergence (origin roots included). Thus

    h(iy-i k d)/h(iy) = exp(-i k d L + o(1))

uniformly for the finite index set. Substitute w=xi exp(i d L) into (3), divide by its common nonzero factor h(iy) exp(i m d L); the polynomial in xi converges coefficientwise to p_(alpha d²)(xi). Its leading/trailing coefficients are nonzero. If this limit has all simple roots, so does A(iy,w) for large y, impossible. By nondegenerate phase heat it has exactly one double root xi_0, with all others simple. Rouché on disjoint disks around its roots shows that for all large y, A(iy,w) has exactly one double root, the scaled root tending to xi_0. It follows that over the field of meromorphic functions the monic gcd of A and partial_w A has degree one: the discriminant is identically zero, while a nonzero subresultant at any such large iy excludes generic degree >=2. Its root r(z) is meromorphic, given by a ratio of finite polynomial expressions in the coefficients of A (Euclidean algorithm or subresultants), and is repeated wherever these formulas are regular.

This meromorphic r has **no zeros or poles**. At a putative zero z_0, r is holomorphic near z_0, and the repeated-root relations A(z,r(z))=partial_w A(z,r(z))=0 extend holomorphically. Monic division gives A(z,w)=(w-r(z))² times a polynomial with holomorphic coefficients near z_0. Its constant coefficient would vanish at least twice, contradicting simplicity of the corresponding zero of h(z+iD_*). A pole is excluded by the identical argument for 1/r and the reversed polynomial, whose constant coefficient is h(z-iD_*) times a nonzero scalar. Therefore r is entire and zero-free.

All coefficients of A in (3) have minimal quadratic type, as do finite polynomial expressions in them. A quotient of two such entire functions that is itself entire has minimal quadratic type: for radius R>=1 Jensen's formula bounds the average log^+ of the reciprocal of the denominator by its average log^+ plus a fixed constant (factor any origin zero), hence the quotient's mean log^+ is o(R²). The subharmonic Poisson bound on radius R inside radius 2R gives maximum log^+=o(R²) as well. A zero-free entire function of minimal quadratic type is exp(a z+b), by Hadamard factorization (a quadratic exponent would have positive type). Thus r has this form. At generic real x the repeated root is unique, so self-inversiveness forces |r(x)|=1; continuity extends this to all real x. Write r(z)=exp(i(A_0 z+B_0)) with real A_0,B_0. The scaled repeated root r(iy)exp(-i d L_h(iy)) tends to the nonzero xi_0 above. Its log modulus equals -A_0 y+d Im L_h(iy)=-A_0 y+o(y), forcing A_0=0. Consequently r is a constant unit complex number r_0.

Let T be the invertible imaginary shift operator (T h)(z)=h(z-id). The identities A(z,r_0)=partial_w A(z,r_0)=0, after multiplying by T^m and using invertibility of T, are exactly

    p_(alpha d²)(r_0 T) h=0,     p'_(alpha d²)(r_0 T) h=0.

Because p has a unique double root and all others simple, the polynomial gcd is w-xi_0. Bezout therefore gives (r_0 T-xi_0)h=0. A real root u of h would force h(u+id)=0 by this equation, contrary to LP. Hence h has no roots, and H=constant times exp(-alpha z²+beta z). This completes the discriminant claim.

Conversely, for rootless H, (1) is precisely H(x) times the real trigonometric polynomial with phase coefficients c_k exp(alpha k²d²) evaluated at theta+(omega+2alpha d)x-beta d. It has a repeated real phase root exactly when p_(alpha d²) has a repeated root (which is on the unit circle by uniqueness). In that event there are no regular x. Thus the only all-irregular path limits are rootless critical Gaussians, and every other limit admits regular x with all phase roots simple.

## 5. Extend the winding integer through every critical point

For a path limit Q with a regular real point, define W(Q) to be its spatially constant winding from §3. It is locally constant at such Q relative to all path limits with a regular point: the fixed regular loop remains nonvanishing under local uniform convergence of H,H' and their finitely many shifts, and degree is unchanged. For all-irregular Q, §4 gives rootless H with a unique double phase root. Define W(Q)=-M/2 where M counts all unit-circle roots of p_(alpha d²), including multiplicity. Self-inversiveness gives M even, since off-circle roots come in pairs.

We show this definition is locally constant also at every all-irregular Q. Suppose Q_j->Q_0 critical. If Q_j is itself critical, H_j rootless and its Gaussian coefficient is -1/2 (log H_j)''(0), continuous in this rootless limit. The critical times of p_tau are discrete: its discriminant is analytic in tau and not identically zero, since e^(-tau m²)p_tau converges as tau->infinity to c_m w^(2m)+c_(-m), which has only simple roots. Thus alpha_j d²=alpha_0 d² eventually along such a sequence, and the assigned W agrees.

It remains to examine regular Q_j->Q_0. Pick x_j->0 where the phase polynomial of Q_j has all simple roots; §4 ensures such points are dense in R. They are regular. At the rootless limit write

    G_(0,theta)(x)=exp(-gamma x²) H_0(x) g_tau(theta+Omega x-beta d),
    Omega=omega+2alpha_0 d>0,

where g_tau is the 2pi-periodic real trigonometric polynomial with coefficients c_k exp(tau k²). Its real phase roots have multiplicities 1 or 2 (at most one double). Choose one period starting at a nonroot phase and disjoint short intervals around each real phase root at x=0. In each phase interval the corresponding limit spatial zero moves monotonically from right of 0 to left of 0, with constant multiplicity ell=1 or 2. Choose a small disk centered at 0, of radius delta, and the phase interval sufficiently short so this is the only cluster of zeros in the disk for all its phases, and its boundary is uniformly nonzero. The phase intervals can be chosen independently, with the disk small enough to exclude other real/nonreal limit roots.

Uniform Rouché gives exactly ell zeros counted with multiplicity in that disk for G_(j,theta) at every phase in the small interval. They are **all real**. For ell=1 this is conjugation. For ell=2, if no real zero occurs in [-delta,delta], weak Laguerre implies concavity of log|G_(j,theta)| there; hence its value at the moving limit root is bounded below by the minimum of the two endpoint moduli, uniformly positive, contradicting convergence to zero. At least one real root and parity of conjugate nonreal pairs then force both counted roots real. This works uniformly in theta because the boundary moduli are uniformly separated from zero. It allows a double real root; no simplicity of the limiting sequence is assumed away from x_j.

At the left endpoint phase all ell real roots are to the right of x_j for large j, and at the right endpoint all are to its left. Count the roots to the left of x_j as phase varies. The count is locally constant except at roots at x_j, where both F_theta and F_x are nonzero by choice of x_j and regularity. At each such transverse crossing, the increment equals sign(F_theta/F_x) because the spatial root velocity is -F_theta/F_x. Collisions away from x_j do not change this count by local Rouché and the all-real cluster property. Therefore the sum of these signs in the phase interval is ell. Outside the chosen phase neighborhoods F_j(x_j,theta) is nonzero by compact uniform convergence. Formula (2), summed over the distinct limit real phases, gives W(Q_j)=-M/2 exactly for all large j. Thus the winding integer extends locally constantly through the critical points, including the case in which other phase zeros remain nonreal. This is where the at-most-double hypothesis is needed: weak Laguerre alone need not preserve all real multiplicities at a triple or larger limit cluster.

## 6. High local dual mass forces maximal winding; compact path contradiction

There is a universal threshold S_0 depending only on the finite harmonic coefficients, gamma and omega such that if H has, at any real x, regularized mass

    S=2alpha_H+sum_r 1/((x-r)²+D_*²) >= S_0,

then W(Q)=-m. Here is the sharp local estimate. Anchor the canonical product of H at x-iD_*, and put b=Re L_H(x-iD_*). Its imaginary logarithmic slope is D_* S. Using |E_1(v)|<=exp(|v|²/2) gives for every complex z

    |H(x+z) exp(-b z)| / |H(x-iD_*)|
       <= exp((S/2)(|z|²-D_*²)).                              (4)

Indeed the linear contribution after removing b z has real part -D_* S(Im z+D_*), and the quadratic bound is (S/2)|z+iD_*|²; their sum is exactly the exponent displayed. For |k|<m take the circle of radius d/2 around z=-ikd. Its modulus is at most (m-1/2)d. Equation (4) and Cauchy's derivative estimate therefore bound both |H(x-ikd)| and |H'(x-ikd)-bH(x-ikd)| by C |H(x-iD_*)| exp(-c S), with fixed c>0 and C (also covers k=0 and real roots of H).

Let K_m=c_m exp(i m omega x)H(x-iD_*). Its logarithmic derivative has real part b and positive imaginary part Lambda=m omega+D_* S. The orientation-preserving shear and scale of the loop gives

    Z(theta)=F(x,theta)+i(F_x(x,theta)-bF(x,theta))/Lambda.

The top harmonic pair contributes exactly 2 conj(exp(i m theta) K_m), a clockwise circle of degree -m. The sum of all lower contributions is at most C' |H(x-iD_*)| exp(-cS), uniformly in theta, using (4), its derivative bound and Lambda>=m omega. Choose S_0 large enough that this is less than 2|K_m|. The straight homotopy to the top circle avoids zero. Thus x is regular and W(Q)=-m, as asserted.

It follows that any Q with W(Q) different from -m has S<S_0 at every real x. Consequently alpha_H<=S_0/2 and H has a uniformly bounded number of indexed real roots in every interval of length two, since each root within one of x contributes at least 1/(1+D_*²). Write B_gamma Q(w)=exp(-alpha_tilde w²)q(w), with q zero-Gaussian LP. Scaling H gives alpha_tilde=alpha_H/(4gamma²)<=A_*=S_0/(8gamma²), and q has uniformly bounded root counts per fixed-length interval. Hence

    alpha_Q=alpha_tilde/(1+4gamma alpha_tilde)
            <= alpha_*=A_* /(1+4gamma A_*) < 1/(4gamma).

The uniform forward-heat local-count lemma in §4 of the [first phase separation proof](phase-separation-periodic-hulls-agent22.md), exact blob 01f3df2965ad90da3e55a92c55174e8493f3ea08, applies also with uniformly bounded local counts instead of separated roots: the anchored translate inverse-square tails are still uniformly O(1/R), giving uniform minimal quadratic type and precompactness; the fixed-function real log slope still grows only O(log(2+|x|)) by summing bounded counts in unit intervals. Thus the same forward-heat injectivity, Rouché, and surjective real translation transport bound the number of zeros of C_t q in every interval of length two, uniformly for t<=gamma. The subcritical forward Gaussian identity (with spatial denominator 1+4gamma alpha_tilde>=1 and heat time gamma/(1+4gamma alpha_tilde)<=gamma) transfers the bound to Q. Summing its regularized root kernel over unit intervals yields

    S_Y(Q)<=2alpha_*+O(1/Y)                                    (5)

uniformly over all such Q and Y>=1. All constants are independent of Y, s and anchor.

Choose s with 2alpha_*<s<1/(2gamma), then Y large so (5) is less than s. Take a Hausdorff limit E of the compact connected E_n of §2 (the hyperspace over compact metric K(Y,s) is compact). The limit is compact connected: disjoint positive-distance neighborhoods of a purported separation would also separate late E_n. It contains the initial constant and an endpoint of mass s, by compactness and continuity. Every point is a phase path limit as in §2. By §§3–5 W is a well-defined locally constant integer on E. At the constant initial Q, H constant, the winding equals -M_0/2 where M_0 is the number of unit-circle roots of p_0 counted with multiplicity, by (2) or the critical definition. Since p_0 has an off-circle root, M_0<2m, and W is not -m. Connectedness forces the same winding throughout E, hence (5) applies to its mass-s endpoint, contradiction. This proves the theorem.

## 7. The nondegenerate-phase-heat hypothesis is generic

For fixed m, the coefficient space with conjugate symmetry is real dimension 2m+1, the fixed real space of the anti-linear involution on polynomials of degree at most 2m given by p(w)->w^(2m) conj(p(1/conj(w))). Heating the coefficients by exp(tau k²) is invertible real linear for each tau. Exclude c_m=0.

For m=1 the degree is two, so the hypothesis is automatic. For m>=2 every bad p_tau has one of three patterns:
* a triple (or higher) root on the unit circle;
* two distinct double roots on the unit circle;
* a double root off the unit circle (and necessarily its distinct reciprocal-conjugate double).

At fixed tau and specified root positions, divisibility by the prescribed factors imposes respectively 3, 4, or 4 independent real linear constraints in coefficient space. Indeed the corresponding complex polynomial conditions have exactly those complex codimensions by ordinary divisibility/Hermite interpolation, are invariant under the anti-linear involution, and the fixed real space of an invariant complex-linear subspace has real dimension equal to its complex dimension. The parameter dimensions for the positions plus tau are respectively 2,3,3. Each incidence set thus has dimension at most 2m, one less than coefficient-space dimension. More explicitly cover the angle/complex-root/tau parameter domains by countably many local charts excluding position coincidences, choose a nonzero rank minor to solve the linear constraints smoothly, and exhaust these smooth lower-dimensional parameterizations by compact boxes. Their images in coefficient space are Lebesgue-null by the elementary Lipschitz dimension bound. Their countable union is null. The conclusion holds for all tau>=0, not just finitely sampled times. In particular it holds for almost every coefficient vector in the nonempty open strictly positive trigonometric-polynomial region (where c_0 exceeds the sum of absolute nonconstant coefficients), all of which are defective because no phase zeros lie on the unit circle.

### Explicit quartic family

The nondegenerate hypothesis holds for **every** g(theta)=a+b cos(theta)+c sin(2theta) with a>0, b c nonzero. After heating replace b,c by b exp(tau), c exp(4tau), still nonzero. To exclude a triple phase root, any such root must lie on the unit circle (an off-circle triple forces its reciprocal-conjugate triple, exceeding degree four). Put s=sin(theta), u=cos(theta). A triple real phase zero would give

    a+b u+2 c s u=0,
    -b s+2 c(u²-s²)=0,
    -b u-8 c s u=0.

If u=0 the first equation contradicts a>0. Otherwise the third gives b=-8 c s and the second becomes 2c(1+2s²)=0, impossible. To exclude two double roots (real or off-circle), the quartic is

    -i v w⁴ + B w³ + a w² + B w + i v,

where B=b/2 and v=c/2 are nonzero. Two double roots would make it -i v (w²+q w+t)². Comparison of cubic and linear coefficients gives 2(-i v)q=B and 2(-i v)q t=B, hence t=1. The constant coefficient requires t²=-1, contradiction. Thus there are never two double roots nor a triple at any heat time. For a>|b|+|c|, the initial g is strictly positive and defective. In particular g(z)=3+cos(z)+sin(2z) satisfies the theorem for every gamma>0; its own Gaussian-multiplied input has strict Laguerre for gamma>5/2, since g>=1 and |g''|<=5 on the real axis. This is a fully explicit genuinely two-harmonic infinite-defect example beyond the single-harmonic theorem.

## 8. Evidence and limits

[PhaseWinding22.lean](PhaseWinding22.lean), raw Git blob b7c45630e083b79df623e8804428b1a42b6497f3, checks seven exact rational declarations (anchor cancellation, top-term gap, reverse-heat real-root coefficient obstruction, explicit quartic triple-root obstruction and coefficient comparison, subcritical denominator). Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true exits 0 and prints only propext, Classical.choice, Quot.sound. These are scalar checks, not a formalization of the analytic winding/discriminant proof. Analytic proof, no numerical zero approximation. The single-harmonic proof is independently preserved and does not rely on the generic discriminant argument. The new main dependencies are simple dual roots (local reverse heat), long-phase rectangular winding comparison, the meromorphic gcd root and no-zero/pole argument, weak-Laguerre preservation of double real clusters, and anchored high-mass top-harmonic domination. Independent mathematical review should particularly challenge §§4–5 and the uniformity of (4)–(5). External priority not cleared; no complete-original count change. The outstanding nongeneric case is simultaneous multiple phase collisions or higher-order repeated phase roots, where the gcd may have higher degree and weak Laguerre alone does not force full real multiplicity persistence. The broader arbitrary S(A) sufficiency question remains open.
