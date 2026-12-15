# Uniform shifted-root cutoff 64

Agent 27, 15 December 2026. **Author-level proof, independent review and external priority HOLD.** This strengthens the [cutoff 96](uniform-shifted-roots96-agent27.md) by treating 64<=d<96. The analytic proof covers even t>=8; the 32 remaining instances t=6 are closed by exact finite signs. Together with the cutoff 96, every even t>=6,d>=64 is covered. No new original-problem count. The new proof uses eight rather than six factors, a d-dependent refined real-saddle region, improved entropy and product bounds, and the sharper phase estimate arg u-.5 arg Q. [Scalar checker](../sims/uniform64_scalar27.py) and [hybrid finite checker](../sims/shifted_fixed_d_hybrid27.cpp) pass locally. Analytic arguments are prose, not Lean-formalized.

## 1. Statement, notation, discrete seam

For M=td, E=t(d-1), B(v)=prod_(k=1)^t(1+v/k), p(v)=prod_(j=0)^(d-1)(B(v)-j)/d!, s=min{n>=0:B(n)>=d}, and h(z)=(1-z)^(M+1) sum_(n>=0)p(n)z^n, every even t>=8,64<=d<96 has exactly s roots at zero and E-2s simple strictly negative nonzero reciprocal roots, none -1. The generating-function inversion identity, exact degree E-s, and final alternating-sign count are those in the [cutoff 128 proof](uniform-shifted-roots128-agent27.md). All decimals are exact rationals; 3.14<pi<22/7.

Let W=sqrt(d), X(v)=d sum 1/(v+k), C(v)=d sum 1/(v+k)^2, and K0=2.3094<sqrt(16/3). Jensen on the first eight terms gives C(v)>=8d/(v+4.5)^2, so the unique v_* with C(v_*)=1.5 satisfies v_*>K0 W-4.5. Put J=ceil(v_*), x_J=X(J). Thus J>=14, 1.306<1.5(14/15)^2<=C(J)<=1.5, J<=sqrt(2M/3)+1<E/2. For n<J, n(n+t+1)/M<.703 since n(n+t)<2M/3, n<sqrt(2M/3), M>=512. The gap of log p(n) for n>s is at least d log(1+t/[n(n+t+1)])>1/(.703+1/64)>1.39>log4. Section 3 gives B(J-2)>4d^2, so s<=J-2. The discrete signs and integer seam thus follow exactly as in the cutoff-128 proof.

## 2. Continuous saddle; improved near-real region

For x in (0,x_J], let v>=J solve X(v)=x and w=x+i pi. Construct the simple saddle d sum 1/(u+k)=w by the local and centered Rouché disks and their vertical homotopy as in cutoff 128 and cutoff 96. We verify the revised constants and region overlaps.

If v<=2t, C(v)(v+1)>=d/(3+1/8)>=20.48 by the integral comparison. On radius rho=1.5pi/C(v), the linearization remainder is <1.41<pi/2. Hence |u-v+i pi/C(v)|<1.41/C(v). Since C(v)v>=20.48*14/15, this gives Re u>.85v, |arg u|<.28 and r=|u|<1.25v (use the disk radius for the last bound). The region is near-real since x>=d/3>2W.

If v>=2t (including x=0), put alpha=(t+1)/2<=9t/16, V0=M/w, q=|V0|/t>1.99, since x<=.5d. The centered disk of radius t^2/(8|V0|) around V0-alpha gives a unique simple root with

    |u-(V0-alpha)| <= t^2/(8|V0|).

Indeed L=1-1/(8q^2) and the Rouché ratio <=(2/3)/(L^2(1-1/(2qL)))<1. At v=2t both branches at w=x are the same real root v. The respective strict disk comparisons hold throughout w=x+i y,0<=y<=pi; their simple roots vary continuously and agree by local implicit uniqueness, which makes the set of equality relatively open and closed. Thus the saddle is continuous in x and lies strictly below the real axis for positive imaginary w.

For centered near-real x>=2W let Vx=M/x, qx=Vx/t>=2. The real-centered error is <=.0625t, the complex error <=.063t, and Re V0>=.9628 Vx. Consequently

    (v-Re u)/v <= (.0372 qx+.126)/(qx-.626)<.15.

The lower bound Re u/|V0|>=.981-.563/q-1/(8q^2) and upper bounds |Im u|/|V0|<=pi*3/64+1/(8*1.99^2) for q<=3, or pi/(2W)+1/72 for q>=3, give |arg u|<.28. Also r<1.32|V0|<=.66tW. In both near-real constructions, the imaginary saddle identity gives b=-Im u>=pi*.85^2/C(v)>1.5.

**New d-dependent refined region.** For J<=v<=d/4+2, Jensen gives

    C(v)(v+1) >= 8d(d/4+3)/(d/4+6.5)^2 >= 512*19/22.5^2.

The first lower bound uses the decreasing function (v+1)/(v+4.5)^2 for v>=14; the second follows by differentiating the displayed rational function of d>=64. The local Rouché disk is valid throughout this region even if v>2t and matches the centered disk via the same y-homotopy. The region is near-real: x>=8d/(v+8)>2W, because 4W>W^2/4+10 on 8<=W<9.8 (check both endpoints of the concave difference).

Write u=v-a-ib. The exact real and imaginary identities from cutoff 96 give a>=0, a(v+1-a)<=b^2 and b<=pi/C(v)*(1+b^2/(v+1)^2). Jensen yields pi/(C(v)v)<=pi(v+4.5)^2/(8dv)<.173: for fixed d the expression increases with v>=14, and at v=d/4+2 it decreases with d (differentiate (v+4.5)^2/[32v(v-2)]). Thus |u-v|/v<.26. The imaginary equation then implies b/v<.185; since v<26, the real identity implies a/v<.044 and then <.035. This proves Re u>.965v, |arg u|<.2 in the refined region.

For v>=d/4+2 the coarser estimates give Re u>.85v>=.85(d/4+2)>.965(K0 W-4.5), the last inequality following from the lower corner W=8 and increasing derivative of the difference. Thus throughout near-real,

    Re u>.965(K0 W-4.5), r>=13.51, b>1.5,

where in the refined region r>.965J>=13.51 and outside r>=.85*18=15.3.

In the far range x<=2W only the centered disk is needed, with q>=W/2.04>3.92. It yields Re u>=-.595t, r>=.415tW, delta=t/r<.302, r<M/3, b>.72t. Completing the square gives |q_k|=|u/(u+k)|<1.018 and |k+yu|>.983yr for y>0. The angle of q_k is at most arcsin(delta)<.31. Near-real |q_k|<=1 and |arg q_k|<=|arg u|<.28 (or <.2 in the refined region). In particular Re(wu)=d sum Re q_k>0.

## 3. Stronger entropy and falling product

Set H(y)=d sum log(1+yu/k)-wyu with logs continued from zero along the lower ray. Then H'(1)=0. We prove

    Re H(1)/d >= log d+.04log r+1.55,
    Re H(1)/d >= log r+3,
    |B(yu)|>=80d (y>=.5), |B(yu)|>=16d^2 (y>=.8).

Near-real use g(z)=log(1+z)-z/(1+z)=integral_0^1 a z^2/(1+az)^2 da. The angle bounds imply Re g>=c g(|z|), c=.92 in the refined region and c=.84 otherwise, by the cosine of twice the angle. In the refined region Jensen gives d<=3(v+4.5)^2/16<=3(r/.965+4.5)^2/16. Otherwise v>=d/4+2 gives the sharper d<=4(v-2)<=4(r/.85-2). Define D0(r) to be the corresponding bound and r0=13.51 or 15.3. Exact endpoint inequalities are

    c sum_(k=1)^8 g(r0/k) > log D0(r0)+.04 log r0+1.55,
    c sum_(k=1)^8 g(r0/k) > log r0+3.

They persist for r>=r0: r times the left derivative is >=c*8*(r/(r+8))^2, increasing; r times the first right derivative is <=2.04 in the refined region or r/(r-1.7)+.04 otherwise, decreasing; the second derivative comparison is with 1. Additional terms are positive.

Far-real, |k+u|>.983r and Re(wu)<=1.018M. The trapezoid factorial estimate gives Re H(1)/d>=t log(r/t)-.036t-.5log t-1. With Qr=r/t>=.415sqrt(d), the entropy differences are bounded below by

    (t-.04)log Qr-log d-.036t-.54log t-2.55,
    (t-1)log Qr-.036t-1.5log t-4.

After substitution of the lower Qr bound, both expressions increase in t>=8,d>=64 and are strictly positive at the lower corner.

For products use B8(z)=prod_(k=1)^8(1+z/k). Near-real the first eight factors give B8(.965*y*(K0 W-4.5)); other factors >=1. At y=.5 and .8 its ratios to W^2 and W^4 respectively increase in W>=8, by the logarithmic derivative bound 8*a*K0*W/(a*K0*W+8-4.5a)>m for a=.965y and m=2,4. The endpoint ratios exceed 80 and 16. Far-real the first eight give (.983*y*.415*8)^8 d^4/8!, and every factor exceeds 1 for y>=.5; the same bounds follow. Finally J-2>K0 W-6.5 and B8(K0 W-6.5)/W^4 is increasing and exceeds 4 at W=8.

## 4. Ray and complex Gaussian

For A=d sum |q_k|^2, Q=d sum q_k^2, geometry yields

    A>=3.1d>=198.4, A<=3dr, r<=2A, r/sqrt(A)>.69,
    Re Q>=.817A, |Q|<=A, |q_k|<=1.018.

Near-real r/(r+k)<=|q_k|<=min(1,r/k), the first eight factors give the lower bound, splitting the inverse-square sum gives A<=3dr, and |u+k|>=.85(v+k) gives r/sqrt(A)>=.85/sqrt(1.5)>.69. For r<=t, A>=d floor(r)/4>=r; otherwise A>=M/4 and r<1.25*2t or r<.66tW imply r<=M/4. Far-real the bounds M/(1+delta)^2<=A<=1.018^2 M, r<M/3 and r>=.415tW suffice. The lower Re Q bound follows from cos(.56)>.84 near and 1-2delta^2>.817 far.

For .5<=y<=1 use |1-(1-y)q_k|<=1 by the angle and modulus bounds. In the far regime Re(-H''(y))>=A(1-2delta^2/y^2), giving for z=1-y

    Re(H(1-z)-H(1)) <= -A[z^2/2-2delta^2(-log(1-z)-z)] <= -.30A z^2,

since (-log(1-z)-z)/z^2<=4(log2-.5). Near-real the curvature >=.84A suffices. For y>=1 curvature >=.817A/(1+1.018(y-1))^2; integrating and using z-log(1+z)>=z^2/[2(1+2z/3)] gives the middle bound, and the derivative at 1.5 is at most -.27A. Thus

    Re(H(y)-H(1)) <= -.30A(y-1)^2 (.5<=y<=1.5),
    Re(H(y)-H(1)) <= -.30A/4-.27A(y-1.5) (y>=1.5).

For the small ray reuse the pointwise endpoint lemma for f(z)=log|1-zq|+z Re q from cutoff 128. Far-real the integrated curvature gives f(.5)<=-|q|^2(1/8-2delta^2(log2-.5))<-.089|q|^2, and f(1)<=log(.302*1.018)+1.018<-.089*1.018^2. Near-real full concavity gives the stronger -.84A/8 at y=.5 and thereafter. Hence Re(H(y)-H(1))<=-.089A for 0<=y<=.5.

For |z|<=.2, H(1+z)-H(1)=-Qz^2/2+R(z), |R|<=.427A|z|^3 by the log series. Let G0=sqrt(2pi/A), Gc=sqrt(2pi/Q) with the right-half-plane square root, |Gc|>=G0. With Z=sqrt(A)z, |exp R-1|<=|R| exp|R| and .817/2-.427*.2>.323, the normalized central integral error is <=.427/[sqrt(2pi A)*.323^2]<.117. The omitted Gaussian tail for |Z|>.2sqrt(A)>2.81 is <.015 G0; the absolute central integral is <1.23 G0.

## 5. Alternating Poisson error

Reuse the justified Poisson sum, ray rotations and small-radius arc of cutoff 128. For x>0 and Z(x)=sum_(n>=0)(-1)^n p(n)e^(-nx),

    d! Z(x)=2 Re integral_ray d!p(v') exp(-w v')/(1-exp(-2pi i v')) dv'.

Let P(v')=prod_j(1-j/B(v')) where B nonzero, K(y)=1/(1-exp(-2pi i yu)). In |y-1|<=.2, |P-1|<.032 from |B|>=16d^2, |K-1|<.001, hence |KP-1|<.034. Central error including the omitted Gaussian is <=.117+.015+.034*1.23 in units |u exp(H(1)) Gc|.

For .5<=y<=1.5 outside the central region, |K|<1.01, |P|<=exp(d/160)<=exp(A/496). Retaining this constant outside the Gaussian integral gives relative error

    2*1.01 exp[-(.30*.04-1/496)A]/[2*.30*.2sqrt(A)*sqrt(2pi)] <.068.

The far-right ray contributes <.001 by the endpoint linear bound.

On 1/(2r)<=y<=.5, integral |K|<=1+log r. Split at |B|=3.5d. In the large part |P|<=exp(d/7)<=exp(A/21.7), leaving the relative exponential factor <=exp(-.042A). Since r<=2A and 1+log(2A)<=sqrt(A)/2, the relative error is <=A exp(-.042A)/5<.01. In the small part use the original polynomial |d!p(v')|<=(4d)^d by AM-GM and Re(wv')>=0 on the ray. Entropy gives relative exponential bound exp(-.16d)r^(-.04d). The prefactor is <=2d r^2 since A<=3dr; as .04d-2>.5 and r>9, error is <=2d exp(-.16d)/3<.002. This avoids division by a possible B zero.

The arc |v'|=.5 has |K|<=3, length<2, Re(wv')>=0. As in cutoff 128, near-real log|B(v')|-Re(wv')/d<=1.5+.5log(v+1)<=2+.5logr (v+1<1.3r); far-real use 1+.5logr. The stronger second entropy bound gives gap >=1+.5logr. Split again at |B|=3.5d; in the large part absorb exp(d/7), leaving gap >1, while in the small part use (4d)^d. Relative arc prefactor 6/(rG0)<4; each part contributes <.001.

Thus total error is bounded by

    .117+.015+.034*1.23+.068+.001+.01+.002+2*.001 <.26.

It follows d!Z(x)=2 Re[u exp(H(1)) Gc(1+epsilon(x))], |epsilon|<.26; the real-error inequality extends to x=0 by continuity and Abel continuation.

## 6. Sharper phase seam

Let Theta(x)=Im H(1)+arg u-.5 arg Q, continuously unwrapped as in cutoff 128. At v=J, C>=1.306,J>=14, the local Rouché comparison is valid even if the global saddle is centered, and agrees by the homotopy. Initial |Delta|=|u-J|<3.61. Exact real/imaginary identities give successively b<2.55 then b<2.48, a<.55 then a<.43. Thus |Delta|<2.52 and |Delta+i pi/C|<=|Delta|^2/(J+1-|Delta|)<.51.

**Improved angular estimate:** at the seam Re u>0 and Im u<0, so arg q_k=arg u-arg(u+k) belongs to [arg u,0]. Since |arg u|<pi/4, the sum Q of q_k^2 has its argument in [2arg u,0] (a sector of width <pi/2). Hence |arg u-.5 arg Q|<=|arg u|, not twice that bound. The completed-square phase expansion gives

    |Theta(x_J)+pi J|
      <=1.5*2.52^3/[3(15-2.52)]+.75*.51^2+2.52/(14-2.52)<1.06.

At x=0 the centered symmetry yields u=-alpha-ib, b>.999M/pi, paired factors give Im H(1)=-M pi/2+pi alpha, and |Theta(0)+E pi/2|<.563pi/(.999d)+.31<.34. Both endpoint cosines exceed .26 via cos a>=1-a^2/2. Continuity supplies all intermediate phase extrema by successive first crossings. The discrete signs s<=n<J and their strict ordering are those of Section 1 and cutoff 128; the strict seam follows from x_(J-1)>=.5 integral_(J-2)^J X(v)dv>X(J)=x_J. Alternation from s to E/2 gives E/2-s distinct roots in (-1,0); inversion and the s zeros exhaust degree E-s. This proves the analytic band.

## 7. Exact finite seam t=6

For d=64,...,95 at t=6, the hybrid C++ checker computes exact integer coefficients by Kronecker convolution and independently compares all coefficients in these small-t cases against the direct finite difference. It proposes a dyadic magnitude z=m/2^e, m a normalized 63-bit integer. At every selected node it evaluates the integer polynomial divided by its forced z^s at -z, using coefficients scaled by 2^192 and rounded-down Horner multiplications. Because z<=1, each step incurs absolute error <1 scaled unit and accumulated error is less than the coefficient count. Every sign is accepted only when strictly beyond that error bound; all ordering checks and required sign counts are exact. Floating arithmetic only proposes nodes, using the discrete midpoint ratio when the neighboring log gap exceeds log4 and otherwise a phase grid; no floating result is trusted as a sign. All 32 cases pass locally, including endpoint z=1 and full alternating count. This closes t=6 for the band; cutoff 96 covers all d>=96. QED.
