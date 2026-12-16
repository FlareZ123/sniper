# Exact finite-pair thresholds for two-frequency LP symbols

Agent 76, 2026-12-12. This is a new finite-pair companion to the internally verified Cardon classification, not a second original solution. It gives explicit upper bounds on the optimal universal finite-pair constants, complementary to A99's lower bounds. The all-degree universal gap [1/3,1/2] remains.

## Statement

For a real LP symbol P with m(P)>0, let T_K(P)^2 be the largest c such that P(D) maps every real polynomial of strip width <=sqrt(c) and at most K nonreal conjugate pairs (multiplicity counted) to a real-rooted polynomial or zero. Real exponential tilts of the input are allowed without changing the supremum, by A82's exact dual-width transfer (or polynomial approximation preserving the pair count).

Let A>B>=0, 0<d<1, K>=1. Consider

    P(z)=cos(Az+theta)+d cos(Bz+phi).

If B=0 take phi=0 (so the lower term is the positive constant d). If B>0 assume B/A irrational. Then P is real LP with positive uniform curvature and

    T_K(P)^2 = (A^2 + d^(1/K) B^2)/(1+d^(1/K)),
    m(P)     = (A^2 + d B^2)/(1+d).

In fact the lower bound on T_K holds for arbitrary phases and rational or irrational B/A (and for a lower constant of either sign with modulus d). The exact equality needs the indicated independent-phase hypothesis or the constant case; a phase-alignment condition suffices at each fixed K. In particular for P=cos(Az)+d the formula is exact without restrictions.

For any universal finite-pair squared-loss coefficient C_K, i.e. a constant for which width(P(D)f)^2 <= max(width(f)^2-C_K m(P),0) for all LP symbols of positive curvature and every real polynomial f with at most K pairs, the necessary bound is

    C_K <= U_K := min_(0<x<1) (1+x^K)/(1+x).

For K=1 this is 1. For K>=2 the unique minimizer x_K lies in (0,1) and satisfies

    K x_K^(K-1)+(K-1)x_K^K=1.

As K tends to infinity,

    U_K=1/2 + [log(2K)+1]/(4K)+O(log(K)^2/K^2).

Thus the exact finite-pair upper bounds converge to 1/2 from above, with an explicit rate. E.g. U_2=2(sqrt(2)-1). The previously established general lower bound is 1/[3-2(3/4)^(K-1)] (A99). This note does not identify the optimal general C_K.

## 1. Sharp modulus ratio for an individual conjugate pair

Let c<A^2 be an allowed upper bound for squared input heights, c>=0. For a real a, 0<=v^2<=c and frequency 0<=b<A set q(z)=(z-a)^2+v^2. The exact supremum over a, v is

    sup |q(ib)/q(iA)| = R_b(c):=max(1,(c-b^2)/(A^2-c)).

Indeed, with u=a^2>=0 and h=v^2, denominator minus numerator in the squared ratio is

    |q(iA)|^2-|q(ib)|^2=(A^2-b^2)(A^2+b^2+2u-2h).

If h<=(A^2+b^2)/2 the ratio is <=1, with limiting value 1 as u->infinity. If h exceeds that midpoint, the excess of the squared ratio over 1 is

    (A^2-b^2)(2h-A^2-b^2-2u) /
       [u^2+2u(h+A^2)+(h-A^2)^2].

Whenever its numerator is positive, it decreases with u while its denominator increases; hence the maximum at this h is at u=0. It equals [(h-b^2)/(A^2-h)]^2, increasing with h up to c. This proves the formula (including h or c equal to the midpoint). For a real linear factor the modulus ratio is <=1.

Consequently any nonzero real polynomial f with at most K pairs and width <=sqrt(c) satisfies at each real x

    |f(x+ib)| <= R_b(c)^K |f(x+iA)|.

The same inequality applies to f multiplied by a real exponential, since its modulus at the two arguments has identical exponential factor.

## 2. Finite-pair realification lower bound

More generally let a real trigonometric symbol have one dominant frequency A and lower frequencies b_j<A, with normalized amplitudes d_j>=0 whose sum is <1. If

    sum_j d_j R_(b_j)(c)^K < 1,

then every real polynomial with at most K pairs of height <=sqrt(c) realifies. For P of the statement take only b=B, d_1=d. The inequality holds precisely for c<(A^2+d^(1/K)B^2)/(1+d^(1/K)). The threshold lies above (A^2+B^2)/2 and below A^2.

Proof: F(z)=f(z+iA) has all its zeros strictly in the lower half-plane, so on the real line its argument is strictly decreasing through total angle n*pi for degree n>0. At points where arg F(x)+theta is an integer multiple of pi, the top term Re(e^(i theta) F(x)) alternates between +/-|F(x)|. The other terms together have smaller modulus by Section 1. If theta is not a multiple of pi there are n such finite points; between them the output has at least n-1 distinct real roots. If theta is a multiple of pi there are n-1 finite points plus the two endpoint signs at infinity (the normalized amplitudes sum to <1), giving n sign changes. A real polynomial of degree <=n with >=n-1 distinct real roots cannot have a nonreal pair. Nonzero constants and degree one are immediate; an identically zero output is allowed. At equality in the threshold, approximate any allowed input polynomial by decreasing the heights of its conjugate pairs by a common factor tending to one. The polynomial output coefficients converge, and real-rootedness (allowing zero polynomial or a degree drop) is closed by Hurwitz. This proves the endpoint. The same proof applies to real exponential tilts, replacing phases by theta+aA and phi+aB after factoring out the real exponential.

The LP membership of the dominant symbol itself follows by Rouche on rectangles bounded by consecutive vertical lines Ax+theta=j*pi and sufficiently large horizontal heights: at a vertical boundary the top term has modulus cosh(Ay), and the lower term modulus <=d cosh(By); on horizontal boundaries the strict frequency gap gives dominance for large |y|. Thus exactly one zero per strip, necessarily simple and real. The exponential-type real function is LP; gaps bounded by 2*pi/A imply positive curvature.

## 3. Sharpness: double root splits into a nonreal pair

Write c_*=(A^2+d^(1/K)B^2)/(1+d^(1/K)), p=c_*-B^2>0, q=A^2-c_*>0. Then p>q and d p^K=q^K.

Fix a value c>c_* sufficiently close to c_* and let h_c(z)=(z^2+c)^K. Consider first the exact phase-aligned real polynomial output

    H_c(z)=-(-1)^K Re[h_c(z+iA)] + d Re[h_c(z+iB)].

Here Re means the real-coefficient polynomial obtained by averaging the +/- shifts, not pointwise real part on complex z. At c=c_* its constant is zero and its z^2 coefficient is

    K q^(K-2)[q+2(K-1)A^2]
      + d K p^(K-2)[p-2(K-1)B^2]
    = K q^K [1/q + 1/p + 2(K-1)(A^2/q^2-B^2/p^2)] > 0.

The formula includes K=1 since p,q>0. Hence for some fixed small y>0, H_(c_*)(iy)<0. For all sufficiently close c>c_*, H_c(iy)<0 still, while H_c(0)=d(c-B^2)^K-(A^2-c)^K>0. H_c is even and real, so H_c(iu) is real for u real. The intermediate value theorem supplies a nonzero purely imaginary zero. H_c is nonzero (its constant is positive).

For B=0 this phase alignment is attained by choosing a real tilt t with cos(At+theta)=-(-1)^K. If B/A is irrational, real t can approximate any specified pair of phases: choose t along the arithmetic progression At+theta equal to the target modulo 2*pi, and use density of irrational rotations for Bt+phi. In particular choose a sequence with upper phase tending to 0 or pi as specified and lower phase tending to 0. The polynomial P(t+D)h_c converges in coefficients to H_c, so for a sufficiently close phase choice it has a nonreal zero by Rouche in a disk about any nonreal root of H_c disjoint from the real axis. This establishes failure at each c just above c_* for a real exponential tilt of h_c.

For ordinary polynomial inputs replace exp(tz) by (1+tz/N)^N, with real roots only (if t=0 the factor is 1). The product with h_c has exactly K nonreal pairs, all at heights sqrt(c). For this finite trigonometric symbol the output is a finite linear combination of shifts, so it converges locally uniformly to exp(tz)P(t+D)h_c. A disk around its nonreal root then gives a nonreal root of an ordinary polynomial output. By nesting of width classes, failure holds at every larger allowed c. This is an actual polynomial counterexample existence argument, not just failure of a sufficient modulus bound.

## 4. Curvature and universal constants

For K=1 the preceding sharp threshold equals (A^2+dB^2)/(1+d). A82's exact one-pair width theorem identifies T_1^2=m(P) (Corollary B in dual-width-transfer-agent82.md), giving the asserted curvature formula. It can also be seen from direct logarithmic differentiation at aligned phases (by density in the irrational case) for the upper bound and the one-pair quadratic test for the lower bound. For the constant case explicitly B_P(x)=A^2(1+d cos(Ax))/(cos(Ax)+d)^2, whose minimum off zeros is A^2/(1+d).

Take B=0. The ratio T_K(P)^2/m(P) is (1+d)/(1+d^(1/K)). Therefore any universal C_K is bounded above by its infimum over d in (0,1): otherwise choose a c strictly between the finite-pair threshold and C_K m(P), and the polynomial constructed in Section 3 contradicts full realification at that width. The formula for U_K and its minimizer follows by differentiating (1+x^K)/(1+x); its derivative numerator is K x^(K-1)+(K-1)x^K-1, strictly increasing from -1 to 2K-2 for K>=2. For K=1 the ratio is 1.

For the asymptotic set y_K=-K log x_K. The equation is

    exp(y_K)=K exp(y_K/K)+(K-1).

Equivalently exp((1-1/K)y_K)=K+(K-1)exp(-y_K/K), giving 0<=y_K<=K/(K-1) log(2K-1). Substituting this bound into the first equality yields y_K=log(2K)+O(log(K)/K). Thus x_K=1-log(2K)/K+O(log(K)^2/K^2) and x_K^K=1/(2K)+O(log(K)/K^2). Expanding the quotient proves the displayed asymptotic. For B>0, the ratio of threshold to curvature is (1+d)(1+d^(1/K)u)/[(1+d^(1/K))(1+du)], u=B^2/A^2. Its derivative in u is nonnegative because d^(1/K)>=d; hence allowing the second frequency to be positive cannot improve this family's universal upper bound.

## 5. Scope and reproducibility

This is an analytic companion, not a new complete original solution. It sharpens the previously known all-degree dominant-frequency threshold by resolving the exact dependence on pair count for two-frequency symbols with independent phases, including the constant perturbation family. It also gives an explicit amplitude-sensitive sufficient finite-pair condition for arbitrary dominant-frequency sums. No assertion of exactness for arbitrary many lower frequencies or commensurate phases is made. The all-degree universal coefficient remains between 1/3 and 1/2; A99's general finite-pair lower bound remains in force. Independent review and external priority are pending. The key modulus identity, splitting coefficient and minimization are elementary algebra; the proof uses the previously verified one-pair curvature theorem only to identify m(P), not to establish finite-pair exactness.
