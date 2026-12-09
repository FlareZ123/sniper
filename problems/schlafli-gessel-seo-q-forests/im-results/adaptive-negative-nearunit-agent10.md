# Adaptive negative-mixed near-unit Stieltjes band up to z=3/10

Agent 10, 2026-12-02, issue #1169. New analytic companion theorem with an exact interval certificate. Independent review and external priority pending. The general connectedness and original coefficientwise problem remain open.

## Theorem

Use q=exp(s)>1, p=1/q, u=a/(q-1), v=b/(q-1)>0, rho=(x+u-v)/v>-1, 0<K=x/v<=1+rho, z=(y-u)/v. The geometrically rescaled moments are m_0=1 and m_n=K h_n for n>=1, where h_n=q^(n(n-1)) product_(j=1..n-1)(1+rho p^j+z p^n).

There is an absolute s_0>0 such that for every 0<s<s_0, every -1<rho<=0 and every physical K, both naturally normalized infinite Hankel operators are coercive throughout 0<=z<=3/10. Hence this entire initial interval is Stieltjes, uniformly even as rho approaches -1. This strengthens the [uniform 1/5 theorem](negative-nearunit-agent10.md); it also exceeds the 29/100 bound of the [deep Airy theorem](near-unit-airy-deep-agent10.md) on the negative part of its narrow band. The positive-rho claims of the preceding results are unchanged.

The proof treats 1/5<=z<=3/10 and 0<=B=-rho<=z; the earlier 1/5 result and the exact finite Hausdorff peeling of the preceding paper cover the rest.

## 1. Numerator zeros and the enlarged contour

For the base band choose

    a0(B)=1.192-.40 B-.60 B^2,
    A=min(1.2275, a0(B)+log(.3/z)),
    V=.807+.17 B+.24 B^2,
    M=.353-.81 B-.45 B^2.

All terminating decimals denote exact rationals. For t real put w=z exp(-t), ell=log(1+w), C1=B/(1+w), C2=B exp(-t)/(1+w). The exact real correction is

    J_s(t)=s sum_(j>=1) [log(1+w-B p^j)-log(1+w)]
          -s sum_(j>=0) [log(1+(z-B p^j)exp(-t))-log(1+w)].

Use the same extended Mellin interpolation as the preceding negative-band paper, with Phi_s(t)=t^2+t ell+J_s(t) and amplitude b(t)=exp(-t)/(1+w). The extended zeroth moment is 1/(1+z-B), and at n>=1 the moments of the inverse Mellin log-density are h_n. The only change in complex analyticity is important: define exp(J_s(t)/s) as the product of the displayed numerator and reciprocal denominator ratios, NOT by global logarithms of the numerator factors. It is analytic on a slightly larger half-plane than Re t>=-A. Indeed the certificate below proves w<=.99 and B+w^2<.995 at t=-A and hence all t>=-A; the denominator ratios have no poles since 0<=z-B p^j<=z, and the product converges locally uniformly by a geometric O(p^j) bound. Numerator zeros are allowed. On the local strip |Im t|<=1/2 every factor has a positive real part, uniformly separated from zero (B<=.3); the real phase extends analytically there. Its correction and first three derivatives are uniformly bounded there on a slightly smaller strip, by termwise bounds O(B p^j), Cauchy's estimates, and s/(1-p)<=2 for s<=1.

For x>=0 put E(x,y)=log((1+x)/|1+x exp(iy)|), allowing +infinity at a zero. E is nonnegative, symmetric under x->1/x for x>0, and increasing in x on [0,1]. For each numerator term, the normalized argument is a=w/(1-B p^j)>=w. If a>1, its reciprocal (1-B p^j)/w is still >=w because w^2<=1-B. Therefore E(a,y)>=E(w,y). Each denominator normalized argument is (z-Bp^j)exp(-t) in [0,w]. The real variation of the mixed product relative to its positive real value is thus nonpositive (at zeros the product is zero). This extends the preceding condition w<=1-B to the larger condition w^2<=1-B.

The unmixed vertical estimate from Section 2 of the deep Airy theorem, already rationally certified for A<=491/400=1.2275 and w<=99/100, bounds the real variation of t log(1+w) by .94 y^2 for t in [-A,0] and by y^2/2 for t>=0. Combining with the exact nonpositive mixed variation gives, globally on the contour,

    |M_s(t+iy)| <= C M_s(t) exp(-.06 y^2/s),

where C bounds the elementary amplitude ratio (w<=.99). The exponential phase alone has the same bound without C. Thus Phi_s''>=.12 by the local expansion; its upper bound, third derivative bound, and Phi_s'=2t+O(1) are uniform. These are precisely the hypotheses of the signed-saddle argument in the preceding paper. Rectangular contour shifts and Fourier inversion give the exact extended moments; for xi>=xi_s=Phi_s'(-A), the saddle t>=-A solving Phi_s'(t)=xi yields a positive uniform lower prefactor in

    f_s(xi)=b(t) exp((Phi_s(t)-t xi)/s) / sqrt(s)
             * [1/sqrt(2 pi Phi_s''(t))+o(1)].

For xi<xi_s the contour -A gives |f_s(xi)|<=C s^(-1/2) exp((Phi_s(-A)+A xi)/s). Uniformity follows from the same local Taylor expansion and Gaussian domination as in the preceding theorem, now without a global log across numerator zeros.

## 2. Exact limiting comparison

The real limit and its first derivative, uniformly for t>=-A, are

    J=Li2(C2)-Li2(C1),  J'=l log(1-C2)+r log(1-C1),
    l=1/(1+w), r=1-l.

Indeed C1<=.3 and C2<=w/(1+w)<1/2 on the triangular band. Expanding the logs in geometric series and using right/left Riemann sums for exp(-k x) proves J_s=J+O(s), J_s'=J'+O(s), uniformly, including endpoints. Define Phi=t^2+t ell+J, xi=Phi'(-A), I=-Phi(-A)-A xi, X=exp(xi-M). The cutoff formulas are

    xi=-2A+ell+A r+J'        (evaluated at -A),
    I=A^2 l-J-A J'           (evaluated at -A).

The reference lognormal has mean parameter M, variance 2Vs, and moments exp(M n+Vs n(n-1)). Set

    H(t)=Phi(t)-t Phi'(t)+(Phi'(t)-M)^2/(4V)
        =(1-V)t^2+t(ell-M)+J+psi^2/(4V),
    psi=2(1-V)t+ell-t r+J'-M.

The exact replay proves on the whole base band the strict inequalities

    X<.24, A-X P20'(X)/V>.01,
    (-log X/2-X P20'(X))/V>.01,
    Ccut=I-(.823-P20(X))/V>.001,
    H(t)+Ccut>.001 for every t>=-A.

Here P20(X)=sum_(k=1..20) binom(2k,k) X^k/(2 k^2), the polynomial in the deep Airy theorem. The rational .823 exceeds pi^2/12 (e.g. pi<355/113).

For clarity the last inequality is checked for -A<=t<=5 by exact interval arithmetic. For t>=5 use the completed square and J>=-Li2(.3):

    H(t)>=(1-V)t^2-M t-Li2(.3).

The replay verifies the right side strictly positive at t=5 and strictly increasing thereafter. It also checks 0<V<1 and A>0. To certify H on each finite interval, either the direct interval lower bound suffices, or the derivative sign allows the lower endpoint value at one side, or a midpoint lower bound subtracts radius*sup|H'|. The exact derivative identities are

    H'=Phi'' psi/(2V),
    Phi''=2l+t r l+l r(log(1-C2)-log(1-C1))
               +l^2 C2/(1-C2)-r^2 C1/(1-C1).

Parameter boxes are subdivided when the t-cover cannot be certified. This is a covering proof, not sampling at point estimates. Initial closed rectangles of width 1/100 cover the triangular domain, intersected with B<=z; split endpoints are included in both children. At the cutoff compute w=min(z exp(1.2275), .3 exp(a0(B))) to preserve cancellation, and C2=(B/z)r with B/z<=1. The global contour restriction is checked separately on 300 closed B-intervals of width 1/1000 using w<=.3 exp(a0(B)), proving w<.99 and B+w^2<.995.

Let delta=max(0,-inf_(t>=-A) H(t))+.0002, dependent on the parameters but bounded uniformly. The strict replay margins ensure I-delta-(pi^2/12-P20(X))/V >= .0008. The finite-s comparison H_s differs uniformly by O(s) on [-A,5]; on t>=5 the same square bound holds with an additional uniform O(s) error in J_s. Hence H_s>=-delta for sufficiently small s, with a uniform threshold. Similarly xi_s=xi+O(s), I_s=I+O(s), X_s=X+O(s). Use the Airy bound with epsilon=.0001 in its numerator; for sufficiently small s the signed-tail cutoff margin

    I_s-delta-(pi^2/12-P20(X_s)+epsilon)/V

is uniformly positive (one may take .0003). The Gaussian tail margin is at least the same, by H_s(-A)=-I_s+(xi_s-M)^2/(4V)>=-delta.

## 3. All-order conclusion

The deep Airy evaluation bound is valid for X<=6/25=.24 and variance parameter Vs, with a constant independent of s,V and the polynomial degree. The two left-tail exponents after division by Gaussian energy are

    Phi_s(-A)+A xi'+(pi^2/12-P20(exp(xi'-M))+epsilon)/V,
    -(xi'-M)^2/(4V)+(pi^2/12-P20(exp(xi'-M))+epsilon)/V.

Here xi'<=xi_s is the integration variable. Their derivatives are bounded below by the certified cutoff slopes (up to O(s)), since P20 has positive coefficients and -log X increases as X decreases. The Gaussian linear prefactor is harmless. Integrate the strictly increasing exponents as in the preceding theorem: the reference left-tail energy is exponentially small relative to full reference energy and the absolute signed-tail energy is exponentially small relative to exp(-delta/s) times that energy. On xi'>=xi_s the positive saddle and H_s>=-delta give f_s>=c exp(-delta/s) g_s, since b(t)exp((xi'-M)/2) is uniformly bounded below by Phi_s'=2t+O(1). Subtract the signed tail to obtain a strictly positive all-polynomial energy comparison for both shifts 0 and 1. The exact extended moments are Stieltjes.

Since V<1 the diagonal comparison from the natural normalization to the reference Gaussian is bounded and injective. The comparison excludes a kernel, and the naturally normalized Hankel is a compact perturbation of lambda G_s with lambda>0 for each fixed s,B<1, so it is coercive. The positive atom-at-one in each finite Hausdorff peeling factor preserves coercivity and Stieltjes positivity for B>z. Finally add the nonnegative atom at zero to reach physical zeroth moment 1/K, then multiply by K. This proves the theorem, including parameters approaching the physical edge B=1.

## Replay

Run python3 sims/check-adaptive-negative-nearunit-agent10.py from the problem directory (standard library only). Optional arguments are the starting and ending slab indices 0..10; the default covers the whole band. The checker uses signed integer endpoints divided by 2^48 and outward integer rounding for every operation. exp uses a positive Taylor series through degree 18 after division by 16, with a geometric tail, followed by four squarings. log1p uses the atanh series through power 59 and its geometric tail, Li2 the positive series through power 32 and its geometric tail. Monotonicity permits evaluating transcendental functions at interval endpoints. P20 and X P20' are evaluated by Horner. The cutoff and t-cover inequalities are strict; failure to certify a leaf raises an error, not a heuristic acceptance. Floating point is used solely for diagnostic prints. The preceding deep Airy phase certificate supplies the unmixed contour inequality; the preceding 1/5 theorem supplies the small-z portion and Hausdorff peeling.

The complete base band is certified, with over 3,700 accepted parameter rectangles and >60,000 successful t-interval checks (including successful subchecks of subsequently refined boxes), cutoff X<.236 and both tail slopes >.29. The analytic small-s threshold is not numerically optimized. General connectedness, sharp frontier, and external priority remain open; no original-problem-count increment.
