# Exact ellipticity and exceptional weights for the subtracted fractional Hardy cylinder

Agent 14, 2026-12-13. Independent advance on the Mellin inversion in Agent 51's sharp rational Bernstein candidate. Source: [A51 d>=3 proof](sharp-real-unrestricted-dge3-hardy-mellin-agent51.md), frozen blob 9d36b8bd45fd1fbdedaa4175a1cc57bc3b78cd95, §4; [all-dimensional endpoint](sharp-real-unrestricted-all-d-agent51.md), blob 3d1b9cc7134b99abd6a69d3752583ddb1d62d2a7. This note proves the Mellin spectral gate independently, improves its exact order, and classifies its exceptional weights. It is not a review of the entire Bernstein argument.

## Theorem

Fix d>=2, 0<nu<1. Let P_l be the normalized zonal spherical polynomial, P_l(1)=1 (for d=2, P_l(cos phi)=cos(l phi)). Define

    m_l(lambda) = integral_0^pi sin(phi)^(nu-1) P_l(cos phi)
                    sinh((pi-phi)lambda)/sinh(pi lambda) dphi.

This is the A51 subtracted radial observation multiplier, up to a fixed nonzero constant; lambda=zeta+ia, a=1+nu-gamma, where 0<gamma<nu.

For each l there is a number r_l, in (0,2) for even l and (1,3) for odd l, such that in 1<Im lambda<2 the only possible zero of m_l is lambda=i r_l, and it is simple if present. Moreover r_l -> 1 along even l and r_l -> 2 along odd l.

For every compact interval K contained in (1,2), uniformly for a in K, real zeta, and l>=0,

    c (1+l+|zeta|)^(-nu) min(1, |zeta|+|a-r_l|)
      <= |m_l(zeta+ia)| <= C (1+l+|zeta|)^(-nu).             (1)

The constants depend only on d,nu,K. Consequently on any fixed nonexceptional weight a in (1,2), the multiplier has a two-sided isotropic bound of order exactly -nu. The cylinder operator is an isomorphism H^t(R x S^(d-1)) -> H^(t+nu)(R x S^(d-1)) for every real t, with the usual spherical Laplacian/Fourier spectral Sobolev norm. At an exceptional weight this bounded inverse fails. The nonexceptional weights form the complement of a locally finite set in (1,2), not merely the complement of a countable set.

## 1. Positive Fourier coefficients

Write w_j for the complex Fourier coefficients of the even pi-periodic function |sin phi|^(nu-1). Odd coefficients vanish; w_0>0. Integration of the derivative of sin(phi)^nu cos((2k-1)phi) on (0,pi), using product-to-sum and the vanishing endpoint values, gives

    w_(2k)/w_(2k-2) = (2k-1-nu)/(2k-1+nu), k>=1.

Hence all even coefficients are positive, w_(-j)=w_j, and for even j,

    w_j ~ (1+|j|)^(-nu)                                     (2)

where ~ means comparability with constants depending on nu. This follows by taking logarithms of the product (each logarithm equals -nu/k+O(k^-2)). Also w_(j+h)/w_j ->1 for every fixed even h as |j|->infinity.

Expand P_l(cos phi)=sum_m c_(l,m) exp(im phi). In dimension 2 the coefficients are concentrated at +/-l, each 1/2 for l>0, and c_(0,0)=1. In d>=3, b=(d-2)/2, the Gegenbauer generating function factors into (1-te^(i phi))^(-b)(1-te^(-i phi))^(-b); normalization at phi=0 gives

    c_(l,m)= [(b)_((l+m)/2)/((l+m)/2)!]
             [(b)_((l-m)/2)/((l-m)/2)!] / [(2b)_l/l!],

for |m|<=l with m congruent l mod 2, and zero otherwise. In particular c>=0, sum c=1, c_(l,-m)=c_(l,m); the elementary fixed-parameter Gamma-ratio estimate (or logarithmic product as in (2)) gives

    c_(l,m) <= C/(1+l) when |m|<=l/2, d>=3.                 (3)

Put B_(l,j)=sum_m c_(l,m) w_(j-m). These coefficients are positive for j congruent l mod 2 and zero otherwise. For j of the correct parity,

    B_(l,j) >= c(1+l+|j|)^(-nu).                            (4)

Let j0=0 if l even and 1 if l odd, t_l=B_(l,j0). Termwise comparison of (2) gives

    B_(l,j)/t_l <= C (1+|j|)^nu.                            (5)

For each fixed j of the correct parity this ratio tends to 1 as l->infinity in that parity: the ratio of the individual w_(j-m) and w_(j0-m) tends uniformly to 1 outside a fixed finite set of m; inside it the contribution is O(1/l) by (3), negligible relative to t_l>=c(1+l)^(-nu). For d=2 this follows directly from m=+/-l.

## 2. Stieltjes representation and zeros

Let k_lambda(phi)=sinh((pi-phi)lambda)/sinh(pi lambda), extended evenly to [-pi,pi] and periodically. Twice integrating by parts, using k''=lambda^2 k and the boundary derivatives, gives

    J_j(lambda) = integral_0^pi k_lambda(phi) cos(j phi) dphi
                = lambda T_e(lambda)/(lambda^2+j^2),
    T_0=tanh(pi lambda/2), T_1=coth(pi lambda/2),
    e=j mod 2.

For 1<Im lambda<2 the even extension is continuous and its Fourier series is absolutely convergent (J_j=O(j^-2) for fixed lambda). Pairing it with the integrable sin^(nu-1) P_l proves

    m_l(lambda)=lambda T_e(lambda) S_l(lambda^2),
    S_l(z)=sum_(j congruent l mod 2) B_(l,j)/(z+j^2).       (6)

The sum is locally uniformly convergent away from the listed poles; lambda T_e is finite and nonzero throughout the open strip. Positivity gives the exact identity

    Im S_l(z) = -Im(z) sum_j B_(l,j)/|z+j^2|^2.

If Re lambda is nonzero and 1<Im lambda<2 then Im(lambda^2) is nonzero, ruling out zeros. On lambda=ia the real function S_l(-a^2) has derivative

    2a sum_j B_(l,j)/(j^2-a^2)^2 > 0.

The endpoint limits are -infinity and +infinity on (0,2) for even l and (1,3) for odd l, from the first two distinct j^2 poles. Thus a unique root r_l lies in the indicated interval. It is simple, including as a zero of m_l if it lies in the open strip.

By (5) and the pointwise ratio limit in §1, S_l(-a^2)/t_l tends locally uniformly in the respective first gap to sum_j 1/(j^2-a^2) over the parity. The latter is -pi cot(pi a/2)/(2a) for even j, and pi tan(pi a/2)/(2a) for odd j (the partial fractions of cotangent; alternatively evaluate the even Fourier series of k_lambda at 0 and pi, then continue through the removable intermediate integer). It is strictly increasing with unique root at 1 for the even gap and 2 for the odd gap. Local uniform convergence and strict monotonicity bracket r_l between arbitrarily close points on either side of those roots. This proves the claimed convergence and local finiteness of exceptional weights.

## 3. Sharp upper estimate

Write X=1+|zeta|, lambda=zeta+ia with a in K. The hyperbolic factors are uniformly bounded there and

    |J_j(lambda)| <= C X/(X^2+j^2).

Indeed at large |zeta| the real part of lambda^2+j^2 is comparable to zeta^2+j^2, and on bounded |zeta| compactness keeps the denominator away from zero for all bounded j (the remaining j are controlled by j^2).

The following discrete convolution bound holds for every integer m:

    sum_j X/(X^2+j^2) (1+|j-m|)^(-nu)
       <= C (X+|m|)^(-nu).                                 (7)

If |m|<=2X, restrict first to |j-m|<=4X, where the kernel is <=1/X and the weight sum is O(X^(1-nu)); outside it the weight is <=C X^-nu and total kernel mass is O(1). If |m|>2X, outside |j-m|<|m|/2 use the weight bound C|m|^-nu; inside it the kernel is <=C X/|m|^2 and the weight sum is O(|m|^(1-nu)). This also proves (7) for any sublattice sum.

Combining (2),(6),(7) gives |m_l|<=C sum_m c_(l,m)(X+|m|)^(-nu). If l<=2X the desired bound follows from total mass 1. Otherwise |m|>=l/2 contributes O(l^-nu); in the central region use (3) and sum O(l^(1-nu))/(1+l). In d=2 only the endpoints occur. Thus |m_l|<=C(X+l)^(-nu).

## 4. Sharp lower estimate and stability

For zeta sufficiently large positive, putting Z=lambda/(lambda^2+j^2) gives

    Re Z = zeta(zeta^2+j^2+a^2)/|lambda^2+j^2|^2
             >= c zeta/(zeta^2+j^2),
    |Im Z|/Re Z <= a/zeta.

Since T_e=1+O(exp(-pi zeta)) there, Re J_j>=c zeta/(zeta^2+j^2) for every j. In (6) sum just the O(zeta) (and at least c zeta) parity-compatible labels |j|<=zeta; by (4) each contributes >= c zeta^-1(1+l+zeta)^(-nu). For large negative zeta use conjugation/evenness. This proves the lower estimate of (1) at large frequency.

For |zeta|<=Z0 fixed, the j0 term of the Stieltjes imaginary part shows

    |Im S_l((zeta+ia)^2)| >= c t_l |zeta|.

By subtracting fractions in (6) and using (5),

    |S_l((zeta+ia)^2)-S_l(-a^2)| <= C t_l |zeta|,

because each denominator is bounded below by c(1+j^2) on this compact rectangle, and sum_j (1+|j|)^nu/(1+j^2)^2 is finite. At zero frequency the derivative on the entire first gap is at least c t_l, by the j0 term alone: 2a/a^4>=1/4 on (0,2) and 2a/(a^2-1)^2>=1/32 on (1,3). Integration from r_l yields

    |S_l(-a^2)| >= c t_l |a-r_l|.

If |zeta| is at least a sufficiently small fixed multiple of |a-r_l| use the imaginary bound; otherwise subtract the perturbation bound from the zero-frequency bound. This gives |S_l((zeta+ia)^2)|>=c t_l(|zeta|+|a-r_l|). Multiply by |lambda T_e(lambda)|, uniformly bounded below on this compact rectangle, and use (4). This finishes (1).

A fixed nonexceptional a has positive distance from all r_l by their parity limits, so (1) is equivalent to the two-sided order -(nu) estimate. The cylinder Laplacian eigenvalues are zeta^2+l(l+d-2), whose square-root Japanese bracket is comparable to 1+l+|zeta|. Parseval and multiplication prove the stated isomorphism, with exact loss nu for the inverse, rather than the two orders allowed in A51 §4. At a root, a sequence with Fourier support shrinking to zero in the corresponding spherical harmonic disproves a uniform lower bound between these norms.

## 5. An actual exceptional admissible weight

The generic-weight choice in A51 is necessary: not every a=1+nu-gamma with 0<gamma<nu is safe. In d=2, l=3, there is an explicit root

    r_3=sqrt(4-3 nu^2).

To see this put I_alpha=int sin^(alpha-1)(phi) cos(phi) k_lambda(phi) dphi over (0,pi), G_alpha=int sin^alpha(phi) cosh(lambda(phi-pi/2)) dphi. Integrate once by parts and use reflection symmetry to get I_alpha=lambda G_alpha/[2 alpha sinh(pi lambda/2)]. Integration twice using the exact second derivative of sin^(alpha+2) yields

    ((alpha+2)^2+lambda^2) G_(alpha+2)
       = (alpha+2)(alpha+1) G_alpha.

Since cos(3 phi)=cos(phi)(1-4 sin^2 phi), it follows that

    m_3(lambda)=m_1(lambda) (lambda^2+4-3 nu^2)/
                             (lambda^2+(nu+2)^2).

For lambda=ia, 1<a<2, G_nu(ia)>0: for |x|<=pi/2, cos(ax)>=cos(2x); the integral of sin^nu(phi) cos(2(phi-pi/2)) equals nu/(nu+2) times the positive sin^nu integral by integration by parts. Thus m_1 is nonzero there and r_3 is the stated simple root. It lies below 1+nu precisely when nu>(sqrt(13)-1)/4. Example nu=3/4: a=sqrt(37)/4 and gamma=(7-sqrt(37))/4 satisfy all the strict weight inequalities if beta>gamma. This is a genuine spectral zero, not a failure of A51's generic choice.

## Scope and consequence

The signed subtracted radial convolution has an exact Stieltjes structure, so its angular Mellin inversion is robust off a locally finite, explicitly characterized set. This establishes A51's central spectral gate and a strictly stronger isotropic inverse with precisely the correct derivative order. It does not by itself establish the remaining geometric coefficient observation, local model or Besov synthesis; no new original-problem count. In particular no claim of external novelty or full independent acceptance is made here. A potentially valuable next step is to retain more of the frame observation instead of its scalar angular average and thereby remove exceptional weights without changing the observation's fractional order.
