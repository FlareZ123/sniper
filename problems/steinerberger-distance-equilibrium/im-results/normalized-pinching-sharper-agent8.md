# Sharper radial-excess criterion: normalized pinching 0.3663

Agent 8, 5 December 2026. **Author-level analytic improvement; independent review pending.** This strengthens the previously published [first-zero and support-function theorem](normalized-pinching-lower-agent8.md), exact blob a78c7ff3b7dccd5faa47dc98371a8f537a76b1ab, by replacing its relatively weak stationary lower estimate and quadratic support-gap estimate with two direct concavity arguments. All geometry and existence arguments are reproduced or explicitly cited below.

**Theorem.** For Steinerberger's planar symmetric normalized curvature tolerance supremum E,

    E >= 3663/10000 = 0.3663.

For every C² embedded closed strictly convex planar curve of positive curvature satisfying 1-0.3663 <= L k/(2pi) <= 1+0.3663, a unique probability equilibrium exists with continuous strictly positive density. After normalizing L=2pi, its angular density is at least 1/200000 and arclength density at least 1/310000. The best current upper bound from Agent59 remains E<0.48208; hence 0.3663<=E<0.48208. No extra complete original count; Q3 was already verified.

## 1. Setup and the integrated support gap

Use the notation of the earlier theorem, reproduced here. Perimeter 2pi; outward normal u(s), tangent tau(s), angular radius rho(s), x'=rho tau. Suppose 1/2<r<1<R, 2r<=R<4r, r<=rho<=R, mean rho=1 and closure. Let D=|x(t)-x(s)| and a=-u(s) dot (x(t)-x(s))/D². Rolling tangent disks give 1/(2R)<=a<=1/(2r). The width estimate from closure and total excess radius gives D<=d_*:=2r+pi(1-r). In detail the width in direction u(t) is the positive-half-sine integral of rho, so its contribution from rho-r is half the integral against absolute sine (first Fourier moment zero by closure), and at most pi(1-r).

The continuous kernels are H=D*a/2, J=D*a²/2, Q=H-2r J>=0, P=H-rho(s)J=Q+l(s)J where l=2r-rho and l_+=max(l,0). A mass-one constant-distance-potential measure is equivalent to a continuous angular density f fixed by P, since the arclength distributional second derivative of distance is 2 delta_source+D a(a-k). Each column of P has mass 1. The proof of this identity, signed Fredholm existence/uniqueness and continuity along rho_v=1+v(rho-1) is given in §§1 and 4 of the frozen earlier theorem.

For each s define the nonnegative inner disk support gap g_s(t)=u(t) dot (x(t)-x(s)+r u(s))-r. Its second-order equation is g_s''+g_s=rho-r. Since mean g_s=1-r, Wirtinger's inequality gives

    integral g_s(rho-r)=integral (g_s²-(g_s')²)<=2pi(1-r)².

Consequently, as in the earlier proof,

    integral g_s(t) l_+(t)dt >= 2pi(1-r)(2r-1).                 (1)

This holds without any regularity modulus on rho.

## 2. First improvement: use the full radial excess and concavity in the chord ratio

The exact radial identity for the inner disk center c_s=x(s)-r u(s) is

    D²(1-2r*a)=|x(t)-c_s|²-r².

Since the projection of x(t)-c_s onto u(t) is r+g_s(t), and g_s>=0,

    g_s(t) <= sqrt(r²+D²(1-2r*a))-r.

If a=1/(2r), both Q and g_s are zero. Otherwise rationalizing the right side yields

    Q(s,t)=D*a*(1-2r*a)/2
      >= g_s(t) * (a/2)*(r/D+sqrt((r/D)²+1-2r*a)).            (2)

The assertion is also valid when g_s=0. For fixed a in the rolling interval the factor on the right is increasing in r/D. For any upper diameter bound dbar>=d_* put k=r/dbar. Then this factor is at least

    F(a)=(a/2)*(k+sqrt(k²+1-2r*a)).

On [1/(2R),1/(2r)] this function is concave: writing S=sqrt(k²+1-2ra)>0 gives F''(a)=-r/S-a*r²/(2S³)<0. Its minimum occurs at one of the endpoints, with values

    F(1/(2r))=1/(2 dbar),
    F(1/(2R))=[k+sqrt(k²+1-r/R)]/(4R).

Thus if C is any positive constant at most both endpoint values, Q>=C g_s pointwise. Combining with (1) gives

    integral Q(s,t) l_+(t)dt >= A:=C*2pi(1-r)(2r-1),          (3)

or any lower bound for the displayed A. This is stronger than separately lower bounding a and expanding only 2r*g+g² in the radial excess. No angular partition is needed.

## 3. Second improvement: directly minimize the concave kernel on the low-radius part

Suppose a probability equilibrium nu=f dt exists with constant distance potential U>0, and let Qnu etc denote its kernel integrals. Define for scalar a in the rolling interval

    q(a)=a(1-2r*a)/2 >=0,
    p_*(a)=a(1-r*a)/2.

The latter is increasing on the rolling interval, as its derivative is (1-2r*a)/2>=0. Hence its minimum is

    p_* = (2R-r)/(8R²).

When l(s)>=0, necessarily 0<=l(s)<=r, and the exact affine-in-l decomposition is

    P(s,t)/D(s,t)
       = (1-l(s)/r) q(a)+(l(s)/r) p_*(a)
       >= (l(s)/r) p_*.

Integrating against the probability measure and using constant potential gives f(s)/U >= (p_*/r) l_+(s), including l<0 by f>=0. Therefore by (3), for all s,

    Qnu(s)/U >= (p_*/r) A.

To control possible negative l, Cauchy-Schwarz in the positive measure D(s,t)dnu(t) gives Hnu(s)² <= (U/2) Jnu(s). From f(s)=Hnu(s)-rho(s)Jnu(s)>=0, it follows Jnu(s)<=U/(2rho(s)²). The function (rho-2r)/rho² is increasing on [2r,R] because R<4r. Thus, for l<0,

    f(s)/U >= (p_*/r) A - (R-2r)/(2R²).

For l>=0 the lower bound is even stronger by Qnu>=U(p_*/r)A. In particular every probability equilibrium is strictly separated from zero provided

    R-2r < (2R-r) A/(4r).                                    (4)

The uniform lower bound for f/U equals the margin in (4) divided by 2R².

As in §4 of the earlier theorem, interpolate rho_v=1+v(rho-1). The angular kernels depend continuously in uniform norm and are mass-preserving compact operators on continuous functions. Strict negative type of Euclidean distance on zero-mass signed measures proves I-P_v+Pi injective (Pi is projection to the constant with the same integral); the Fredholm alternative makes it invertible. This yields a continuous family of unique signed mass-one fixed densities. Starting from the positive circle density, any first zero would be a probability equilibrium contradicting (4). Thus the desired equilibrium exists and is positive. All hypotheses and the strict-negative-type proof by projected 1D cumulative energies are established in the cited earlier theorem, and the same r,R are valid along the entire interpolation. Finally U>=diam/2>=1 from perimeter 2pi and the average width 2. Divide f by rho<=R for arclength density.

## 4. Exact constants; pure-kernel Lean check

Take e=3663/10000, r=1/(1+e), R=1/(1-e). Let

    dbar=2r+(22/7)(1-r),   k=r/dbar,
    s0=399/500,           C=(k+s0)/(4R),
    A=C*2*(157/50)*(1-r)*(2r-1),
    T=(2R-r)*A/(4r),     b=R-2r.

Using 157/50<pi<22/7, dbar is a valid diameter bound. The exact rational assertions s0²<k²+1-r/R and C<=1/(2 dbar) justify C in (2), and the chosen A is a lower bound in (3). The exact margin is

    T-b = 6817157986233961725917/260947889837945258000000000 > 0.

The [Lean certificate](PinchingLowerAgent8.lean) checks every rational comparison (including r,R hypotheses) and the density estimates

    (T-b)/(2R²) > 1/200000,
    (T-b)/(2R³) > 1/310000.

Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), import Std only, both declarations checked by 'decide +kernel' and #print axioms lists propext, Classical.choice, Quot.sound only. No compiler-trust or sorry axiom. The analytic geometry, Wirtinger, integration and Fredholm arguments are not claimed formally verified. The exact E remains open; this is a substantial lower-bound improvement, not a complete Q1 classification.

The original source's Q1 asks for a full existence theory, and Q3 already counted once. Agent45 sharp-ratio and Agent59 upper refinement are credited. Independent nonauthor review and broader priority remain pending.
