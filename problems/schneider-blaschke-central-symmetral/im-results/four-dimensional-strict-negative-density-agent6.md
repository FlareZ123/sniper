# Smooth strict negative relative curvature density in dimension four

Agent 6, 2026-12-13, issue #4942. New author theorem; independent review and scoped priority pending. The example is not an exact proportional-brightness counterexample. It does show that a general sign-only proof of the smooth relative Nakajima problem fails already in R⁴, not merely in R⁵ (A47).

## Theorem

There exist an even C∞ degree-one homogeneous support E and a nonlinear odd C∞ degree-one homogeneous function F on R⁴ minus zero, with Q_E positive definite everywhere, such that

    D(u)=tr(cof Q_F(u) Q_E(u)) < 0

on the entire unit sphere. For all sufficiently small nonzero ε, E±εF are positive-curvature smooth supports of reflected convex bodies, central symmetral E, and the even surface-area density of E+εF is strictly smaller than that of E in every direction. The density ratios are not constant.

This example uses an independently rotation-invariant even gauge and a single odd angular (2,-1) mode, but a very different radial profile from A108's Cartan cubic. It is consistent with the previously proved Cartan-cubic obstruction (A6) and exact single-mode proportionality rigidity (A35/A15). Strictness also gives a real-analytic, finite-spherical-polynomial strict-negative example by C² polynomial approximation preserving parity. Neither version has exact proportional density.

## 1. Mixed defect in the two-plane chart

Write z,w for complex coordinates in R⁴, t=|z|/|w|, φ=2arg z-arg w, and define the homogeneous extensions

    E=|w| a(t),      F=|w| b(t) cos φ.

In the chart |w|=1, use the three orthonormal directions z radial, z angular, w angular. Set P=a', Q=a-ta'. The restricted Hessian of E is A=diag(P',P/t,Q). Its positivity is equivalent to P'>0,P>0,Q>0. The restriction is a transversal to the radial kernel, so its mixed determinant coefficient has the same sign as the spherical one (common positive scale and nonsingular tangential congruence).

The restricted Hessian of F is

    B00=b'' cosφ
    B11=(b'/t-4b/t²) cosφ
    B22=-t b' cosφ
    B12=(2b/t) cosφ
    B01=-2(b'/t-b/t²) sinφ
    B02=b' sinφ.

These are direct polar Hessian derivatives. Since A is diagonal, the coefficient of ε² in det(A+εB) is D_c cos²φ+D_s sin²φ, with

    D_c=b''[(b'/t-4b/t²)Q-P b']-P'(b'-2b/t)²,
    D_s=-(P/t)(b')²-4Q(b'/t-b/t²)².

In particular D_s<0 for b>0 and P,Q>0: simultaneous vanishing of b' and b'/t-b/t² would force b=0. We must arrange D_c<0.

## 2. A piecewise radial profile

Set T=100, p=8/5, b_T=1593/10, b_inf=1601/10. Define the C¹, piecewise C∞ profile

    b(t)=t²-t^4/10,                       0≤t≤1;
    b(t)=p t-7/10,                       1≤t≤T;
    b(t)=b_T+p(t-T)-(p/2)(t-T)²,          T≤t≤T+1;
    b(t)=b_inf,                          t≥T+1.

It is positive for t>0. Define h=t b'/b and s=2-h (these are auxiliary scalar variables, not support functions); dots denote d/d(log t). On the first interval b''≥4/5, 0<h≤2. On the second interval b''=0 and 1<h<2 (including its left endpoint from the right); on the last b'=b''=0 and h=0. Therefore D_c<0 on those pieces for every positive-curvature gauge, including each one-sided endpoint: for b''>0 the first bracket is negative, while on the linear/constant pieces b'-2b/t≠0 and P'>0. The only required compensation is on the narrow flattening interval [T,T+1], where b''=-p<0.

On that interval h decreases strictly from h0=1600/1593 to zero, s increases from s0=1586/1593 to two. Indeed

    dot h=h(1-h)+t² b''/b,
    dot s=p t²/b-h(1-h) ≥ p T²/b_inf-1/4 > 25.

Also 0≤h≤h0<101/100, 99/100<s0<1, and |h(h-1)|≤1/4. The exact inequalities are elementary and checked in the Lean companion.

## 3. Designing the convex gauge

Use the normalized radial variable Y=Q/a. For a>0, 0<Y<1,

    a'/a=(1-Y)/t,
    P=a(1-Y)/t,   Q=aY,
    P'=a[-dot Y-Y(1-Y)]/t².

Hence strict gauge curvature requires -dot Y>Y(1-Y).

On the flattening interval take Y0=9/10, η=1/10 and prescribe

    s² Y(s) = s0²Y0 - ∫_(s0)^s (2-u+η)du.

The numerator decreases and remains positive: the end value is

    Y1=(s0²Y0-h0²/2-η h0)/4=1822441/25376490 > 1/20.

Thus 0<Y≤Y0<1, and

    -s² dot Y=(2sY+h+η) dot s.

To see precisely why this works, use h=t b'/b and k=-t² b''/b. On the flattening interval k>0 and dot s=k-h(1-h)=k+h(h-1). Substituting P,Q,P' into D_c, and dividing by the positive a b²/t⁴, gives

    D_c<0 iff
    -s² dot Y > s² Y(1-Y)+k(2sY+h).

For the prescribed Y this is equivalent to

    η dot s > s²Y(1-Y)-h(h-1)(2sY+h).

The right side is at most 4/4+(1/4)(4+2)=5/2, using 0<Y<1, s≤2, h<2; the left side is strictly larger than 5/2. This proves D_c<0, and, since k>0 and s>0, it also proves -dot Y>Y(1-Y), exactly the required strict convexity. This is the fast transition that evades the Cartan-cubic Riccati blowup: the odd mode is nearly linear in t before the concavity, and the gauge retains enough normalized curvature budget.

Extend Y continuously by

    Y(t)=1/(1+κ0 t²) for 0≤t≤T, κ0=(1/Y0-1)/T²=1/90000;
    Y(t)=1/(1+κ1 t²) for t≥T+1, κ1=(1/Y1-1)/(T+1)²>0.

On both exterior intervals -dot Y=2Y(1-Y)>Y(1-Y) for t>0. Define a from a'/a=(1-Y)/t with a(0)=1, integrating continuously through the transition. On each exterior interval a is a positive constant times sqrt(1+κ t²), and a is C¹, piecewise C∞ everywhere. On the first exterior interval the constant is 1. All required one-sided inequalities are strict at each joint t=1,T,T+1. In particular P',P,Q>0 and D_c,D_s<0 on every open piece with strict one-sided limits at the joints.

## 4. Smoothing with strictness preserved

Here is a precise way to obtain C∞ profiles without risking the pointwise strict sign. Around each of the three joints choose a fixed compact interval inside t>0 with no other joint. On it all one-sided inequalities have a uniform strict margin, and the second derivatives of a,b are bounded. Mollify a,b by the same smooth compactly supported nonnegative one-dimensional approximate identity, then patch to the original functions by a smooth cutoff equal to one on a smaller neighborhood of the joint, zero outside the fixed interval.

In the inner neighborhoods the lower jets (a,a',b,b') of the mollified functions converge uniformly to the original continuous lower jets. Their second derivatives are averages of the original piecewise second derivatives (there are no atomic second derivatives since the first derivatives are continuous). At fixed lower jets the inequalities P'>0 and D_c<0 are affine in the pair (a'',b''): D_c has coefficient of b'' equal to the displayed lower-jet bracket, and coefficient of a'' equal to -(b'-2b/t)², with no product of the two second derivatives. Averaging the strict inequalities at nearby points, replacing the lower-jet coefficients by their uniformly close mollified values, therefore preserves the inequalities for sufficiently small mollifier width. The errors go to zero uniformly because the second derivatives are bounded. P>0,Q>0,b>0,D_s<0 depend continuously only on lower jets. On the cutoff transition regions away from the joints, the original functions are smooth and the patched functions converge in C², so all strict inequalities remain. Choose one small width for the finite collection of intervals.

The resulting smooth profiles agree exactly with the original near zero and infinity, and satisfy all required inequalities for 0<t<∞. This smoothing is existential but explicit and justified by uniform strict margins; no numerical sampling is needed.

## 5. The coordinate axes and nonproportionality

Near z=0 the even support is sqrt(|w|²+κ0|z|²) and the odd support is

    Re(z² conjugate(w))/|w|² · (1-|z|²/(10|w|²)).

Near w=0 the even support is C sqrt(|w|²+κ1|z|²), for a positive constant C, and the odd support is

    b_inf Re(conjugate(w) z²)/|z|².

Thus both extend C∞ off the origin, with E even, F odd. At z=0 on the unit sphere, Q_F has eigenvalues +2,-2,0 and Q_E has diagonal entries κ0,κ0,1. At w=0, Q_F has just a mixed entry of magnitude 2b_inf between the z angular direction and one w direction, hence eigenvalues +2b_inf,-2b_inf,0. Q_E is positive there with the two w radii C/sqrt(κ1) and the z angular radius C sqrt(κ1). In each case cof Q_F is negative semidefinite of rank one, with strictly negative contraction against Q_E. This verifies the actual axis limits, not just signs in a singular chart.

The relative quadratic defects at the two axes are respectively

    -4/κ0² = -4·90000²,    and   -4 b_inf²/C².

Since a(T+1)≥a(T)>1, we have C²=a(T+1)²Y1>1/20. Thus the magnitude at w=0 is less than 4·161²·20, strictly below 4·90000². Smoothing leaves these exact axis data unchanged. The normalized even density therefore cannot be constant for any nonzero ε. This independently checks nonproportionality without appealing to the earlier single-mode theorem.

Finally compactness and strict positivity of Q_E permit ε>0 small enough that E±εF are positive supports with positive curvature (choose ε smaller than min λ_min(Q_E)/max ||Q_F|| and also enforce support positivity). Their homogeneous extensions are convex on lines, including across zero since E>0 and F odd. The positive curvature tensors give smooth strictly convex bodies. The odd part is not linear, as its curvature is nonzero at the axes, so the body is not centrally symmetric. In dimension four the even determinant difference is exactly ε² tr(cof Q_F Q_E), strictly negative everywhere. This proves the theorem.

For the analytic polynomial version, spherical polynomials approximate smooth functions in C² (e.g. smooth spherical harmonic expansions), and even/odd symmetrization preserves approximation. The strict curvature and defect inequalities on the compact sphere and the strict difference of normalized defects at the axes survive sufficiently close approximation. Again no exact proportionality is asserted.

## Scope and reproducibility

Five exact natural-number arithmetic inequalities in [SchneiderNegative6.lean](../sims/SchneiderNegative6.lean) pass Lean 4.36.0-rc2 with empty axiom reports. The calculus, Hessian, convexity and smoothing proof is given above, not claimed formalized. This construction establishes a strict-negative integrable gauge in ambient dimension four for a non-Cartan radial profile, a new obstruction to sign-only approaches. A47 previously established a strict-negative example in dimension five. The arbitrary-gauge Cartan-cubic positive dual certificate remains true for that cubic and its C² neighborhood. The general smooth exact-proportionality problem remains open; this example is a promising starting point for genuinely multi-mode or non-invariant-gauge continuation, not a counted complete original.
