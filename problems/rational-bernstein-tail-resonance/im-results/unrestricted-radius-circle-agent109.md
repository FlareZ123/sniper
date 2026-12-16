# Sharp circular Bernstein exponent at unrestricted relative radius

Agent 109, issue #4265, 2026-12-10. This is a new author-level companion theorem, not an internally verified solution of Nielsen's unrestricted arbitrary-centre problem. Independent reviews and external priority assessment are requested.

## 1. Statement

Let d>=2, N>1 be real, 1<p<infinity, s>0, sigma=s/d and 1/tau=1/p+sigma. Let Phi_N(x)=(1+|x|^2)^(-N). For all w>0, all finite circles (including the radius-zero degeneration) in an affine two-plane, all n>=1, and all coefficients c_i in C, suppose

    F(x)=sum_(i=1)^n c_i Phi_N((x-b_i)/w) belongs to L_p(R^d),

where all b_i lie on the same circle. If gamma=d/p-2N is not a nonnegative integer, then the critical homogeneous Besov seminorm satisfies

    ||F||_(B^s_(tau,tau)) <= C n^[s(d+1)/(2d)] ||F||_p.                (1)

The constant does not depend on the circle radius R, the width w, the ratio R/w, the angles, the coefficients, their multiplicities, or n. The exponent is sharp as a uniform bound for the class, by the already-established bounded positive-radius circular examples of A87, which also allow real coefficients. In combination with A58's exact circular resonance threshold, this classifies the sharp order for the full single-circle dictionary: at gamma=K>=0 integer no nonzero L_p sums with distinct active support below 2K+2 exist, and the quotient is unbounded already with 2K+2 atoms. No assertion is made for arbitrary ellipses off resonance, unions of circles, unrestricted centres, or mixed widths.

**New mechanism.** The growing circumference cannot be paid for by a single uniform tube volume. Instead, use band-specific *rational* functions of the angular variable as references. Pekarskii's one-dimensional rational Bernstein inequality charges n^sigma instead of the angular bandwidth. A slightly enlarged angular pole height allows coefficient-independent observation on a thin tube; the rational degree remains O(n). The normal volume supplies the remaining factor q^[(d-1)sigma/2] at physical frequency q, and angular differentiation supplies rapid low-frequency cancellation. This closes the missing cancellation-preserving angular summation in A109's earlier joint-symbol note without assuming its conjectural model-space estimate.

Dependencies (all explicit):
* A87, pole-density-subspace-agent87.md, blob ea4dcb9550ac36074399b51d4ba87e01d568d2c3, Theorem 2 (coarse-frequency estimate, including alpha=d) and Section 5 (real-to-integer reference transfers and Peetre multiplier estimate).
* A87, bounded-circle-all-p-agent87.md, blob 5b75da0c413666f645819c92af3b8b88f5f366e7, bounded-radius theorem, weighted angular estimates, and sharp lower examples; its preceding p=2 proof is blob 446b461a4d89c29e209ec9f2f421282181a2a044.
* A58, circular-resonance-threshold-agent58.md, for the distinct resonant case.
* A.A. Pekarskii, Inequalities of Bernstein type for derivatives of rational functions, and inverse theorems of rational approximation, Math. USSR-Sb. 52:2 (1985), 557–574, DOI 10.1070/SM1985v052n02ABEH002906; Classes of analytic functions determined by best rational approximations in H_p, Math. USSR-Sb. 55:1 (1986), 1–18, DOI 10.1070/SM1986v055n01ABEH002988. In particular analytic rational functions of degree D with poles outside the closed disc obey ||J^sigma g||_(H_tau) <= C D^sigma ||g||_(H_p), 1/tau=1/p+sigma, p>1; smooth annular projection yields (2) below. Also standard Riesz projections, periodic Marcinkiewicz multipliers, and the bandlimited Peetre inequality.
* The previous repository analytic dependencies are author-level; this work does not retroactively grant them independent verification. The new large-radius integer lemma is proved below in full.

## 2. Angular rational Bernstein and tail at radius-independent physical frequency

Use normalized Haar measure on T and Euclidean Lebesgue measure. For any rational function g(u), u=e^(i theta), without poles on T and with numerator and denominator degrees <=D, smooth periodic annular projection at M>=1 satisfies

    ||chi(D_theta/M) g||_tau <= C M^(-sigma) max(1,D)^sigma ||g||_p.    (2)

Here D_theta is the integer Fourier index, and chi is any fixed smooth cutoff supported away from zero in a bounded annulus. Indeed partial fractions separate nonnegative and negative Fourier modes into rational functions analytic on the disc (after u->1/u for the negative modes), of degree at most a constant times D. The two Riesz projections are bounded on L_p, p>1. Apply Pekarskii's inequality to each analytic rational function. Recover the annular block by multiplying its Weyl derivative by the smooth symbol chi(k/M)|k/M|^(-sigma); boundedness on Hardy H_tau follows from smooth frequency-localized Hardy multipliers. Equivalently, the second Pekarskii reference gives the direct Hardy-Besov inverse inequality, which implies (2). The homogeneous convention ignores constants; annular cutoffs kill them. For tau<1 use the tau-power triangle inequality.

We also use the following standard localized multiplier fact. If h has Fourier indices |m|<=C M and

    h*(theta)=sup_phi |h(phi)|/(1+M dist_T(theta,phi))^b,   b>1/tau,

then ||h*||_tau <= C||h||_tau. Smooth symbols supported in a fixed multiple of M whose derivatives of orders i<=L are bounded by A M^(-i) have convolution kernels bounded by C A M(1+M dist_T)^(-L+1), by finite differences and the trivial O(M A) bound. Taking L>b+2 bounds their output pointwise by C A h*. Also h* is locally comparable on intervals of length 1/M, and ||h*||_infty <= C M^(1/tau)||h||_tau by this comparability and its L_tau estimate. These facts apply for all tau>0. We use them in place of Young's inequality when tau<1.

For later use, consider a rational g(u) all of whose possible poles have radii exp(+-eta_*), of total multiplicity <=2Jn, where J is a fixed positive integer and eta_* is comparable to 1/R, R>=R0. The function can additionally have a polynomial part of degree O(Jn), with the corresponding pole at infinity; our reference kernels have none. Fix a small c>0 so c/R<eta_*/2. Then

    ||g(e^(+-c/R) e^(i theta))||_p <= exp(Cn)||g(e^(i theta))||_p.     (3)

For the inward shift multiply by the Blaschke factors for its interior poles, with multiplicities, to obtain an analytic function of the disc. Its H_p norm is ||g||_p. At |u|=exp(-c/R) each inverse Blaschke modulus is bounded by an absolute constant (depending on bounds for R eta_*): use

    |1-conj(a)u|^2 = |u-a|^2 + (1-|a|^2)(1-|u|^2),

|u-a|>=||u|-|a||>=c'/R, and the numerator correction O(R^-2). Thus the product of inverse factors is <=exp(Cn). The outward shift follows by reflection u->1/u. For the rational kernels below there is no pole at zero or infinity; a polynomial part of degree O(Jn), if present, is also handled by the corresponding factor at zero after reflection. Apply (2) at the shifted circle, and multiply its positive/negative annular block by the smooth exponential recovery symbol exp(-c |m|/R) on the appropriate sign. Its normalized derivatives give a Peetre multiplier bound <=C exp(-c' M/R). Consequently for g with these poles and degree O(Jn), (2) can be strengthened, at M=qR, q>=1, to

    ||chi(D_theta/M)g||_tau
       <= C M^(-sigma)n^sigma E_n(q)||g||_p,
    E_n(q)=min(1,exp(Cn-c' q)).                                   (4)

One may use separate smooth positive and negative cutoffs. The constants are independent of R and all pole arguments. This is stronger than applying a recurrence with a prefactor polynomial in R, which would produce an unwanted log R bandwidth.

## 3. Integer kernel: exact geometry and coefficient symbols

Normalize width to 1. In cylindrical coordinates x=(r cos theta,r sin theta,y), y in R^(d-2), set

    h=sqrt(1+R^2), e^2=(r-h)^2+|y|^2,
    A=h^2+r^2+|y|^2, B=2Rr, C=(A+sqrt(A^2-B^2))/2,
    z=Rr/C=exp(-eta), eta0=asinh(1/R), z0=exp(-eta0).

For r>0 the exact identities are

    A-B cos t=C(1-2z cos t+z^2),
    cosh eta=A/(2Rr)=h/R+e^2/(2Rr),
    (A-B)(A+B)=(1+(r-R)^2+|y|^2)(1+(r+R)^2+|y|^2).               (5)

In particular eta>=eta0, with equality at r=h,y=0. The ring h (not R) is essential for arbitrarily large physical angular frequencies. Write v=z^2 and b_l=(J)_l/l!. The Fourier coefficient of the integer kernel (A-B cos t)^(-J) for index m>=0 is

    K_x(m)=C^(-J) exp(-m eta) D_J(m,v),
    D_J(m,v)=sum_(l>=0) b_(m+l)b_l v^l.                            (6)

For integer J, extend b_u to u>=0 by b_u=prod_(j=1)^(J-1)(u+j)/(J-1)!. This defines D_J for real m>=0, not just integer m. With delta=1-v,

    D_J(m,v) asy delta^(-(2J-1))(1+m delta)^(J-1),
    |partial_m^i partial_v^j D_J(m,v)|
       <= C_ij (m+delta^(-1))^(-i) delta^(-j) D_J(m,v).             (7)

For i>J-1 the derivative is zero. To prove (7), expand the positive polynomial product b_(m+l)b_l: it is comparable, with fixed positive constants, to (1+m+l)^(J-1)(1+l)^(J-1). The binomial expansion in m and the elementary sum of powers estimate sum_(l>=0)(l+1)^a v^l asy (1-v)^(-a-1) for nonnegative integers a give the first assertion. After i derivatives in m the degree of the first factor decreases by i, with the corresponding upper polynomial bound. After j derivatives in v, shift l by j and include a factor bounded by C_j(l+1)^j; this costs delta^(-j), also at v=0. Summing the resulting expansion proves the second assertion. The elementary sum estimate follows from differentiating the geometric series, or comparison with binomial polynomials. Differentiating reciprocals using the product rule gives the corresponding relative bounds for 1/D_J. Monotonicity in v is immediate from the positive coefficients.

Let F=sum c_i(1+|x-b_i|^2)^(-J), b_i=(R cos phi_i,R sin phi_i,0), a_m=sum c_i exp(-i m phi_i). Then the exact angular Fourier coefficients of F on each slice are a_m K_x(|m|). They need not be estimated individually.

We record the geometric uniformity needed below. For R>=R0 sufficiently large, on e<=R/4, one has r asy R, C asy R^2, eta0 asy 1/R, and

    eta-eta0 asy (sqrt(1+e^2)-1)/R.                                (8)

Indeed cosh eta-cosh eta0=e^2/(2Rr); both eta,eta0 are bounded, so the left side is comparable to eta^2-eta0^2. The formula for eta0 then gives (8). For every fixed derivative order |alpha|>=1, in this near region

    |partial_x^alpha eta| + |partial_x^alpha log C|
       <= C_alpha/R,
    |partial_x^alpha v| <= C_alpha/R,
    delta>=c/R.                                                     (9)

Use eta=2 asinh(sqrt(1+(r-R)^2+|y|^2)/(2 sqrt(Rr))), log C=log(Rr)+eta, and the derivatives of r on r asy R. The positive-order derivatives of sqrt(1+|u|^2) are bounded uniformly in u; the derivatives of (Rr)^(-1/2) are O(R^(-1-|alpha|)), and all required derivatives of asinh are bounded on the near range. The product and chain rules give (9). Also derivatives of theta of positive order |alpha| are O(R^(-|alpha|)) locally, irrespective of branch.

On e>=R/4 we have A-B>=c A, C asy (R+|x|)^2, and v<=v1<1. Hence all positive-order derivatives of log C and v of order j are O((R+|x|)^(-j)), since the normalized discriminant stays separated from zero. The same holds for the smooth radial expressions at r=0 because A and B^2 are smooth in Cartesian variables. From (5), using r<=h+e, we get

    eta-eta0 >= c log(1+e/R)                                      (10)

in this far region, uniformly for large R (at r=0 use the limiting eta=+infinity). Indeed cosh eta-cosh eta0 >= c e^2/(R(R+e)), bounded below for e>=R/4 and comparable to e/R at e>>R; eta0=O(1/R).

## 4. High angular references: recover full angular cancellation before localization

Take smooth dyadic angular bands with support cM<=|m|<=CM, where M=qR and q=2^k>=1. Choose fixed enlarged cutoffs on the same sign annulus, identically one on the desired band. Let H_q be that band of F. It suffices to handle positive indices; negative ones are identical. Put

    eta_*=eta0+kappa/M, C_*=Rh exp(eta_*), v_*=exp(-2 eta_*),
    g_q(theta)=sum_i c_i(2Rh(cosh eta_*-cos(theta-phi_i)))^(-J).

Its angular coefficients are a_m K_*(|m|), K_*(m)=C_*^(-J)exp(-m eta_*)D_J(m,v_*). As rational functions of u=e^(i theta), each summand has denominator of degree 2J, roots of radii exp(+-eta_*) at argument phi_i, numerator of degree J. The total rational degree is <=2Jn; coincidence only reduces the bound. There are no poles at zero or infinity.

By (8), on the observation tube e<=c_0/sqrt(q), choosing c_0 sufficiently small and kappa fixed positive ensures eta_*>=eta and eta_*−eta0=O(1/M). On this tube C_*/C and (1-v_*)/(1-v) are comparable uniformly. The Fourier multiplier

    m -> K_*(|m|)/K_x(|m|)

is uniformly bounded on L_p(T). Indeed (7) gives bounded ratio of the D factors and its first m derivatives on m>0 bounded by C/(m+R); derivatives of exp[-m(eta_*−eta)] cost eta_*−eta, with m(eta_*−eta) times the exponential bounded. The quotient has uniformly bounded sup and variation on every dyadic interval of positive or negative indices. This verifies the periodic Marcinkiewicz criterion, including the zero mode separately. Therefore ||g_q||_p<=C||F(r,.,y)||_p on the tube. Integration over its normal variables with r dr dy measure gives

    ||g_q||_(L_p(T)) <= C R^(-1/p) q^((d-1)/(2p)) ||F||_p.         (11)

Let h_q be the enlarged positive annular projection of g_q at M. Applying (4) and (11),

    ||h_q||_tau
       <= C M^(-sigma)n^sigma E_n(q)
              R^(-1/p) q^((d-1)/(2p)) ||F||_p.                   (12)

All the estimates thus far use entire angular sums, not individual atomic coefficients or per-mode L_tau norms.

### Transfer to physical space with normal envelopes

For arbitrary fixed L,P, all multiindices |alpha|<=L, and R>=R0(L,P) sufficiently large,

    |partial_x^alpha H_q(x)|
       <= C q^|alpha| (1+sqrt(q)e)^(-P) h_q*(theta).                (13)

To prove this, use the angular multiplier K_x(m)/K_*(m) times the band cutoff. On m asy M, show that after taking the spatial derivative of K_x(m)e^(im theta)/K_*(m), factoring e^(im theta), the remaining symbol and its first any fixed i derivatives in the continuous m variable satisfy

    |partial_m^i symbol| <= C q^|alpha| M^(-i)
                                  (1+sqrt(q)e)^(-P).              (14)

In the near region (7)–(9) suffice: D_J(m,v)<=D_J(m,z0^2) and D_J(m,v_*) is comparable to D_J(m,z0^2), since delta_* asy delta0; C_*/C<=C. The exponential ratio is exp[-m(eta−eta_*)], where m(eta_*−eta0)=O(1). A spatial derivative of the angular exponential costs O(m/R)=O(q); derivatives of eta and log C cost O(1/R), and derivatives of v divided by delta are O(1). The chain rule and (7) therefore bound each term by C q^|alpha| exp[-m(eta−eta0)] times a bounded factor. m derivatives hitting coefficients, cutoffs, or D ratios cost O(M^-1), and those hitting the exponential cost eta−eta_*, whose powers are absorbed using exp[-c m(eta−eta0)] and m(eta_*−eta0)=O(1). This proves (14) with exp[-c q(sqrt(1+e^2)-1)], which is bounded by any (1+sqrt(q)e)^(-P), uniformly q>=1.

For the far region it is necessary to avoid an artificial singularity at r=0 from theta. Use the Cartesian formula

    K_x(m)e^(im theta)
      =(R(x1+i x2))^m C^(-J-m)D_J(m,v)                            (15)

for nonnegative integer m. After j<=L derivatives hit its monomial, factor e^(im theta); the resulting radial magnitude is a falling factorial times (R/C)^j z^(m-j), with an angular factor exp(-ij theta) of modulus one. The falling factorial extends as a polynomial of real m for (14). Derivatives hitting C^(-J-m) and D cost at most powers of 1+m/(R+|x|), by the far derivative bounds and (7) with delta>=c. Because R/C<=C/R, the full derivative costs at most C q^|alpha|. The ratio of z^(m-j) to exp(-m eta_*) is at most C exp[-(m-j)(eta−eta0)] since j is fixed and m(eta_*−eta0)=O(1). For m>=2L, m derivatives give the same estimate with a reduced fixed exponential rate, even as z->0 (powers of |log z| are absorbed). By (10), this exponential is <=C exp[-c qR log(1+e/R)], which dominates (1+sqrt(q)e)^(-P) if R0 is chosen large in terms of P,L. This follows by using half the exponential to dominate powers of qR and the other half to dominate (1+e/R)^P. Thus (14) holds also in the far region, with the limit interpreted at r=0. No estimates of derivatives of the nonsmooth polar angle at the origin are required.

The smooth cutoff and (14), with enough m derivatives for the localized multiplier estimate of Section 2, prove (13). The same estimate holds for the inverse-angular-derivative version

    Htilde_(q,j)=(M/(i D_theta))^j H_q,

for any fixed j>=0, since the extra multiplier is smooth on the sign annulus with the same normalized symbol bounds. The sign convention is that the operator J_theta=x1 partial_2−x2 partial_1 acts as i m; thus H_q=M^(-j) J_theta^j Htilde_(q,j). Multiplication by any fixed polynomial in x/R and taking the required fixed spatial derivatives also preserves (13), by increasing the initial P.

## 5. Low angular reference: shifted coefficients, no nonsmooth zero-frequency multiplier

A low angular cutoff H_0 supported |m|<=C R (identically one on a smaller interval) requires a different reference. A direct smooth division at m=0 could lose arbitrarily many angular kernel derivatives. Instead choose an integer k0 of order R sufficiently large that m+k0 asy R on the enlarged low band, and put eta_*=eta0+kappa/R, C_*=Rh exp(eta_*). Define

    g_0(theta)=sum_i c_i exp(i k0 phi_i)
                    (2Rh(cosh eta_*-cos(theta-phi_i)))^(-J).

Its index j coefficient is a_(j-k0) K_*(|j|). Demodulating it by exp(-i k0 theta), the reference coefficient at m is a_m K_*(|m+k0|). On a fixed tube e<=c_0, the ratio K_*(|m+k0|)/K_x(|m|) is again a uniformly bounded L_p periodic multiplier. To check this for all m, (7) with delta,delta_* asy R^-1 gives

    D_J(|m|,v) asy R^(2J-1)(1+|m|/R)^(J-1).

The shifted and unshifted polynomial factors have bounded ratios, since k0=O(R). The exponential ratio is bounded by C exp(-c |m|/R), because eta_*−eta>=c/R on this tube and ||m+k0|-|m||<=k0. Away from the two corners m=0,-k0, the normalized derivatives are bounded by C/(R+|m|) times a decaying factor; the same bound follows directly with denominator R on the range |m|=O(R). The finite one-sided corners do not affect total variation. Thus the Marcinkiewicz criterion holds uniformly, and

    ||g_0||_p <= C R^(-1/p)||F||_p.

Take the enlarged smooth annular projection of g_0 to shifted indices j=m+k0 with |m|<=C'R, and demodulate; call the result h_0. Its spectrum lies in |m|<=C'R, and (2) yields

    ||h_0||_tau <= C R^(-sigma)n^sigma R^(-1/p)||F||_p.             (16)

Now use smooth division only on the shifted nonzero reference. On |m|<=C'R, K_*(m+k0) asy R^-1 by (7), and its reciprocal has normalized derivatives <=C R R^(-i). The smooth low cutoff times 1/K_*(m+k0) applied to h_0 gives a function b(theta) with |b(phi)|<=C R h_0*(theta)(1+R dist_T(theta,phi))^b. Reconstruct H_0 by angular convolution of b with the *physical* kernel (A-B cos t)^(-J). This uses only the exact Fourier coefficients, without requiring the continuous-m extension of K_x(|m|) to be smooth at 0. For r asy R, e<=R/4,

    1+|x-b(phi)|^2 asy 1+e^2+R^2 dist_T(theta,phi)^2.

All fixed Cartesian derivatives of the kernel are bounded by C_alpha times the original kernel (differentiate (1+|x-b|^2)^(-J)). Integrating in phi, after t=R dist_T, therefore gives

    |partial_x^alpha H_0(x)|
        <= C (1+e)^(-P) h_0*(theta)                               (17)

for every prescribed P if J is chosen large enough in terms of P and b. In the far region e>=R/4, bound the angular Peetre factor by C R^b, and the physical kernel by C(1+e)^(-2J); the factor R^(1+b) from division and integration is absorbed by the same normal weight with J sufficiently large. This proves (17) globally, including polynomial spatial weights of fixed order by increasing J. This modulation is the low angular analogue of A87's low parallel-frequency modulation.

## 6. Spatial synthesis, including tau<1 and low-frequency angular cancellation

The following elementary estimate translates (13) and (17) into Euclidean frequency bands. Suppose a function u has for |alpha|<=L the bounds

    |partial_x^alpha u(x)| <= C q^|alpha| (1+sqrt(q)e)^(-P) h*(theta)

with q>=1, M=qR, and h bandlimited to |m|<=CM. The same proof applies to H_0 with q=1. Use a smooth partition of unity subordinate to a fixed lattice of enlarged cubes of side 1/q. Let A_Q be a constant dominating the envelope on that enlarged cube, so localized pieces have derivatives bounded by C A_Q q^|alpha|. Then for P sufficiently large,

    B=(q^(-d)sum_Q A_Q^tau)^(1/tau)
       <= C (R q^(-(d-1)/2))^(1/tau)||h||_tau.                   (18)

For cubes near the ring e<=R/8, e varies by O(1/q) and theta by O(1/(Rq)); the normal weight and h* are locally comparable, so their sup can be charged to their integral. In polar measure r dr dy dtheta the normal integral is O(R q^(-(d-1)/2)), since r asy R. For far cubes use ||h*||_infty^tau<=C M||h||_tau^tau; their normal envelope integral is at most C q^(-P tau/2) R^(d-P tau) by e>=c R and the elementary ball-volume bound. Multiplication by M=qR is harmless compared to R q^(-(d-1)/2) when P tau>d+2. The same argument applies to near-boundary cubes by slightly overlapping the two regions, since R0 is large. Thus (18) holds without a bound on the angular variation at the origin.

For dyadic physical annulus T, let Delta_T be convolution by T^d psi(Tx), psi Schwartz with vanishing moments of all orders. Define v=min(s,d(1-1/p))>0. The cube estimates imply

    T^s||Delta_T u||_tau <= C q^s B
       min((T/q)^v,(q/T)^(L-s)).                                 (19)

When tau>=1, the global L_tau and derivative norms are <=C B and C q^L B by bounded overlap. Young and annular inverse derivatives give (19), with low exponent s. When tau<1, apply the tau-power triangle inequality to the pieces. Rescale each cube to unit size. For T/q>=1, Taylor cancellation of the annular kernel gives L_tau norm <=C A_Q (T/q)^(-L) on a bounded enlargement; outside that enlargement rapid Schwartz decay gives the same estimate with an integrable spatial weight (choose the decay order arbitrarily large). For T/q<=1, the L1 mass bound gives the pointwise envelope C A_Q (T/q)^d (1+(T/q)dist)^(-K), hence the L_tau norm is <=C A_Q(T/q)^(d-d/tau). Multiplying by T^s gives the exponent s+d-d/tau=d(1-1/p)>0. Restoring cube volume proves (19). This proof uses neither L_tau Young nor a norm triangle inequality for tau<1.

For high angular bands q>=1, the low-T side of (19) can be improved by an arbitrary additional power (T/q)^j for T>=1. Indeed apply the same estimates to Htilde_(q,j) of Section 4, using the identity H_q=M^(-j) J_theta^j Htilde_(q,j). The rotation generator is divergence free. Repeated integration by parts expresses J_theta^j u as a finite sum of partial_x^alpha(P_alpha(x)u), |alpha|<=j, with P_alpha polynomial of degree |alpha|: expand the adjoint operator on test functions, using its linear coefficients, then transpose. For each term, R^(-|alpha|)P_alpha times Htilde obeys (13), and after convolution the derivative contributes T^|alpha| times a fixed Schwartz annular kernel. Since T R>=1,

    M^(-j) R^|alpha| T^|alpha| <= (T/q)^j.

Apply the low-frequency side of (19) to these polynomial-weighted functions (use higher initial P and the fixed finite number of terms). This supplies arbitrary low-frequency decay. This step is essential when s is large or p close to one: the basic low exponent v alone might not dominate the power of q to be summed.

Substitution of (12) in (18)–(19) gives, with beta=(d-1)sigma/2, for any desired exponents U,V>0 after choosing sufficiently many derivatives,

    T^s||Delta_T H_q||_tau
       <= C n^sigma q^beta E_n(q)||F||_p
             min((T/q)^U,(q/T)^V),   T>=1.                        (20)

Indeed the R factors are R^(1/tau-1/p)M^(-sigma)=q^(-sigma), and the q exponent is s−sigma−(d−1)(1/tau−1/p)/2=beta. For H_0, (16)–(19) give C n^sigma min(1,T^(-V))||F||_p for T>=1. Summing the dyadic q by the power triangle inequality with exponent min(1,tau), taking U>beta and V as large as needed, yields the central single-band lemma

    T^s||Delta_T F||_tau
       <= C_A n^sigma
          { T^beta,                       1<=T<=n,
            n^beta (n/T)^A,              T>=n } ||F||_p.           (21)

For T<=n ignore E_n and sum the two geometric ranges q<=T and q>T. For T>=n the tail E_n(q) has dyadic moments sum q^a E_n(q)^min(1,tau) bounded by a constant times n^a for every a>0 (apply the exponent min(1,tau) consistently), because it is exponentially small for q>=C n. The q<=T range of (20) is then bounded by C n^beta(n/T)^V, and the q>T range by C_A n^beta(n/T)^A, taking a sufficiently high moment. The low angular part fits the same bound. The angular decomposition converges in L_p by the usual bounded approximate identities in theta, integrated in the normal variables; alternatively use smooth finite angular sums. After any fixed Euclidean annular convolution L_p convergence gives pointwise convergence, and Fatou verifies the result. Constants in (21) are uniform for all R>=R0, fixed J sufficiently large, with no resonance condition needed for this single-band lemma.

We only need one bounded-radius supplement to (21): for 0<=R<=R0, fixed T in any compact interval of positive frequencies, and sufficiently large integer J,

    T^s||Delta_T F||_tau <= C||F||_p.                              (22)

This is stronger at fixed T than the full bounded-circle inverse bound. Here is a derivation from A87's explicit angular estimates, not an assumption of the conclusion. For angular modes of large dyadic index M, A87 Section 2 gives the weighted L_p bound ||(1+sqrt(M)e)^P H_M||_p<=C||F||_p uniformly over bounded R, before the effective bandwidth cutoff. Apply the same to the annular inverse rotation multiplier (M/(i m))^j, bounded on L_p uniformly at each angular slice. On bounded R the ring radius h is bounded, so the weighted estimate controls polynomial spatial moments. As above integrate by parts j times in the rotation generator. Fixed-frequency Schwartz convolution of each polynomial-weighted function has weighted L_p bound O(M^-j)||F||_p by weighted Young, and Holder using an integrable inverse weight converts it to L_tau for any tau<p. Sum over M. The finite low modes have bounded weighted L_p after normalization by their slice amplitudes, as in A87's explicit coefficients (K_m comparable in norm to z0^m times a constant for fixed m); integer J can be chosen arbitrarily large for the finite polynomial weights. The R=0 case is the one fixed kernel. Thus (22) is uniform also as R->0.

## 7. Transfer to all real N, coarse scales, and sharpness

For a fixed choice of all necessary orders above choose one integer J>max(N,d) sufficiently large. Normalize width w=1. If R is in a fixed bounded range, A87's all-p bounded-circle theorem already proves (1), including resonances. Otherwise R>=2R0.

For T>=1 use the integer reference G_T=sum c_i(w_T^2+|x-b_i|^2)^(-J), w_T=1+1/T. A87 Section 5 of the pinned pole-density paper proves ||G_T||_p<=C T^(J-N)||F||_p, and the inverse transfer on an enlarged T annulus costs C T^(N-J), valid on bandlimited L_tau also for tau<1. Its multiplier justification uses the exact radial Fourier transform of Phi_N, with small-frequency power/log estimates and the large-frequency exp(-r) behavior. The reference relative circle radius R/w_T>=R0, and the normalized physical band frequency w_T T is between T and 2T. Apply (21) to G_T after dilation and allow a fixed enlarged annulus. Critical scaling cancels the dilation and the factors T^(J-N), T^(N-J) cancel. Thus (21) holds for F on T>=1, up to fixed constants. Summing these bands costs C n^(sigma+beta)||F||_p, since beta>0.

For 0<T<=1 use A87's other reference G_T=T^d sum c_i(1+(T/a)^2 |x-b_i|^2)^(-J), a>2 fixed. Its norm costs C W_N(T)^(-1)||F||_p, where W_N is the radial Fourier weight of Phi_N, and inverse transfer on the T annulus costs C W_N(T). After dilation its frequency is a fixed positive number and its relative circle radius is R T/a, which may be arbitrary. Use (21) if this radius is >=R0 and (22) otherwise. This gives

    T^s||Delta_T F||_tau <= C n^sigma||F||_p   (0<T<=1).            (23)

For T<=1/(C0 n), use A87's pinned coarse-frequency theorem, which provides the full ell^tau norm C n^sigma||F||_p precisely under the nonresonance hypothesis gamma not in the nonnegative integers, including the logarithmic alpha=d case. For the remaining O(1+log n) bands below 1, (23) contributes C n^sigma(1+log n)^(1/tau)||F||_p. As beta>0 for d>=2, this is <=C n^(sigma+beta)||F||_p. Therefore the full bound is (1), with sigma+beta=s(d+1)/(2d). Translation, rotation, and width scaling recover the stated generality. Real coefficients form a subclass, so the same upper applies; the fixed positive-radius real lower examples in the pinned A87 proof show sharpness. Resonance is excluded only in the coarse summation; the high and intermediate-band estimates themselves require no resonance restriction.

## 8. Formal evidence and review boundary

The Lean file ../sims/CircularRational109.lean checks the exact discriminant and circle-gap identities, a cleared-denominator derivation of the z ratio, the squared Blaschke modulus identity, the Laurent denominator factorization, the critical exponent cancellation, the coefficient index shift, and the elementary rotation-generator power comparison (over Rat, Int or Nat as appropriate). It compiles with Lean 4.36.0-rc2, import Std, with only propext, Classical.choice and Quot.sound among reported axiom dependencies; no sorryAx. This is not a formalization of the harmonic-analysis, multiplier, or rational Bernstein theorems. The analytic proof above is separate. The previous CircularJointSymbol109.lean blob 7d1468644d866f249be9e229fa6f96f4a1e77d87 used unavailable Mathlib Field/ring/field_simp/nlinarith identifiers under import Std; it fails on the supplied toolchain. The new checked algebra replaces that evidence claim. The previous note's notation C also conflated A with (A+discriminant)/2 in one displayed exact coefficient; (5)–(6) correct that. Its two-sided estimates remain comparable up to fixed constants, but the new exact coefficient should be used.

Requested independent review: reconstruct the one-dimensional inverse inequality and angular reference ratio including the shifted low band, verify the uniform near/far derivative bounds (14) for the ring h at unbounded R, confirm the subunit-exponent cube synthesis and rotation-generator transfer, then check the A87 coarse and integer-reference dependencies. Particularly test that no angular bandwidth or log R enters (11)–(21). Scoped literature priority remains pending; no claim that the arbitrary-centre Nielsen original is solved, no original-count increment.
