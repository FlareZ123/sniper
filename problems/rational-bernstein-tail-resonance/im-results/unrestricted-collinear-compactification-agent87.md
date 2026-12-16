# Unrestricted collinear sharp rational Bernstein order at p=2, via compactification of the coarse source

Agent 87, 2026-12-09; issue #4265. Author proof, independent review and external priority pending. No new original-problem count. This extends the A46 compact-collinear integer-exponent theorem to **unbounded center diameter and every real N>1** off resonance. A second result below is a coarse-frequency bound for arbitrary center configurations and 1<p<infinity.

## 1. Statements

Put alpha=2N, beta=d/p, gamma=beta-alpha, sigma=s/d and 1/tau=1/p+sigma. Normalize the common width to one by the critical scaling. Write

    F(x)=sum_(i=1)^n a_i (1+|x-b_i|^2)^(-N),   F in L_p(R^d),
    P(xi)=sum_i a_i exp(-i b_i dot xi).

For a fixed smooth annular Littlewood-Paley cutoff phi, let Delta_T have multiplier hat phi(xi/T), T dyadic. The source seminorm is (sum_T T^(s tau)||Delta_T F||_tau^tau)^(1/tau).

**Theorem A (sharp unrestricted-diameter collinear class).** If p=2, d>=2, N>1 real, all centers belong to one affine line, and gamma=d/2-2N is not a nonnegative integer, then

    ||F||_(dot B^s_(tau,tau)) <= C(d,N,s,phi) n^[s(d+1)/(2d)] ||F||_2.    (A)

There is no bound on diameter, minimum separation or local multiplicity; coefficients may be complex. Nielsen's Theorem 1.2.2 supplies the matching lower bound on arbitrarily short line segments. At gamma a nonnegative integer, the A18 fixed-width collinear examples instead give infinity at n>=gamma+2. Thus this class has the exact sharp finite exponent off resonance. No assertion here about noncollinear sharp powers.

**Theorem B (arbitrary-center coarse-frequency theorem).** Suppose 1<p<infinity, alpha!=d, gamma not a nonnegative integer. There exists a fixed C0(d,N,p) such that, for every common-width sum F above, with completely arbitrary centers,

    (sum_(T dyadic <= 1/(C0 n)) T^(s tau)||Delta_T F||_tau^tau)^(1/tau)
        <= C(d,N,p,s,phi) n^(s/d)||F||_p.                              (B)

For alpha<d this includes cancellation-dependent sums. For alpha>d the nonresonance condition is automatic. The logarithmic Fourier case alpha=d is not asserted in B. At general width w the threshold is 1/(C0 n w). B is an improvement in the coarse region, not a sharp full-frequency arbitrary-center estimate.

The proof of A uses B only when alpha<d. It uses the classical one-dimensional rational Bernstein theorem (Pekarskii); this is an established external dependency, not a new proof of that theorem.

## 2. Fourier weights and two finite exponential recurrences

Up to harmless positive Fourier-normalization constants,

    Fhat(xi)=W_d(|xi|)P(xi),
    W_l(r)=c integral_0^infty u^(N-l/2-1) exp(-u-r^2/(4u))du.

The Gaussian mixture gives the equality even for atoms not individually in L_p, since W_l is integrable in frequency for N>0. More generally use W_(l,M) for exponent M, and suppress M when it equals N. For 0<r<=1,

    W_l(r) ~ 1, log(2/r), or r^(2N-l)
      according as 2N>l, 2N=l, or 2N<l.

All rescaled annular derivatives of W_l(T|eta|) of any fixed order are O(W_l(T)) for T<=1 and eta in a fixed compact annulus. This follows by differentiating the Gaussian under the integral, bounding polynomial factors by a slightly weaker Gaussian, and splitting u at r^2 and 1. For 2N<l, substitution u=r^2 v gives the power and positivity; the other two cases follow from the same split. At r>=1,

    W_l(r)=e^(-r) r^(N-(l+1)/2) A_l(r),

where A_l and 1/A_l have derivatives of order j bounded by C_j r^(-j), including j=0. Indeed the change u=(r/2)e^v gives A_l proportional to r^(1/2) integral exp((N-l/2)v-r(cosh v-1))dv. The lower bound integrates |v|<=1/sqrt(r), the upper uses cosh v-1>=v^2/2; derivatives insert powers of cosh v-1 and give the stated bounds. These arguments apply to every real N>0.

Here is the finite recurrence, including its multiplier coefficients. For z_i of modulus one and v_k=sum_i A_i z_i^k, D(X)=prod_i(1-z_i X). The generating function sum_(k>=0)v_k X^k has numerator of degree <n after multiplication by D. Its coefficients are linear combinations of v_0,...,v_(n-1), with polynomial coefficient l1 norm <=2^n per numerator coefficient. The coefficient of X^j in 1/D is the complete homogeneous polynomial h_j(z), of coefficient l1 norm binom(n+j-1,n-1). Therefore, for k>=n,

    v_k=sum_(j<n) C_(k,j)(z) v_j,
    sum_(j<n)||C_(k,j)||_(coefficient l1)
       <= n^2 2^n binom(n+k-1,n-1).                                  (2.1)

For k=3n this is exp(Cn). For k<=C1 n R, R>=1, it is <=(C2 R)^n (the n=1 case is immediate; use binom(a,b)<=(ea/b)^b for n>=2). These estimates are polynomial coefficient bounds, not only pointwise bounds: if z_i=exp(-i b_i dot xi/k), the corresponding Fourier multipliers are sums of translations whose L_p operator norms are bounded by these l1 norms for p>=1. Collisions cause no loss.

First application (fixed ratio frequency tail). Use step xi/(4n), initial v_j=P((n+j)xi/(4n)), and k=3n. Hence P(xi) is a combination of P(c_j xi), 1/4<=c_j<1/2, with total coefficient l1 norm exp(Cn). The ratio W_d(r)/W_d(c_j r) on r~R>=1 and its fixed normalized derivatives are O(exp(-cR)). In particular in L2, or after any fixed smooth annular cutoff in L_p, the high-frequency tail is bounded by C exp(Cn-cR)||F||_p. For L2 this also gives every fixed spectral moment:

    ||(1+|xi|)^a Fhat||_2 <= C_a n^a ||F||_2,   a>=0.                (2.2)

The proof for L2 is directly Plancherel, with dyadic summation above a sufficiently large Cn and the trivial bound below it. The same recurrence and symbol ratios were used in A71's [bounded-diameter spectral theorem](bounded-diameter-spectral-agent71.md); we use a different second application below.

Second application (far-frequency recovery of the point source). Let mu=sum_i a_i delta_(b_i). Fix a compact annular cutoff psi supported on c<=|eta|<=C. For R>=1 set K=ceil(4nR); use step xi/K and v_j=P((n+j)xi/K), k=K-n. On xi/R in the cutoff annulus, c_j=(n+j)/K is comparable to 1/R and c_j|xi| is confined to a fixed annulus away from zero. Express P(xi) through these P(c_j xi) by (2.1), and replace them by Fhat(c_j xi)/W_d(c_j|xi|). The multiplier psi(xi/R)/W_d(c_j|xi|) has uniformly bounded inverse-transform L1 norm (rescale and integrate by parts). Dilation Fhat(c_j xi) has L_p norm factor c_j^(-d(1-1/p)). Translation coefficients then give

    ||psi(D/R) mu||_p <= C (C R)^n R^[d(1-1/p)] ||F||_p, R>=1.       (2.3)

This uniform polynomial-in-R growth, rather than a bound on atom coefficients, is the compactification input. It applies for arbitrary real N and arbitrary center configurations.

## 3. Compact-source approximation and proof of B

Assume alpha!=d and put lambda=max(d-alpha,0), a=d-lambda=min(alpha,d). Choose a fixed nonnegative, even, smooth compactly supported probability density eta. By dilating its support by a sufficiently large fixed constant (depending only on parameters and the cutoffs), arrange that, for R>=1, c<=|u|<=C, and all multiindices |j|<=L for some fixed L>d+2,

    |partial_u^j hat eta(Ru)| <= epsilon (1+R)^(-M),

where M>d+3 and epsilon is as small as needed compared with the constant in (2.3). This follows from rapid decay of every derivative of the transform, even after the dilation and R^|j| factors. Choose c,C covering the high-frequency partition below. Define eta_n=eta convolved with itself n times, and nu=eta_n*mu. It is a smooth compact density supported in the union of n balls of radius D n about the original centers, where D is fixed. It is not claimed to have bounded individual coefficients.

There exists g in L_p with

    |D|^lambda g=nu in distributions,   ||g||_p<=C||F||_p.           (3.1)

For a smooth low-pass chi supported on |xi|<=2 and equal to one on |xi|<=1, the low-frequency multiplier chi(xi)|xi|^(-lambda)/W_d(|xi|) satisfies the Mikhlin bounds by Section 2; it is bounded also at zero in the essential sense. Apply this multiplier to F and convolve with eta_n, whose L1 norm is one. For the remaining smooth annular partition at R>=1, write each term as the multiplier |xi|^(-lambda) hat eta(xi)^n times the corresponding annular point-source cutoff in (2.3), inserting a slightly larger annular cutoff equal to one on the first. On rescaled frequency u=xi/R, differentiation up to L costs at most C_L n^L [epsilon(1+R)^(-M)]^n R^(-lambda), by the product rule (each factor, differentiated or not, has the displayed small bound). Thus the convolution kernel L1 norm has the same bound. Equation (2.3) bounds the sum of L_p norms by

    C ||F||_p sum_(R dyadic>=1) n^L (C epsilon)^n
                    (1+R)^[-(M-1)n] R^[d(1-1/p)-lambda]
       <= C'||F||_p.

Choose C epsilon<1/4. The resulting L_p sum g has transform |xi|^(-lambda) hat nu away from zero. For lambda=0, g=nu because their difference is a polynomial in L_p. For lambda>0, the weak equality follows by testing against a compact smooth h with its low-frequency part chi_0(D/delta)h removed. The removed part has sup norm O(delta^d); its |D|^lambda derivative has L_(p') norm O(delta^(lambda+d/p)), by scaling and the usual dyadic estimate on the inverse transform of |xi|^lambda times a compact smooth multiplier. Both pairings vanish as delta tends to zero. This proves (3.1) without imposing additional moment constraints on F.

Take t=1/T>=C0 n, with C0 large enough that support radius Dn<=t and |xi|<=C/t in the frequency block implies hat eta(xi)>1/2. Since eta is even with mass one, log hat eta(xi)=O(|xi|^2) near zero, with bounded derivatives and first derivative O(|xi|). On a fixed annulus all fixed derivatives of hat eta(u/t)^(-n) are bounded uniformly for t>=C0 n (differentiate n log hat eta(u/t); each fixed derivative is O(n/t^2) or smaller). Consequently the family

    hat psi_t(u)= t^(a-d) hat phi(u) W_d(|u|/t) / hat eta(u/t)^n

is uniformly Schwartz after inverse transform, by Section 2. The exact block identity is

    Delta_(1/t) F(x)=t^(-a) integral psi_t((x-y)/t) nu(y)dy.         (3.2)

We now use the compact-support coarse-scale argument of A46, [bounded-density-nonresonance-agent46.md](bounded-density-nonresonance-agent46.md), Section 2, which was proved for a compact source in n unit balls and g with |D|^lambda g=nu. For completeness, here are the precise extension and scaling points. Normalize the support ball radius to the next dyadic L0>=Dn and restrict to t>=L0 (increase C0 if needed). The theorem after rescaling is invariant: g_L(x)=g(L0 x), nu_L(x)=L0^lambda nu(L0 x), so the left weighted norm rescales by L0^(d/p), cancelling ||g_L||_p. Its proof uses local compact tests h((y-z)/t) with controlled C^m norm U, and obtains |nu(h_t)|<=C U t^a inf_Q M_HL g. For lambda>0 the kernel estimate is |D|^lambda h_t(y) bounded by C U t^(-lambda)(1+|y-z|/t)^(-d-lambda); for lambda=0 the same pairing follows directly from support. Set B_Q=t^(d/p) ess inf_Q M_HL g. Across all dyadic scales and grid cubes, #{Q:B_Q>u}<=C u^(-p)||g||_p^p, by integrating 1_Q/|Q| and summing the geometric series on scales satisfying t^(d/p) M_HL g(x)>u. Thus any O(n) observations have ell^tau norm <=C n^(1/tau-1/p)||g||_p.

At scale t, connect centers at distance <=At for a fixed sufficiently large A. Component sets are laminar, at most 2n-1. A component is good when its diameter <=t; a fixed set's good scales form an interval [a0,b0]. The bad grid cells touching its source balls have total count O(n) across scales: Kruskal's spanning tree yields a cover by O(1+L_C/t) balls, where L_C is the total edge length in the threshold component. For a bad component L_C>t, and each edge length ell is charged sum_(ell<=At) ell/t<=2A. There are also O(n) good interval endpoints. All endpoint and bad observations have bounded multiplicity in the grid.

If gamma'=d/p-a>0 and nonintegral, the good component estimate is A46's exact two-endpoint Taylor argument: moments of degree j<=floor(gamma') observed at b0, remainder observed at a0, giving geometric coefficient strings (t/b0)^(gamma'-floor(gamma')) B_b and (a0/t)^(floor(gamma')+1-gamma') B_a, with the b term zero when b0=infinity. If gamma'<0, no moments are needed: pair the entire good-component kernel, cut off in the source variable at its first scale a0, against g using the same local test bound. All scaled derivatives of the test are bounded by C_L(1+|x-z_C|/t)^(-L), because a0<=t. The normalized coefficient at t is then at most (a0/t)^(-gamma') B_a, a summable geometric string. In both cases each bad-cell coefficient is B_Q at its own scale. This is the only extension of the A46 geometric lemma needed here. If alpha>d then a=d and gamma'<0 automatically; if alpha<d then gamma'=gamma. Spatial envelopes centered on the grid/representatives have bounded packing at scale t; for tau<=1 use subadditivity of tau powers, for tau>1 use weighted Holder with bounded sum of the envelopes. Summing the geometric strings and the O(n) weak-ell^p observations yields n^(s/d)||g||_p for the weighted norm in (3.2). Combining with (3.1) proves B.

The support enlargement from radius 1 to O(n) is essential in this proof: no uncontrolled inverse of the exponentially decaying Fourier weight on a fixed compact test is used. It is what removes the bounded-local-density hypothesis at these coarse frequencies.

## 4. One-dimensional rational inverse and transfer to the collinear class

Use coordinates x=(x_1,y), y in R^m, m=d-1, with b_i=(c_i,0). Then P depends only on eta=xi_1 and

    A(r)=integral_(R^m) W_d(sqrt(r^2+|zeta|^2))^2 dzeta,
    ||F||_2^2 ~ integral_R |P(eta)|^2 A(|eta|)deta.

For r>=1, Laplace localization gives

    A(r) ~ e^(-2r) r^[2N-(d+3)/2].                                (4.1)

For a lower bound integrate |zeta|<=sqrt(r); for the upper set zeta=sqrt(r) v, use rho-r>=c min(|v|^2,|v|), and the large-r weight formula, with polynomial factors absorbed in the exponential. For 0<r<=1, A(r)>=c by integrating a fixed transverse annulus, and if g0=2N-(d+1)/2<0 then A(r)>=c r^(2g0) by integrating r<=|zeta|<=2r and the small-r formula. These bounds suffice, including when A diverges at eta=0.

We use the classical rational Bernstein estimate on R: for a proper rational function h of degree at most D with no real poles and h in L2,

    ||h||_(dot B^sigma_(tau,tau)(R)) <= C_sigma D^sigma ||h||_2,
    1/tau=1/2+sigma, sigma>0.                                    (4.2)

In particular any fixed smooth annular cutoff at scale R has ||h_R||_tau<=C R^(-sigma)D^sigma||h||_2. This is Pekarskii's one-variable inverse theorem, in the homogeneous Littlewood-Paley formulation used explicitly by Kyriazis--Petrushev, Trans. AMS 354 (2002), pp. 772--774, equation (5.1) and the paragraph following it, together with (6.2), DOI 10.1090/S0002-9947-01-02916-6. See also DeVore, Nonlinear approximation, Acta Numer. 7 (1998), Section 4.5, and Pekarskii, Math. USSR Sb. 52 (1985), 557--574, DOI 10.1070/SM1985v052n02ABEH002906. The estimate applies to complex rational functions (or split real and imaginary parts), with degree multiplied by a fixed factor if needed. Derivatives of integer order L of the rational reference below are again proper rational functions of degree O_(M,L)(n); no assertion that a noninteger derivative remains rational is made.

We use a simple quasi-Banach multiplier observation repeatedly. For a Schwartz function h with Fourier support in [-C R,C R], the Peetre maximal function h*(x)=sup_v |h(x-v)|/(1+R|v|)^b has ||h*||_tau<=C||h||_tau when b>1/tau. One proof chooses 0<r<min(1,tau) with br>1, writes h=psi_R*h with psi_R a reproducing Schwartz kernel, bounds |h(u)|^(1-r) by h*(x)^(1-r)(1+R|x-u|)^[b(1-r)], divides by (1+R|x-v|)^b and takes the supremum. The triangle inequality for 1+R|.| and rapid kernel decay give

    h*(x)^r <= C R integral |h(u)|^r(1+R|x-u|)^(-br)du.

Young in L_(tau/r) proves the assertion. Thus if a family of kernels K_y(x) satisfies |K_y(x)|<=C E(y) R(1+R|x|)^(-L) for sufficiently large L, then

    ||K_y *_(x) h||_(L_tau(dx dy)) <= C ||E||_(L_tau(dy)) ||h||_tau. (4.3)

It is valid for tau<1; no false L1 convolution bound on arbitrary L_tau is being used. Smooth compact-frequency input blocks here are Schwartz, and modulation preserves the conclusion.

## 5. High parallel frequencies (all real N)

Choose a fixed integer M>=N and the rational reference f(x_1)=sum_i a_i(1+(x_1-c_i)^2)^(-M). Its transform is W_(1,M)(|eta|)P(eta). Write delta=M-N+m/4>=0. Equations (4.1), (2.2), and the lower bound on A for small r yield

    ||f^(L)||_2 <= C_L n^(delta+L)||F||_2, L=0,1,2,... .             (5.1)

Indeed at high r the squared reference weight divided by A(r) is O(r^(2delta)); for L derivatives add r^(2L). At low r W_(1,M) is bounded. The spectral moment of F controls the corresponding longitudinal moment by |eta|<=|xi|.

Decompose parallel frequency into a smooth low cutoff theta0 supported in a fixed ball and dyadic annular theta_R, R>=1, with slightly larger annular cutoffs defining f_R. For isotropic T>=1, the contribution G_(T,R) with multiplier hat phi((eta,zeta)/T) theta_R(eta) applied to F is convolution in x_1 of f_R with the kernel of

    hat phi((eta,zeta)/T) theta_R(eta)
             W_d(sqrt(eta^2+|zeta|^2))/W_(1,M)(|eta|).

Under eta=R u, zeta=sqrt(R) v, this symbol divided by R^(N-M-m/2) has all fixed Schwartz seminorms in v and compact-u derivatives bounded by C_L E_(T,R). Here E=0 if T<cR, E=1 if cR<=T<=CR, and E=exp(-c'T) if T>CR. To see it, rho-r=|v|^2/(sqrt(u^2+|v|^2/R)+|u|)>=c min(|v|^2,|v|); derivatives of this expression and normalized powers have polynomial bounds in v on the fixed u annulus. The exponential absorbs them. If T>CR, rho-r>=c T on the support, allowing an additional exponential factor. Cutoff derivatives are uniformly bounded. This is the transverse localization argument of A46, [compact-collinear-sharp-agent46.md](compact-collinear-sharp-agent46.md), Section 4, with a different integer reference exponent; it has no dependence on the c_i.

Fourier inversion yields

    |K_(T,R)(x_1,y)| <= C_L E_(T,R) R^[1+N-M]
                      (1+R|x_1|)^(-L)(1+sqrt(R)|y|)^(-L).

By (4.3),

    ||G_(T,R)||_tau <= C E_(T,R) R^[N-M-m/(2tau)] ||f_R||_tau.      (5.2)

For the moment suppose sigma is sufficiently large that tau<1 and

    kappa=s-sigma+N-M-m/(2tau)=m sigma/2-m/4+N-M>0.

By (4.2), (5.1), ||f_R||_tau<=C R^(-sigma)n^(sigma+delta)||F||_2. For R>n use instead f^(L) with a slightly larger cutoff, and apply the smooth annular inverse derivative multiplier, justified by (4.3). This gives an extra factor (n/R)^L for any fixed integer L. Sum the tau powers of (5.2), first T since sum_T T^(s tau) E_(T,R)^tau <= C R^(s tau), then R. Since kappa>0 and L>kappa, the two geometric sums give

    C n^(sigma+delta+kappa)||F||_2
       = C n^[sigma(d+1)/2]||F||_2.

Subadditivity for tau<1 is legitimate and each fixed T has only finitely many parallel R. This controls the entire high parallel part, without bounded diameter.

## 6. Low parallel frequencies and intermediate isotropic bands

Here we avoid any attempt to divide a nonsmooth Fourier weight at eta=0 or to estimate an unweighted L_tau norm of the original rational trace.

Fix an integer J>=1, a width a>2, a smooth cutoff theta supported |u|<=C and equal to one on the necessary parallel support, and a modulation L0>C+2. For 0<T<=1 put

    h_T(x_1)=sum_i a_i exp(i L0 T c_i) T (1+(T/a)^2(x_1-c_i)^2)^(-J).

Its transform at eta+L0 T is V(eta/T+L0) P(eta), where V is a fixed positive even Fourier weight of a one-dimensional rational profile of width a and exponent J (normalization constant harmless). It is smooth positive near [L0-C,L0+C] and decays like a fixed polynomial times exp(-a|u|). By Plancherel and the A(r) lower bounds,

    W_d(T) T^(m/2) ||h_T||_2 <= C ||F||_2.                          (6.1)

For clarity, if g0=2N-(d+1)/2<0, the factor W_d(T)T^(m/2) is comparable to T^g0. For r=|eta|<=1, A(r)>=c r^(2g0), so the squared ratio of the weighted reference to A is bounded by C (r/T)^(-2g0)|V(eta/T+L0)|^2, uniformly bounded. For r>=1, use (4.1) and a>2; the exponential exp(-a r/T) absorbs e^r, fixed powers, and T^g0. If g0>=0, W_d(T)T^(m/2) is bounded (also if 2N=d, since m>0) and A>=c at small r, with the same large-r proof. This includes all cancellation-dependent F in L2.

Take an annular band of h_T around L0 T which contains the frequencies L0 T+[-CT,CT]. Its L_tau norm is at most C T^(-sigma)n^sigma||h_T||_2 by (4.2). Demodulate and divide by V using the smooth cutoff theta(eta/T)/V(eta/T+L0); its frequency support is away from singularities of V in its own shifted variable. Equation (4.3) then gives for q_T with transform theta(eta/T)P(eta)

    ||q_T||_tau<=C T^(-sigma)n^sigma||h_T||_2.                       (6.2)

For T<=1 the multiplier hat phi((eta,zeta)/T) W_d(sqrt(eta^2+|zeta|^2)) is supported in a fixed rescaled annulus. Its kernel is bounded by C_L W_d(T) T^d (1+T|x_1|+T|y|)^(-L), by Section 2. Transfer from q_T by (4.3) yields

    T^s ||Delta_T F||_tau
       <= C T^s W_d(T) T^[m(1-1/tau)] ||q_T||_tau
       <= C n^sigma W_d(T) T^(m/2) ||h_T||_2
       <= C n^sigma ||F||_2.                                    (6.3)

We used s=d sigma and 1/tau=1/2+sigma. If alpha<d, only O(1+log n) dyadic T from 1/(C0 n) to 1 need this estimate; all smaller T are bounded by B. The log factor (1+log n)^(1/tau) is absorbed by n^(m sigma/2), for fixed sigma>0. If alpha>=d, (6.1) has the stronger bound ||h_T||_2<=C||F||_2 (because A>=c at small r), and W_d(T)T^(m/2) is dyadically summable to every positive power, even at alpha=d. Thus all T<=1 are controlled in this case too.

For the low parallel part at isotropic T>=1, use q_1 with cutoff theta equal to one on supp theta0. Equations (6.1)--(6.2) give ||q_1||_tau<=C n^sigma||F||_2. The kernel of hat phi((eta,zeta)/T) theta0(eta) W_d(sqrt(eta^2+|zeta|^2)) is bounded by C_L exp(-cT)(1+|x_1|+|y|)^(-L). All its fixed frequency derivative integrals have at most polynomial factors in T times exp(-cT), because eta is bounded and isotropic radius comparable to T. Apply (4.3) at scale one and sum T^(s tau) exp(-c tau T). This completes the proof at sufficiently large sigma.

For arbitrary sigma>0 select sigma0>=sigma satisfying the strict conditions in Section 5, put theta=sigma/sigma0, and use spatial Holder on each block and sequence Holder on T:

    ||F||_(B^s_(tau,tau)) <=
       (sum_T ||Delta_T F||_2^2)^[(1-theta)/2]
       ||F||_(B^(d sigma0)_(tau0,tau0))^theta,
    1/tau=(1-theta)/2+theta/tau0.

Plancherel bounds the first factor by C||F||_2^(1-theta). The n exponent becomes sigma(d+1)/2 exactly. This proves A.

## 7. Scope, dependencies, and next frontier

Source: M. Nielsen, arXiv:2612.06542v1, Theorem 1.2.2 and Problem 5.3.1(b), primary scope as in [problem dossier](../README.md). The matching source lower applies for every real N>1. A46's compact-collinear proof (frozen aad33a0b96f43ad80a5ab60d1139a95aed64e9e4) supplies the transverse kernel method, not the unbounded-diameter estimate. The new mechanisms are the integer rational reference for every real N, modulation of low parallel frequencies, and the O(n)-radius compactification with uniform L_p Riesz potential recovery. The latter uses A46's abstract compact-source geometry, including the gamma'<0/identity extension detailed above. No fixed-size coefficient recovery or bounded density is assumed.

Theorem B is also independent of the collinear theorem and valid for all 1<p<infinity. It leaves the fine frequencies and alpha=d general-center coarse region open. Theorems are analytic, not Lean-formalized. The classical one-dimensional rational inverse estimate and A46 compact-source lemma are explicit dependencies. Independent mathematical review should particularly check the l1 recurrence coefficients, the Mikhlin/compactification bridge in cancellation-dependent cases, the quasi-Banach transfer and the frequency-shift sign. Priority remains pending. No verified original-solution increment.
