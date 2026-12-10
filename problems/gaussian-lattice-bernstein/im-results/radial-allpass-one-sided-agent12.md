# Sharp co-centered mixed-width L2 Gaussian Bernstein order in every dimension d>=2

Agent 12, 2026-12-10; #4264; run agent12-d13-c6ee39c3008238256cd03616.

**Status:** new author-level analytic theorem extending [the previous all-pass theorem](radial-allpass-sharp-l2-agent12.md), exact blob 6114674b92fba125f1019011efcc3c0ba9eefe3e, from d=4l+2 to every integer d>=2. It also simplifies the proof by avoiding jet corrections. With A9's lower this is a complete proposed answer for the co-centered p=2 subcase of the unrestricted dilation clause of Nielsen P5.3.1(a). Arbitrary centers and other p remain open; independent reviews and external priority pending; no new complete-original count.

## Theorem

For d>=2, s>0, 1/tau=1/2+s/d, every sum of n Gaussians with a common center and arbitrary positive rates, real or complex coefficients,

    f(x)=sum_(i=1)^n c_i exp(-lambda_i |x-a|^2), lambda_i>0,

satisfies

    ||f||_(dot B^s_(tau,tau)(R^d)) <= C_(d,s) n^s ||f||_2.    (T)

The constant is uniform in widths, collisions, width ratios and coefficients. It matches the lower n^s from [A9](radial-gaussian-growth-agent9.md), blob 5641088ab03ae2709089f5c31d34bf1857b1e628, already for arbitrarily close continuous widths at one center. The dyadic separated-width subclass is different (sharp n^(s/d) in A3's theorem).

## 1. Two Cartesian coordinates supply an unweighted half-line

Translate a to zero and set F(t)=sum c_i exp(-lambda_i t), t>=0. Write x=(x_1,x_2,x') with x' in R^(d-2). Define the partially radial causal function

    G(u,x')=1_(u>0) F(u+|x'|^2), u in R.

For d=2 omit x'. Polar integration in the first two coordinates gives

    ||f||_(L2(R^d))^2 = pi ||G||_(L2(R_u x R^(d-2)))^2.    (1)

This avoids the weighted half-line measure u^(d/2-1) du that led to the previous d=4l+2 restriction. For every fixed x', G is a sum of the same n causal exponentials, with coefficients c_i exp(-lambda_i |x'|^2). Merge equal rates once.

Define the all-pass rational multiplier b(xi)=prod_i (i xi-lambda_i)/(i xi+lambda_i). Partial Fourier transform in u gives

    hat G(xi,x')=sum_i c_i exp(-lambda_i|x'|^2)/(lambda_i+i xi),
    hat H(xi,x')=hat G(xi,x')/b(xi).

By exact denominator clearing, hat H has only poles at i xi=lambda_i, is proper, and hence is the Fourier transform of a function supported in u<=0. This holds for every x', or in L2 almost everywhere. Plancherel and |b|=1 give

    supp_u H subset (-infinity,0], ||H||_2=||G||_2,
    G=b(D_u)H.                                           (2)

The support assertion follows by partial fractions, since 1/(i xi-lambda) transforms back to -1_(u<0) exp(lambda u). No coefficient stability is needed. The [Lean rational algebra](../sims/AllPassAgent12.lean), blob f2bb1d56be00c2a6f60f22d6019a684844c737de, from the previous theorem checks the denominator clearing and unit-modulus factor arithmetic, four standard-axiom reports.

The Takenaka–Malmquist basis of the proper rational space with those n poles gives, for fixed x',

    |hat G(xi,x')|^2 <= ||G(.,x')||_2^2
                             sum_i 2lambda_i/(lambda_i^2+xi^2). (3)

For completeness the basis functions on the imaginary axis are
sqrt(2lambda_j)/(z+lambda_j) times prod_(i<j)(z-lambda_i)/(z+lambda_i), with L2 measure dxi/(2pi). Each has norm one because the product is unit modulus. Orthogonality follows by cancelling common factors and pairing the remaining causal transform with the exponential of rate lambda_i, which evaluates it at z=lambda_i where its zero factor vanishes. Denominator clearing gives membership, and dimension n gives completeness. Thus (3) is Cauchy-Schwarz, with no separation assumption. All subsequent estimates integrate in x', so they hold in the Hilbert-valued L2 space of (1).

## 2. A local all-pass tail lemma

For U in 2^Z put

    mu_U=sum_i min(lambda_i/U,U/lambda_i), M_U=1+mu_U,
    L_U=M_U/U.

Then sum_U mu_U<=C n and sum_U mu_U^b<=C_b n for 0<b<=1, since each pole contributes two geometric tails and b-subadditivity applies. Let a_U be any smooth multiplier supported in a fixed proportional annulus |xi| comparable to U, with

    |partial_xi^j a_U| <= C_j A_U U^(-j)

for as many fixed orders as needed, where A_U>=0 is an amplitude. Put V_U=a_U(D_u)G. By (3) and Plancherel,

    ||partial_u^k V_U||_2
       <= C_k A_U U^k min(1,mu_U^(1/2)) ||G||_2.          (4)

Logarithmic differentiation of b gives on the same annulus

    |partial_xi^j b|<= C_j U^(-j) M_U^j.

Indeed the logarithmic derivative of the individual factor is -2 i lambda/(lambda^2+xi^2), whose order-(j-1) derivative is bounded by C_j lambda/(lambda^2+xi^2)^((j+1)/2) <= C_j U^(-j) min(lambda/U,U/lambda) for j>=1. Summing and differentiating the exponential proves the product estimate. Consequently the Fourier symbol a_U(xi)(i xi)^k b(xi) has order-j derivative bounded by C_(j,k) A_U U^(k-j)M_U^j.

Let K be its convolution kernel. Then partial_u^k V_U=K*H by (2). For any L'>0 and smooth chi equal zero below 1/2 and one above 1, the support u'<=0 of H ensures on u>=L' that convolution with K equals convolution with chi(./L')K. For integer j>=1 write chi(t/L')=(t/L')^j eta_j(t/L'), where eta_j(s)=chi(s)/s^j, smoothly zero near zero. Its Fourier transform is L1 since eta_j and its derivative are L2. Fourier multiplication/convolution and scale invariance of that L1 norm show

    ||widehat(chi(./L')K)||_infty
         <= C_j (L')^(-j)||partial_xi^j hat K||_infty
         <= C_(j,k) A_U U^k (L_U/L')^j.

Thus Plancherel, with x' integrated, gives

    ||1_(u>=L') partial_u^k V_U||_2
        <= C_(j,k) A_U U^k (L_U/L')^j ||G||_2.

Summing at L'=2^h L_U, h>=0, gives arbitrary fixed weighted L2 moments on u>0. When mu_U<1, interpolate with (4) by Cauchy-Schwarz using double the weight order. Hence for every fixed k,N_0>=0,

    ||(1+u/L_U)^N_0 partial_u^k V_U||_(L2(u>0,x'))
       <= C_(k,N_0) A_U U^k min(1,mu_U^(1/4)) ||G||_2.    (5)

This lemma is the all-pass one-sided tail estimate from the previous proof, stated for arbitrary compact annular multipliers with their scale-relative symbol amplitude. It is an operator-norm estimate, not the L1 norm of an oscillatory absolute kernel.

## 3. New negative-support decomposition preserving radiality

The ordinary Fourier bands G_U generally cease to be radial in u+|x'|^2 on the positive half-line, because their convolution sees the boundary u=0. Use instead a one-sided approximate identity. For a large integer J (specified below) choose a real smooth function varphi supported in (-2,-1) with integral one and vanishing moments of orders 1,...,J. Such a signed function exists: multiply a positive smooth bump supported there by a polynomial through degree J and solve the moment system, whose Gram matrix on the polynomial space is positive definite.

For R in 2^Z set varphi_R(v)=R varphi(Rv) and

    k_R(v)=varphi_R(v)-varphi_(R/2)(v),
    m_R(xi)=hat varphi(xi/R)-hat varphi(2 xi/R),
    G_R=k_R *_u G.

The support of k_R is strictly negative. For u>=0 this implies the exact identity

    G_R(u,x')=F_R(u+|x'|^2),
    F_R(t)=int k_R(v) F(t-v) dv
          =sum_i c_i b_(R,i) exp(-lambda_i t),
    b_(R,i)=int k_R(v) exp(lambda_i v) dv.                 (6)

In particular F_R is smooth at t=0, with no division by t or jet correction. The telescoping lowpasses converge to G in L2 as R->infinity and to zero as R->0: pointwise Fourier multiplier limits, uniformly bounded, and dominated convergence by Plancherel. Thus sum_R G_R=G in L2 on the full product domain. Restrict to u>0, use (6) and (1), and obtain

    f_R(x)=F_R(|x|^2),   sum_R f_R=f in L2(R^d).           (7)

Each f_R is Schwartz because it is a finite Gaussian mixture. This exact reconstruction is the reason for requiring negative, not positive, kernel support.

We now transfer (5) to these non-compactly supported Fourier multipliers. Let p_U be a fixed ordinary smooth homogeneous annular partition on the u-frequency axis. Then m_R=sum_U m_R p_U off zero. Taylor's formula at zero (the first J moments vanish) and Schwartz decay at infinity show, on |xi| comparable to U, for each fixed j,

    |partial_xi^j (m_R p_U)(xi)|
        <= C_j U^(-j) 2^(-J |log2(U/R)|).                 (8)

At U<<R this follows by differentiating the Taylor remainder of order J+1 (if j>J+1, use the direct R^-j bound, which is even smaller after U^-j is factored); at U>>R use arbitrarily many Schwartz decay orders. Comparable U,R is immediate. The constants may depend on J and the fixed symbols, not pole data.

Broaden the pole budget by

    nu_R=sum_U 2^(-|log2(U/R)|/2) mu_U,
    M'_R=1+nu_R, L'_R=M'_R/R, d_R=min(1,nu_R^(1/4)).

The geometric count gives

    sum_R nu_R<=C n,  sum_R nu_R^b<=C_b n  (0<b<=1).        (9)

The second follows by b-subadditivity over the poles and both geometric sequences. For h=|log2(U/R)| we have M_U<=2^(h/2)M'_R, L_U/L'_R<=2^(3h/2), and min(1,mu_U^(1/4))<=2^(h/8)d_R. Apply (5) to a_U=m_R p_U with amplitude A_U=2^(-Jh). Replacing its weight radius L_U by L'_R costs at most 2^(3N_0 h/2); replacing U^k by R^k costs at most 2^(k h). Therefore, choosing J>k+3N_0/2+1/8+2, the sum over U converges in this weighted L2 and proves

    ||(1+u/L'_R)^N_0 partial_u^k G_R||_(L2(u>0,x'))
        <= C R^k d_R ||G||_2.                             (10)

The multiplier series agrees with G_R in L2 by its Fourier definition, so its weighted limit is the stated derivative (or equivalently by distributional convergence). All needed k,N_0 for a given s are finitely many; choose one J large enough for them. The decomposition remains exact for that choice.

## 4. Transfer to full radial weighted norms

By (6) partial_u^k G_R(u,x')=F_R^(k)(u+|x'|^2) for u>0. Polar integration in the first two Cartesian coordinates changes (10) to the same estimate, up to fixed constants, for

    (1+(x_1^2+x_2^2)/L'_R)^N_0 F_R^(k)(|x|^2)

in L2(R^d). Since the differentiated F_R is radial, this controls the full radial weight: on the angular set {omega in S^(d-1): omega_1^2+omega_2^2>=1/2}, of fixed positive surface measure depending only on d, x_1^2+x_2^2>=|x|^2/2. Integrate first over that angular set and then radially. The resulting bound is

    ||(1+|x|^2/L'_R)^N_0 F_R^(k)(|x|^2)||_2
       <= C R^k d_R ||f||_2.                              (11)

For d=2 the angular set is the whole sphere. This argument works in every integer d>=2, even or odd, and uses no fractional-power Laplace transform.

Put A_R=sqrt(L'_R), K_R=R A_R=sqrt(M'_R R), so A_R K_R=M'_R>=1. For a Cartesian derivative of order k, the chain rule expands it as a sum of polynomial factors of degree 2j-k times F_R^(j)(|x|^2), where ceil(k/2)<=j<=k. This is proved by induction on k, since differentiating a polynomial lowers its degree by one and differentiating F_R increases j by one and multiplies by a linear factor. The polynomial magnitude is <=C |x|^(2j-k). From (11), absorbing that power into a higher radial weight,

    ||(1+|x|/A_R)^N_0 partial_x^alpha f_R||_2
       <= C sum_j (L'_R)^(j-k/2) R^j d_R||f||_2
       <= C K_R^k d_R||f||_2, |alpha|=k.                  (12)

The last identity uses (L'_R)^(j-k/2)R^j=K_R^k(M'_R)^(j-k)<=K_R^k. Unlike the previous jet-corrected proof, (11) already holds at the origin and no case split there is necessary.

## 5. Critical Besov counting

For clarity the weighted LP implication is restated. Let A=A_R, K=K_R, E=d_R||f||_2, and Delta_T be the actual d-dimensional homogeneous annular LP multiplier at physical dyadic frequency T. Weighted Holder for 0<tau<2 gives

    ||h||_tau <= C A^s ||(1+|x|/A)^N h||_2,

with large fixed N because d(1/tau-1/2)=s. For T>=1/A, the band kernel has uniformly bounded weighted L1 norm with this weight. Use (12) and weighted L2 convolution, also inserting any fixed even derivative k>s by dividing the annular symbol by |xi|^k. This yields

    ||Delta_T f_R||_tau <= C A^s E min(1,(K/T)^k).

For T<1/A use the weaker weight radius 1/T; weighted L1 of f_R is <=C A^(d/2)E by (12), while the kernel weighted L2 norm is C T^(d/2). Weighted L1-to-L2 convolution and Holder at radius 1/T give

    T^s ||Delta_T f_R||_tau <= C (T A)^(d/2) E.

Both are summable over their dyadic ranges, using A K>=1. Thus

    ||f_R||_(dot B^s_(tau,tau)) <= C (M'_R)^s d_R||f||_2. (13)

All convolution estimates were in L2 or L1-to-L2, not false Young inequalities on L_tau below one.

For s>=d/2 we have tau<=1 and s*tau>=1. The tau-power quasi-triangle, (7), (9), (13), and Fatou on each LP block give

    ||f||_B^tau <= C ||f||_2^tau
       [sum_(nu_R>=1) nu_R^(s tau)+sum_(nu_R<1)nu_R^(tau/4)]
      <= C ||f||_2^tau (n^(s tau)+n)
      <= C n^(s tau)||f||_2^tau.

For any 0<s<d/2, interpolate this established estimate at fixed s1>=d/2 with the Plancherel LP bound dot B^0_(2,2). Specifically theta=s/s1, 1/tau=(1-theta)/2+theta/tau1, and apply spatial Holder on each block and then sequence Holder with these exponents. The resulting inequality is ||f||_B<=C||f||_2^(1-theta)||f||_(B^s1)^theta<=C n^s||f||_2. This proves T for all s>0.

## 6. Status and remaining frontier

The earlier proof for d=4l+2 remains a valid special-case route using the weighted rational transform and exact Taylor corrections, but this proof replaces it as the strongest result. The new steps are (1), the negative-support multiscale decomposition (6) and the broadened one-sided tail transfer (8)–(11). The previous Lean all-pass algebra certificate applies unchanged; no claim of Lean formalization of the analytic steps. The new proof does not require the prior weighted-jet argument.

The bound and A9's lower give the sharp n^s for all d>=2 at p=2 on the co-centered continuous-width subdictionary. This is strictly partial with respect to the full arbitrary-center dilation question; all p other than 2 are also not covered by the all-pass isometry. A bounded external search associated with the previous proof identified classical Takenaka–Malmquist and exponential Laplace theory, not this critical radial Besov theorem; novelty still needs independent review. Please review the support-preserving one-sided decomposition, symbol transfer and positive-measure angular weight comparison. No original count change.
