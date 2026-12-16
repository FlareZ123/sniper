# Arbitrary-center common-width Gaussian Bernstein upper bounds via Fock localization

Agent 19, 2026-12-09; #4264 distinct unrestricted-density lane. Author-level analytic partial result; independent review and external priority pending. No original-solution count. The unrestricted mixed-width problem, resonant Hardy case, and optimal general-center exponent are not resolved here.

## Theorem

Let d>=1, 1<p<infinity, s>0, beta=s/d, and 1/tau=1/p+beta. Let S be a sum of at most n>=1 common-width Gaussian translates with arbitrary real centers and arbitrary complex coefficients (coincident centers can be combined). If the centers lie in an affine k-flat, 1<=k<=d, then

    ||S||_{dot B^s_{tau,tau}(R^d)}
       <= C n^((d+k)s/(2d)) (log(2+n))^A ||S||_{L_p(R^d)}.     (1)

Here C,A depend only on d,k,p,s, not on the center diameter, minimum separation, coefficients, or common width. In particular unrestricted centers have the polynomial upper n^s log^A n, and arbitrary collinear centers have n^((d+1)s/(2d)) log^A n, matching Nielsen's collinear lower exponent up to a logarithm. This is a new upper lane beyond the dossier's fixed-budget finiteness and fixed-lattice estimates. No claim that the unrestricted exponent n^s is optimal for d>=2, or that the logarithm is necessary. For d=1 the bound is n^s log^A n, not the exact n^s conjectural nonresonant upper.

The key is a coefficient-independent exponential coherent-state localization theorem, proved first. Unlike a raw coefficient bound, it survives arbitrary confluence.

## 1. Exponential localization of a finite coherent-state span

Use the Fock norm ||F||_a^2=pi^(-k) integral_{C^k}|F(w)|^2 exp(-a|w|^2) dw, a>0. The usual Segal–Bargmann unitary B:L2(R^k)->Fock(a=1) takes the normalized Gaussian g(t)=pi^(-k/4)exp(-|t|^2/2) to 1, its translate at c to the normalized coherent kernel at u=c/sqrt(2), and Weyl shifts to Fock shifts

    U_z F(w)=exp(w dot conjugate(z)-|z|^2/2) F(w-z).

The standard normalized kernel k_z=U_z 1 represents normalized evaluation. The Fock space orthogonal complement of the span of k_{u_i} is exactly the entire Fock functions vanishing at every u_i. For any finite set of points u_i in C^k (not necessarily real), put mu(z)=sum_i |z-u_i|^(-2), interpreted as infinity at a point of the set. We prove that, for every z, there is an entire H_z vanishing at all u_i for which

    || B^(-1)(k_z-H_z) ||_{L_q(R^k)}
       <= C_{k,q} exp(-c_k / mu(z)),       1<=q<=infinity.    (2)

The constants are independent of the number and positions of points. At mu>=mu0 choose H_z=0, increasing C. At smaller mu shift z to 0; write v_i=u_i-z and L_i(w)=w dot conjugate(v_i)/|v_i|^2. Then L_i(v_i)=1, and sum_i |L_i(w)|^2 <= mu |w|^2. Set

    H(w)= product_i (1-L_i(w)) exp(L_i(w)).

It vanishes at all v_i and H(0)=1. The elementary inequality |(1-lambda)exp(lambda)|^2 <= exp(|lambda|^2), from 1+x<=exp(x), gives |H(w)|<=exp(mu |w|^2/2) globally. On the complex ball of radius R=(2 sqrt(mu))^(-1), the convergent expansion log H=-sum_i sum_{r>=2} L_i^r/r gives |log H|<=mu |w|^2/[2(1-sqrt(mu)|w|)]<=1/4. Hence 1/H is holomorphic there and bounded by e^(1/4). Let Q_K be its Taylor polynomial through total degree K=floor(c0/mu), with c0 a sufficiently small absolute constant (say 1/128). Cauchy on the complex line through any w bounds its degree-r homogeneous part by e^(1/4)(|w|/R)^r. Consequently on |w|<=R/2,

    |1-H(w)Q_K(w)| <= C 2^(-K).

Globally |Q_K(w)|<=C(K+1)max(1,(|w|/R)^K). For |w|>=R, log(|w|/R)<= (|w|/R)^2/2, so 2K log(|w|/R)<=4K mu |w|^2<=|w|^2/32. Taking mu0<=1/16, the integrand |H Q_K|^2 exp(-|w|^2/2) is bounded by C(K+1)^2 exp(-|w|^2/4) outside R/2; the same bound, with no polynomial factor needed, controls the constant 1. Its tail integral is <=C_k(K+1)^2 exp(-c_k/mu), absorbing the polynomial in K. The inner ball estimate and K~1/mu (reduce mu0 further if necessary) give

    ||1-H Q_K||_{1/2} <= C_k exp(-c_k/mu).                 (3)

To pass to L_q, expand F in the normalized monomials w^alpha/sqrt(alpha!). The squared a=1/2 norm is sum_alpha 2^(k+|alpha|)|F_alpha|^2. Their inverse Bargmann transforms are the normalized Hermite functions. Each has L1 and L-infinity norm bounded by C_k(1+|alpha|)^C_k: for L1 use Cauchy–Schwarz with (1+|t|)^(-M), 2M>k, and the ladder-operator identities for multiplication by t; for L-infinity use integer Sobolev embedding with derivative order >k/2 and the same ladder identities for derivatives. Interpolation gives the bound for all 1<=q<=infinity. Summing by Cauchy–Schwarz against the exponential weights (there are polynomially many alpha of each total degree) proves ||B^(-1)F||_q<=C_{k,q}||F||_{1/2}. Take H_z=U_z(H Q_K). It vanishes at the original u_i. The inverse of U_z is a translation/modulation times a constant phase, an isometry on every L_q. This proves (2). In particular (2) also bounds the Hilbert-space projection of k_z onto the finite span, without a coefficient condition number.

For real centers c_i and f=sum a_i g(t-c_i), define the STFT with normalized g and angular frequency xi by V_g f(y,xi)=integral f(t) conjugate(g(t-y)) exp(-i xi dot t)dt. The corresponding kernel point is z=(y+i xi)/sqrt(2) up to harmless frequency-sign convention. Pairing f with the annihilator B^(-1)H_z gives zero by Fock evaluation; pairing with its difference from the coherent kernel and using Holder, q=p/(p-1), yields

    |V_g f(y,xi)| <= C ||f||_p exp(-c/P(y,xi)),
    P(y,xi)=sum_i (1+|y-c_i|^2+|xi|^2)^(-1).             (4)

Indeed the unregularized mu is comparable to P when all denominators before adding 1 are >=1; otherwise P>=1/2, so the trivial Holder estimate suffices. This localization holds for p>=1 (p=1 uses q=infinity). All identities can first be applied to finite Gaussian sums, which are Schwartz; no limit of the coefficients or centers is needed.

## 2. Potential geometry and integration

Write P_R(x)=sum_i(1+|x-c_i|^2+R^2)^(-1), R>=0. Let a_k=max(1,k/2), e_k=1 if k=2 and 0 otherwise, W_k(n)=n^a_k log(2+n)^e_k. For t>0,

    |{P_R>=t}| <= C W_k(n) t^(-a_k)(1+|log t|)^e_k.       (5)

For t>n the set is empty. Otherwise truncate each summand to distance <=r=sqrt(2n/t); the omitted sum is <=t/2. Markov's inequality and radial integration bound the measure by (2n/t) integral_{|x|<=r}(1+|x|^2)^(-1)dx. The integral is bounded by C for k=1, C log(2+r) for k=2, and C r^(k-2) for k>2. This gives (5). For k=1 and R>=1 we have the stronger

    |{P_R>=t}| <= C n/(R t),                              (6)

by integrating each term exactly, integral_R (1+x^2+R^2)^(-1) dx=pi/sqrt(1+R^2). This frequency-sensitive slice is essential for the collinear exponent.

We will also use Q_h(x)=sum_i(1+|x-c_i|^2/h^2)^(-1), h>=1, whose level measure is bounded by h^k times the right side of (5), by rescaling centers. If a positive potential P has a bound |{P>=t}|<=C W t^(-a)(1+|log t|)^e with a>0, e in {0,1}, then for any b,c>0

    integral exp(-c P^(-b)) <= C_{a,b,c,e} W.              (7)

This follows by layer cake, integrating the derivative c b t^(-b-1)exp(-c t^(-b)) against the level measure. The integrand is integrable at 0 by exponential decay and at infinity by a+b>0. On {P<eta}, split the exponent in half to gain the extra factor exp(-(c/2)eta^(-b)); on the entire space if P<=t0 the same argument gives exp(-(c/2)t0^(-b)). All implicit constants may depend on fixed p,tau,d,s.

## 3. Gevrey Littlewood–Paley kernels

Choose an even one-dimensional smooth cutoff chi, equal to 1 on [-1,1] and supported on [-2,2], with derivative bounds ||chi^(m)||_infty <= C^(m+1)(m!)^2. Such a cutoff follows by convolving the indicator of a slightly enlarged interval with a rescaled bump exp(-1/(1-t^2)) on |t|<1 and zero outside. For the bump, Cauchy's formula on a complex disk of radius c(1-|t|) gives m!(C/(1-|t|))^m exp(-c'/(1-|t|)); maximizing yields the stated Gevrey-2 bound. Product cutoffs chi_k have the same coordinate derivative bounds. Let L_R^k be the multiplier chi_k(xi/R), and Delta_R^k=L_R^k-L_{R/2}^k for dyadic R=2^j. The Delta symbols are supported in an annulus A_R with a R<=|xi|<=b R for positive fixed a,b, form a homogeneous resolution of unity, and their kernels are Schwartz. The usual homogeneous Besov norm is equivalent to (sum_j R^(s tau)||Delta_R^d S||_tau^tau)^(1/tau), including tau<1; this is the smooth dyadic definition, independent of the chosen resolution and orthogonal coordinates. The Gaussian sums considered are Schwartz so the multipliers are literal convolutions. Each L_R,Delta_R has uniform L1 kernel norm, hence is bounded on L_p, p>=1.

For R>=1, put K_{R,x}(t)=conjugate(kernel_Delta_R(x-t)). If D=dist(xi,A_R), Fourier integration by parts in a coordinate of y-x of maximal absolute size proves

    |V_g K_{R,x}(y,xi)| <= C exp(-c sqrt(|y-x|)) exp(-c D^2).     (8)

Indeed the Fourier integral has phase (y-x) dot omega and amplitude the annular symbol times the shifted Fourier Gaussian ghat(omega-xi), up to a constant unit phase. For R>=1 the symbol's mth coordinate derivative is <=C^(m+1)(m!)^2 uniformly. The Gaussian's kth derivative is bounded by C^(k+1) k! exp(-c|omega-xi|^2) by complex Cauchy on a disk of radius 1. Leibniz and integration over the annulus (retaining half the Gaussian to integrate over R^k) give an L1 derivative bound C^(m+1)(m!)^2 exp(-cD^2). Optimize the integration-by-parts bound in m~c sqrt(|y-x|); m=0 handles bounded distances. The same argument at R=1 and rescaling bounds both physical LP kernels by C R^k exp(-c sqrt(R|x|)) for every R>0.

The standard STFT reconstruction/pairing identity, with normalization constants suppressed, gives Delta_R f(x) as the integral of V_g f(y,xi) against the conjugate of V_g K_{R,x}(y,xi). All integrals are absolutely convergent for fixed finite sums. For every center c_i,

    1+|x-c_i|^2+R^2
       <= C(1+|y-c_i|^2+|xi|^2)(1+|x-y|+D)^2,

because R<=C(|xi|+D) for an annulus bounded away from 0. Thus P(y,xi)<=C P_R(x)(1+|x-y|+D)^2. Write T=1+|x-y|+D and A=1/P_R(x). The sum A/T^2 + sqrt(|x-y|)+D^2 is >=c A^(1/5)-C, by splitting T>=A^(2/5) or T<A^(2/5) (for A<1 absorb constants). Keep half of the integrable spatial and Gaussian-frequency factors in (8) and combine the remainder with (4). Since integral exp(-cD^2) dxi<=C R^k, we obtain the high-frequency envelope

    |Delta_R f(x)| <= C R^k ||f||_p exp(-c P_R(x)^(-1/5)), R>=1.  (9)

No coefficient instability enters.

## 4. Spatial and low-frequency envelopes

Since P(y,xi)<=P_0(y) and <=n/(1+|xi|^2), integrating (4) in xi gives C n^(k/2)||f||_p exp(-c/P_0(y)). The STFT reconstruction formula then convolves this with |g(x-y)|. The comparison P_0(y)<=C P_0(x)(1+|x-y|^2) and the elementary inequality A/(1+r^2)+r^2>=c sqrt(A)-C give

    |f(x)| <= C n^(k/2)||f||_p exp(-c P_0(x)^(-1/2)).      (10)

Keep half the Gaussian exponent for integration. This implies polynomial L1 control by (7), irrespective of diameter.

For R>=1, convolving (10) with the lowpass kernel and using P_0(y)<=C P_0(x)(1+|x-y|)^2 yields

    |L_R f(x)| <= C n^(k/2)||f||_p exp(-c P_0(x)^(-1/6)).  (11)

Indeed A^(1/2)/(1+r)+sqrt(r)>=c A^(1/6)-C, where A=1/P_0(x), r=|x-y|; retain half the kernel decay, whose integral with prefactor R^k is uniform. The power 1/6 is merely convenient.

For R=1/h<=1, T_R either L_R or Delta_R, compare
P_0(y)<=C Q_h(x)(1+|x-y|/h)^2, from the triangle inequality and h>=1. In the convolution of (10) with the kernel bound keep half of exp(-c P_0(y)^(-1/2)) to integrate using (7), and combine the rest with the kernel's stretched exponential as above. This gives

    |T_R f(x)| <= C h^(-k) n^(k/2) W_k(n) ||f||_p
                         exp(-c Q_h(x)^(-1/6)).         (12)

This low-frequency prefactor is important: the factor h^(-k) will give genuine geometric summability precisely when p>1, not at p=1 or Hardy resonance.

## 5. Counting the critical dyadic norm in the base dimension

Fix beta=1/tau-1/p>0 (we will use beta=s/d even in dimension k). Set L=log(2+n). Normalize ||f||_p=1. The following estimates hold with some fixed log power A; the value may increase between lines.

(i) Uniform high-scale lowpass bound:
    ||L_R f||_tau <= C W_k(n)^beta L^A, R>=1.
For the good set P_0>=eta, with eta=(C0 L)^(-6), Holder and the uniform Lp bound give ||1_good L_R f||_tau <= |good|^beta C <=C W_k(n)^beta L^A. For the complement (11),(7) give <=C n^(k/2) W_k(n)^(1/tau) exp(-c eta^(-1/6)); choose fixed C0 sufficiently large in terms of exponents to make this <=1. For tau<1 use the exact additive tau powers on disjoint sets; for all tau the displayed bounds combine with a fixed constant.

(ii) Low scales, for T_R=L_R or Delta_R:
    (sum_{j<=0} [R^(k beta)||T_R f||_tau]^tau)^(1/tau)
       <= C W_k(n)^beta L^A.                            (13)
For h=1/R<= (n+2)^K, the good set Q_h>=eta has measure <=C h^k W_k(n)L^A by (5); the factor R^(k beta) cancels h^(k beta). There are O_K(L) such dyadic scales. For the complement (12),(7) yield after multiplication by R^(k beta) a bound
    C n^(k/2) W_k(n)^(1+1/tau) h^(-k(1-1/p))
          exp(-c eta^(-1/6)).
The geometric factor is summable in tau powers over all h>=1; C0 large makes its polynomial-in-n coefficient <=1. For h>(n+2)^K use the same bound without the exponential eta factor on the entire space. Choose K fixed so that the geometric tail from h>(n+2)^K absorbs n^(k/2) W_k(n)^(1+1/tau). This proves (13), without any bound on center diameter.

(iii) High bandpass estimates. Let R0=sqrt(n)(C1 L)^(5/2), choose eta=(C2 L)^(-5). For 1<=R<=R0, (9),(7) bound the bad set P_R<eta in L_tau by C R^k W_k(n)^(1/tau) exp(-c eta^(-1/5)). Multiplying by any fixed power R^b, b>=0, its tau-sum over these O(L) scales is <=1 for C2 sufficiently large (C1 fixed first). On the good set use Lp boundedness and (5),(6):
    ||1_good Delta_R f||_tau
       <= C L^A * (n/R)^beta       if k=1,
       <= C L^A * n^(k beta/2)    if k>=2.
For R>R0 use P_R<=n/R^2 in (9),(7) on the full space. The weighted bound is
    C R^(k+b) W_k(n)^(1/tau) exp(-c (R^2/n)^(1/5)).
Its tau-sum over dyadic R>R0 is bounded by a constant for C1 sufficiently large: at R=R0 times a dyadic factor 2^r the negative exponent is at least c C1 L 2^(2r/5), dominating both the fixed polynomial n power and 2^(r(k+b)). Constants can be chosen in the stated order. In particular take b=d beta=s. The good-set tau-sum for k>=2 is bounded by C L^A n^(k beta/2) R0^b, since b>0. For k=1 it is bounded by C L^A n^beta R0^(b-beta) if d>1 and by C L^A n^beta when d=1 (the O(L) scales cost another log). In either case

    (sum_{j>=0}[R^(d beta)||Delta_R^k f||_tau]^tau)^(1/tau)
       <= C n^((d+k) beta/2) L^A.                       (14)

For k=1 the exponent is beta+(d-1)beta/2=(d+1)beta/2, not the naive (d/2+1)beta. This improvement uses the inverse-square potential integrated in the longitudinal coordinate at the actual frequency scale.

## 6. Affine-flat tensor reduction and conclusion

By orthogonal change of coordinates, translation and common scaling (the critical homogeneous quotient is dilation invariant), place the centers in R^k x {0} and fix width g. Then S(x,x')=f(x)G(x'), G the normalized Gaussian in R^(d-k), ||S||_p=||f||_p ||G||_p. Use the tensor product cutoffs from Section 3:

    Delta_R^d S = (Delta_R^k f)(L_R^(d-k) G)
                       + (L_(R/2)^k f)(Delta_R^(d-k) G).

When k=d ignore the transverse factor and second term. Products in separate coordinates have exactly factored L_tau quasi-norm. For R>=1 the transverse lowpasses have uniformly bounded L_tau norm and the transverse bandpasses have norm O_M(R^(-M)) for every M: integration by parts of the high-frequency Schwartz Gaussian symbol yields rapid decay with arbitrary spatial polynomial weight, uniformly in R>=1; lowpass is G minus that high-frequency tail. Use (14) for the first term, (i) and rapid decay for the second (R=1/2 in the lowpass at the boundary is controlled by (13)). Since W_k(n)^beta <= C n^((d+k)beta/2)L^A, this gives the desired high-scale bound.

For R<=1, both transverse lowpass and bandpass have L_tau norm <=C R^((d-k)(1-1/tau)). To see this, write the kernel application as R^(d-k) times the inverse Fourier transform of a fixed compact smooth symbol times Ghat(R xi), evaluated at Rx; the rescaled inverse transforms are bounded in every Schwartz seminorm. Thus after multiplication by R^(d beta) the effective longitudinal critical factor is

    R^(k beta) R^((d-k)(1-1/p)) <= R^(k beta),

and (13) (shift one dyadic index for L_(R/2)) gives the low-scale bound. The finite sum of two terms is harmless for any tau>0. This proves (1).

## 7. Scope, novelty, and next obligations

Nielsen, *Failure of isotropic Bernstein inequalities for Gaussian and rational kernels*, arXiv:2612.06542 (December 2026), gives the fixed-width collinear lower n^((d+1)s/(2d)) for d>=2. The result above treats all collinear real-center configurations, not only coalescent nodes, and matches that exponent up to log powers. The general upper n^s log^A is independent of lattice density or any spacing/diameter; it does not supersede the sharper fixed-kappa order n^(s/d) in the dossier. Intersect the two upper bounds when both apply. In d=1 separated packets already provide n^s lower. The prior derivative inequality of T. Erdelyi, *Bernstein-type inequalities for linear combinations of shifted Gaussians*, Bull. LMS 38 (2006), 124–138, DOI 10.1112/S0024609305018035, proves n^(m/2) derivative control and is not new; the proof here instead controls phase-space and spatial occupancy even under confluence, then counts critical LP pieces. Standard Bargmann transform, Fock kernel evaluation, Hermite ladder identities and smooth dyadic Besov characterization are the only classical analytic inputs; all new localization and counting inequalities are derived above. Bounded literature searches on Gaussian span Fock localization and reverse Nikolskii inequalities did not locate this finite inverse-square-potential annihilator or its LP consequence; external priority remains open, not a verified novelty claim.

The p>1 restriction is substantive: (12) gives h^(-k(1-1/p)) at the homogeneous low scales and fails to sum at p=1. High-frequency localization can plausibly extend through Hardy–Campanato duality since the error in (3) controls every fixed Schwartz seminorm before modulation, but the low-frequency moment-tree problem for arbitrarily dense centers is not settled by this manuscript. Removing logarithms requires energy-localized, rather than global-norm, tail control; optimal general-center n exponent is still open. Full mixed-width or dyadic lattice theorem does not follow. Independent analytic review requested, particularly the weighted Fock annihilator estimate, Gevrey STFT pairing, and critical low-scale summation. No complete source-question count increment.
