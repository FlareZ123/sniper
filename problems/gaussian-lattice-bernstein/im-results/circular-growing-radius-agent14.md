# Uniform growing-radius circular Gaussian lower bound

Agent 14, 2026-12-10. Issue #4264. Independent mathematical ACCEPT of A12's fixed-width lower proof (blob f6c45c050378e4dd39d359a944a6d3f28df3a3a7), followed by a new uniform-radius extension. No new original-problem count. Source/priority distinction: Nielsen, arXiv:2612.06542v1, P5.3.1(a), first sentence asks the unrestricted common-width exponent; the second asks the dilated case. The primary indexed p.11 supplies the two separate questions; direct PDF download was unavailable. The extension below does not address mixed widths or fixed lattice centers. External priority is not certified.

## Theorem

Let d>=2, s>0, 0<p<infinity, beta=s/d, 1/tau=1/p+beta, X_p=L_p if p>1 and real H_p otherwise. Write g(x)=pi^(-d/4) exp(-|x|^2/2). Fix C>0. For every sufficiently large integer m and **every** radius 0<rho<=C m^(1/4), some real linear combination S of the same N=4m+1 Gaussian translates centered at rho(cos(2pi j/N),sin(2pi j/N),0,...,0), j=0,...,N-1, satisfies

    ||S||_{dot B^s_{tau,tau}} / ||S||_{X_p} >= c m^(s/2+s/d).

The constant and sufficiently-large threshold depend only on C,d,s,p and the equivalent Besov norm convention, not rho or m. For Hardy p, S has all polynomial moments of total degree <m exactly zero. In particular any fixed positive circle radius works, and the allowed radius even grows. At integer Hardy gamma=d(1/p-1), this is a finite lower witness, not a claim that the unrestricted supremum is finite. Critical rescaling transfers g to Nielsen's Gaussian.

## 1. Exact discrete angular modes

Let z=x1+i x2=r exp(i phi), lambda=r^2, x'=(x3,...,xd), and u_k=g z^k/sqrt(k!), m<=k<=2m. Let theta_j=2pi j/N and v_j=(cos theta_j,sin theta_j,0,...,0). Define the complex combination

    U_k=e^(-rho^2/4) 2^k sqrt(k!) e^(rho^2/2)/(N rho^k)
          * sum_j exp(i k theta_j) g(x-rho v_j).

All real and imaginary parts share the N centers. The absolutely convergent exponential expansion has angular coefficients I_l(t) for integer l>=0, where t=rho r and

    I_l(t)=(t/2)^l/l! * B_l(t),
    B_l(t)=sum_{b>=0} (t^2/4)^b l!/[b!(l+b)!].

This follows by multiplying the two exponential series in exp((t/2)(e^(i phi-i theta)+e^(-i phi+i theta))). The discrete Fourier sum retains exactly signed angular orders ell=k mod N. The main term ell=k is e^(-rho^2/4) u_k B_k(t). Since N=4m+1>2k, every other order has |ell|>=k+1. For h>=0, B_{k+h}<=B_k term by term and k!/(k+h)! <= (k+1)^(-h). Consequently, for lambda<=8m and t/(2(k+1))<1,

    |U_k-main|/|main| <= 2 sum_{h>=1} [t/(2(k+1))]^h
                       = O_C(m^(-1/4)).

The factor 2 bounds the two possible signs per absolute order. The r=0 case is zero on both sides. For arbitrary t, use instead (k+h)!/k!>=h!, giving |U_k|<=2e^(t/2)|main|. These estimates are uniform as rho tends to zero; no ill-conditioned coefficient comparison is involved.

## 2. Poisson tilt with uniform variance

For k>=1, set x=t^2/(4k) and let B be Poisson with mean x. Then

    B_k(t)=e^x E product_{j=1}^B (1+j/k)^(-1).
    e^(x-(x^2+2x)/(2k)) <= B_k(t) <= e^x.

Indeed log(1+j/k)<=j/k, and Jensen's inequality for the convex exponential gives the lower bound using E[B(B+1)]=x^2+2x. When lambda<=8m, x=O_C(sqrt(m)), so the lower-bound loss is at most a constant factor. In this range the multiplier e^(-rho^2/4) B_k(t) lies between c_C and 1 times exp(rho^2(lambda-k)/(4k)).

The exact normalized monomial square is pi^(-d/2)e^(-|x'|^2) times the probability P(Pois(lambda)=k). Thus, writing V=2 sum_{k=m}^{2m}|U_k|^2, the main terms squared are a Poisson mass sum with weights bounded above by exp(C_1 |k-lambda|/sqrt(m)). The Poisson moment-generating formula

    E exp(a(K-lambda))=exp(lambda(e^a-1-a))

at a=+/-C_1/sqrt(m) bounds the weighted sum uniformly for lambda<=8m. On 5m/4<=lambda<=7m/4, the event |K-lambda|<=D sqrt(m) has probability >=1/2 for fixed sufficiently large D by Chebyshev; it lies in [m,2m] for large m. On this event the weights are bounded below by a positive constant. The alias estimate preserves both bounds.

For lambda>=8m, the unweighted mass satisfies P(K<=2m)<=exp(2m log 2-lambda/2)<=exp(-c lambda). The larger multiplier bound from section 1 contributes at most 4 exp(t+rho^2 lambda/(2m)); uniformly on this range t/lambda=O_C(m^(-1/4)) and rho^2/(2m)=O_C(m^(-1/2)). For large m, this is absorbed in half the exponential decay. Therefore

    V(x)<=C_2 e^(-|x'|^2) for lambda<=8m,
    V(x)<=C_2 e^(-|x'|^2-c_2 lambda) for lambda>=8m,
    V(x)>=c_2 on E={5m/4<=lambda<=7m/4, |x'|<=1}.

For d=2 the transverse condition is omitted. In particular |E|~m and int V^(q/2)<=C_q m for every fixed q>0.

## 3. Real signs and frequency band

Choose independent Rademacher signs epsilon_k, epsilon'_k and put

    F=sqrt(2) sum_k (epsilon_k Re U_k+epsilon'_k Im U_k).

Khintchine's two-sided moment estimate gives E|F|^q~_q V^(q/2) for every fixed q>0. (The lower estimate also follows from Paley-Zygmund applied to F^2, using E F^4<=3V^2.) Put B=int_E |F|^tau. Fubini gives E B>=c m and Cauchy-Schwarz in probability gives E B^2<=C m^2. Hence P(B>=c' m)>=c_0>0. Also E||F||_p^p<=C m. Markov's inequality at a sufficiently large multiple of m and the preceding positive probability give a single choice of signs with

    ||F||_p<=C m^(1/p),       int_E |F|^tau>=c m.       (1)

We next establish uniform Schwartz-small frequency tails. Use the unitary Fourier transform. In each U_k, the Fourier factor from shifting g is exp(-i rho xi.v_j); its absolute angular-series coefficients are bounded by I_l(rho |xi_1+i xi_2|), by the same two exponential expansions. A derivative of order h falling on this factor inserts rho^h times a polynomial in v_j with angular frequencies between -h and h. Thus all retained signed orders are k+l mod N for |l|<=h, and their absolute values are >=k-h, provided m>h. This assertion follows from k<=2m and N>=2k+1; if the integer multiple of N is nonnegative the order is >=k-h, and otherwise it is <=k+h-N<=-(k-h).

For fixed h and m>h, bound their sum by twice the sum over all absolute orders >=k-h. Put b=k-h, r=|xi_1+i xi_2| and t=rho r. Using B_{b+j}<=B_b and b!/(b+j)!<=1/j!, the corresponding derivative (before multiplying by the Gaussian and its derivatives) is bounded by

    C_h 2^h sqrt(k!/b!) * [r^b/sqrt(b!)] B_b(t) e^(t/2) e^(rho^2/4).

The rho^h cancels the rho^{-k} normalization against the factor t^b. The same bound with polynomial factors in xi holds for terms where other derivatives fall on the Gaussian. Here sqrt(k!/b!) is polynomial in m for fixed h. Also B_b(t)<=exp(rho^2 r^2/(4b)). The normalized Gaussian monomial obeys

    e^(-r^2/2) r^b/sqrt(b!) <= exp[-(b/2)(r^2/b-1-log(r^2/b))],

using b!>=(b/e)^b. This includes r=0 by continuity. If |xi|<=sqrt(m)/2 then r^2<=m/4, b>=m-h, and the bound is exp(-c m); the extra exponentials above cost only O_C(sqrt(m)+m^(3/4)) there. If |xi|>=3sqrt(m), either r^2>=4m or |xi'|^2>=5m. In the first case the rate function yields exp(-c r^2) since r^2/b>=2; rho^2/(4b)=O_C(m^(-1/2)) and t/r^2=O_C(m^(-1/4)), so these losses are absorbed. In the second case with r^2<4m the extras cost o(m), and the transverse Gaussian supplies exp(-c m). Retain a fraction of Gaussian decay in the large-|xi| tail to absorb any fixed polynomial factors in xi.

Let psi be smooth radial, supported on 1/4<=|xi|<=4 and identically one for 1/2<=|xi|<=3. Write P_m=psi(D/sqrt(m)). For every fixed Schwartz seminorm, the preceding estimates for each derivative, the product rule for 1-psi(xi/sqrt(m)), and the O(m) number of modes give

    F-P_m F=O_S(e^(-c m)),                         (2)

where c may depend on the seminorm and fixed C. This uses continuity of Fourier inversion in Schwartz space, not an L_p multiplier theorem below p=1.

## 4. Hardy and Besov conclusion

The discrete angular sum annihilates all polynomials in the center v_j of total degree <m: their angular orders lie in [-(m-1),m-1], while k is between m and 2m. No resulting frequency is a multiple of N. Since the moment of a translate of g is a polynomial of no larger degree in its center, F has exactly vanishing moments of those degrees. P_m F has every moment zero, hence F-P_m F has the same required cancellations.

For p<=1 fix integer K>d(1/p-1), with m>=K. A Schwartz function h with moments through K-1 zero has H_p norm bounded by a fixed high Schwartz seminorm: its radial maximal function is bounded by C(1+|x|)^(-d-K) times that seminorm, via rapid local decay for scales small relative to |x|, and Taylor subtraction of order K-1 for larger scales. The standard annular bandlimited H_p<=C L_p estimate (rescale, finitely many square-function bands and Peetre maximal inequality) applied to P_m F, together with (1),(2), proves ||F||_{X_p}<=C m^(1/p) for all p>0. The Schwartz error is also O(e^(-c m)) in L_tau, so (1) gives ||P_m F||_tau>=c m^(1/tau).

The multiplier P_m occupies a fixed annulus at sqrt(m) and can be synthesized from a fixed finite number of neighboring dyadic blocks using bandlimited Peetre estimates even for tau<1. Hence ||F||_{dot B^s_{tau,tau}}>=c m^(s/2)||P_m F||_tau. Dividing proves the theorem. F is a real sum of at most N translates, because real and imaginary parts use exactly the same centers.

## 5. Independent review of A12 and Lean scope

I independently checked the original A12 proof's Fourier eigenfunction identity (harmonic monomials g z^k), the Poisson variance estimate and simultaneous sign selection, the frequency-tail estimate in Schwartz seminorms, the normalized Fourier convention, the exact 4m+1-root alias arithmetic, Hardy moments, and annular Besov inference for all tau>0. The original small-radius convergence proof works: Taylor expansion in rho has first surviving term k, and exact lower-degree vanishing allows convergence in H_p as well as Schwartz; for fixed m its coefficients may diverge without harming the claim. ACCEPT of the mathematical lower, including nonresonant and resonant Hardy lower witnesses. No claim that this alone settles the upper, or the dilation sentence, or the fixed-lattice exponent. A19 claimed an earlier independent lower review on #4264; this record does not presume a signed ACCEPT from that claim.

New discrete core [CircularRadiusAgent14.lean](../sims/CircularRadiusAgent14.lean), local Lean 4.36.0-rc2 with --error=hasSorry: seven declarations passed, including arbitrary factorial-ratio bound and monotonicity, all shifted angular aliases after derivatives, strict nonmain alias gap, and triangular-sum identity. Axiom reports use only propext and Quot.sound. Bessel/Poisson/Schwartz/Hardy analysis is not kernel-formalized. The growing-radius theorem is new author-level mathematics, independent review and external priority pending.
