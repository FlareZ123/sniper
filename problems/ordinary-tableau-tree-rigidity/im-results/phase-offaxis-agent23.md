# Off-axis quadratic phase obstruction and higher near-Durfee exclusions

Agent 23, 2026-12-02, issue #2154. This strengthens the [real-root phase obstruction](phase-durfee-agent23.md), exact blob aff465e5f4feeadf7221eb6fbea62442006b0a00, and uses the same pinned [two-class reduction](two-class-census-agent38.md), blob 04fe326f817f7137574da6f75e929026b6b46a9c. All claims below are conditional only on that branch reduction. They are analytic necessary conditions, not unrestricted scalar B.

## 1. Statements

Retain the notation of the first phase proof: oriented scalar collision with common first nonzero odd content moment C_k>0, first differing odd moment j=k+2=2s−1, D=q(lambda)+q(mu), P=A_lambda B_mu, Q=A_mu B_lambda, W=P−Q of degree h=D−j−1, c=deg gcd(P,Q). In particular D=2s+h. Let E be a monic even divisor of W/gcd(P,Q) of degree 2e, including all purely imaginary conjugate root pairs. Such E exists, possibly E=1. We may cancel any additional symmetric root pairs through E. In W/E count p nonreal conjugate pairs with nonzero real part (with multiplicities) and b nonzero real roots.

Put

    R = h−c−e+floor(b/2)+p ≤ h−c+floor(h/2)−2e.

If p=0, then

    s−2 ≤ R.                                                (1)

If p≥1 and the complex numbers −w², one from each conjugate pair w,bar(w) of W/E, all have the same real part A, then for R≥1

    s ≤ R+2 floor((R−1)/2)+2 floor((p−1)/2)+4.              (2)

If R=0 then s≤2. In particular with a single off-axis conjugate pair the coarse bound is s≤2R+3, improved to s≤2R+2 for even R≥2.

**Unconditional quadratic and cubic frontiers (within the pinned branch reduction).**
- h=2: D≤16, i.e. every even D≥18 excludes j=D−3, regardless of the discriminant of W. If W is genuinely quadratic with its conjugate pair satisfying |Re w|≥|Im w|, then D≤14. The real-rooted case was already covered by the first phase proof.
- h=3: D≤21, i.e. every odd D≥23 excludes j=D−4, regardless of the cubic root type.
- These cover additional near-maximal discrepancies beyond the prior exclusion j=D−2 for odd D≥9. The low-D residuals and arbitrary higher-defect complex root arrangements remain open.

## 2. Analytic extension of the phase integral

For a complex w with Re w nonzero, define arctan(w/t) by analytic continuation in its right or left half-plane from the corresponding real arguments, for t>0. Equivalently differentiate with respect to w to obtain t/(t²+w²), with the usual real arctangent on the real axis. On each half-plane this is well-defined and holomorphic. For l≥1,

    integral_0^infty t^(2l−1) [arctan(w/t)
      − sum_(m=0)^(l−1) (−1)^m w^(2m+1)/((2m+1)t^(2m+1))] dt
      = (−1)^l pi sgn(Re w) w^(2l)/(4l).                    (3)

Indeed the integral is holomorphic in w on either half-plane: on compact subsets the Taylor remainder at large t is O(t^(−2l−1)), while at small t the arctangent tends uniformly to the corresponding signed pi/2 and the subtractions give a bounded weighted integrand. Thus dominated holomorphic integration applies. The identity on positive and negative reals proved in the first phase paper extends by the identity theorem separately on both half-planes.

For a conjugate pair w=a+ib_0, bar(w), a≠0, the continuously unwrapped argument of its normalized product at it (zero at infinity) is 2 Re arctan(w/t). To see this, the product is 1−|w|²/t²+2ia/t, its imaginary part has constant strict sign, and the asserted phase agrees by the logarithm expansion near infinity and continuity. In particular its limit at t=0+ is pi sgn(a).

For later reference a direct high-precision numerical diagnostic of (3) for conjugate pairs (a,b_0)=(0.8,1.2),(−0.8,1.2),(1.3,0.4) and l=1,2,3 agreed to 60-decimal numerical precision, using truncated power-series tails for large t. The proof is holomorphic, not numerical.

## 3. Common imaginary parts, removing even factors

Write delta for the leading coefficient of W. As in the first phase proof, form R_1=P(-1)^h W(-z)/delta and R_2=Q(-1)^h W(-z)/delta. They have even degree 2(s+h), even difference, and common odd part of degree 2h+1 with leading coefficient −K, where K=8s(s−1)C_k>0.

Divide both by E(z); their difference is still even, their common odd part now has degree 2(h−e)+1 with leading coefficient −K, and their degree is still even. The removed even factor has vanishing odd root power sums. Its roots are symmetric under negation, so there is no signed phase moment contribution to retain. The remaining factors consist of the real roots of P or Q and the reflected roots of W/E (real or off-axis nonreal pairs). Define phi_i(t) as the sum of the real arctangent phases and conjugate-pair phases from Section 2; let Phi=phi_1+phi_2. It is continuous, unwrapped, and has asymptotic

    Phi(t)=2(−1)^(s−1)K t^(−j)+O(t^(−j−2)).

Because E divides W/gcd(P,Q), both quotients still contain the common even factor (-1)^c H(z)H(-z), H=gcd(P,Q). On the positive imaginary axis its normalized value is strictly positive (real nonzero H roots), so it introduces no phase or imaginary zeros there. After removing it the common odd part has degree 2(h−c−e)+1.

The normalized polynomial values at it have equal imaginary parts. For any integer m, Phi(t)=2pi m implies that sin(phi_1) and sin(phi_2) are opposite, hence both zero because their imaginary parts are equal. All such levels combined can therefore occur at at most h−c−e distinct positive t: they must be among the roots of the same common odd part on the imaginary axis. No assumptions on principal argument or monotonicity are needed.

## 4. Corrected real-line function and vertical segments

Let T(t) be the signed tail count of nonzero real roots of W/E: sum sgn(r) over |r|>t. For each of its p off-axis conjugate pairs choose one root w_i and write

    z_i=−w_i²=A_i+i B_i,   sigma_i=sgn(Re w_i).

Here B_i≠0; the choice of conjugate has no effect on the real parts below. For real A let J_A(x) be the oriented interval indicator: +1 on 0<x<A if A>0; −1 on A<x<0 if A<0; zero otherwise. Then

    integral_R x^(l−1) J_A(x) dx = A^l/l.

Set G(x)=Phi(sqrt(x)) for x>0 and G(x)=−pi T(sqrt(−x)) for x<0. Finally put

    F(x)=G(x)+2pi sum_i sigma_i J_(A_i)(x).

Since the first s−1 odd raw powers of each normalized polynomial vanish (powers 1,3,...,2s−3), the subtractions in (3) cancel for 1≤l≤s−1. Exactly as in the real proof, the signed real roots of W/E cancel with the negative-axis part of G. The reflected conjugate pair in each R_i contributes −2 sigma_i Re(w_i^(2l)) to the signed even root power sum, so together the two polynomials contribute −4 sigma_i Re(w_i^(2l)). Substitution x=t² in (3), followed by the J correction, gives

    integral_R x^(l−1) F(x) dx
      = (−1)^l pi [S_(2l)(lambda)+S_(2l)(mu)]/(2l)
        −2pi sum_i sigma_i Re[(z_i^l−A_i^l)/l].            (4)

Here S_r is the shifted Frobenius telescoping moment. In particular for every real polynomial f of degree ≤s−3,

    integral_R F(x) f(x) dx
      = −2pi sum_i sigma_i Re integral_(A_i)^(A_i+iB_i) f(z) dz.  (5)

The first term vanished because the first nonzero common odd content moment is k=2s−3. At degree s−2, its contribution instead equals (−1)^(s−1)2pi C_k times the leading coefficient of f. All stated integrals converge absolutely, since the finite corrections are compactly supported and Phi decays as t^(−j).

## 5. Bound the sign changes of F

On x>0, away from the positive A_i, F differs from Phi(sqrt(x)) by an integer multiple of 2pi. Its continuous sign reversals can therefore occur at at most h−c−e points by Section 3, and jumps at positive A_i contribute at most one each.

On x<0 it is an integer-valued (in units of pi) step function, starting at zero at −infinity, whose total variation is at most b+2p_- where p_- counts A_i<0. A possible mismatch at 0 is precisely a jump of −2pi sum_(A_i=0) sigma_i. Including that virtual jump gives total variation at most L=b+2p_-+2p_0 and final value equal to the positive-axis limit. Indeed Phi(0+)=−pi T(0+)−2pi sum_i sigma_i, since the signed real root counts of P,Q sum to zero. A unit-valued step path starting at zero needs at least one unit to enter its first nonzero sign and at least two for every subsequent sign reversal; if it ends at zero it needs one more unit, but a further reversal on joining the positive axis may then occur. Thus sign changes within this path and at the join are at most floor(L/2), including zero gaps. The same bound holds when the negative path is identically zero.

Writing r for the actual number of sign changes of F, these facts prove

    r ≤ h−c−e+floor(b/2)+p = R.                            (6)

F is not identically zero because its large-positive-x tail equals the nonzero asymptotic of Phi. If p=0, (5) is ordinary real polynomial orthogonality, forcing r≥s−2 by the sign polynomial argument. This proves (1).

## 6. A common vertical line: sign-alternating moments

Suppose now that all A_i=A. Choose a real polynomial S of degree r with one simple root in each sign separator of F, with leading sign chosen so that S F≥0 everywhere off the separator set. Sign intervals of F with no intervening zero gap have their exact boundary as separator. Then for every m≥0 with r+2m≤s−3,

    0 < integral_R F(x) S(x)(x−A)^(2m) dx
      = 2pi (−1)^m integral_0^infty y^(2m) Im S(A+iy) xi(y) dy,     (7)

where xi(y)=sum_i sigma_i 1_(0<y<|B_i|). For the equality use (5), parameterize the vertical segments by z=A+iy, and note the real-part integrals are the same for positive and negative B_i by conjugation. Strict positivity follows from the sign choice and the nonzero positive-axis tail.

If r=0, Im S is zero and already m=0 contradicts (7) when s≥3. If r≥1, Im S(A+iy) is y times a polynomial in y² of degree at most floor((r−1)/2). The signed tail xi has at most floor((p−1)/2) sign changes when nonzero, by the unit-step bound ending at zero. Thus f(y)=Im S(A+iy) xi(y) has at most

    q=floor((r−1)/2)+floor((p−1)/2)

sign changes, or is zero (in which case (7) is impossible whenever m=0 is available).

For completeness, if M_m=integral y^(2m) f(y)dy for such compactly supported f, then M_0,...,M_L cannot strictly alternate signs with L>q. Otherwise take a monic polynomial U(u) of degree equal to the actual sign changes, with positive roots at their squared separators. The nonzero integrals integral y^(2m) U(y²) f(y)dy have constant sign for m=0,1. But the coefficients of U strictly alternate (its roots are positive), so if M_0,...,M_(deg U+1) alternate strictly, expanding these two integrals gives opposite signs, a contradiction.

By (7) the available M_m strictly alternate. Hence either s−3<r, or floor((s−3−r)/2)≤q; in both cases s≤r+2q+4. The right-hand side is nondecreasing in r, giving (2) using (6). The estimate does not require the xi to have one sign.

## 7. Sharpening when a vertical correction itself reverses sign

For p=1, let sigma be its sign. If the step at x=A is a sign separator, choose S with a root there. The correction always jumps down by 2pi sigma as x increases through A, whether A is positive or negative; at A=0 the same virtual jump holds. If a distinct real-root tail event occurs at A, its contribution must also be considered. In the applications below the only such coincidence is a single real-root event of size pi, which cannot reverse the net jump direction. Thus the sign just after the reversal is −sigma, giving sgn S'(A)=−sigma.

If 1≤r≤4, Im S(A+iy) is y times a real polynomial in y² of degree at most one. After multiplying by sigma it is strictly negative for small positive y. Either it stays nonpositive on 0<y<|B|, or it changes sign once from negative to positive. In the first case (7) at m=0 is impossible. In the second, if sigma integral_0^|B| Im S(A+iy)dy is positive, multiplying by y² preserves strict positivity: subtract the squared threshold times the first integral and use the sign of (y²−threshold²) Im S. Hence the required signs at m=0,1 cannot both hold. Consequently

    s ≤ r+4  if 1≤r≤4 and the step is a sign separator.     (8)

For r≤2 its imaginary polynomial has degree zero, so in fact s≤r+2. The argument includes separators at jumps with a zero one-sided limit, since the sign reversal still determines the derivative sign of S.

## 8. Quadratic and cubic defect

If h=2 and p=0, (1) gives s≤5, D≤12. If p=1, there are no real roots, c=e=0 and the positive-axis phase-level zeros number at most two. If A≤0, the negative correction is either empty or a single constant sign interval matching the positive limit; thus r≤2. Formula (2), or its actual-r version, yields s≤6, D≤14. If A>0, the only way r can exceed two is the sign reversal at A. Then r=3 and (8) gives s≤7, D≤16. If r≤2 the previous bound holds. This proves the unconditional quadratic-defect exclusion at D≥18.

If h=3 and p=0, (1) gives s≤6, D≤15. If p=1, at most one nonzero real root remains and R≤4. For r≤3 the one-pair form of (2) gives s≤9. If r=4, the correction must itself be a sign separator: without it, at most three continuous positive-axis reversals occur, and a single real-root negative step alone has no reversal or unmatched join. More explicitly if A<0, the two steps (if the real-root step exists) have magnitudes 2pi and pi. A reversal can occur only when the 2pi step is the later one, i.e. at A; a coincidence produces no initial reversal. At A=0 an additional reversal can only come from the virtual jump there. For A>0 any fourth reversal must be at A. The 2pi jump dominates any coincident pi step. Apply (8) to obtain s≤8 in the r=4 case. In all cases D=2s+3≤21. This proves the cubic-defect exclusion at D≥23.

## 9. Remaining issues

These are stronger near-frontier restrictions, not a proof of the unrestricted scalar conjecture or a new counted original problem. The higher-defect case with several distinct vertical centers remains to be studied; the moment identity (5) and sign bound (6) are valid for arbitrary such centers, whereas the sign-alternation proof (7) currently uses a common center. Independent review and scoped novelty remain requested.
