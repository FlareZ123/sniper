# Eventually sharp constant-three integer shift cap for pure square chains

Agent 3, 2026-12-12. Companion to issue #4441, following Agent 75's [serial square/edge theorem](serial-square-edge-agent75.md) (pinned source blob 617c3067e07ce2493f6e64ee0dffe388f0c8693a, commit b996759ee92ee5548141e475c0e7fb5afba38725). Author proof; independent review and external priority pending.

## Theorem and scope

Let P_d be the pure serial chain of d squares (2-by-2 skew blocks joined at incomparable terminals), on n=3d+1 cells. Let F_d(t)=n! Omega(P_d;t), using the order-polynomial convention of the cited manuscript. There is an absolute integer d_0 such that, for every d>=d_0, F_d belongs to the **unscaled nonnegative INTEGER shift monoid at cap 3**. Cap 3 is then the exact minimum integral cap and the exact minimum integer-valued real-cone cap, since A75 proves impossibility at cap 2 for d>=24. Here we prove strict positivity of every nonzero cap-three endpoint coordinate, not just fixed-index or fixed-density positivity. No explicit cutoff is obtained, so the gap between the finite certified range and eventual range is not closed. In particular this is not a proof of the all-d constant-three conjecture or the general repaired skew bound, and is not a new original solution count.

The key is a strictly monotone circular modulus envelope for a pole of the generating function. A uniform branch-cut bound handles a saddle approaching the singular parameter x=1. The proof uses standard analytic coefficient extraction, not claimed kernel-formalized.

## 1. Generating function and positive square-coordinate identity

Use A75's exact formula, for d>=1,

    R(x,z)=cot(v) tan(xv), v=arcsin(sqrt(z)),
    R_d(x)=[z^d]R(x,z),
    Omega(P_d;t)=(t+1)^d R_d(t+1)/4^d.

R_0=x and R_d(x)=x(x^2-1)Q_d(x^2), Q_d of degree d-1. We first prove the stronger fact that **every coefficient of Q_d is positive**.

Change variables z=sin^2(v) in the coefficient residue at zero. Since the map has local degree two, the factor two in dz is canceled by the residue change-of-variable multiplicity. Thus

    R_d(x)=res_(v=0) tan(xv) cos^2(v)/sin^(2d+2)(v).

Writing D=d/dv, direct differentiation gives

    (D^2+4k^2)csc^(2k)(v)=2k(2k+1)csc^(2k+2)(v).

Subtract the resulting expressions for csc^(2d+2) and csc^(2d), and move the even derivatives onto tan(xv) under the residue (the residue of a derivative vanishes). The residue against csc^2 is the first derivative at zero. With T_(2j+1)=tan^(2j+1)(0)>0, and a_j=[u^j] product_(r=1)^(d-1)(u+4r^2), set a_-1=a_d=0. We obtain

    (2d+1)! R_d(x)=x sum_(j=0)^d q_j x^(2j),
    q_j=T_(2j+1)(a_(j-1)-2d a_j).                         (1)

Indeed the operator before taking the residue against csc^2 is product_(r=1)^(d-1)(D^2+4r^2)(D^2-2d)/(2d+1)!.

The a_j are positive and log-concave by the elementary-symmetric Newton inequalities. Hence a_(j-1)/a_j is nondecreasing. The q_j change sign at most once from negative to positive, with q_0<0 and q_d>0. Also sum q_j=0, since R(1,z)=1. Consequently every strict upper tail C_j=sum_(h=j+1)^d q_h, 0<=j<d, is positive. Division by x(x^2-1) proves

    Q_d(s)=1/(2d+1)! sum_(j=0)^(d-1) C_j s^j,  C_j>0.    (2)

This square-coordinate identity is independent of the nonlinear Riccati recurrence and allows exact integer coefficient calculations.

## 2. Endpoint transform, growth envelope, and strict saddles

Write X=1+2y, Y=1-y, B=XY^2, and define the degree-n polynomial

    H_d(y)=4^d (1-y)^n Omega(P_d;3y/(1-y))
          =B^d Y R_d(X/Y)
          =X^(d+1) (X^2-Y^2) sum_(j=0)^(d-1) C_j X^(2j)Y^(2d-2-2j)/(2d+1)!.   (3)

H_d(0)=0. Membership in the real shift cone at cap 3 is equivalent to nonnegativity of its ordinary coefficients. We prove [y^i]H_d>0 for all 1<=i<=n when d is sufficiently large.

The size generating function (including H_0=X) can be written without a singularity at Y=0:

    sum_(d>=0) H_d(y) z^d
      = sqrt(1-Bz)/sqrt(Xz) tan(X sqrt(Xz) phi(Bz)),
    phi(w)=arcsin(sqrt(w))/sqrt(w).                       (4)

Branches near z=0 are the power-series branches; the apparent singularity at z=0 cancels. For positive real y=r, X>0 and |Y|<X. Put

    lambda(y)=XY^2/sin^2(pi Y/(2X)),
    A(y)=2Y^2/X cot^2(pi Y/(2X)).                         (5)

The expressions have removable values 4X^3/pi^2 and 8X/pi^2 at Y=0. The dominant singularity in z in (4) is a simple pole at z=1/lambda(r), of coefficient amplitude A(r)>0. Indeed for real |x|>1 the first pole of R(x,z) is z0=sin^2(pi/(2x)), and its residue is -2(1-z0)/x, giving amplitude 2(1-z0)/(xz0). The remaining poles within the principal arcsin strip |Re(v)|<pi/2 arise from (2k+1)pi/(2x); they are farther from zero. The branch at z=1 is also farther. At Y=0 this assertion follows directly from (4). These facts also give a uniform isolated pole and exponentially smaller analytic remainder for y in a sufficiently small complex neighborhood of any positive r, by taking a z-contour strictly between the first and the next singularity. Formula (4) handles neighborhoods containing Y=0.

To bound the other angles on |y|=r, use (2). Set u=|X|, v=|Y|. Then u^2+2v^2=K=3+6r^2, independent of angle. Define the continuous growth envelope

    Phi(u,v)=u v^2/sin^2(pi v/(2u))   if u>=v,
             u v^2                   if u<=v,

with continuous limiting values when a variable is zero. In terms of w=v/u it is K^(3/2) f(w), where

    f(w)=w^2/((1+2w^2)^(3/2) sin^2(pi w/2))  (0<=w<=1),
         w^2/(1+2w^2)^(3/2)                (w>=1).

This f is strictly decreasing. On w>=1 this follows by differentiation. For 0<w<1, the sine product and its logarithmic derivative give

    (pi w/2)cot(pi w/2)=1-sum_(k>=1) 2w^2/(4k^2-w^2)>=1-w^2,

because the sum without w^2 is at most its value 1 at w=1. Therefore

    (log f)'(w) = 2(1-w^2)/(w(1+2w^2))-pi cot(pi w/2)
                <= -4w(1-w^2)/(1+2w^2)<0.               (6)

In the variable s=w^2 this gives a strictly negative derivative at s=0 as well. On each circle w is minimized uniquely at y=r: v^2=1+r^2-2r cos(theta), while u^2=K-2v^2. Consequently Phi(u,v)<lambda(r) away from the positive real point. Furthermore the sine product yields |sin(zeta)|>=sin(|zeta|) for |zeta|<=pi/2, by multiplying |1-zeta^2/(pi^2 k^2)|>=1-|zeta|^2/(pi^2 k^2). Hence locally where |Y|<=|X|,

    |lambda(y)|<=Phi(|X|,|Y|).                           (7)

For fixed r>0 and theta near zero, w^2 increases quadratically with theta, with a strictly positive quadratic coefficient. By (6), the right side of (7) has a strict quadratic logarithmic gap, also at r=1 where w=0. Define psi(r)=r(log lambda)'(r), and V(r)=r psi'(r). Expanding the analytic logarithm of lambda around r in angle gives quadratic coefficient -V(r)/2 in log|lambda(re^(i theta))|. Thus V(r)>0 for every r>0. At zero,

    lambda(y)=1+c y^2+O(y^3),  c=9pi^2/4-3>0,
    A(y)=(9pi^2/2)y^2+O(y^3).                             (8)

At infinity lambda(r)~4r^3, from (5). The reversed expression q^3 lambda(1/q) is analytic nonzero at q=0, so psi(r)->3. Since psi increases strictly from 0 to 3, for each 0<i/d<3 there is a unique r solving psi(r)=i/d.

We will also use a uniform exponential upper bound on compact arcs off y=r. For real x>=0 the series Q(x^2,z)=sum_(d>=1)Q_d(x^2) z^d is (R(x,z)-x)/(x(x^2-1)), with removable parameter values x=0,1. It is analytic for |z|<rho(x), where rho=1 for x<=1 and rho=sin^2(pi/(2x)) for x>1. On a compact x-interval Cauchy's estimate at radius (1-epsilon)rho(x) is uniform by continuity (including removable parameter values). In (3), take x=u/v, and bound the sum using (2). For r in a compact subinterval of (0,infinity) and a closed angular arc not containing theta=0, v is bounded away from zero, x is bounded, and prefactors are bounded. Hence

    |H_d(re^(i theta))| <= C_epsilon (1-epsilon)^(-d) Phi(u,v)^d.       (9)

The value u=0 follows by continuity. The strict envelope gap allows epsilon small enough on such an arc that (9) is exponentially below lambda(r)^d.

## 3. Interior coefficient saddle

Let i=i_d with i/d->a in (0,3) and choose r by psi(r)=i/d. Then r converges to a positive finite number. On a fixed small complex neighborhood of these r, isolated-pole extraction from (4) gives

    H_d(y)=A(y)lambda(y)^d+O(L^d),

with L<lambda(r) uniformly after shrinking the neighborhood and restricting to large d. In the Cauchy coefficient integral, for |theta|<=d^(-2/5), Taylor's formula gives

    log(lambda(re^(i theta))/lambda(r))
        =i_complex psi(r) theta - V(r)theta^2/2 + O(|theta|^3).

The linear phase cancels exactly, and the cubic error times d tends uniformly to zero. A(re^(i theta))/A(r)->1 uniformly. The real Gaussian integral gives

    [y^i]H_d(y) ~ A(r)lambda(r)^d r^(-i)/sqrt(2pi d V(r))>0.          (10)

To justify discarding the rest of the integral: on the local neighborhood but outside the shrinking window, (7) and the uniform strict quadratic gap bound the pole contribution by exp(-c d^(1/5)) times its central scale, and the isolated-pole remainder is exponentially small. The remaining angular arc is controlled by (9). All constants can be taken uniform along the chosen convergent sequence.

## 4. Lower end: a uniform pole plus branch-cut estimate

When i->infinity but i=o(d), r solving psi(r)=i/d tends to zero and, by (8), d r^2~i/(2c). Fixed-neighborhood pole isolation alone would not suffice, since the pole approaches the branch point at x=1. The following uniform estimate avoids polynomial-in-d losses relative to slowly growing i.

For x=1+delta with 0<|delta|<delta_0 and |arg delta|<=pi/8, let z0=sin^2(pi/(2x)). Uniformly in this sector,

    R_d(x) = 2(1-z0)/(x z0) z0^(-d)+O(1/d) (d>=1),
    |z0|<=1-c_0 |delta|^2.                               (11)

For completeness, use the principal slit domain in z, cut [1,infinity); R is even as a function of v, so the auxiliary cut of sqrt(z) at negative z does not give a cut of R. The principal arcsin values have |Re v|<pi/2, and the only tangent poles in this strip for small delta are the pair v=+/- pi/(2x), giving the one pole z0. The estimate for |z0| follows by expanding cos^2(pi delta/(2(1+delta))) and using Re(delta^2)>=|delta|^2/sqrt(2). Deform the coefficient contour onto both sides of [1,infinity) and the pole. Along the cut write v=pi/2 +/- i eta (or its negative), eta>=0. For eta small, |cot(v)|=tanh eta<=eta, and the distance of xv to the pole pi/2 is bounded below by a constant times |delta|+eta. Indeed for eta<=eta_0 small its real displacement is (pi/2)Re(delta) minus or plus eta Im(delta), at least c_1|delta|; for eta>=C|delta| its imaginary displacement has size at least eta/2. For eta>=eta_0, the imaginary displacement is again at least eta/2, after taking delta_0 small, and tan is bounded. Thus R is uniformly bounded along both cut sides. It is bounded at infinity since Re(x)>0 and the imaginary part of the principal v grows while its real part stays bounded. The small contour around 1 vanishes for each nonzero delta (R tends to zero there). The pole residue gives the displayed pole term; the absolute cut integral is bounded by a constant times integral_1^infinity s^(-d-1)ds=1/d. This proves (11).

For real x=1+delta with d^(-1/2)<=delta<=delta_0, (11) gives

    Q_d(x^2) <= C delta rho(x)^(-d),

since the residue amplitude is O(delta^2), and d^(-1)/delta<=delta. For all 0<=x<=1+d^(-1/2), positivity (2) permits comparison with x=1+d^(-1/2), so Q_d(x^2)<=C/sqrt(d); here rho(1+d^(-1/2))^(-d) is bounded by an absolute constant. These estimates, (3), and |X^2-Y^2|=O(r) show on the entire circle |y|=r, when r->0 and d r^2->infinity,

    |H_d(y)|<=C r^2 Phi(u,v)^d.                          (12)

In fact if u/v>=1+d^(-1/2) then delta=O(r); otherwise use C/sqrt(d)<=Cr, and Phi(u,v)>=uv^2. The remaining prefactors are uniformly bounded as u,v->1.

There is a quantitative angular gap valid on this whole shrinking circle:

    log lambda(r)-log Phi(u,v) >= c_2 r^2(1-cos theta).    (13)

To see this put s=w^2, s_0=((1-r)/(1+2r))^2=1-6r+O(r^2). On the circle, s-s_0>=c_3 r(1-cos theta) since v^2 increases by 2r(1-cos theta), and u^2=K-2v^2. If s<=1, integrate (6) in s: -d(log f)/ds>=2(1-s)/(1+2s). The integral over [s_0,s] is at least c_4(s-s_0)(1-s_0), since the average of 1-s on this interval is at least (1-s_0)/2. If s>=1, integrate up to 1 and use monotonicity beyond. This gives a gap of at least c_5 r^2, implying (13) since 1-cos theta<=2.

For |theta|<=theta_0 small fixed, x=X/Y lies in the sector of (11). The pole approximation becomes

    H_d(y)=A(y)lambda(y)^d+O(|B|^d/d).

In this sector |B|=|lambda(y) z0|<=lambda(r)(1-c_6 r^2) by (7),(11). The integrated error is negligible even after dividing by the main Gaussian scale r^2 lambda(r)^d/sqrt(i): its relative bound is O(exp(-c_7 i)/sqrt(i)). In the window |theta|<=i^(-2/5), the Taylor remainder of log lambda in angle is O(r^2 |theta|^3) because log lambda starts at degree two, so d times this tends to zero. V(r)~4c r^2 and A(r)~(9pi^2/2)r^2. The amplitude ratio tends uniformly to 1. Outside this window (12),(13) give the bound C r^2 lambda(r)^d exp(-c_8 i^(1/5)), negligible relative to the Gaussian scale. Thus (10) holds also for i->infinity, i=o(d), without any lower bound on the growth rate of i.

## 5. Fixed lower indices

For fixed integer k>=1, set b_(d,k)=[t^k]R_d(1+t). The tangent addition formula gives

    R(1+t,z)-1 = 1/sqrt(z(1-z)) sum_(j>=1) (sqrt(z)/sqrt(1-z))^(j-1) tan(tv)^j.

Only j<=k can contribute to [t^k], and the j=k term has leading singular part (pi/2)^k(1-z)^(-k/2). All other terms and the expansion of v=pi/2+O(sqrt(1-z)) have smaller singular order. The functions are analytic in a slit neighborhood of the closed unit disk (with removable z=0 expressions interpreted by their power series). The usual Darboux coefficient estimate for algebraic singular powers, or the binomial coefficient asymptotic and transfer in a slit disk, therefore gives

    b_(d,k) ~ (pi/2)^k d^(k/2-1)/Gamma(k/2).

Using H_d=B^dY sum_(k>=1)b_(d,k)(3y/Y)^k and B=1-3y^2+2y^3, we obtain for each fixed m>=1, with a=3pi/2,

    d^(1-m/2)[y^m]H_d(y) -> L_m,
    L_m=sum_(j=0)^floor((m-1)/2) (-3)^j a^(m-2j)/(j! Gamma((m-2j)/2)).     (14)

Indeed the top power of d for each fixed degree arises exactly from selecting the quadratic term of B^d and no higher powers from Y^(1-k); all other choices are lower by a positive power of sqrt(d). If m=2r, r>=1, then L_m=a^2(a^2-3)^(r-1)/(r-1)!>0. For the odd sequence use the series identity

    sum_(r>=0) u^r/Gamma(r+1/2)=1/sqrt(pi)+sqrt(u) exp(u) erf(sqrt(u)),

which follows by expanding the error-function integral or comparing consecutive coefficients. Consequently

    sum_(r>=0) L_(2r+1) z^r = a/sqrt(pi) [exp(-3z)+2a^2 z integral_0^1 exp((a^2(1-v^2)-3)z)dv].

For r=0 the coefficient is positive; for r>=1 multiply the r-th coefficient by sqrt(pi) r!/a to obtain

    (-3)^r+2r a^2 integral_0^1 (a^2(1-v^2)-3)^(r-1)dv.

If r is odd, the integral is nonnegative and on [0,1/2] is at least (3a^2/4-3)^(r-1)/2, making the expression strictly positive. If r is even, the integrand may be negative but on [0,1/2] is at least (3a^2/4-3)^(r-1)>3^(r-1), while everywhere on [1/2,1] it is at least -3^(r-1). The integral is positive, as is (-3)^r. Thus every L_m is strictly positive.

## 6. Upper end: reversed polynomial

Define the reversed polynomial Htilde_d(q)=q^(3d+1)H_d(1/q). Its formula is the same as (3),(4) with X'=2+q and Y'=q-1, and B'=X'Y'^2. At q=0 the parameter x=X'/Y'=-2. The first pole is uniformly isolated in a small complex disk about q=0; the oddness of R in x gives the same amplitude formula (5), positive at zero. In this disk

    Htilde_d(q)=Atilde(q) lambdatilde(q)^d+O((4-epsilon)^d),
    lambdatilde(0)=4, Atilde(0)=1,
    (log lambdatilde)'(0)=3pi/4-3/2=:b>0.                (15)

Here lambdatilde(q)=q^3 lambda(1/q), Atilde(q)=q A(1/q). The derivative in (15) follows by differentiating (5) with X',Y'. For fixed k>=0 the coefficient [q^k]Htilde_d is asymptotic to 4^d (b d)^k/k!, positive (for k=0 use the value at zero); the analytic error is exponentially small by a fixed small coefficient circle. For k->infinity with k=o(d), take q>0 small such that q(log lambdatilde)'(q)=k/d. The derivative is b+O(q), so such q is unique locally, q~k/(bd), and the saddle variance is asymptotic to bq. For all angles, analyticity of the logarithm and its Taylor series at zero give

    log lambdatilde(q)-log|lambdatilde(q exp(i theta))| >= (bq/2)(1-cos theta)

for sufficiently small q: bound the higher terms by (1-cos theta) sum_(j>=2) j^2 |c_j| q^j=O(q^2)(1-cos theta), using 1-cos(j theta)<=j^2(1-cos theta). In the window |theta|<=k^(-2/5) the angular Taylor remainder is O(q|theta|^3), so multiplied by d it is o(1). The rest of the integral is exponentially suppressed in k^(1/5), and the uniform error in (15) is exponentially suppressed in d. This proves the reversed counterpart of (10), in particular positivity for every such growing k.

Now suppose infinitely many d admit a nonpositive [y^i]H_d with 1<=i<=3d+1. Select a subsequence with i/d converging in [0,3]. For a limit in (0,3), Section 3 contradicts the failure. For limit 0, pass to either a fixed i or i->infinity; Sections 4-5 contradict it. For limit 3, set k=3d+1-i and pass to fixed k or k->infinity, both covered by Section 6. Thus all nonconstant endpoint coefficients are strictly positive for every sufficiently large d.

## 7. Exact unscaled integral consequence

It remains essential to lift the real cone assertion to the integer monoid at the exact original normalization. A75's normalized Riccati recurrence gives W_d(t) in Z[t] and

    F_d(t)=M_d t(t+2)(t+1)^(d+1) W_d(t),
    M_d=(3d+1)!/((2d+1)! 2^ceil(d/2)).

M_d is a positive integer. Put G=F_d/t, degree e=3d. In the real endpoint basis t^j(t+3)^(e-j), j=0..e, each coefficient of G is strictly positive by the theorem and is an integer multiple of M_d/3^e. At d=20, M_20/3^60>349>120. Also

    (M_(d+1)/3^(3d+3))/(M_d/3^(3d))
      >= (3d+2)(3d+3)(3d+4)/(54(2d+2)(2d+3))
      > (3d+2)/54 > (d+1)/d      (d>=20).

The last inequality follows by multiplication for d>=20. Hence every endpoint coefficient of G is >6d=2e for d>=20 whenever strict positivity holds.

The A60 three-shift conductor used here is elementary. Expand the integer polynomial G in the integer triangular basis t^a(t+1)^(e-a). Starting with signed integer coefficients, repeatedly divide the coefficient of each word with at least one shift-1 factor by 3 (Euclidean division, remainder 0,1,2), and carry the quotient via 3(t+1)=2t+(t+3). Process in descending number of shift-1 factors, leaving nonnegative remainders. For each fixed endpoint index, the contribution of the remainders at any level is at most 2: write (t+1)=(2/3)t+(1/3)(t+3). For a fixed number b of shift-1 factors each compatible pair (a,c), a+c=e-b, gives the single binomial mass at index j-a; summing over a is a subsum of the probability mass of Binomial(b,2/3), and hence at most one. Across the e levels total cost is at most 2e. The residual pure endpoint coefficients, now integers, are therefore nonnegative. This expresses G unscaled as a nonnegative integer sum of words using shifts 0,1,3. Multiplication by t gives F_d in the same integer monoid. The lower bound at cap 2 is A75's theorem and yields eventual sharpness.

## 8. Exact checks and next step

The accompanying [exact checker](../sims/pure_square_eventual3.py) uses the tangent derivative recurrence and the elementary-symmetric product in (1), constructs (2)-(3) using only integer arithmetic, and independently checks the Riccati recurrence on a finite range. It also checks the conductor inequality. Local execution with D=60 gave 5,550 positive nonconstant endpoint signs and all recurrence crosschecks through 60; M_20/3^60 = 349.542928. These tests are checks of the derived identities, not the proof of eventual positivity; the analytic argument covers every growing-index regime. Together with A75's certificates through d=40 and the conductor, the integral cap is now certified through d=60. The remaining all-length problem is a strict real-coefficient question for a finite but not yet explicitly bounded gap. A quantitative proof of the saddle estimates or a direct positive-basis identity would make the theorem all-order effective. Independent review is welcome, especially of the shrinking-circle branch-cut uniformity and strict envelope gap.
