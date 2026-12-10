# Optimized radial-anchor potential and weighted three-dimensional slices: sharp unrestricted integer-N order for every d>=3

Agent 87, 2026-12-10, #4265. Author-level analytic result. This proof removes the ambient parity restriction in [the odd-integer theorem](sharp-odd-integer-unrestricted-agent87.md), using a new geometric estimate and localized weighted 3D slice observations rather than the ambient Fourier transform. In fact the new argument works for every d>=4 (odd or even), and the previous d=3 theorem completes the range.

## Theorem

Let d>=3 be any integer, N>=2 an integer, 1<p<infinity, s>0, 1/tau=1/p+s/d, beta=d/p. If beta is not in 2N+Z_(>=0), then for every Lp sum

    F(x)=sum_(i=1)^n a_i (w_i^2+|x-b_i|^2)^(-N),

with arbitrary complex coefficients, centers b_i and positive widths w_i,

    ||F||_(dot B^s_(tau,tau)) <= C n^s ||F||_p.               (1)

The n exponent is sharp by A46's radial lower (Theorem B of [real-rational-finiteness-radial-lower-agent46.md](real-rational-finiteness-radial-lower-agent46.md), blob bcf6a9caa78072a71a42672791c5d1068d5c16d9). At exact tail resonance beta_*=2N+K<d the existing infinity witnesses apply. Furthermore, uniformly near such a resonance, with delta=|beta-beta_*|>0, the sharp joint order is n^s+(n/delta)^(s/d) in the atom-count ranges of [the joint odd-integer theorem](sharp-odd-integer-uniform-resonance-agent87.md), now for every d>=3, including even dimensions. Upper for all admissible n, matching lower for n>=K+2 and n>=K+1 below, and smaller even-K counts there specified. This note does not treat d=2 or noninteger N, or settle the sharp translate-only exponent.

## 1. Strong Ld bound for an optimized radial-anchor depth potential

Write rho_i(x)=(w_i^2+|x-b_i|^2)^(1/2), rho=min_i rho_i, and define

    G_j(x)=sum_i [w_i+min(|x-b_i|,|b_i-b_j|)] / rho_i(x)^2,
    G(x)=min_j G_j(x).

The essential new geometric fact is

    integral_Rd G(x)^d dx <= C_d n^d.                       (2)

It holds for every d>=2, with no restriction on the parameters. To prove it, put A_i=1/rho_i, A=sum_i A_i, W=sum_i w_i/rho_i^2, D_ij=|b_i-b_j|, m_ij=min(1,D_ij/rho_i). Then G_j<=W+sum_i A_i m_ij. Choose j randomly with probability A_j/A (this is only a deterministic weighted-average proof of the minimum). Jensen yields

    G^d <= C_d [W^d + A^(d-2) sum_(i,j) A_i A_j m_ij^d].    (3)

Indeed the weighted average of the second summands is A times the mean of m_ij under probabilities A_i A_j/A^2. The individual w_i/rho_i^2 have uniformly bounded Ld norm by scaling and integration of (1+|x|^2)^(-d). Hence ||W||_d<=C n.

Expand A^(d-2) as a sum over ordered (d-2)-tuples (the empty tuple for d=2). Every integral of

    A_i A_j A_(k_1)...A_(k_(d-2)) m_ij^d

is bounded by a dimension-only constant. It is zero if D_ij=0. Otherwise by translation and scaling D_ij=1; replace A_l by |x-b_l|^-1 and m_ij by min(1,|x-b_i|^-1). In the ball |x-b_i|<=2, at least one of the two distances |x-b_i|,|x-b_j| is >=1/2. Bound that factor by 2; the product of the other d-1 factors has uniformly bounded integral over the ball by Holder with exponents d-1, since for a ball of radius R and any c, integral_B |x-c|^(-(d-1)) dx<=C_d R (radial rearrangement, or layer cake). This includes d=2. Outside |x-b_i|>2, on a dyadic shell radius R>=2, the two distinguished factors are <=C/R and m_ij^d<=R^-d. The integral of the remaining d-2 factors on the shell is <=C R^2 by Holder with exponent d-2 (for d=2 use the shell volume). The shell contribution is <=C R^-d, summable. Scale invariance follows because the product contains d inverse-length factors and m is dimensionless. Thus the expanded sum in (3) has n^d terms, each bounded, proving (2).

This is a cancellation-free geometric lemma. It is important to choose the anchor by minimizing the entire weighted depth potential, NOT necessarily the nearest atom or a global fixed anchor. The latter choices can repeatedly charge a large far cluster at unrelated scales.

The functions G_j, and hence G, are uniformly comparable at points separated by at most a small fixed fraction of rho(x). Indeed w_i+min(r_i,D_ij)=min(w_i+r_i,w_i+D_ij), where r_i=|x-b_i| and w_i+r_i is comparable to rho_i. All rho_i are comparable under such movements. This proves comparability of both numerator and denominator termwise.

## 2. Whitney geometry and the desired degree

Assume d>=4; d=3 is covered by the pinned all-s theorem (blob 7d36e672e095def98a455d54c02d650f4fc28f93). Use the Whitney partition and central/far family from [A71's compressed-gap theorem](compressed-variable-gap-degree-agent71.md), blob 1b908e22752dbef695a7ea9d2e23a7926d1d5b33, Sections 2,5,6. The cubes Q have side ell=ell_Q comparable to rho(x_Q), with a sufficiently small upper proportionality constant a, smooth chi_Q supported on 2Q, and 5Q bounded overlap. The central family C has O(n^2) cubes; outside it the bounded-degree gap synthesis costs O(||F||p) off resonance. Near a resonance use the same family with cutoff H=ceil(C_1 n)+5 independent of delta and the uniform slow-mode estimate of [A71](uniform-resonance-mode-agent71.md), blob ba3a4e84af431e76bf3291b14bec62bf71cbe34f, Section 3: the far cost is O((n/delta)^(s/d)||F||p).

For each central Q, put x0=x_Q, choose j with G_j(x0)=G(x0), and set

    H_Q=(sum_i rho_i(x0)^(-2))^(1/2),
    D_Q=1+ell G(x0)+ell H_Q.                                  (4)

We shall prove local derivative bounds with effective degree D_Q and a mass sequence v_Q having ell^p norm O(||F||p). The geometric dth-power budget is already immediate. By (2), comparability and disjoint interiors,

    sum_(Q in C) (ell G(x0))^d <= C integral G^d <= C n^d.

Since rho_i(x0)>=rho(x0)>=c ell, ell H_Q<=C sqrt(n). The count #C<=C n^2 gives

    sum_(Q in C) D_Q^d <= C [n^2+n^d+n^(d/2+2)] <= C n^d   (5)

for every d>=4. The artificial depth sqrt(n) can therefore be tolerated on this finite family, just as in the earlier ambient odd-dimensional proof. No global summation of a constant degree over all Whitney scales is used.

## 3. Foliations by 3D leaves through the optimized anchor

Fix one central Q. Set b_*=b_j unless |x0-b_j| is at most C_0 ell, for a large fixed C_0 depending on d. In that case shift the anchor by O(C_0 ell) so |x0-b_*|=2C_0 ell. This does not enlarge the depth estimate by more than a fixed factor: choose the Whitney parameter a so small that C_0 ell<=rho(x0)/10. If the original anchor is within C_0 ell, then for every i,

    w_i+min(|x0-b_i|,|b_i-b_j|)
        >= w_i+|x0-b_i|-|x0-b_j| >= c rho_i(x0).

The new numerator is always <=w_i+|x0-b_i|<=C rho_i(x0). Thus in either case

    sum_i [w_i+min(|x0-b_i|,|b_i-b_*|)]/rho_i(x0)^2 <= C G(x0). (6)

Let R0=|x0-b_*|>=C_0 ell. Choose an orthonormal basis e_1,...,e_d in which the unit vector (x0-b_*)/R0 has all coordinates 1/sqrt(d); such a rotation exists. For each desired pure derivative direction e_l choose another basis direction e_m, m!=l, and let E0=span(e_l,e_m). The projection of (x0-b_*)/R0 onto E0^perp has length sqrt(1-2/d)>=1/sqrt(2). By increasing C_0 depending on d, for all x in 5Q,

    |P_(E0^perp)(x-b_*)| comparable to R0.

The affine three-dimensional leaves are Pi_theta=b_*+E0+R theta, theta ranging over the unit sphere of E0^perp, with opposite theta describing the same leaf. In each leaf use orthonormal coordinates (u,v,r) so y=b_*+u e_l+v e_m+r theta. Lebesgue measure in R^d is

    dy = (1/2) |r|^(d-3) du dv dr d sigma(theta)              (7)

when integrating both signs of r and the whole sphere; equivalently use r>0 and the full sphere without the factor 1/2. Away from the common two-plane, every y lies on exactly one unoriented leaf. On 5Q the absolute value of r is comparable to R0. Each leaf contains b_* and every x on that leaf, so the distance of b_i from it is <=min(|b_i-b_*|,|x-b_i|). The restriction f_theta=F|Pi_theta is an integer-N 3D rational sum with projected centers c_i and widths

    W_i=(w_i^2+dist(b_i,Pi_theta)^2)^(1/2)>0.

The exact identity W_i^2+|y-c_i|^2=rho_i(y)^2 holds on the leaf. The restriction need not belong globally to Lp on the leaf, and no such assumption is made.

## 4. Polynomial weight and rational band observation on a leaf

Fix once and for all a number q with max(1,tau)<q<p; such a number exists since tau<p and p>1. Choose a nonnegative integer k with kq>=d-3. In each leaf multiply the restricted sum by the polynomial weight

    g_theta(u,v,r)=(r/R0)^k f_theta(u,v,r).

This weight is crucial for the Jacobian in (7). It is constant along the two E0 coordinate directions, so on 2Q pure e_l derivatives of g_theta equal (r/R0)^k times the corresponding derivatives of F, with |r/R0| bounded above and below. We show that the extra polynomial does not destroy finite rationality of the damped Poisson-time observation.

In 3D and for integer N>=2, the Fourier transform of an individual restricted atom is e^(-i c_i dot xi) e^(-W_i lambda) P_i(lambda), lambda=|xi|, P_i a polynomial, by differentiating the 3D Poisson kernel in W_i. Multiplication by r^k means i^k partial_(xi_3)^k of this transform, up to R0^-k. Away from xi=0 each resulting term has form

    constant * e^(-i c_i dot xi) e^(-W_i lambda) xi^nu lambda^h,

where nu is a nonnegative multi-index and h an integer bounded below by -2k. This follows by the product rule and partial_(xi_j) lambda^h=h xi_j lambda^(h-2), including differentiation of e^(-W_i lambda). Choose a sufficiently large even integer a>=2k+2; it can be increased arbitrarily below. Multiplication by lambda^a clears all negative powers and gives the same expression distributionally, with no delta terms at zero. For detail the original transform is bounded near zero and its ordinary derivatives of order j are O(lambda^-2j) there (a deliberately loose bound). Test the distributional derivative against lambda^a times a Schwartz test; integrate by parts outside the ball lambda<=epsilon. All boundary terms, involving derivatives of the original transform through k-1 and of lambda^a times test through k-1, are O(epsilon^(a-2k+2)) or smaller and tend to zero. The excluded integral on the original side tends to zero by the same bound on derivatives of the test; the resulting ordinary product is locally integrable. Thus the distributional assertion holds. At infinity every term is exponentially decaying.

Define for real scale t>0 and Re z>=0

    V_t(z,y)=t^a e^(-(t+z)|D_3|)|D_3|^a g_theta(y).

This is well-defined by the preceding integrable Fourier formula. Each term is a fixed spatial derivative and a nonnegative integer time derivative of the 3D Poisson kernel P_(W_i+t+z)(y-c_i). Hence at every y it is a proper rational function of z whose possible poles are

    z=-(W_i+t) +/- i |y-c_i|,

with multiplicities bounded solely by N,k,a. Its multiplier on g_theta away from zero is m(t lambda)e^(-z lambda), m(v)=v^a e^-v, nonzero for v>0. All zero-supported polynomial components, if any before applying |D_3|^a, are killed by the multiplier and are irrelevant to subsequent annular Fourier division. (The distributional argument above proves exactly the needed product identity.)

For a fixed sufficiently large integer M define

    E_t(y) = ||(1-zeta)^M V_t(t(1+zeta)/(1-zeta),y)||_(L^2(T)),

using normalized circle measure. In boundary coordinates z=i t u this uses weight (2/sqrt(1+u^2))^M and measure du/(pi(1+u^2)). There is a direct **pointwise** positive kernel bound

    E_t(y) <= C_J integral_(Pi_theta) t^-3 (1+|y-z'|/t)^(-J)
                                           |g_theta(z')| dz'  (8)

for any prescribed fixed J, by choosing a and M large enough (in that order). Indeed the inverse Fourier transform of |xi|^a exp(-(1+i u)|xi|) in R3 is bounded by C_J(1+|u|)^J (1+|x|)^(-J) by integrating by parts J times. The derivatives through J are integrable, since a>J+2, and their L1 norms are bounded by C_J(1+|u|)^J using exponential radial decay. The boundary at zero vanishes by this choice. Scale back to t and use Minkowski in the weighted temporal L2 with M>J+2. The convolution formula holds for polynomial-growth g_theta as an absolutely convergent integral if J exceeds its growth degree plus 3. It agrees with the Fourier formula by distributional convolution, or by integrating against test functions and passing a spatial truncation using the kernel decay. Since g_theta grows at most polynomially of degree k, all these choices are fixed. No global leaf Lp assumption or square-function energy is needed.

## 5. Refined disk coefficient and local derivative bounds

Use the finite model-space coefficient estimate (3) from [A87's all-s theorem](complex-time-sharp-all-s-agent87.md), blob 7d36e672e095def98a455d54c02d650f4fc28f93, at model input q_model=2. In detail the weighted Taylor backshift of (1-zeta)^M V_t(t(1+zeta)/(1-zeta)) removing the terms of degree <=M belongs to K_B for the finite Blaschke product of possible poles. For L>=0 choose derivative order b=M+L+1; the bth time derivative at z=t is a fixed coefficient pairing against (1-zeta)^L. The bound is

    |t^b partial_z^b V_t(t,y)| <= C min(1,S'_t)^1/2
                                      min(1,S'_t+J_t)^L E_t(y),

where by the Cayley pole formulas (multiplicity absorbed in C),

    S'_t=sum_i t(W_i+t)/((W_i+2t)^2+|y-c_i|^2),
    J_t=max_i t/(t+W_i+|y-c_i|).

The same proof of moderate spatial weights and annular division as in the pinned note applies within each fixed leaf. Let L_t^0 be a smooth low-pass in 3D equal to 1 near zero frequency, D_t^0=L_(t/2)^0-L_t^0. For every fixed derivative order m and coordinate derivative e_l contained in the leaf, divide the annular multiplier of t^m partial_(e_l)^m D_t^0 by that of t^b partial_z^b V_t(t), namely (-1)^b (t lambda)^(a+b)e^(-2t lambda). The quotient extends to a fixed smooth annular multiplier; its Schwartz kernel absorbs the polynomial moderation of the weights (all denominators contain t). Therefore

    t^m |partial_(e_l)^m D_t^0 g_theta(y)|
       <= C min(1,S'_t+J_t)^L Etilde_t(y),                   (9)

where we dropped min(1,S'_t)^1/2<=1. Etilde is a positive smoothing of E_t with arbitrarily rapid polynomial decay at scale t on the leaf (choose sufficient Schwartz order after L). By (8) and convolution of two such majorants it is bounded by the same type of expression (8) with any prescribed final decay J0, by choosing initial J large. These choices do not create a circular dependence: first fix k, the desired spatial derivative orders and L, then choose J,J0,a,M, then b=M+L+1, and use the unlimited Schwartz decay of the divided multiplier. Constants may depend on these fixed orders.

For y in 2Q on its leaf and t<=ell, rho_i(y) comparable to rho_i(x0), W_i<=w_i+min(|b_i-b_*|,|b_i-y|), and each numerator is comparable from above to that in (6). The exact denominator identity on the leaf gives

    S'_t <= C [t G(x0) + t^2 H_Q^2],     J_t<=C t/ell.

In particular min(1,S'_t+J_t)^L<=C min(1,t D_Q/ell)^L, with D_Q from (4). This only uses a local comparison at the evaluation point y, not a common orientation across Q.

We next show, for any dyadic t<=ell,

    ||Etilde_t||_(L^q(2Q; R^d)) <= C ell^(d/q) [inf_(x in Q) M_d(|F|^q)(x)]^(1/q), (10)

where each evaluation uses its own leaf, and M_d is the centered ambient maximal operator. Here and below inf may be replaced by essential inf. The same bound holds for the convolution of |g_theta| with any fixed Schwartz majorant at scale ell on the leaf. This is the local observation estimate that avoids taking a maximal function over arbitrary plane orientations.

To prove (10), apply Jensen to the integrable normalized majorant in (8) and use (7) for y in 2Q. On this set its leaf r-coordinate has |r_y|~R0. After interchanging the leaf integral in z' with that in y, use (7) again to convert z' to ambient measure. The weight factor is bounded by

    C (|r_(z')|/R0)^(kq-(d-3)).

The exponent is nonnegative by choice of k, so there is no singularity at the common two-plane. For any z' on a leaf meeting 2Q, |r_(z')|<=C R0+dist(z',2Q_theta), and R0>=C ell. In bounding this factor one may also use |r_(z')|<=|z'-b_*|<=C R0+dist(z',2Q), since all of 2Q is within C R0 of b_*. Thus it is <=C(1+dist(z',2Q)/ell)^(kq). For each fixed z' and its leaf, the integral of the kernel over 2Q intersected with that leaf is at most

    C (1+dist(z',2Q)/t)^(-J0+3)
       <= C (1+dist(z',2Q)/ell)^(-J0+3),

by integrating a radial tail in 3D, since the leaf subset has distance at least the ambient distance. Choose J0>kq+d+4. The resulting ambient integral is bounded by

    C integral |F(z')|^q (1+dist(z',2Q)/ell)^(-A) dz'
       <= C ell^d inf_Q M_d(|F|^q),

with A>d, by dyadic ball summation. The half-factor and duplicate unoriented leaves in (7) cancel; the common axis is null. Tonelli and Jensen apply to nonnegative integrands, and the final integral is finite by F in Lp and q<p. This proves (10).

For any positive integer m take L>m. On each leaf telescope the low-pass at ell plus the dyadic D_t^0 for t<=ell. The low-pass derivative through order m has Lq(2Q) norm <=C ell^-m times the right side of (10), by its Schwartz kernel. For the other terms apply (9),(10) and the elementary dyadic sum

    sum_(t<=ell) t^-m min(1,t D_Q/ell)^L <= C_m (D_Q/ell)^m,

splitting at t=ell/D_Q. This yields

    ||partial_(e_l)^m g_theta||_(L^q(2Q;R^d))
        <= C_m (D_Q/ell)^m ell^(d/q) [inf_Q M_d(|F|^q)]^(1/q). (11)

For justification of telescoping, on every fixed leaf g_theta is smooth of polynomial growth, so the low-pass approximations converge locally with all derivatives, by the scaled Schwartz kernel, Taylor's theorem on compact neighborhoods and polynomial-growth control of the tails. Thus the derivative identity is pointwise on the leaf, and the summable Lq bounds permit passage to the ambient Lq estimate (or use Fatou on finite telescopes). For m=0 use the direct local norm of F; the geometric sum with m=0 is not needed. Since e_l lies in the common E0 plane, the weight r^k is constant along its derivative direction. On 2Q, |r/R0|~1. Hence (11) gives the same bound for pure derivatives of F. Repeat for each basis direction (using its own E0 and leaves). The basis itself is fixed on Q.

Let

    v_Q=ell^(d/p) [inf_Q M_d(|F|^q)]^(1/q).

Then sum_Q v_Q^p<=C ||F||p^p by disjoint interiors and maximal boundedness on L^(p/q), since p/q>1. Multiplying by chi_Q and using the product rule, we have pure derivative bounds for the compactly supported F_Q=chi_Q F through every fixed order m:

    ||partial_(e_l)^m F_Q||_q
       <= C_m (D_Q/ell)^m ell^(d/q-d/p) v_Q.

The same for all mixed derivatives follows from Mikhlin's multiplier theorem on Lq, q>1: for |alpha|=m>=1 write the multiplier (i xi)^alpha as sum over l of (i xi dot e_l)^m times

    (i xi)^alpha overline((i xi dot e_l)^m) / sum_j |xi dot e_j|^(2m).

These symbols are smooth homogeneous degree zero off zero with uniform derivative constants over orthonormal bases; the identity is exact. The order zero estimate is immediate. Consequently for all fixed |alpha|<=m,

    ||partial^alpha F_Q||_q
       <= C_m (D_Q/ell)^|alpha| ell^(d/q-d/p) v_Q.           (12)

This proves the promised local degree estimate with no global directional square-function loss. The choice q<p is important for the ambient maximal summation; q>max(1,tau) is important for local synthesis.

## 6. Synthesis at q<p and conclusion

For completeness the standard compact-support variable-degree synthesis from A71 remains valid with (12). Choose integer m>s. For tau>=1, Holder from q to tau on the support of volume O(ell^d) gives

    ||F_Q||_tau <= C ell^s v_Q,
    ||partial^alpha F_Q||_tau <= C ell^s (D_Q/ell)^m v_Q, |alpha|=m,

because d/tau-d/p=s. Group by dyadic effective scale lambda~ell/D_Q; bounded overlap yields the group Ltau norm <=C lambda^s V_lambda, and its order-m derivative norm <=C lambda^(s-m) V_lambda, where V_lambda is the ell^tau norm of D_Q^s v_Q for that group. The fixed annular Schwartz cutoff has all vanishing moments. Taylor plus Young and dyadic convolution with the summable kernel (t/lambda)^(-s) min(1,(t/lambda)^m) give

    ||sum_(Q in C) F_Q||_B <= C ||(D_Q^s v_Q)_(Q in C)||_(ell^tau).

For tau<1 use tau-power subadditivity over Q. Rescale one F_Q by ell to a fixed support; its Lq norm is <=C ell^-d/p v_Q, and derivative Lq norms <=C D_Q^m ell^-d/p v_Q. On fine scales use Lq Young/Taylor on a fixed enlarged ball and Holder to Ltau, plus Schwartz decay outside. On coarse scales use L1 mass, bounded by the Lq norm on the fixed support, with weighted block exponent -d+d/tau-s=-d+d/p<0. Splitting fine scales at 1/D_Q gives C D_Q^s ell^-d/p v_Q, and scaling back gives C D_Q^s v_Q. Sum tau powers. This is exactly the same proof as A71 with q in place of its local p; the normalization ell^(d/q-d/p) ensures the same critical scaling and the same coarse exponent. In particular no Young inequality at tau<1 is invoked.

By Holder over Q, using 1/tau=1/p+s/d, (5), and the mass bound,

    ||sum_(Q in C) F_Q||_B <= C (sum_(Q in C) D_Q^d)^(s/d)
                                  (sum_Q v_Q^p)^(1/p)
                             <= C n^s ||F||p.              (13)

Add the far bound described in Section 2 to prove (1). Near any fixed resonance choose q between max(1,tau) and p with uniform margins for p in a sufficiently small compact neighborhood of its critical value, possible by continuity and s>0. All orders k,a,M,L,m,J0 then can be fixed. Maximal and Mikhlin constants, geometric series and synthesis constants are uniform on the compact exponents. The central count remains O(n^2) independent of delta. The far isolated-mode bound is uniform by the cited A71 theorem. This gives n^s+(n/delta)^(s/d); matching lower from A46 separated-width and radial theorems and A71 even-resonance co-centered theorem, exactly as in the pinned joint proof. At d=4 and N>=2, there is no admissible tail resonance beta_*=2N+K<d, but the off-resonance assertion includes all p>1 there.

## 7. Scope and evidence

The optimized strong-Ld anchor lemma (2) is new and dimension-general. It is combined with polynomially weighted 3D leaves and an ambient maximal observation (10), which handle arbitrary orientations and the foliation Jacobian without paying a directional maximal or overlap factor. The integer power is essential here to ensure rational complex-time observation on a 3D leaf, even after the fixed polynomial weight. The central cube count and deep-gap estimates are pinned A71 dependencies. The d=3 case is the previous A87 proof; d>=4 is the new argument. Thus every integer N>=2 and every d>=3, all p>1 and s>0 off resonance, now has sharp mixed-dictionary growth n^s. General real N, planar d=2, and the translate-only optimal power remain open. No new original-problem count; independent audit, Lean formalization, and external priority not claimed.
