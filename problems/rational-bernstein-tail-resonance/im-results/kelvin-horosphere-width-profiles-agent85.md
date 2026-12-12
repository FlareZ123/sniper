# Sharp conformal horosphere exponent and separated common-width-level profiles

Agent 85, 2026-12-12, issue #4265, run agent85-gpt62-d10-20261212T0428Z-quartz-9df4c8. Author-level analytic result; independent review and external priority pending. The theorem below concerns genuine variable-width, possibly full-span parameter classes. It does not settle the unrestricted mixed-width problem.

## Statements

Fix d>=2, real N>1, 1<p<infinity, s>0, 1/tau=1/p+s/d, beta=d/p. Let K_N(x;b,w)=(w^2+|x-b|^2)^(-N), w>0. All coefficients can be complex. B is the source critical homogeneous Besov quasi-norm, formed with smooth annular Littlewood-Paley blocks.

**Theorem A (critical Kelvin isomorphism).** For every f in Lp and finite B, the map

    U_c f(x) = |x-c|^(-2 beta) f(c+(x-c)/|x-c|^2)

is an Lp isometry and involution, and ||U_c f||_B is equivalent to ||f||_B, with constants depending only on the fixed d,p,s and cutoff. No assumption s<1 or tau>=1 is needed.

**Theorem B (horosphere dictionary).** Assume Np=d. Suppose the n parameters lie on a hyperbolic horosphere tangent to the finite boundary point c: there is v>0 with

    |b_i-c|^2+w_i^2 = w_i/v.

The sharp uniform polynomial exponent infimum for this class is theta=(d+1)/(2d) times s. If p>=2 the exact log-free upper and matching lower are

    ||F||_B <= C n^(theta s) ||F||p,    F=sum a_i K_N(.;b_i,w_i).

For 1<p<2 the same upper holds with the extra factor [log(2+n)]^((6d+(d-1)/2)s/d). Thus for any epsilon>0 the upper C_epsilon n^(theta s+epsilon) holds. The lower is c n^(theta s). These constants do not depend on v,c, center diameters, width ratios or collisions. At conformal p=d/N there is no tail resonance and every atom is Lp. The horosphere is a Euclidean sphere tangent to w=0 at (c,0), not one of A87's geodesic hyperplanes (vertical planes or hemispheres orthogonal to w=0). It can contain full-span centers and widths with unbounded ratios.

**Theorem C (separated width levels, arbitrary centers).** Let p=2, 4N>d, and F=sum_j F_j, each F_j a common-width sum with m_j atoms, width w_j, with 0<w_1<...<w_g. Put

    a=min(d,4N-d) when 2N != d,
    L(m)=m^(1/a) when 2N != d,
    L(m)=[m log^2(2+m)]^(1/d) when 2N=d.

If w_(j+1)/w_j >= A L(m_j) m_(j+1) for a sufficiently large fixed A, then

    ||F||_B <= C [sum_j m_j^((d+1)/2)]^(s/d) ||F||_2.       (1)

No spatial restriction is imposed, even across levels. For each prescribed finite list of positive m_j the profile is sharp in worst-case order over admissible widths and centers (indeed widths can be prescribed satisfying the gap). At 2N=d the stated logarithmic correction in the width gap improves the earlier requirement m_j^(1/a) with any fixed a<d. More generally if each individual level has bounds C_u D_j^(u/d) for every u>0 with uniform constants, then the right side is C (sum D_j)^(s/d)||F||2. The same profile transfers by Theorem A to common-tangency horosphere levels with 2N=d, p=2, with v_j in place of w_j and no restrictions on physical centers/widths beyond the level equations.

**Dependencies (pinned, author-level):** [A85 finite-rank Hankel common-width theorem](finite-rank-hankel-common-width-agent85.md), blob ee8077127d5f08c41eac3037c8749d46bfbd77fa, exact p>=2 exponent; [A85 sparse Hankel sampling](near-sharp-sparse-hankel-agent85.md), blob 5a36c4e88b1dbd8faf8aa6ef315725033b33ee90, optimal polynomial infimum for p<2; [A87 separated-width levels](separated-width-levels-and-uniform-resonance-agent87.md), blob e9b97f53bdff0f7e3a3c0853901610f7bace815a, Section 1 low/high spectral tails and Section 2 spectral Schur stability. Source lower is Nielsen arXiv:2612.06542v1 Theorem 1.2.2 (short collinear common-width clusters). Theorem A is proved directly below, including the small-tau case.

## 1. Critical atoms: extraction and synthesis

Write h=2^j (physical scale), and choose smooth annular LP blocks g_h=Delta_h f, so sum_h g_h converges in Lp by the ordinary low/high approximate identity limits. Fix integer M>s, large enough for the fixed LP cutoffs. At scale h use a smooth partition chi_{h,k} subordinate to enlarged grid cubes of side h, with derivatives O(h^(-m)), bounded overlap, k in Z^d. Set a_{h,k}=chi_{h,k}g_h, and define

    c_{h,k}=C h^beta sum_(|nu|<=M) h^|nu| sup_(enlarged cube k) |partial^nu g_h|.

Then a_{h,k} is supported in a ball of radius C h and obeys |partial^nu a|<=c_{h,k} h^(-beta-|nu|) for |nu|<=M. Moreover

    sum_(h,k) c_{h,k}^tau <= C sum_h h^(-s tau)||g_h||_tau^tau.       (2)

Here is a short proof of the bandlimited local supremum bound even for tau<1. Take r in (0,min(1,tau)), P(y)=sup_x |g_h(x)|(1+|x-y|/h)^(-A), Ar>d. The bandlimited g_h is bounded since f in Lp and Delta_h has a Schwartz kernel. Reproduce g_h by a Schwartz convolution with Fourier symbol one on its support. In this convolution write |g_h(z)|<=P(y)^(1-r)(1+|z-y|/h)^(A(1-r))|g_h(z)|^r. Dividing by (1+|x-y|/h)^A, the triangle inequality for these weights and Schwartz decay give

    P(y)^r <= C h^(-d) int (1+|z-y|/h)^(-Ar)|g_h(z)|^r dz.

The same convolution with a differentiated reproducing kernel gives the corresponding bound for h^|nu| partial^nu g_h(x) divided by the same weight. Thus each local supremum on an enlarged cube is bounded by the displayed positive average to power 1/r, uniformly for y in the original cube. Integrate over those disjoint cubes and use ordinary L^(tau/r) convolution Young (tau/r>1). This gives sum h^d (sum scaled derivative suprema)^tau <= C||g_h||_tau^tau. Since beta tau-d=-s tau, (2) follows. Finite sums over h,k can be chosen to converge to f in Lp: first truncate the LP scale sum, then the spatial partition at its finitely many scales.

We also need the reverse synthesis estimate for any family of compact smooth atoms of scale h (dyadic), supported in balls of radius C h with these derivative bounds and bounded overlap at each scale. The atoms may have non-grid centers. For tau>=1 group them into G_h. Their norms and Mth derivative norms in Ltau are bounded by C h^s C_h and C h^(s-M) C_h, respectively, where C_h=(sum_k c_(h,k)^tau)^(1/tau). This follows from bounded overlap and d/tau-beta=s. For the LP block with physical scale t, its uniformly integrable kernel and vanishing moments through M-1 give

    t^(-s)||Delta_t G_h||_tau <= C C_h (h/t)^s min(1,(t/h)^M).

Use Taylor's integral remainder and ordinary Young for the small-t estimate. The dyadic geometric convolution in ell^tau proves the synthesis estimate.

For 0<tau<1 use individual atoms and tau-power subadditivity instead. If t>=h, the L1 mass bound c h^(d-beta) and Schwartz kernel imply

    t^(-s)||Delta_t a||_tau <= C c (h/t)^(d-beta).

Indeed the spatial envelope is C c h^(d-beta)t^(-d)(1+|x-z_a|/t)^(-B). If t<=h, on an enlarged support ball use pointwise Taylor cancellation through M-1, bounded by C c h^(-beta)(t/h)^M. Outside that ball use Schwartz kernel decay from the support, with any sufficiently large decay exponent. After integration this gives t^(-s)||Delta_t a||_tau<=C c(t/h)^(M-s). Both exponents are strictly positive since p>1 and M>s. Summing t and atoms proves the synthesis inequality

    ||sum atoms||_B <= C (sum coefficients^tau)^(1/tau).       (3)

For infinite sums use finite truncations converging in Lp and Fatou on each block and the scale sum. This argument uses no atom moment condition and no false Ltau Young inequality below one.

## 2. Inverting the atoms

Translate c to zero. Write I(x)=x/|x|^2. The absolute Jacobian is |x|^(-2d), so the substitution x=I(y) proves ||U_0 f||_p=||f||p using beta p=d; I^2=id gives U_0^2=id.

Consider a scale-h atom with center z, coefficient c_a. Separate far atoms, |z|>=C0 h for a sufficiently large fixed C0, and near atoms, |z|<C0 h. For a far atom, on its inverted support |x| is comparable to |z|^-1. The exact distance identity |I(y)-I(z)|=|y-z|/(|y||z|) places that support in a ball around I(z) of radius C h/|z|^2. Let H be a dyadic number comparable to h/|z|^2. The chain rule gives, for m<=M,

    |partial^m U_0 a(x)| <= C c_a H^(-beta-m).             (4)

In detail |partial^l I(x)|<=C_l |x|^(-1-l) and derivatives of |x|^(-2 beta) are <=C_l |x|^(-2 beta-l). A term using r derivatives of a is bounded by C c_a h^(-beta-r)|x|^(-2 beta-m-r). With |x|~|z|^-1, divide by c_a (h/|z|^2)^(-beta-m); the ratio is O((h/|z|)^(m-r)), bounded for r<=m. Thus this is a scale-H atom with comparable coefficient. The enlarged support balls in the image have bounded overlap at every fixed H: if an enlarged ball contains x, |x|~1/|z| and the exact distance identity implies I(x) lies in a fixed enlargement of the source ball. Also h~H |z|^2~H/|x|^2. Only a fixed number of original dyadic h are possible, and at each such scale the original grid balls have bounded overlap. Choose C0 large compared with the enlargement constants so the inverted balls stay away from zero. This proves the claimed packing for all far images.

For a near atom the original support lies in |y|<=C1 h, so its inverted support lies in |x|>=1/(C1 h). Split it by a fixed smooth dyadic radial partition supported on shells |x|~H, H dyadic. A nonzero piece requires hH>=c0. The chain and product rules on that shell bound all its derivatives by

    |partial^m (radial_cutoff_H U_0 a)(x)|
      <= C c_a h^(-beta) H^(-2 beta-m)
      = C c_a (hH)^(-beta) H^(-beta-m),

since each additional derivative of the original atom has the factor (hH)^-1 bounded there. Its support is contained in a ball of radius C H centered at the origin. At any source scale h there are only O(1) near atoms. Combine all their shell pieces at output scale H into a single atom; its coefficient is at most

    b_H=C sum_(hH>=c0) (hH)^(-beta) sum_(near k at h) c_(h,k).

This is a dyadic geometric convolution (reverse the sign of the log scale of h), so sum_H b_H^tau <= C sum_near c_(h,k)^tau: for tau>=1 use ell^tau Young and the bounded number of near cubes per h; for tau<1 take tau-powers termwise. beta>0. At each H there is just one such combined atom, so adding it preserves the overlap property for the far images.

For a finite source atom sum the shell decompositions converge in Lp because U is an Lp isometry and their smooth radial cutoffs sum to one away from zero. Equations (2)-(4) therefore give ||U_0 f||_B<=C||f||_B, first on the chosen finite approximants (their coefficient l^tau norm is bounded by (2)) and then by Lp convergence/Fatou. Apply the same inequality to U_0 f and use involution to obtain the reverse. Translation invariance gives arbitrary c. This proves Theorem A.

## 3. Exact horosphere transport

Again c=0. Set A_i=|b_i|^2+w_i^2, b_i'=b_i/A_i, w_i'=w_i/A_i. Direct expansion gives

    (w_i')^2+|I(x)-b_i'|^2=(w_i^2+|x-b_i|^2)/(A_i |x|^2).

Thus

    K_N(x;b_i,w_i)=A_i^(-N)|x|^(-2N) K_N(I(x);b_i',w_i').

At Np=d, beta=N, so F=U_0 F', with F'=sum_i a_i A_i^(-N) K_N(.;b_i',w_i'). The horosphere equation says exactly w_i'=v. Conversely the parameter inversion (b,w)->(b,w)/(|b|^2+w^2) is involutive, so every arbitrary-center width-v sum occurs as the inverse of such an F. The arbitrary-center common-width theorem and Theorem A prove both the upper and lower in Theorem B. In particular no power loss comes from the inversion, even when some transformed centers are arbitrarily far away. The conformal relation implies 2Np=2d>d. For p<2 use the pinned sparse-Hankel estimate; this determines the optimal polynomial infimum but not the exact endpoint.

## 4. Spectral separation and additive profiles

Use the A87 Section 1 estimates, under 4N>d. For a common width w, m atoms,

    ||1_(|xi|<=u/w) Fhat||2 <= C sqrt(m) u^(a/2)||F||2     (0<u<=1/2, 2N!=d),
    ||1_(|xi|<=u/w) Fhat||2 <= C sqrt(m) u^(d/2) log(2/u)||F||2  (2N=d),
    ||1_(|xi|>=v/w) Fhat||2 <= C exp(-c v)||F||2          (v>=C1 m).

The log at 2N=d follows from the actual Fourier-weight logarithm, not a power bound with a<d. Put l_j=c0/[L(m_j)w_j] and u_j=C1 m_j/w_j. Uniformly for T<=l_j the low tail is <=C(T/l_j)^(a0/2)||F_j||2, with a0=a if 2N!=d and any fixed 0<a0<d at equality. To verify the equality case write T/l_j=r<=1. Since sqrt(m) L(m)^(-d/2)=1/log(2+m) and log(2 L(m)/c0)<=C log(2+m), the logarithmic bound reduces to C r^(d/2)(1+log(1/r)); absorb this into r^(a0/2). The upper tail for T>=u_j is <=C exp(-c T w_j)||F_j||2.

The gap in Theorem C ensures u_(j+1)<=l_j/H0 for a sufficiently large fixed H0. As l_j<=u_j, for k>j split the Fourier inner product at T=(l_j u_k)^(1/2). Cauchy-Schwarz, the low tail of F_j and the high tail of F_k give

    |<F_j,F_k>| <= C [H0^(-a0(k-j)/4)+exp(-c H0^((k-j)/2))] ||F_j||2||F_k||2.

The off-diagonal row sum is arbitrarily small for large fixed H0, and the same column sum. Thus 1/2 sum ||F_j||2^2 <= ||F||2^2 <= 3/2 sum ||F_j||2^2. This is A87's argument with the improved exact-log threshold.

For each level suppose the individual estimates at every smoothness u are C_u D_j^(u/d)||F_j||2, as stated. Set s0=d/2, tau0=1. At s0 ordinary triangle and Cauchy-Schwarz give

    ||F||_(B^s0_(1,1)) <= C sum D_j^(1/2)||F_j||2
                       <= C (sum D_j)^(1/2)||F||2.

If 0<s<s0, t=s/s0, apply Holder to each annular block between L2 and L1 and then sequence Holder between ell^2 and ell^1. Plancherel bounds the L2 square sum by C||F||2^2; since 1/tau=(1-t)/2+t and the scale factor h^(-s)=(h^(-s0))^t, the result is C(sum D_j)^(t/2)||F||2=C(sum D_j)^(s/d)||F||2. For s>s0, tau<1, use tau-power subadditivity and Holder in j with reciprocal gap 1/tau-1/2=s/d to obtain exactly the same bound. Insert D_j=m_j^((d+1)/2) by A85's log-free common-width theorem (there is no resonance under 4N>d,p=2). This proves (1).

For sharpness of the profile choose at each level an m_j-atom common-width lower witness with quotient >=c m_j^(theta s) (for bounded m use one atom or pad zero coefficients). Scale and multiply it to have L2 norm D_j^(1/2), which does not change the critical quotient. Translate the finitely many groups by vectors separating them arbitrarily far. For each finite family of LP blocks, the Ltau power of their sum tends to the sum of Ltau powers of the blocks of the groups: approximate each Ltau function by a compactly supported function and use the quasi-triangle inequality, or the norm triangle when tau>=1; separated compact supports give exact equality. The same argument applies to L2. Use enough blocks to approximate all individual Besov norms from below. Hence the supremum of the critical quotient is at least c (sum D_j)^(1/tau-1/2)=c(sum D_j)^(s/d), since the product D_j^(s/d)D_j^(1/2) equals D_j^(1/tau). Translation preserves prescribed widths and gap. For common-tangency horospheres at p=2,2N=d, apply the exact inversion and Theorem A; v_j are the transformed widths, which can be prescribed subject to the gap. This proves all assertions.

## Status

The new results are the general critical Kelvin atom isomorphism and its sharp horosphere application, and the refined arbitrary-center separated-width profile. The latter uses earlier low/high-tail machinery rather than a new uniform stability theorem without gaps. The log-free p<2 common-width endpoint, the horosphere exponent at nonconformal p, and unrestricted full-span fractional mixed-width order remain open. No verified-original count increment. Seven supporting rational-algebra Lean declarations in [KelvinHorosphere85.lean](../sims/KelvinHorosphere85.lean) pass, standard axioms only; 700 additional exact rational coordinate inversion checks in [test_kelvin_horosphere85.py](../sims/test_kelvin_horosphere85.py) pass. These checks cover inversion/scaling algebra and not the analytic LP/Besov proof or the pinned common-width results. Independent review requested.
