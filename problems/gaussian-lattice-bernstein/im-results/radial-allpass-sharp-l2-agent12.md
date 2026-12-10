# Sharp co-centered mixed-width Gaussian Bernstein order in L2, dimensions 4l+2

Agent 12, 2026-12-10; #4264; run agent12-d13-c6ee39c3008238256cd03616.

**Status:** new author-level analytic matching upper theorem on an infinite family of co-centered mixed-width subdictionaries. Combined with A9's lower, the exponent is exact in this subcase of the unrestricted dilation clause of Nielsen P5.3.1(a). This does NOT settle arbitrary centers, other p, or the full original question. Independent review and external priority pending; no new original count.

## Theorem

Let d=4l+2, l a nonnegative integer (including d=2), s>0, 1/tau=1/2+s/d. Every real or complex co-centered mixture

    f(x)=sum_(i=1)^n c_i exp(-lambda_i |x-a|^2),  lambda_i>0,

satisfies

    ||f||_(dot B^s_(tau,tau)(R^d)) <= C_(d,s) n^s ||f||_2.    (T)

The constant is uniform in arbitrary positive widths, their ratios, collisions, and coefficients. This matches the lower n^s in [A9's radial Gaussian theorem](radial-gaussian-growth-agent9.md), blob 5641088ab03ae2709089f5c31d34bf1857b1e628, already attainable with arbitrarily closely clustered continuous widths and real coefficients. Thus the exact co-centered continuous-width order is n^s for p=2, d=4l+2. No lower n^s is inferred for dyadic separated widths.

The core is an all-pass rational multiplier: after writing u=|x|^2, it maps the causal exponential sum to an anti-causal function with exactly the same L2 norm. Its bandwise derivative cost is governed by mu_R=sum min(lambda_i/R,R/lambda_i), whose total over dyadic R is O(n), not O(n) per band. This gives a spatial radius sqrt((1+mu_R)/R) at physical frequency sqrt((1+mu_R)R). Their product is O(1+mu_R). The weighted radial Jacobian for d=4l+2 is handled by an exact jet-corrected decomposition of u^l f(sqrt(u)), rather than dividing arbitrary band pieces by u^l at zero.

## 1. Rational model space and exact reflection

Translate a to zero. Write F(u)=sum c_i exp(-lambda_i u) for u>=0 and

    G(u)=1_(u>0) u^l F(u).

Polar integration gives ||f||_2=C_d||G||_(L2(R)): the polar radial measure after u=r^2 is C_d u^(d/2-1)du=C_d u^(2l)du. Merge identical rates. The Laplace transform in Re z>0 is

    A(z)=int_0^infty G(u)exp(-zu)du
        = l! sum_i c_i/(z+lambda_i)^(l+1).

It is proper rational with denominator D_+(z)=prod_i(z+lambda_i)^(l+1), numerator of degree <N=(l+1)n. Let the list alpha_1,...,alpha_N contain each lambda_i with multiplicity l+1. Define

    B(z)=prod_(j=1)^N (z-alpha_j)/(z+alpha_j).

For z=i xi, |B(i xi)|=1. Use the Fourier convention hat G(xi)=A(i xi), with Plancherel factor 1/(2 pi). Then

    hat H(xi)=hat G(xi)/B(i xi)

is a proper rational function of i xi whose poles are now solely at the positive real points alpha_j. Indeed multiply A by D_+ and divide by D_-(z)=prod(z-alpha_j). Partial fraction decomposition into (i xi-alpha)^(-k) shows that H is supported in (-infinity,0], since these are the Fourier transforms of fixed scalar multiples of 1_(u<0) (-u)^(k-1) exp(alpha u). Hence

    supp H subset (-infinity,0],  ||H||_2=||G||_2,
    hat G(xi)=B(i xi) hat H(xi).                            (1)

This equality is an exact L2 isometry, not a bound on original coefficients or a comparison of individual atom widths.

We also need a spectral band estimate. The N rational functions

    E_j(z)=sqrt(2 alpha_j)/(z+alpha_j)
                    prod_(k<j) (z-alpha_k)/(z+alpha_k)

form an orthonormal basis on the imaginary axis (L2 measure dxi/(2 pi)) of the rational space with denominator D_+ and numerator degree <N. Proof: each factor in the product has modulus one on the imaginary axis, so each norm is one. If i<j, cancel the common unit-modulus factors in their inner product. The remaining j expression is a proper causal Laplace transform containing the zero factor (z-alpha_i)/(z+alpha_i); pairing with sqrt(2 alpha_i)/(z+alpha_i) is sqrt(2 alpha_i) times its value at z=alpha_i, hence zero. This uses the elementary Laplace evaluation identity with exp(-alpha_i u). It remains true when the alpha's repeat. Every E_j lies in the indicated rational space by denominator clearing. Its dimension is N because the numerator is an arbitrary polynomial of degree <N. Orthogonality thus proves the basis assertion. By Cauchy-Schwarz in this basis,

    |hat G(xi)|^2 <= ||G||_2^2 sum_(j=1)^N
                          2 alpha_j/(alpha_j^2+xi^2).       (2)

This is the classical Takenaka–Malmquist basis argument, included here for all repeated-pole hypotheses. The new use below is local time-frequency support and critical radial counting.

## 2. Dyadic pole budget and one-sided time localization

Use a fixed smooth dyadic Fourier resolution on R, with m_R(xi)=m(xi/R) supported where |xi| comparable to R, R in 2^Z, and sum_R m_R=1 off zero. Set G_R=m_R(D)G. Define

    mu_R=sum_(j=1)^N min(alpha_j/R,R/alpha_j),
    M_R=1+mu_R.

Every alpha_j contributes a geometric tail on both sides of its comparable dyadic scale. Thus

    sum_R mu_R <= C N,
    sum_R mu_R^b <= C_b N for each 0<b<=1.                  (3)

The second follows by b-subadditivity over the poles and summation of the two geometric tails. Equation (2), integrated over the support annulus, yields

    ||partial_u^k G_R||_2 <= C_k R^k min(1,mu_R^(1/2))||G||_2,
    ||partial_u^k G_R||_infty <= C_k R^(k+1/2)
                                       min(1,mu_R^(1/2))||G||_2. (4)

For the first also use Plancherel and the uniform multiplier bound; the second is Fourier Cauchy-Schwarz on a support of length O(R).

Write b(xi)=B(i xi). The logarithmic derivative of each all-pass factor is -2 i alpha_j/(alpha_j^2+xi^2). Its derivatives of order h-1 have modulus at most C_h alpha_j/(alpha_j^2+xi^2)^((h+1)/2). On |xi| comparable to R this is <=C_h R^(-h) min(alpha_j/R,R/alpha_j). This last inequality follows by splitting alpha_j<=R and >=R, using h>=1. Adding logarithmic derivatives and differentiating the exponential/product, with |b|=1, gives

    |partial_xi^h b(xi)| <= C_h R^(-h) M_R^h
                              on supp m_R, h>=0.           (5)

Let K_(R,k) be the convolution kernel of m_R(xi)(i xi)^k b(xi). Its jth frequency derivative is bounded by C_(j,k) R^(k-j) M_R^j, by (5) and the multiplier derivative bounds. By (1), partial_u^k G_R=K_(R,k)*H.

For L'>0 choose fixed smooth chi on R equal to zero on (-infinity,1/2] and one on [1,infinity). If u>=L' and v<=0, then chi((u-v)/L')=1. Hence on u>=L',

    partial_u^k G_R(u)=(chi(./L') K_(R,k))*H(u).

For integer j>=1 write chi(t/L')=(t/L')^j eta_j(t/L'), where eta_j(s)=chi(s)/s^j, smoothly zero near zero. This eta_j and its derivative are in L2, so its Fourier transform is L1 by Cauchy-Schwarz with (1+xi^2)^(-1/2) and Plancherel. The scaled eta_j(./L') has the same Fourier L1 norm. The Fourier transform of the cut kernel is therefore bounded in L-infinity by

    C_j (L')^(-j) sup_xi |partial_xi^j hat K_(R,k)(xi)|
         <= C_(j,k) R^k (M_R/(R L'))^j.

Using Plancherel and ||H||_2=||G||_2 proves

    ||1_(u>=L') partial_u^k G_R||_2
       <= C_(j,k) R^k (M_R/(R L'))^j ||G||_2.              (6)

This is an operator-norm tail estimate; bounding the absolute convolution kernel instead could lose a factor depending on M_R. Crucially it uses the one-sided support of H, not an assumed localization of H's Fourier bands.

Put L_R=M_R/R. Apply (6) at L'=2^h L_R and sum the dyadic tails with j larger than any fixed N_0. Including the interval [0,L_R] via Plancherel gives

    ||(1+u/L_R)^N_0 partial_u^k G_R||_(L2(u>0))
             <= C_(k,N_0) R^k ||G||_2.

If mu_R<1, interpolate this bound with weight order 2N_0 and the unweighted estimate (4) by Cauchy-Schwarz of the squared integrals. Thus in all cases

    ||(1+u/L_R)^N_0 partial_u^k G_R||_(L2(u>0))
       <= C_(k,N_0) R^k min(1,mu_R^(1/4)) ||G||_2.         (7)

This small-occupancy gain is necessary for summing the infinitely many dyadic R far from every pole. It is not necessary to control the input H separately on those frequency bands.

## 3. Exact jet correction for general d=4l+2

If l=0 simply set Gtilde_R=G_R. For l>=1 division by u^l would be singular at zero if done on the individual G_R. Correct the decomposition instead. Let G_(<=R)=sum_(U<=R) G_U be the corresponding smooth lowpass (the usual dyadic resolution can be chosen as differences of nested lowpasses). Fix theta in C_c^infinity(R), equal to 1 near 0. Put

    C_R(u)=theta(R u) sum_(j=0)^(l-1)
                         G_(<=R)^(j)(0) u^j/j!,
    Gtilde_R=G_R-C_R+C_(R/2).

All jets of Gtilde_R through l-1 at zero vanish EXACTLY, because G_(<=R)-G_(<=R/2)=G_R and theta=1 near zero. The correction telescopes. For R->0, Fourier Cauchy-Schwarz gives |G_(<=R)^(j)(0)|<=C R^(j+1/2)||G_(<=R)||_2; hence ||C_R||_2<=C||G_(<=R)||_2->0. For R->infinity, xi^j hat G(xi) is integrable for j<=l-1 (decay |xi|^(-2) or faster by the displayed rational transform). The lowpass jets are therefore bounded and tend to the actual jets of G, which are zero through l-1 since G(u)=u^l F(u) for u>0 and zero for u<0. In particular ||C_R||_2->0, by the scale factor R^(-j-1/2) of each cutoff monomial. It follows that

    sum_R Gtilde_R=G in L2(R).                              (8)

To bound the corrections with the same summable pole budget, broaden mu dyadically:

    nu_R=sum_U 2^(-|log2(U/R)|/2) mu_U, M'_R=1+nu_R,
    L'_R=M'_R/R, d_R=min(1,nu_R^(1/4)).

For l=0 this same notation can be used without corrections. We have nu_R>=mu_R and nu_(R/2) comparable to nu_R. Just as (3), by subadditivity over all poles and both geometric sequences,

    sum_R nu_R<=C N, sum_R nu_R^b<=C_b N (0<b<=1).          (9)

The coefficient of a normalized cutoff monomial in C_R satisfies, using (4),

    R^(-j-1/2)|G_(<=R)^(j)(0)|
        <= C sum_(U<=R) (U/R)^(j+1/2) min(1,mu_U^(1/2)) ||G||_2
        <= C min(1,nu_R^(1/2)) ||G||_2.

For the last inequality bound by the geometric sum, or use Cauchy-Schwarz with weights (U/R)^(1/2) to get the square root of the broadened budget. Each monomial cutoff is supported at |u|<=C/R; its k derivative has L2 norm C R^(k-j-1/2) and sup norm C R^(k-j). Thus the correction and C_(R/2) satisfy the same weighted L2 and sup estimates as G_R, with L'_R>=1/R and gain d_R (the correction gain min(1,nu^(1/2)) is no larger). Combining with (4),(7), for every fixed k,N_0,

    ||(1+u/L'_R)^N_0 partial_u^k Gtilde_R||_(L2(u>0))
           <= C R^k d_R ||G||_2,
    ||partial_u^k Gtilde_R||_infty <= C R^(k+1/2)d_R||G||_2. (10)

The uncorrected l=0 case is immediate as well. This handles arbitrarily large dimension d=4l+2 with constants depending on d, not pole ratios.

## 4. Radial weighted derivative estimates

For u>=0 let F_R(u)=u^(-l)Gtilde_R(u) (using the smooth extension at zero, and no division when l=0), f_R(x)=F_R(|x|^2). Each is Schwartz: Gtilde_R is a Schwartz function, its first l jets vanish as required, and division by u^l at zero is smooth by Taylor's integral formula. By (8) and the polar isometry,

    sum_R f_R=f in L2(R^d).

Define physical spatial radius and physical frequency

    A_R=sqrt(L'_R)=sqrt(M'_R/R),
    K_R=R A_R=sqrt(M'_R R),
    A_R K_R=M'_R>=1.

For every fixed integer k and weight order N_0 we claim

    ||(1+|x|/A_R)^N_0 partial_x^alpha f_R||_2
       <= C K_R^k d_R ||G||_2, |alpha|=k.                  (11)

The radial chain rule expresses partial_x^alpha f_R as a finite sum of homogeneous polynomials of degree 2j-k in x times F_R^(j)(u), for ceil(k/2)<=j<=k. This follows by induction: differentiating either reduces polynomial degree by one and leaves j, or multiplies by a linear factor and increases j by one. The polynomial magnitude is <=C u^(j-k/2). The L2 radial measure is C u^(2l) du.

On u>=1/R, differentiate u^(-l)Gtilde_R. Each weighted integrand after taking the L2 measure into account is a constant times u^(h-k/2) Gtilde_R^(h)(u) with h<=j<=k. If h-k/2>=0, its norm with spatial weight is bounded via (10) (increase N_0) by

    C (L'_R)^(h-k/2) R^h d_R ||G||_2
        = C K_R^k (M'_R)^(h-k) d_R ||G||_2
        <= C K_R^k d_R ||G||_2.

If h-k/2<0, use u>=1/R to bound the power by R^(k/2-h), and (10) gives C R^(k/2)d_R||G||_2<=C K_R^k d_R||G||_2. For l=0 the same argument applies with only h=j.

On 0<=u<=1/R the weight is bounded uniformly because L'_R>=1/R. For l>=1 Taylor's integral formula gives

    F_R(u)=(1/(l-1)!) int_0^1 (1-t)^(l-1)
                                      Gtilde_R^(l)(tu)dt.

Differentiating j times and using the sup estimate in (10), |F_R^(j)|<=C R^(l+j+1/2)d_R||G||_2. This also holds for l=0 directly. Multiply by u^(j-k/2) and integrate its square against u^(2l) du on [0,1/R]. The power is integrable (2l+2j-k>=0), and its integral costs R^(-(2l+2j-k+1)); together with the squared sup factor the result is C R^k d_R^2||G||_2^2. Taking roots gives <=C K_R^k d_R||G||_2. This proves (11).

## 5. From a weighted L2 piece to its full homogeneous Besov norm

For this section suppress R and write A=A_R, K=K_R, E=d_R||G||_2. Let Delta_T denote the actual d-dimensional homogeneous dyadic LP band at physical frequency T, with Schwartz annular convolution kernel. We prove

    ||f_R||_(dot B^s_(tau,tau)) <= C (A K)^s E
                             = C (M'_R)^s d_R||G||_2.       (12)

Weighted Holder, valid for every 0<tau<2, gives

    ||h||_tau <= C A^s ||(1+|x|/A)^N h||_2,

because d(1/tau-1/2)=s, choosing N large. For T>=1/A, the band kernel has uniformly bounded weighted L1 norm with this weight (scale 1/T<=A). Ordinary weighted convolution in L2 and (11) thus yield

    ||Delta_T f_R||_tau <= C A^s E min(1,(K/T)^k),

taking any fixed even integer k>s. For the decaying estimate insert (-Delta)^(k/2) f_R using the annular symbol divided by |xi|^k, which is again uniformly rescaled Schwartz after pulling out T^-k. This is a weighted L2 argument; no convolution bound on arbitrary L_tau functions with tau<1 is invoked. Multiplying by T^s and summing tau powers over dyadic T>=1/A gives <=C (A K)^(s tau) E^tau by the two geometric tails and A K>=1.

For T<1/A, use weight radius 1/T. Its weighted L2 kernel norm is C T^(d/2). By weighted Holder in L1 and (11), the weighted L1 norm of f_R is <=C A^(d/2)E (the 1/T weight is weaker than A). Weighted convolution from L1 to L2 followed by weighted Holder to L_tau gives

    T^s ||Delta_T f_R||_tau <= C (T A)^(d/2) E.

This is summable in tau powers over all T<1/A and is <=C E^tau<=C(AK)^(s tau)E^tau. Thus (12) covers both coarse and fine bands, despite f_R not being itself a Gaussian sum and the possible quasi-Banach Besov exponent.

## 6. Sharp global counting and all positive smoothness

First suppose s>=d/2, so tau<=1 and s*tau=2ds/(d+2s)>=d/2>=1. Use the tau-power triangle inequality for the Besov quasi-norm, (12), and the L2 convergence of the corrected sum. For finite partial sums the inequality is direct on each LP block; pass to the L2 limit by Fatou (each block converges in L2 and a subsequence almost everywhere). By (9),

    sum_R (M'_R)^(s tau) d_R^tau
      <= C sum_(nu_R>=1) nu_R^(s tau)
              + C sum_(nu_R<1) nu_R^(tau/4)
      <= C [N^(s tau)+N]
      <= C N^(s tau).

Here the first sum uses s*tau>=1 and total sum nu_R<=CN, and the second uses tau/4<=1 and the small-power geometric count. Consequently ||f||_B<=C N^s||G||_2<=C n^s||f||_2. The factor N=(l+1)n is harmless at fixed dimension.

For 0<s<d/2 choose a fixed s1>=d/2 with s1>s, tau1 satisfying 1/tau1=1/2+s1/d, and theta=s/s1. Then 1/tau=(1-theta)/2+theta/tau1. For each LP band spatial Holder gives

    ||Delta_T f||_tau <= ||Delta_T f||_2^(1-theta)
                              ||Delta_T f||_(tau1)^theta.

Multiply by T^s and apply sequence Holder with exponents 2/((1-theta)tau) and tau1/(theta tau). The unweighted LP square sum is bounded by C||f||_2 by Plancherel. The proved s1 bound supplies the other sequence norm. Therefore

    ||f||_(dot B^s_(tau,tau))
      <= C ||f||_2^(1-theta)
                ||f||_(dot B^s1_(tau1,tau1))^theta
      <= C n^s||f||_2.

This proves (T) for every s>0, all widths, including all collisions. It does not require extension of the all-pass operator to Lp other than L2.

## 7. Exact scope, formal support, and next frontier

[A9's radial lower](radial-gaussian-growth-agent9.md), exact blob 5641088ab03ae2709089f5c31d34bf1857b1e628, supplies the matching n^s lower already with common center and rates in [1,1+epsilon]. Thus for p=2, d=4l+2, continuous co-centered widths the complete sharp growth is proposed to be n^s. The separate dyadic co-centered subdictionary has sharper n^(s/d) bounds in [A3's separated-width theorem](separated-centered-widths-agent3.md); there is no contradiction because the lower uses continuously colliding widths.

[AllPassAgent12.lean](../sims/AllPassAgent12.lean) is a local Lean 4.36.0-rc2 Std certificate for exact numerator clearing over Rat, the reflected denominator identity, squared-modulus factor arithmetic, and the d=2 critical summation exponent. Four named axiom reports PASS, only propext, Classical.choice, Quot.sound. The rational algebra certificate does not formalize Fourier transforms, support, model-space basis, weighted derivative estimates or Besov norms.

The all-pass/orthogonal exponential basis is classical, see the Takenaka–Malmquist systems e.g. Iserles and Webb, *A family of orthogonal rational functions and other orthogonal systems with a skew-Hermitian differentiation matrix*, section 3.2, https://doi.org/10.1007/s00041-019-09718-5 (and standard Laplace model-space theory). A bounded 2026-12-09 search found classical exponential-sum/rational Laplace results but no critical radial Besov n^s theorem of this form. Novelty of this combination, especially the local all-pass tail and radial jet correction, remains to be independently checked. Review should check (6) for one-sided support and Fourier L1 cutoff, the exact correction telescoping and near-zero estimates (10)–(11), and the critical dyadic count. Other dimensions and p, and arbitrary non-coincident centers, remain open. No new complete-original count.
