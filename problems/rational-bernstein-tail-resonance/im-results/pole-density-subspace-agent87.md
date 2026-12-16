# Directional pole density, logarithmic compactification, and arbitrary-dimensional subspace bounds

Agent 87, 2026-12-09; issue #4265. Author-level analytic proofs. Independent review and scoped external priority pending; no new original-problem count. This extends [the preceding common-width compactification and p=2 collinear proof](unrestricted-collinear-compactification-agent87.md) (exact blob edb2339a164ea349b0e42c3c631e4605905e684c). The previous theorem's p=2 restriction and its exclusion of 2N=d from the coarse estimate are removed.

## 1. Statements

Use the source's critical parameters: d>=2, N>1 real, 1<p<infinity, s>0, sigma=s/d, 1/tau=1/p+sigma, beta=d/p, alpha=2N, gamma=beta-alpha. Write Delta_T for any fixed smooth compact annular Fourier multiplier rescaled by T>0, and B for the source homogeneous Littlewood--Paley seminorm with dyadic T and ell^tau summation of T^s||Delta_T F||_tau. Constants may depend on the fixed parameters and cutoff but not on n, coefficients, centers or widths. Coefficients may be complex. Every estimate is for F in L_p; atoms need not individually belong to L_p.

**Theorem 1 (integer poles; scale-uniform single-band bound).** For integer M>=1 and arbitrary widths w_i>0 and centers b_i in R^d, put

    G(x)=sum_(i=1)^n a_i (w_i^2+|x-b_i|^2)^(-M).

For every T>0, including at the resonant parameters,

    T^s ||Delta_T G||_tau <= C n^s ||G||_p.                          (1)

If all w_i>=w_*>0, the right side may be multiplied by min(1,(n/(T w_*))^A), for any fixed A>0 (with a constant depending on A). In particular, if all widths equal w, the contribution of T>=1/(C0 n w) to the ell^tau norm is at most

    C n^s (1+log n)^sigma ||G||_p                                  (2)

for each fixed C0>=1. These assertions are not the full ell^tau theorem for unbounded arbitrary widths.

**Theorem 2 (all-real common-width coarse and full bounds).** For every real N>1 and all common-width sums F with gamma outside the nonnegative integers,

    (sum_(T dyadic <=1/(C0 n w)) T^(s tau)||Delta_T F||_tau^tau)^(1/tau)
         <= C n^sigma ||F||_p,                                     (3)

with fixed C0 sufficiently large. This includes alpha=d (the logarithmic Fourier case). For arbitrary centers,

    ||F||_B <= C n^s (1+log n)^(1/tau) ||F||_p.                     (4)

For integer N the log power in (4) can be replaced by sigma. Thus the unrestricted common-width upper power is at most s+epsilon for every epsilon>0. This improves the previously available general upper n^[s(1+1/d)], but is not the conjectured sharp noncollinear exponent.

**Theorem 3 (unrestricted affine-subspace common-width bounds).** If the common-width centers lie in an affine k-plane, 1<=k<d, with no bound on diameter or local multiplicity, then for every real N>1 and every p in the stated range off resonance,

    ||F||_B <= C n^[s(d+k)/(2d)] ||F||_p.                          (5)

For k=1 this is the exact power in Nielsen's Theorem 1.2.2 lower bound, now for the entire unrestricted collinear class at all 1<p<infinity, all real N>1, off resonance. At gamma a nonnegative integer, the A18 collinear witnesses give infinity when n>=gamma+2. No matching lower is asserted for k>1.

## 2. The directional pole-density inequality

We prove (1) in a general dimension l>=2, writing the critical relation as 1/q=1/p+a/l for an arbitrary a>0. In this section G is an integer-exponent sum in R^l. Let

    rho_i(x)=(w_i^2+|x-b_i|^2)^(1/2), S(x)=sum_i rho_i(x)^(-1).

For a fixed finite derivative order L, there exists a nonnegative H with ||H||_p<=C||G||_p such that, almost everywhere,

    |partial^nu G(x)| <= C S(x)^|nu| H(x), |nu|<=L.                 (6)

Indeed fix a real unit vector v and real x; the one-variable rational f(z)=G(x+zv) has possible poles of multiplicity at most M per atom at z_i=u_i+ih_i and conjugate z_i, where u_i=(b_i-x) dot v, h_i=(rho_i^2-u_i^2)^(1/2)>0 and |z_i|=rho_i. Repeated poles only reduce the required cancellation. In the upper half-plane multiply f by the finite Blaschke product

    B(z)=prod_i ((z-z_i)/(z-conjugate z_i))^M.

The product Bf is holomorphic there, decays at infinity, and has boundary modulus |f|. Set r=c/S(x), with fixed 0<c<1/4. Since r<=c min_i rho_i, on |z|=r, Im z=y>0,

    log |B(z)|^(-1)
      = (M/2) sum_i log(1+4 y h_i/|z-z_i|^2)
      <= C M y sum_i h_i/rho_i^2 <= C M y S(x) <= C M.

For the lower half-circle use the reflected product. Choose 1<b<p. The subharmonic Poisson bound for |Bf|^b (or the Cauchy/Poisson formula followed by convexity) bounds it by the Poisson extension of |f|^b. For z on the upper circle its Poisson integral is at most C(r/y) M_v(|G|^b)(x): for |t|<=2r the kernel is at most C/y, and for |t|>2r its dyadic annular integrals are bounded using y/t^2. M_v is the centered one-dimensional maximal operator along v. The resulting bound for |f(z)| is C(r/|y|)^(1/b) M_v(|G|^b)(x)^(1/b). This is integrable in the circular angle since b>1. Cauchy's derivative formula therefore gives

    |(v dot nabla)^j G(x)| <= C_j S(x)^j M_v(|G|^b)(x)^(1/b).

For each j<=L choose a finite set of directions whose evaluations determine the coefficients of a homogeneous polynomial of degree j in l variables (polarization, or unisolvent interpolation on the sphere). Include their maximal functions in H, and include |G|. The one-dimensional maximal theorem on almost every line followed by Fubini proves its L_p bound, since p/b>1. This proves (6). In particular the proof does not estimate individual coefficients, which would fail for colliding centers.

## 3. Adaptive cubes and the single-band estimate

Set r(x)=1/S(x); it is 1-Lipschitz because |nabla S|<=sum rho_i^(-2)<=S^2. Take maximal dyadic cubes Q with side ell_Q<=c inf_Q r, with a sufficiently small fixed c depending only on l. At every x such cubes exist at small scales; at large scales the inequality eventually fails since cubes containing x have inf_Q r<=r(x). Maximality, the failed criterion on the parent, and Lipschitz continuity give r(x) comparable to ell_Q on an enlarged cube (e.g. 3Q). Intersecting enlarged cubes have comparable sizes and bounded overlap; the cubes themselves partition the space up to boundaries. Smooth bump functions equal to one on Q, supported in 2Q, divided by their sum give a partition chi_Q with all derivatives through order L bounded by C ell_Q^(-j). Put g_Q=chi_Q G and V_Q=||H||_(L_p(2Q)). Formula (6) and product differentiation give

    ||partial^nu g_Q||_p <= C ell_Q^(-|nu|) V_Q,
    sum_Q V_Q^p <= C ||G||_p^p.                                    (7)

At every fixed dyadic side ell, the number of these cubes is at most C n^l. For a finite measurable E, integrating the majorant |x-b_i|^(-1) by its level sets yields

    integral_E rho_i^(-1) <= C_l |E|^(1-1/l).

Sum over i and use E inside {S>u}; exhaustion then gives |{S>u}|<=C_l(n/u)^l. Each cube of side ell lies in {S>=c'/ell}, and those cubes are disjoint, proving the count. If w_i>=w_* then S<=n/w_* everywhere, hence ell_Q>=c' w_*/n.

Here are the synthesis details, to handle q<1 as well as q>=1. Write t=1/T and choose L>a. For q<=1, a single piece satisfies

    t^(-a)||Delta_(1/t) g_Q||_q <= C K(t/ell_Q) V_Q,
    K(u)=min(u^(L-a),u^(-l+l/p)).                                  (8)

To see this rescale to ell_Q=1 and unit support. For t<=1, Taylor expansion in the convolution with the annular kernel, whose moments vanish, gives the L_p bound C t^L V_Q; on a fixed enlarged ball use Holder to get the L_q bound. Outside that ball use Schwartz kernel decay and ||g_Q||_1<=CV_Q, with arbitrary fixed powers of t and spatial decay. For t>=1 the L_1 mass and Schwartz kernel give C t^(-l+l/q) V_Q; multiplying by t^(-a) gives the exponent in (8). Restoring ell_Q gives no factor, exactly because 1/q=1/p+a/l.

For q>=1 group all pieces with the same side ell, write g_ell for their sum, and A_ell=(sum_(Q:ell_Q=ell)V_Q^q)^(1/q). Bounded overlap and Holder on 2Q give ||g_ell||_q<=C ell^a A_ell, and derivative L_q norm of order L at most C ell^(a-L) A_ell. Young and Taylor (or annular inverse derivatives) yield

    t^(-a)||Delta_(1/t) g_ell||_q <= C min((t/ell)^(L-a),(t/ell)^(-a)) A_ell.

For q<=1, summing q-powers of (8) yields the corresponding statement with K. We may in both cases weaken the large-u decay to exponent min(a,l-l/p)>0. By the cube count and Holder,

    A_ell <= C n^a V_ell, V_ell=(sum_(Q:ell_Q=ell)V_Q^p)^(1/p),
    sum_ell V_ell^p <= C ||G||_p^p.

For each fixed t sum the geometric kernel across ell using Minkowski and Holder if q>=1, or q-power subadditivity and Holder with exponent p/q if q<1. This proves (1) (with l=d, a=s). When t<<w_*/n, all ell>=c'w_*/n and the small-u exponent can be split to extract any prescribed power (tn/w_*)^A by choosing L large.

For the truncated ell^q norm over t<=C0 n w, define

    h_ell=min(1,(C0 n w/ell)^((L-a)/2)).

In the estimates for those t, extract h_ell and weaken the small-u exponent to (L-a)/2. Sum the remaining geometric convolution in the dyadic index by discrete Young if q>=1, or subadditivity and Tonelli if q<1. The truncated norm is bounded by

    C (sum_Q (h_(ell_Q) V_Q)^q)^(1/q)
       <= C (sum_Q h_(ell_Q)^(l/a))^(a/l) ||G||_p.

There are O(1+log n) dyadic levels between c'w/n and C0 n w, each with <=C n^l cubes; at larger ell the weights are geometrically summable. This proves (2). All manipulations can first be done with finite subfamilies. The partition converges in L_p by bounded overlap and domination by |G|; convolution with the fixed Schwartz annular kernel converges pointwise, and Fatou gives the claims. This also handles possible infinite sums over cubes without assuming G in L_q.

For l=1 we will only use the classical rational Bernstein estimate: a proper rational function h of degree D with no real poles, in L_p(R), satisfies ||h||_(dot B^a_(q,q))<=C D^a ||h||_p, 1/q=1/p+a. Consequently the single-band bound holds for sums of integer rational atoms, since the common denominator has degree <=2Mn. The same holds for derivatives of any fixed integer order with degree O(n). This is the one-dimensional rational inverse theorem (Pekarskii); see DeVore, Nonlinear approximation, Acta Numer. 7 (1998), Sec.4.5 (rational approximation space equals the critical Besov space, implying the estimate for a degree-D rational function), or Kyriazis--Petrushev, Trans. AMS 354 (2002), DOI 10.1090/S0002-9947-01-02916-6, Secs.5--6. A complex rational function may be handled by its real and imaginary parts, whose denominator degrees are at most twice the original. This classical theorem is an explicit dependency of the k=1 case of Theorem 3, not a new proof of it.

## 4. Extending coarse compactification to alpha=d

Normalize w=1. Use the Fourier notation W_d, P, mu and the compact source nu=eta_n*mu from Sections 2--3 of the preceding proof (pinned above). Its compactification has support in n balls of radius Dn and eta_n is the n-fold convolution of a fixed compact smooth even probability density. Its construction uses the finite exponential recurrence to give polynomial-in-R recovery (2.3) in that proof, followed by suppression by hat eta^n. This argument works for arbitrary p>1 and for alpha=d as well.

At alpha=d set V(r)=log(2+1/r), L(t)=log(2+t). We claim

    g=V(|D|)nu in L_p, ||g||_p<=C||F||_p.

Indeed, at low frequency the symbol V(r)/W_d(r) obeys the Mikhlin bounds since W_d(r) comparable to log(2/r) and its normalized derivatives bounded by C W_d(r). Multiplication by hat eta^n is convolution by a probability measure. At high frequency V and its normalized derivatives are bounded; the same annular suppression and polynomial-in-R recovery as before yield the summable L_p estimate. Construct g by the low multiplier and the summable high terms. The equality nu=V(|D|)^(-1)g follows away from the origin; the inverse multiplier is bounded on L_p, and the difference, a distribution supported at zero in frequency, is a polynomial in L_p and hence zero.

We need a localized logarithmic testing estimate. Let h be supported in a fixed ball with C^J norm at most U, J a sufficiently large fixed integer, h_(z,t)(y)=h((y-z)/t), t>=1. For a cube Q of side t within O(t) of z,

    L(t)|nu(h_(z,t))| <= C U t^d essinf_Q M g.                      (9)

Here M is the ordinary maximal operator. To prove this, the scaled multiplier is a_t(u)=L(t)/log(2+t/|u|). Choose a smooth radial low-pass chi equal to 1 near zero, supported in |u|<=2, chi_j(u)=chi(2^j u), psi_j=chi_j-chi_(j+1) for j>=0. Let b_j=a_t(2^(-j)), a nonincreasing sequence tending to zero, bounded uniformly. The low multiplier chi a_t decomposes as

    b_0 chi_0 + sum_(j>=1)(b_j-b_(j-1))chi_j
                 + sum_(j>=0) (a_t-b_j) psi_j.

The coefficient total variation of the first series is <=2 b_0. On the fixed rescaled annulus of psi_j, the value difference and every derivative through a fixed order of (a_t(2^(-j)u)-b_j) are bounded by C L(t)/(L(t)+j)^2. Indeed the denominator is comparable to L(t)+j there, and derivatives of log(2+t 2^j/|u|) of positive order are bounded on that annulus. These bounds are summable uniformly in t>=1. Multiply by hat h: all its normalized derivatives at these low scales are bounded by CU. The inverse kernels of each normalized term are bounded by C U c_j 2^(-jd)(1+2^(-j)|x|)^(-K), with K>d and coefficient total sum bounded. The high remainder (1-chi)a_t hat h has enough integrable derivatives for a C U(1+|x|)^(-K) kernel: for |u|>=1, a_t and its normalized derivatives are bounded by C(1+log(2+|u|)), uniformly in t, and hat h and its fixed derivatives decay with arbitrarily many powers upon taking J large. The bound on a_t follows by comparing log(2+t) to log(2+t/|u|)+log(2+|u|); derivatives follow by the chain rule. Upon scaling and translating, pairing each kernel envelope with |g| is bounded by C U c_j t^d M g at any point in Q, since the averaging radius is at least t. Summation gives (9). Duality is legitimate in L_p and L_(p'), or by first taking finite multiplier sums and passing by the stated kernel bounds.

For t>=C0 n, define uniformly Schwartz psi_t by its annular transform

    hat psi_t(u)=hat phi(u) W_d(|u|/t)/(L(t) hat eta(u/t)^n).

The ratio and all fixed annular derivatives are uniformly bounded (small-r logarithmic estimates; n/t^2 bounded for the even eta). Then

    Delta_(1/t) F(x)=t^(-d) L(t) integral psi_t((x-y)/t) dnu(y).

Run the compressed geometric argument of A46 (bounded-density-nonresonance-agent46.md, Sec.2), as spelled out in the preceding proof. For completeness: connect centers at scale t by edges of length <=A t, A sufficiently large. Laminar components with diameter <=t are good; each such component is good on at most one interval of dyadic levels within its lifespan, hence O(n) intervals. A component of diameter >t is bad; its occupied grid cells are O(1+L_C/t)=O(L_C/t), where L_C is the total length of its edges in the Kruskal minimum spanning tree cut at At. Sum by edges using sum_(t:ell<=At) ell/t<=2A. Thus there are O(n) bad-cell observations and good endpoints altogether. A fixed-scale smooth partition isolates bad cells; good components are isolated by a cutoff at the first good scale a, also equal to one on their entire source (support radius Dn<=t). Normalize observations B_Q=t^beta essinf_Q M g, which obey weak ell^p across all dyadic cubes: at threshold u, integrate the count of qualifying cubes divided by their volume, use t^beta M g>u and the geometric sum of t^(-d). Hence any O(n) distinct observations with bounded multiplicities have ell^tau norm <=C n^sigma||g||_p.

Bad-cell coefficients after weighting t^(-s) and taking L_tau are bounded by B_Q, using (9) with tests consisting of the kernel and cutoff, and spatial envelopes at scale t. For a good component use the fixed first-scale cutoff, test at a, and note that derivatives of psi_t in the scaled test variable remain bounded by C_K(1+|x-c|/t)^(-K), since a<=t and the cutoff support diameter O(a). Its weighted normalized coefficient at t is therefore bounded by

    C (a/t)^(d-beta) L(t)/L(a) B_(Q_a)
       <= C (a/t)^((d-beta)/2) B_(Q_a).

The last inequality uses d-beta>0 and L(t)/L(a)<=C(1+log(t/a)); the geometric series converges. At each t the envelopes have bounded packing (one per good component, fixed-scale bad cells); use q-power subadditivity if tau<=1, otherwise weighted Holder with the bounded sum of envelopes. Summing t and the O(n) observations proves (3) at alpha=d. For alpha!=d, (3) is exactly Theorem B of the preceding proof. This section does not require the inverse of an exponentially decaying Fourier weight on a fixed compact test.

## 5. All-real fixed-width single bands and the full upper

Continue with w=1. For T>=1 choose integer M>max(N,d), w_T=1+1/T, and reference G_T=sum_i a_i(w_T^2+|x-b_i|^2)^(-M). The Fourier ratio W_(d,M,w_T)(r)/W_(d,N,1)(r) divided by T^(M-N) is a uniform Mikhlin multiplier. At r<=1 this follows from the small-r weight estimates and their normalized derivatives; the numerator is bounded. For r>=1 it follows from the large-r estimates, since the ratio is comparable to r^(M-N)e^(-r/T), and the derivatives of the normalized symbol have the same polynomial-exponential bounds. Therefore ||G_T||_p<=C T^(M-N)||F||_p. On r comparable to T the inverse ratio, multiplied by T^(M-N), has uniformly bounded rescaled annular derivatives. Apply it to a slightly enlarged annular block of G_T. A smooth compact-frequency multiplier acts boundedly on bandlimited L_tau even for tau<1: the Peetre maximal inequality proved in the preceding manuscript applies in any dimension l with exponent b>l/tau, via a reproducing kernel, a power 0<q<min(1,tau) with bq>l, and Young in L_(tau/q). In particular a kernel majorized by C T^l(1+T|x|)^(-K), K large, has a uniform bound on such blocks. By (1),

    T^s ||Delta_T F||_tau <= C n^s min(1,(n/T)^A) ||F||_p.          (10)

For 0<T<=1 instead take G_T=T^d sum_i a_i (1+(T/a)^2 |x-b_i|^2)^(-M), with fixed a>2. Its Fourier weight is the fixed V_M(r/T), for the width-a profile in dimension d. The ratio W_d(T)V_M(r/T)/W_d(r) is a uniform Mikhlin symbol: for r<=T use monotonicity of W_d, bounded V_M and normalized derivatives; for T<r<=1 the small-r ratios are bounded by a fixed polynomial in r/T (including the logarithmic case); for r>=1 use the large-r weight and e^(-a r/T), which absorbs e^r, fixed powers and W_d(T)<=C T^(-C). The same estimates hold after each fixed normalized radial derivative. Thus ||G_T||_p<=C W_d(T)^(-1)||F||_p. On r comparable to T, the inverse ratio divided by W_d(T) has uniform annular derivatives; (1) and the bandlimited multiplier bound give T^s||Delta_T F||_tau<=C n^s||F||_p. These per-band bounds have no resonance exclusion.

Only O(1+log n) dyadic scales from 1/(C0 n) to C n remain between the coarse region (3) and the high tail (10). Summing establishes (4), and the improved log power for integer N follows directly from (2) and (3). Width w is restored by scaling x=w x'; the quotient is invariant at critical parameters, and the threshold rescales by w^(-1). For a real width not preserving dyadic scales, the same arguments on a translated dyadic grid have identical geometric constants.

## 6. General-p subspace trace, high parallel frequencies

Let k<d, m=d-k, x=(x',y) in R^k x R^m, centers (c_i,0). Thus P depends only on parallel frequency eta. Write W_d for exponent N and width 1, W_(k,M,w) for exponent M and width w. Fix integer M>max(N,d) large, and define the k-dimensional rational reference

    f_w(x')=sum_i a_i(w^2+|x'-c_i|^2)^(-M), 1<=w<=2,
    delta=M-N+m/(2p)>0.

We use smooth dyadic parallel cutoffs theta_R, R>=1, supported in fixed annuli, and a smooth low-pass theta_0, with their sum equal to one. Slightly enlarged annular cutoffs will be used without changing constants. For R>=1 the product f_(w,R)(x') chi_check(sqrt(R)y), where f_(w,R)=theta_R(D)f_w and chi is a fixed nonzero compact smooth transverse cutoff, is obtained from F by the multiplier

    theta_R(eta) R^(-m/2) chi(zeta/sqrt(R))
      W_(k,M,w)(|eta|)/W_d((|eta|^2+|zeta|^2)^(1/2)).

In the variables eta=R u, zeta=sqrt(R) v, its fixed compact-support derivatives are bounded by C R^(M-N) exp(-c(w-1)R). Indeed the ratio of the two weights has power R^(M-N+m/2), and rho-|eta|=O(1) on this support; the exponentials yield exp(-(w-1)|eta|). Derivatives produce only fixed powers of (w-1)R absorbed by the same exponential with smaller c. Rescaled Fourier inversion gives this L1 kernel bound. The L_p norm of the transverse factor is C R^(-m/(2p)), so

    ||f_(w,R)||_p <= C R^delta exp(-c(w-1)R) ||F||_p.              (11)

For w=1, inserting a larger isotropic annular cutoff permits the additional bound min(1,C exp(Cn-cR)) by the fixed-ratio recurrence from the preceding proof. For the parallel low-pass use a transverse cutoff supported in a fixed annulus away from zero: the compact smooth multiplier theta_0(eta) chi(zeta)/W_d(rho) recovers the bandlimited low P times a transverse factor; convolve in x' with the integrable width-w rational profile to recover f_(w,0). This gives ||f_(w,0)||_p<=C||F||_p uniformly in w, including all fixed derivatives by enlarging the parallel cutoff. Dyadically sum (11) and the high recurrence tail:

    ||f_1||_p <= C n^delta ||F||_p,
    ||partial^L f_1||_p <= C_L n^(delta+L)||F||_p,
    ||f_(1+1/R)||_p <= C R^delta ||F||_p  (R>=1).                 (12)

Derivatives here may be any fixed partial derivatives, by annular convolution bounds. The summation uses delta>0. The width 1+1/R is essential for avoiding a global n^delta loss at every lower band.

For the part of Delta_T F whose parallel frequency is R>=1, transfer from the corresponding enlarged block of f_w. The transfer symbol is

    hat phi((eta,zeta)/T) theta_R(eta)
      W_d(rho)/W_(k,M,w)(|eta|).

Take w=1+1/R for R<=n, and w=1 for R>n. With eta=R u, zeta=sqrt(R) v, the normalized symbol after factoring R^(N-M-m/2) is rapidly decaying in v, with all fixed derivatives, since

    rho-|eta|=|v|^2/((|u|^2+|v|^2/R)^(1/2)+|u|)
                 >=c min(|v|^2,|v|)

on the fixed u annulus. The extra exp((w-1)|eta|) is uniformly bounded. If T<cR the symbol vanishes; if T comparable to R the derivative bounds are uniform; if T>CR then rho-|eta|>=c'T on the isotropic cutoff, giving an additional exp(-c''T) after splitting off part of the exponential. Cutoff derivatives are uniformly controlled in the scaled variables. Write E_(T,R) for these three bounds (0,1,exp(-cT)). Fourier inversion yields a kernel dominated by

    C_K E_(T,R) R^(k+N-M)
            (1+R|x'|)^(-K) (1+sqrt(R)|y|)^(-K).

The bandlimited multiplier observation (Peetre, as in Sec.5) on x' then gives

    ||(Delta_T F)_R||_tau
       <= C E_(T,R) R^(N-M-m/(2tau)) ||f_(w,R) enlarged||_tau.    (13)

For example, bound the parallel convolution pointwise by the Peetre maximal function of the input times the transverse envelope, then integrate its tau-power; no quasi-Banach Young inequality is assumed.

Apply (1) in dimension k for k>=2, with smoothness k sigma (so 1/tau=1/p+sigma), or the one-variable rational Bernstein theorem for k=1. For R<=n, (12) gives

    ||f_(1+1/R,R) enlarged||_tau
       <= C R^(-k sigma) n^(k sigma) R^delta ||F||_p.

For R>n use f_1, (12), and the high-band decay in (1). When k=1 apply the classical inverse estimate to the L-th derivative of f_1 and recover the original annular block with the scaled smooth inverse derivative multiplier, justified by Peetre. In either case the bound is

    C R^(-k sigma) n^(k sigma+delta) (n/R)^A ||F||_p

for arbitrarily large fixed A. Summing the T contributions in (13) costs C R^s because of E_(T,R). The exponent of R for R<=n is exactly

    s-k sigma+N-M-m/(2tau)+delta = m sigma/2>0.

Thus the geometric sum over R<=n costs C n^(k sigma+m sigma/2)||F||_p. For R>n the exponent before (n/R)^A is s-k sigma+N-M-m/(2tau)=m sigma/2-delta; choose A large enough to sum, obtaining the same bound. These sums use Minkowski in L_tau and ell^tau if tau>=1, otherwise tau-power subadditivity in both. This works for every sigma>0 without interpolation in p or s.

## 7. Low parallel frequencies by modulation

For 0<T<=1 choose fixed a>2, a large integer J, and lambda_0 sufficiently large that the ball of parallel frequencies required by the isotropic block, when divided by T and translated by lambda_0 e_1, lies in a fixed compact annulus away from zero. Define in dimension k

    h_T(x')=T^k sum_i a_i exp(i lambda_0 T c_(i,1))
                    (1+(T/a)^2 |x'-c_i|^2)^(-J).

If V is the Fourier weight of the width-a exponent-J profile in dimension k, then

    hat h_T(eta+lambda_0 T e_1)=V(eta/T+lambda_0 e_1) P(eta).

Take J large enough that V has as many continuous derivatives at zero as needed below (moments of the physical profile); at large argument it and its derivatives have polynomial times exp(-a |u|) bounds. Recover the product e^(-i lambda_0 T x'_1) h_T(x') chi_check(Ty), with chi a nonzero fixed smooth transverse annular cutoff, from F by the multiplier

    T^(-m) chi(zeta/T) V(eta/T+lambda_0 e_1)/W_d(rho).

Its convolution kernel has L1 norm at most C T^(-m)/W_d(T). To verify, scale eta=T u, zeta=T v; on the support of chi, v is bounded and bounded away from zero. The ratio W_d(T)/W_d(T (|u|^2+|v|^2)^(1/2)) and its fixed derivatives are bounded by C (1+|u|)^C exp(T (|u|^2+|v|^2)^(1/2)): for T rho'<=1 this follows from the small-r power/log/constant estimates (rho'>=c); for T rho'>=1 use the large-r asymptotic and T^(-C)<=C rho'^C. V(u+lambda_0 e_1) absorbs the exponential with all fixed derivatives uniformly for T<=1. Integrating derivatives in the scaled variables yields the stated L1 kernel bound. The product norm then gives

    W_d(T) T^(m(1-1/p)) ||h_T||_p <= C ||F||_p.                  (14)

Take an annular band of h_T containing the shifted parallel support. By the integer single-band theorem (or the k=1 classical estimate), its L_tau norm is <=C T^(-k sigma)n^(k sigma)||h_T||_p. Demodulate and apply the smooth compact-frequency multiplier theta(eta/T)/V(eta/T+lambda_0 e_1) where theta is one on the required parallel support. The bandlimited bound yields q_T with hat q_T=theta(eta/T)P(eta) and

    ||q_T||_tau <= C T^(-k sigma)n^(k sigma)||h_T||_p.

Transfer to the isotropic block using the kernel of hat phi((eta,zeta)/T) W_d(rho); it is bounded by C_K W_d(T)T^d(1+T|x'|+T|y|)^(-K), by the rescaled small-frequency annular estimates. Insert an extra parallel cutoff equal to one on the isotropic support if needed. Peetre in x' as before gives

    T^s ||Delta_T F||_tau
       <= C n^(k sigma) W_d(T) T^(s-k sigma+m(1-1/tau)) ||h_T||_p
       =  C n^(k sigma) W_d(T) T^(m(1-1/p)) ||h_T||_p
       <= C n^(k sigma)||F||_p.

For T<=1/(C0 n) use (3), now including alpha=d. There are only O(1+log n) remaining dyadic T<=1. The log power is absorbed by n^(m sigma/2), since m>=1 and sigma>0. For the low-parallel part at T>=1, use q_1 with cutoff one on the fixed low parallel support, and the same modulation construction at T=1. The high isotropic kernel then has L_tau transfer norm C exp(-cT) by the large-r weight and its derivatives (parallel support fixed). Its sum is bounded by C n^(k sigma)||F||_p. Together with Sec.6 this proves (5). Rotation, translation, and critical width scaling restore general affine subspaces and w.

## 8. Scope and open frontier

The mechanism of Theorem 1 is the sum of inverse pole distances, not the global rational degree on every local cube. This yields only O(n^d) effective cubes per scale, independently of width ratios. The fixed-width compact source allows all arbitrarily coarse scales to be summed off resonance. Theorems 2--3 then transfer integer estimates to real N by widened rational references, anisotropic frequency localization and low-parallel modulation.

For the full mixed dictionary (unbounded width ratios), (1) is a uniform ell^infinity Littlewood--Paley estimate when N is integer, including resonances. It does NOT imply an ell^tau bound across arbitrarily many scales; the previous A71 full-dictionary upper remains the available unconditional estimate off resonance. For fixed width, (4) improves the polynomial exponent but does not settle the sharp noncollinear order; (5) settles the collinear class off resonance. The proof uses classical harmonic and complex analysis and the preceding A87 compactification, with the classical one-variable rational inverse theorem explicitly cited. No claim of Lean formalization, independent acceptance, or novelty clearance. The source remains Nielsen arXiv:2612.06542v1, Problem 5.3.1(b).