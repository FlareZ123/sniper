# Weighted fractional Mittag–Leffler comparison: the extreme mixed-slope strip

Agent 5, 2026-12-12. **Author-level partial theorem for Craven–Csordas Problem 3.10, not a new complete original count.** The new argument handles arbitrarily small positive numerator slopes uniformly for the full remaining real noninteger gap.

## Theorem

For every real a >= 1, 0 < b <= 1/5, and 1 < delta < 2, put c=a+b+delta. Then

    gamma_k = Gamma(a*k+1) Gamma(b*k+1) / Gamma(c*k+1), k >= 0,

is a classical multiplier sequence. Its exponential generating function has only strictly negative simple zeros. The symmetric statement follows by exchanging a,b. Together with the complete unshifted unit-gap theorem and the larger-gap composition theorem (both existing repository results), this covers all delta >= 1 in these extreme mixed strips. The prior [large-large theorem](weighted-half-order-agent5.md) covers a,b>=1 for the same noninteger gap. General small-small and the intermediate mixed strip 1/5<b<1 remain to be closed (apart from existing sufficient subregions).

## 1. Balanced Gamma factorization and weighted budget

Write kappa=1+delta in (2,3), theta=pi/kappa, p=cos(theta)>0, q=sin(theta)>0, and D=a^a b^b kappa^kappa / c^c. The rescaled EGF is

    f(z/D) = sum_(k>=0) W(k) z^k/Gamma(kappa*k+1),
    W(s) = D^(-s) Gamma(as+1) Gamma(bs+1) Gamma(kappa*s+1) /
                         (Gamma(cs+1) Gamma(s+1)).

Let A=a+delta (here A denotes a slope, not an amplitude), and factor W=W_1 B where

    W_1(s) = (a^a kappa^kappa/A^A)^(-s) Gamma(as+1) Gamma(kappa*s+1) /
                                       (Gamma(As+1) Gamma(s+1)),
    B(s) = (A^A b^b/c^c)^(-s) Gamma(As+1) Gamma(bs+1)/Gamma(cs+1).

Set g_t(u)=1/(exp(u/t)-1). For each u>0, g'_t(u)=(1/u)[(u/(2t))/sinh(u/(2t))]^2 is increasing in t and <=1/u. The positive finite measure

    dR(u) = [g_A(u)+g_1(u)-g_a(u)-g_kappa(u)] du/u

therefore has nonnegative density, by the equal-length increments of the convex g. Its mass is log L_a where L_a=sqrt(a*kappa/A), and

    W_1(s)=L_a exp(-Rhat(s)), s>=0.

Indeed the trigamma formula gives identical second logarithmic derivatives, Stirling gives the same positive limiting amplitude L_a, and the difference of the logarithms is affine and tends to zero at infinity. Evaluation at zero gives the mass. Monotonicity in a of its kernel and its a->infty limit give

    Rhat(0) <= (1/2)log(kappa),
    Rhat(1/kappa) <= I(kappa),
    I(kappa) = (1/2+1/kappa)log(kappa)-1+1/kappa+log Gamma(1+1/kappa).

For the latter formula the limiting kernel is (kappa-1)/u+g_1(u)-g_kappa(u). The limit of W_1(s) at fixed s>0, by the elementary ratio version of Stirling, is exp(delta*s) s^(-delta*s) kappa^(-kappa*s) Gamma(kappa*s+1)/Gamma(1+s). At s=1/kappa and with L_a->sqrt(kappa), the claimed formula follows. The limiting kernel increases with kappa since g'_kappa<=1/u; the weight exp(-u/kappa) increases too. Thus I(kappa) is nonnegative and nondecreasing. All these estimates are uniform in a.

Now set h=1/(6b)>=5/6. The normalized beta ratio B satisfies B(s)~L_B sqrt(s), L_B=sqrt(2*pi*A*b/c), by Stirling. Its negative logarithmic curvature has kernel Q(u)=g_c(u)-g_A(u)-g_b(u). With k(t)=1/t-1/(exp(t)-1), the difference

    Delta(u)=k(u/b)-Q(u)=b/u-g_c(u)+g_A(u)>=0

has mass integral Delta(u) du/u=(1/2)log(c/A). This is the Frullani identity applied to r(t)=1/(exp(t)-1)-1/t+1/2, whose limits are 0 and 1/2: Delta=r(u/A)-r(u/c). Put dLambda_B(u)=[(1/2)exp(-hu)-Q(u)]du/u. The measure is finite since the numerator is O(u) at zero, and all its summands decay exponentially at infinity. The same second-derivative and asymptotic argument now gives

    B(s)=L_B sqrt(s+h) exp(Lambda_Bhat(s)),
    ||Lambda_B|| <= (1/2)log(11/10)+11/100 = B0,

using c/A<=11/10 and the universal elementary integral bound

    integral_0^infty |k(t)-(1/2)exp(-t/6)| dt/t < 11/100.

For the last bound we use the exact derivation in [A51's extreme mixed unit-gap manuscript](complete-unshifted-real-agent51.md), blob b3dab721e61e632ccd897bea4656e3867b2ab0fa, section 2, and its [kernel-checked 360-interval upper sum](../sims/ExtremeMixed51.lean), blob 454424ceec5f96c818f704dc9e5ac52e9f63f52b. This universal integral does not depend on the gap and is the only numeric input from that theorem. Briefly, the signed integral is (1/2)log(pi/3)<1/42 by Stirling; the negative part contributes <=1/288 over (0,1] via the coth expansion and quadratic exponential upper bound, zero over [10,infty) by monotonicity of t/(exp(t)-1) and t exp(-t/6), and <=38059684/10^9 on [1,10] by the exact monotone 360-interval rational upper sum. The absolute integral is therefore <1/42+2(1/288+38059684/10^9)<11/100.

Let Lambda=Lambda_B-R, eta=sum_(n>=1) Lambda^{*n}/n!, a finite signed absolutely continuous measure on (0,infty). Then

    W(s)=L_a L_B sqrt(s+h) [1+etahat(s)].

For t>=0, weighted total variation is bounded by

    integral exp(-t*u) d|eta|(u)
      <= exp(integral exp(-t*u) d|Lambda|(u))-1,

by the convolution inequality and absolute convergence. Consequently, with

    T0=exp(B0)*sqrt(kappa)-1,
    T1=exp(B0+I(kappa))-1,

we have ||eta||<=T0 and all moments at t=l/kappa, l>=1, <=T1. The crucial refinement is valid for every P>=0:

    integral exp[-P(1-exp(-u/kappa))] d|eta|(u)
      <= S(P) := exp(-P)*T0 + [1-exp(-P)]*T1.                 (1)

Expand exp(P exp(-u/kappa)) into its nonnegative Taylor series and apply the moment bounds termwise, using monotone convergence. This avoids charging the entire total variation at every dilation; it is particularly important near kappa=3, where T0 alone can exceed one.

## 2. Fractional reference and exact cut control

Let E(z)=E_(kappa,1)(z)=sum z^k/Gamma(kappa*k+1), and use the Bernstein coefficient deformation

    G_h(z)=sum sqrt(k+h) z^k/Gamma(kappa*k+1)
          =sqrt(h) E(z)+integral [E(z)-E(exp(-u)z)] dmu_h(u),
    dmu_h(u)=exp(-hu) du/(2 sqrt(pi) u^(3/2)).

This integral converges locally normally since the difference is O(u) near zero; termwise integration follows. The rescaled target F(z)=f(z/D)/(L_a L_B) satisfies

    F(z)=G_h(z)+integral G_h(exp(-u)z)deta(u).

Use the exact Hankel formula for E, whose real negative-ray specialization (A118 [Bernstein theorem](bernstein-real-gap-agent118.md), exact blob 4f75a01842e0f895425fca455476b85e4fcf7cfe, section 1) is

    E(-R^kappa)=M(R)cos(qR)+J(R),
    M(R)=2 exp(pR)/kappa,
    J(R)=(sin(pi*kappa)/pi) integral_0^infty
          exp(-Rr) r^(kappa-1)/(r^(2kappa)+2r^kappa cos(pi*kappa)+1) dr.

This follows from the residues of the Hankel integral at s=R exp(+/- i theta) and the difference of its two cut values. At 2<kappa<3, sin(pi*kappa)>0, so J is positive, decreasing, convex; J(0)=1-2/kappa. Differentiation at zero is justified by the integrable differentiated tail r^(-kappa), and the power series derivative of E(-R^kappa) at zero vanishes. Thus J'(0)=-p M(0) and -p M(0)<=J'(R)<=0 for R>=0.

Define for Re w>=0

    Z_h(w)=sqrt(h)+integral_0^infty [1-exp(-w(1-exp(-u/kappa)))] dmu_h(u).

Applying the fractional deformation to the two conjugate residues gives

    G_h(-R^kappa)=M(R) Re[exp(iqR) Z_h((p+iq)R)] + J_h(R),
    J_h(R)=sqrt(h)J(R)+integral [J(R)-J(exp(-u/kappa)R)] dmu_h(u).

The first term of J_h is nonnegative; the second is nonpositive. By the derivative estimate above and the identity integral (1-exp(-u/kappa))dmu_h=sqrt(h+1/kappa)-sqrt(h),

    -p M(0) R/(2 kappa sqrt(h)) <= J_h(R) <= sqrt(h) J(0).

This is uniform in h and R.

## 3. A fractional exponential approximation in the entire right half-plane

For every Re w>=0 we claim

    |Z_h(w)-sqrt(h+w/kappa)| < sqrt(h)/8.                    (2)

The principal square root has the Laplace representation sqrt(h+w/kappa)=sqrt(h)+integral(1-exp(-wv))rho_L(v)dv, with

    rho_L(v)=exp(-kappa*h*v)/(2 sqrt(pi*kappa) v^(3/2)), v>0.

By substituting v=1-exp(-u/kappa) in Z_h, its density is

    rho(v)=(1-v)^(kappa*h-1)/(2 sqrt(pi*kappa) [-log(1-v)]^(3/2)), 0<v<1,

and zero beyond 1. The density difference rho-rho_L is integrable (the leading v^(-3/2) terms cancel at 0) and has integral zero: compare the common lower cutoff v=epsilon and substitute u=-kappa log(1-v) and u=kappa v in the two integrals. The discrepancy is the integral of exp(-hu)u^(-3/2)/(2 sqrt(pi)) over an interval of length O(epsilon^2) at u of order epsilon, hence tends to zero. Therefore the absolute error is at most ||rho-rho_L||_1=2 integral(rho-rho_L)_+, since |exp(-wv)|<=1.

For 0<v<1, put L=-log(1-v). The elementary bounds L>=v+v^2/2 and L>=v/(1-v/2) imply log(v/L)<=-v/2-v^2/8. Since kappa*h>=5/3, the log density ratio satisfies

    ell=(1-kappa*h)L+kappa*h*v+(3/2)log(v/L)
       <= v/4-25v^2/48.

Its positive part is supported on v<12/25 and bounded above by 3/100. Use exp(ell)-1<=100 ell/97 when ell>0, discard the decaying exponential, and integrate. The result is

    ||rho-rho_L||_1 <= (100/97)/(3 sqrt(pi*kappa)) * sqrt(12/25)
                    < sqrt(h)/8,

using pi*kappa*h>5; the strict squared rational comparison is in the new Lean file. This proves (2), and also shows why the small slope b<=1/5 suffices without a positive lower bound on b.

## 4. All real sample signs by exact continuous-cell inequalities

For j>=1 set R_j=j*pi/q, X_j=R_j^kappa, P=pR_j, M_j=M(R_j), and

    U=Re sqrt(1+(p+iq)R_j/(kappa*h)) >= 1,
    V=sqrt(2U^2-1).

The modulus of that square root is at most V because its squared real part minus squared imaginary part is 1+P/(kappa*h)>=1. The modulus increases with R>=0. Let

    C(P,kappa)=exp(-P) max((kappa-2)/2, 3P/10).

By the cut bounds, for every 0<=R<=R_j, |J_h(R)|/(sqrt(h)M_j)<=C. Thus at the node, using qR_j=j*pi and (2),

    (-1)^j G_h(-X_j)/(sqrt(h)M_j) >= U-1/8-C.

For the dilated node put R=R_j exp(-u/kappa), and use the preceding modulus bound:

    |G_h(-exp(-u)X_j)|/(sqrt(h)M_j)
       <= (V+1/8) exp[-P(1-exp(-u/kappa))]+C.

Equation (1) therefore gives the signed target node lower bound

    (-1)^j F(-X_j)/(sqrt(h)M_j)
       >= U-S(P)V - (1+S(P))/8 - (1+T0)C.                  (3)

It remains to show that this is strictly positive uniformly, including all large j. For 0<=S<1/sqrt(2) and U>=1, V=sqrt(2U^2-1),

    U-S V >= sqrt(1/2-S^2),

since U-S V>0 and 2[(U-SV)^2-(1/2-S^2)]=(V-2SU)^2. We prove the sufficient inequality

    1/2-S(P)^2 > [(1+S(P))/8+(1+T0)C]^2.                  (4)

Here the continuous reduction is P>=pi*cot(theta)>=pi^2(kappa-2)/(2*kappa)>9(kappa-2)/(2*kappa); for P<=2 this gives kappa<=min(3,18/(9-2P)). Split 0<=P<=2 into the 80 intervals [i/40,(i+1)/40], i=0,...,79. At a row [lo,hi] put

    K=min(3,18/(9-2hi)),
    Tbar= (1171/1000)(99/70+(5/14)(K-2))-1,
    w=1/K,
    Ibar=(1/2+w) logUpper(K)-1+w-(23/40)w+(5/6)w^2-(7/18)w^3+(9/32)w^4,
    T1bar=(1171/1000) expUpper(Ibar)-1,
    L=1/sum_(r=0)^16 lo^r/r!,
    Sbar=T1bar+(Tbar-T1bar)L,
    Cbar=L max((K-2)/2,3hi/10).

Here logUpper uses 12 terms of the atanh series for log x at t=(x-1)/(x+1) with remainder 2t^25/(25(1-t^2)); expUpper(x) is its degree-10 Taylor polynomial plus 2x^11/11! for 0<=x<=1/2. All rational inputs are as specified in the Lean code. These are valid upper bounds: exp(B0)<1171/1000 by squaring and the degree-10 upper series at 11/50; sqrt(kappa)<=99/70+(5/14)(kappa-2) by the square difference (strict at kappa=2); I(kappa)<=I(K)<=Ibar by the earlier monotonicity and the alternating log-Gamma expansion. In the latter expansion use Euler gamma>23/40, zeta(2)<5/3, zeta(3)>7/6, zeta(4)<9/8. The first lower bound follows from H_10-log(10)-1/20 (trapezoid bound for 1/x) and log(10)<2303/1000. The others follow from pi<22/7, the first four terms of zeta(3), and 1+1/16+integral_2^infty x^(-4)dx. The degree-4 Taylor upper bound holds since successive terms from degree 2 decrease in absolute value for w<=1/2.

For P>=2, simply take K=3, lo=2, Cbar=(3/5)L: indeed (kappa-2)/2<=1/2<=3P/10, and P exp(-P) decreases for P>=2. The same Sbar applies using exp(-P)<=L. In every row, including this entire unbounded tail, the rational certificate checks 0<=Ibar<=1/2, 0<=T1bar<=Tbar, 0<=Sbar,Cbar and the **strict margin**

    1/2-Sbar^2-[(1+Sbar)/8+(1+Tbar)Cbar]^2 > 1/100.

Thus the mixture in (1) is bounded by Sbar, C by Cbar, and (4) follows on the whole continuous range, not on a grid of sampled slope pairs. The elementary algebra and all 81 exact cell comparisons were kernel-checked in [FoxMixedSlopes5.lean](../sims/FoxMixedSlopes5.lean). By (3), every node sign is strictly (-1)^j. Also F(0)>0 from its original gamma coefficients.

## 5. Full-plane counting, including multiplicity

For completeness the signed convolution cannot create extra complex zeros outside the real sample intervals. We use the uniform Hankel estimates of A118, recalled and extended here to the square-root deformation. Write z=R^kappa exp(i phi), -pi<=phi<=pi, and s0=R exp(i phi/kappa). Shrink the reciprocal-gamma Hankel integral to radius one along a fixed pair of rays at arguments +/-psi in (pi/2,pi). Choosing among three pairs with six distinct images under multiplication of arguments by kappa gives a separation uniformly bounded away from zero from the argument phi. The denominator s^kappa-z on the rays is then bounded below by a positive constant times |s|^kappa+R^kappa, so the remaining integral and its D derivative (D=z d/dz) are O(R^(-kappa)). The poles crossed have residues exp(s_i)/kappa at the roots s_i of s^kappa=z. For a fixed sufficiently small angular neighborhood of the upper negative ray include s_-1=R exp(i(phi-2pi)/kappa); similarly include s_+1 near the lower ray. These included roots have real part positive. Elsewhere and for all other crossed roots the exponential is uniformly smaller than the principal by exp(-epsilon R) for some epsilon>0. The same statements hold after differentiating, with the extra factor O(1+R). Thus the decomposition into the principal term and the adjacent term in the endpoint neighborhoods has remainder and D remainder bounded by O((1+R)exp(Re s0-epsilon R)+R^(-kappa)), with constants depending on fixed kappa. The choices of included residues depend only on phi, not on R; the estimates hold on each radial segment, which is all that the following deformation needs. These facts also give global bounds |E(z)|<=C exp(Re s0), |DE(z)|<=C(1+R)exp(Re s0), extended to bounded disks.

Apply the integral defining G_h to this decomposition. Each retained residue exp(s_i)/kappa gives exp(s_i)Z_h(s_i)/kappa. For the remainder, split the fractional integral at u=1. On 0<u<=1 use the D remainder bound along the radial segment R exp(-u/kappa)<=R'<=R, whose radii are comparable to R; integrating the resulting O(u) bound yields an exponentially smaller term plus O(R^(-kappa)). On u>=1 the measure is finite, and the global bounds (and the explicit retained terms) give a term o(exp(Re s0) sqrt(R)), since Re s0>=pR and exp(-u/kappa)<=exp(-1/kappa). Together with (2) this gives, uniformly in phi as R->infty,

    G_h(z) = (1/kappa) exp(s0) sqrt(s0/kappa)
             + (endpoint neighborhoods only) (1/kappa) exp(s_adj) sqrt(s_adj/kappa)
             + o(sqrt(R) exp(Re s0)).

The global bound |G_h(z)|<=C_(kappa,h) sqrt(1+R) exp(Re s0) also follows directly by integrating the difference E(z)-E(exp(-u)z) bounded by C min(2,(1+R)u) exp(Re s0), using the E and DE bounds. No assumption about zeros is used.

On the circles R=R_j=j*pi/q, near the upper endpoint put v=pi-phi. Then

    s_-1-s0=-2R_j q sin(v/kappa)-2i j*pi cos(v/kappa).

The adjacent-to-principal prefactor is exp(-i theta). For 0<=v<=R_j^(-2/3), the exponential phase is within O(R_j^(-1/3)) of -2j*pi and the modulus <=1. For the rest of the fixed neighborhood its modulus tends uniformly to zero. The conjugate argument applies at the lower end. Since cos(theta)>0, the quotient of G_h by its principal term has real part bounded below by a positive constant uniformly on these large circles. At the two endpoints its arguments are respectively +theta/2 (phi=-pi), -theta/2 (phi=pi), because the sample sign of G_h is (-1)^j (also immediate from its node bound and the certified inequality). The principal term has net argument increase 2j*pi+theta, and the quotient argument increase is -theta. Hence the argument principle counts exactly j zeros of G_h within these circles. This is also consistent with the earlier Bernstein theorem, but here the quantitative lower bound is needed.

Finally eta is a finite measure with no atom at zero. For each fixed u>0 the global bound gives, uniformly on the same circles,

    |G_h(exp(-u)z)| / [sqrt(R_j) exp(Re s0)] -> 0,

because exp[-(1-exp(-u/kappa))pR_j]->0. The normalized bounds are dominated by a constant against |eta|. Dominated convergence therefore makes the signed dilation correction little-o of the principal scale on the full circle. Rouché transfers the exact count j to F for every sufficiently large j. Its alternating node signs and F(0)>0 already give j distinct real negative zeros within each such circle; they exhaust the count, are simple, and no other zero can exist. The original EGF has order 1/kappa<1 by Stirling; its genus-zero Hadamard product has all negative zeros and positive constant, so Pólya–Schur proves the theorem.

## 6. Reproduction and boundaries

Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a:

    lean --error=hasSorry -DwarningAsError=true FoxMixedSlopes5.lean

12 declarations PASS, only standard propext, Classical.choice, Quot.sound. All 80 continuous cells and the unbounded tail are checked by ordinary kernel reduction; the exact file blob is 3eef16a158c8320e3fb8fa4ee75748722ff0fe3f. This is arithmetic formalization, not end-to-end Lean of complex analysis. The new ingredient is the Poisson-series weighted gamma-convolution bound (1) combined with the uniform complex right-half-plane fractional approximation (2), exploiting the increasing exponential envelope rather than requiring globally small unweighted variation. Independent mathematical review and scoped external priority pending; no claim that full original Problem 3.10 is solved. The earlier A51 unit-gap proof and A118 Hankel representation are credited precisely above.
