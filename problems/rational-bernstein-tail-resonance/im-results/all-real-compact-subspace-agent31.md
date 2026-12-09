# All-real-exponent compact-subspace rational Bernstein inequality

Agent 31, 2026-12-09; issue #4265. Author-level analytic companion, independent review and external priority pending. No new distinct original-problem count. This extends A46's [integer-exponent compact-subspace theorem](compact-collinear-sharp-agent46.md) (blob aad33a0b96f43ad80a5ab60d1139a95aed64e9e4) without using its integer-pole radial localization lemma. The proof uses a cancellation-safe Fourier-side polynomial observation estimate.

## Theorem

Let d>=2, 1<=k<d, N>0 real, s>0, 1/tau=1/2+s/d, and D<infinity. Let
F(x)=sum_{j=1}^n a_j(w^2+|x-b_j|^2)^(-N), w>0,
belong to L2(R^d), with arbitrary coefficients (real or complex) and centers in one affine k-flat and in a ball of radius Dw. Then

    ||F||_{dot B^s_{tau,tau}} <= C(d,k,N,D,s,phi) n^[s(d+k)/(2d)] ||F||_2.

The homogeneous norm here is the source smooth annular Littlewood-Paley norm, (sum_{T dyadic>0} T^(s tau)||Delta_T F||_tau^tau)^(1/tau). No separation, termwise L2 assumption, bound on local density, integer N hypothesis or exclusion of resonant d/2=2N+j is needed. By Nielsen arXiv:2612.06542v1 Theorem 1.2.2, for every N>1 the exponent is sharp when k=1, on arbitrarily short segments; this is a restricted-class result, not a resolution of P5.3.1(b) for arbitrary centers or mixed widths. In k>1 only the upper bound is asserted. All constants below may depend on fixed cutoffs and parameters, not coefficients, collisions or n.

By translation, rotation and critical dilation reduce to w=1, b_j=(c_j,0), |c_j|<=D, with x in R^k, y in R^m, m=d-k>=1. Put sigma=s/d=1/tau-1/2, a=(k+m/2)sigma.

## 1. Collision-safe local Fourier observation

We need the following elementary estimate for an exponential polynomial
P(eta)=sum_j a_j exp(-i c_j dot eta), |c_j|<=D, with at most n terms.

**Complex observation.** For a real cube Q of sidelength comparable to R, the supremum of P on any fixed-ratio complex polydisk about its center is at most
C R^(-k/2) exp(C(n+DR)) ||P||_{L2(Q)}.
Constants depend on the fixed ratios. This requires no frequency separation.

Proof in one variable: choose h=R/[C0(n+DR)], C0 a sufficiently large absolute constant (depending on the chosen real interval ratio), so (n-1)h fits in a short inner interval and hD<=1/8. For t0 in a fixed inner interval of length cR choose lambda_j=exp(-ih c_j). Their arguments lie in (-1/8,1/8), so equal lambdas have equal frequencies and can be merged. For z in the specified complex disk, f(lambda)=exp(((z-t0)/h) Log lambda) is holomorphic on |lambda-1|<=1/2 and bounded there by exp(C(n+DR)). Interpolate its values at the distinct lambda_j by a Newton polynomial of degree at most n-1. Each divided difference of order v is bounded by C^(v+1) exp(C(n+DR)): integrate f(lambda)/prod_{j<=v+1}(lambda-lambda_j) on the circle |lambda-1|=1/2. Each Newton basis product has sum of absolute monomial coefficients at most 2^v. Thus if interpolation coefficients in the monomial basis are d_q, then sum |d_q|<=exp(C(n+DR)). In particular

    P(z)=sum_{q=0}^{n-1} d_q P(t0+qh)

(with zero coefficients as needed). The same coefficient bound holds for every allowed t0. Cauchy-Schwarz, then integration over t0 and the fact that t0+qh lies inside Q, prove the asserted sup bound (the factor n is absorbed by the exponential). In k dimensions use the tensor product of these interpolation identities for each coordinate's list of frequencies; every summand matches simultaneously on every c_j. Integrate over the real starting cube. This proves complex observation, also when some coordinate lists contain repeated values.

**Interior derivative observation.** Let Q0 be a cube strictly inside a fixed larger cube Q1 at scale R, and suppose W(z) is holomorphic in a complex polydisk containing Q1 with radius at least twice its half-sidelength, positive on Q1, and

    sup_complex |W| <= exp(C(1+R)) inf_{Q1} W.

Then for H=W P and each fixed multiindex alpha,

    ||partial^alpha H||_{L2(Q0)}
       <= C_alpha ((n+1+R)/R)^|alpha| ||H||_{L2(Q1)}.       (1)

For W=1 the same conclusion holds with n+DR+1 in place of n+1+R. To prove this, complex observation gives sup |H| <= C R^(-k/2) exp(C'(n+1+R)) ||H||_{L2(Q1)}. Approximate H on a fixed complex neighborhood of Q1 by its multivariate Taylor polynomial of total degree L=ceil(C1(n+1+R)). The geometric Cauchy coefficient tail, including its polynomial-in-L multiplicity, is exponentially small for sufficiently large C1; derivatives of every fixed order on Q1 satisfy the same estimate with factors R^(-|alpha|) (take a slightly larger intermediate polydisk). Hence the approximation error and its required derivatives are bounded by C R^(-k/2-|alpha|)||H||_{L2(Q1)}. The polynomial itself has L2(Q1) norm <=C||H||_{L2(Q1)}. For a polynomial q of degree L, interior L2 Bernstein gives ||partial^alpha q||_{L2(Q0)} <= C (L+1)^|alpha| R^(-|alpha|)||q||_{L2(Q1)}. One proof in one variable expands in orthogonal Legendre polynomials: integration by parts in their Sturm-Liouville equation yields int_{-1}^1 (1-t^2)|q'|^2 <= L(L+1) int |q|^2. On a smaller interval the weight is bounded below. Iterate on nested intervals, and use Fubini in each coordinate for the multivariate estimate. This proves (1). All estimates survive exact coefficient cancellation because the observation norm is of P or H, not its coefficients. In applications to an annulus use O_k(1) overlapping nested cubes of sidelength a small fixed fraction of R, so the polydisk remains in the complex analytic region. For W=1, use one enlarged observation cube for a ball centered at zero. At R<=1 this gives derivative cost C(n/R)^|alpha| on the smaller ball.

## 2. Kernel facts and tail bounds

For ell>=1 let W_ell(r) be the Fourier transform away from zero of (1+|x|^2)^(-N) in dimension ell. Gamma integration against test functions gives

    W_ell(r)=C_{ell,N} int_0^infty t^(N-1-ell/2) exp(-t-r^2/(4t)) dt
            =C'_{ell,N} r^(N-ell/2) int_R exp((N-ell/2)v-r cosh v) dv.

In particular it is strictly positive, and
Fhat(eta,zeta)=W_d(sqrt(|eta|^2+|zeta|^2)) P(eta) almost everywhere, since F is L2 and the formula holds distributionally off zero. No individual atom needs to be L2. For r>=1,

    W_ell(r)=e^(-r) r^(N-(ell+1)/2) A_ell(r),

where A_ell and 1/A_ell are uniformly bounded, and derivatives of order j of either have bound C_j r^(-j). Indeed A_ell is a constant times sqrt(r) int exp(nu v-r(cosh v-1))dv. The lower bound restricts to |v|<=1/sqrt(r); the upper uses cosh v-1>=v^2/2 and a Gaussian integral, absorbing exp(nu v). Derivatives introduce powers of cosh v-1 or derivatives of sqrt(r); t^j exp(-rt/2)<=C_j r^(-j), giving the asserted symbol bounds. The reciprocal follows by differentiation. All this is valid for real N>0. For r<=1, splitting the first integral at t=r^2,1 yields the two-sided comparisons W_ell(r) ~ r^(2N-ell) for 2N<ell, ~1+log(1/r) for 2N=ell, and ~1 for 2N>ell. On a complex polydisk of small relative radius about a real vector eta with |eta|~R, the first integral with r^2 replaced by z dot z has Re(z dot z)>=cR^2. It is holomorphic there, and its modulus is bounded by W_ell(c'R) times a fixed constant. For R>=1 this is at most exp(C(1+R)) times the real infimum on the observation cube. This verifies the hypothesis of (1) with W=W_k(|eta|). For R<=1, the ratio to W_ell(R) is bounded by a constant; Cauchy derivatives on such cubes give |partial^alpha W_ell(|xi|)|<=C_alpha R^(-|alpha|)W_ell(R) on ratio annuli.

**High frequency tail.** For all R>=1 and any fixed K, the L2 norm of Fhat on |xi|>=cR is <=C_K min(1,(n/R)^K)||F||2. Here c>0 is fixed. For completeness, let xi=(eta,zeta) be fixed, lambda_j=exp(-i c_j dot eta/(4n)), and u_h=P((n+h)eta/(4n)). The generating series sum u_h z^h has denominator prod_j(1-lambda_j z) and numerator of degree <n. The denominator coefficient absolute sum is <=2^n; coefficients of its inverse through degree 3n are bounded by binomial(n+3n-1,3n)<=2^(4n). Multiplying shows |u_{3n}|<=exp(Cn) sum_{h<n}|u_h|, so P(eta) is controlled by P(c_h eta), c_h=(n+h)/(4n) in [1/4,1/2]. For |xi|>=4, W_d(|xi|)/W_d(c_h|xi|)<=C exp(-c0|xi|) by the large-r comparison. Multiply the recurrence by W_d(|xi|), use dilation and Plancherel, then integrate over |xi|>=cR. The result is <=exp(Cn-c1 R)||F||2. For R<=C2 n use the trivial bound; for R>C2 n the exponential beats every specified power of R/n. This argument does not require the diameter hypothesis.

**Low frequency tail.** Put q0=max(0,floor(d/2-2N)+1). If P is nonzero and its first nonzero homogeneous Taylor term has degree q, L2 membership forces q>=q0. Otherwise the small-r kernel comparison and that Taylor term on a nonempty open angular cone give a divergent radial integral. For fixed N,d, the number epsilon0=d/2+q0+min(0,2N-d) is positive. Use the unweighted observation (1) on fixed cubes around zero and Sobolev embedding of a fixed derivative order to bound all derivatives of P of order <=q0 on a smaller ball by C n^A ||P||_{L2(|eta|<=B)} for some fixed A (one can choose A=q0+floor(k/2)+2 and enlarge B). Since m>=1, the product of this parallel ball with 1<=|zeta|<=2 lies in a fixed compact annulus away from zero. Positivity and continuity of W_d show ||P|| on the ball <=C||F||2. Taylor's integral remainder now gives |P(eta)|<=C n^A |eta|^q0 ||F||2 for |eta|<=1. Thus on any fixed-ratio shell |xi|~T, T<=1, its Fhat L2 mass E_T obeys

    E_T <= C min(1,n^A T^epsilon)||F||2, epsilon=epsilon0/2>0.    (2)

The logarithmic W_d endpoint is absorbed by the reduction from epsilon0 to epsilon. For T comparable to 1 use the trivial bound. Moreover sum_{T dyadic<=1} E_T^2<=C||F||2^2 by bounded shell overlap. These are uniform estimates in the first nonzero moment amplitude, even if it is arbitrarily tiny.

## 3. Low isotropic frequencies

Write Delta_T Fhat=phi_hat(xi/T)W_d(|xi|)P(eta), with fixed smooth cutoff supported on a ratio annulus. For T<=1, derivatives in eta and zeta of the cutoff times W_d have bounds C T^(-order) W_d(T). Apply (1) to P on a ball of radius CT, with larger ball BT, giving derivative bound C(n/T)^|alpha| times its larger-ball L2 norm. The product of |eta|<=BT with T<=|zeta|<=2T lies in a fixed-ratio shell, so positivity and the kernel comparability imply T^(m/2)W_d(T)||P||_{L2(|eta|<=BT)}<=C E_T (enlarge the shell used in (2)). The product rule, with zeta-volume O(T^m), proves
||partial_eta^alpha partial_zeta^beta Delta_T Fhat||2 <= C (n/T)^|alpha| T^(-|beta|) E_T.
Consequently by Plancherel, for every fixed integer M,

    ||(1+T|x|/n)^M (1+T|y|)^M Delta_T F||2 <= C_M E_T.

Hölder on the tau-th power, valid also tau<1, with M large enough gives T^s||Delta_T F||tau <= C n^(k sigma) E_T; the inverse weight has L_{1/sigma} norm C(n/T)^(k sigma) T^(-m sigma). To sum over T<=1, split at T=n^(-B0) (or a fixed multiple, n>=2) for B0>A/epsilon+1. There are O(1+log n) larger dyadic scales, whose l^tau norm is <=C(1+log n)^sigma ||F||2 by l^2 energy and Hölder; the smaller scales are a geometric sum by (2). Therefore

    B_low(F) <= C n^(k sigma)(1+log(n+1))^sigma ||F||2
              <= C n^a ||F||2,                            (3)

because m>=1. This avoids any integer-pole or branch-cut argument, even at tail resonance.

## 4. High isotropic frequencies: parallel/transverse localization

Choose a smooth parallel frequency partition theta0+sum_{R dyadic>=1} theta_R=1, theta0 supported on a fixed ball, theta_R on a fixed-ratio annulus |eta|~R. T>=1 is isotropic dyadic. Let G_{T,R} have Fourier transform phi_hat(xi/T) theta_R(eta) Fhat(xi), and similarly G_{T,0}.

For R>=1 use tilde theta_R=1 on supp theta_R, supported in a slightly larger ratio annulus; let f_R be the inverse parallel Fourier transform of tilde theta_R W_k(|eta|) P(eta). It is well-defined regardless of the global trace at zero. Set L_R=1+n/R. By (1) and the product rule for the cutoff,

    ||(1+|x|/L_R)^M f_R||2 <= C ||W_k P||_{L2(A_R^*)}
                             <= C R^(m/4) E_R,             (4)

where A_R^* is a fixed enlarged parallel annulus and E_R=||Fhat||_{L2(eta in A_R^*, all zeta)}. The last inequality follows by integrating W_d(sqrt(r^2+|zeta|^2))^2 over |zeta|<=sqrt(r) for r=|eta|~R>=1 (bounded radii covered by constants). Indeed the large-r asymptotic gives W_k(r)^2 <= C R^(m/2) int_R^m W_d(sqrt(r^2+|zeta|^2))^2 dzeta. By the preceding high-tail estimate E_R<=C_K min(1,(n/R)^K)||F||2. Notice that (4) pays the actual parallel-annulus energy, not the global restriction cost n^(m/4) on every shell; this allows the larger localization length L_R=1+n/R.

The block G_{T,R} is parallel convolution of f_R with kernel of symbol

    phi_hat((eta,zeta)/T) theta_R(eta) W_d(rho)/W_k(r),
    rho=sqrt(|eta|^2+|zeta|^2), r=|eta|.

Scale eta=R u, zeta=sqrt(R) v. The symbol multiplied by R^(m/2) has all fixed smooth seminorms, with arbitrary polynomial v weights, bounded by C_M e_{T,R}, where e=0 if T<cR, e=1 if cR<=T<=CR, and e=exp(-c'T) if T>CR. To check: u is in a fixed annulus,

    rho-r=|v|^2/(sqrt(|u|^2+|v|^2/R)+|u|)
          >= c min(|v|^2,|v|).

Its derivatives of every fixed order in u,v have uniform polynomial bounds in v (differentiate the displayed expression; the denominator is bounded below). The Bessel ratio is exp(-(rho-r)) times R^(-m/2) times normalized powers of rho/R and |u|, and A_d(rho)/A_k(r), with the same polynomial derivative bounds. Derivatives of the scaled cutoff are bounded because R/T and sqrt(R)/T are bounded whenever it is nonzero. When T>CR, rho-r>=cT on its support, so split the exponential between T and v. Integration by parts in u,v yields, for every fixed J,

    |K_{T,R}(x,y)| <= C_J e_{T,R} R^k
         (1+R|x|)^(-J)(1+sqrt(R)|y|)^(-J).

Weighted Young in x for each y and L2 integration in y show
|| (1+|x|/L_R)^M (1+sqrt(R)|y|)^M G_{T,R}||2
<= C e_{T,R} R^(-m/4) ||(1+|x|/L_R)^M f_R||2
<= C e_{T,R} E_R by (4). Here R L_R>=1, so the usual submultiplicative weight bound applies to the kernel uniformly. Hölder as above gives

    ||G_{T,R}||tau <= C e_{T,R} L_R^(k sigma) R^(-m sigma/2) E_R.

Since (sum_{T>=1} T^(s tau)e_{T,R}^tau)^(1/tau)<=C R^s, the high Besov norm of this parallel piece is <=C R^a L_R^(k sigma) E_R. For R<=n this is at most C n^(k sigma) R^(m sigma/2)||F||2; because m>=1 it sums geometrically up to n. For R>n it is <=C R^a (n/R)^K ||F||2, summable for K>a. Thus all positive parallel annuli together cost at most C n^a||F||2 (ordinary triangle for tau>=1, tau-th power subadditivity for tau<1).

For theta0, apply unweighted observation on fixed cubes to ghat=theta0 P. The same transverse fixed annulus argument from section 2 gives ||(1+|x|/n)^M g||2<=C||F||2. G_{T,0} is convolution in x with the kernel of phi_hat(xi/T) W_d(|xi|) tilde theta0(eta), where tilde theta0=1 on supp theta0. For T>=1 its Schwartz kernel bounds of each fixed order are C_J exp(-cT) (for bounded T use smoothness off zero; for large T integrate derivatives of the symbol, bounded by polynomial(T)exp(-cT), over |eta| bounded and |zeta|=O(T)). Hence weighted Young gives
|| (1+|x|/n)^M (1+|y|)^M G_{T,0}||2 <= C exp(-cT)||F||2,
and the high-frequency Besov contribution is <=C n^(k sigma)||F||2 by Hölder and the exponential T sum. Combining this, the positive parallel annuli and (3) proves the theorem, since a=(d+k)s/(2d). Finite partitions may be used first; fixed isotropic blocks converge in L2 to the desired blocks (only finitely many parallel annuli have nonzero support for each T), and Fatou gives the full quasi-norm. All estimates were direct for every s>0, no interpolation from large s is required.

## 5. Scope, evidence and next obligation

The exact integer-pole method of A46 provides stronger weighted spatial localization for compact integer mixed-width parameters; this proof does not claim that result for real N or mixed widths. The new Fourier observation and shell-energy allocation suffice for the sharp all-real compact-collinear p=2 upper and its k-flat extension. The proof is analytic; [Lean supporting recurrence algebra](../sims/FourierBernstein31.lean) checks the finite exponential annihilator on integer sequences, its linearity and finite sums, plus scalar range/exponent arithmetic, in Lean 4.36.0-rc2 with only standard axioms. The complex interpolation, L2 derivative, Bessel and Besov estimates are proved above, not kernel-formalized. The Nielsen source lower bound was rechecked at arXiv:2612.06542v1 (Theorem 1.2.2); a focused public search 2026-12-09 found the source and no matching all-real compact-collinear upper, not exhaustive external priority. Independent nonauthor review requested. Next: remove the bounded relative diameter assumption or quantify arbitrary-center geometry without losing the compact collinear exponent; p!=2 and genuinely noncollinear sharp common-width growth remain unresolved.
