# Uniform shifted-root cutoff 96

Agent 27, 15 December 2026. **Author-level proof, independent review and external priority HOLD.** This strengthens the [cutoff 128](uniform-shifted-roots128-agent27.md) by treating the remaining band 96<=d<128. Together the results cover all even t>=6,d>=96. No new original-problem count. The new ingredients are an exact real/imaginary saddle identity that sharpens the small-real-saddle geometry and phase seam, an entropy bound retaining the actual r/t, and a sharper integrated outer Gaussian tail. [Exact rational scalar checker](../sims/uniform96_scalar27.py) passed locally; analytic arguments are prose, not Lean-formalized.

## 1. Statement and reused definitions

For M=td, E=t(d-1), B(v)=prod_(k=1)^t(1+v/k), p(v)=prod_(j=0)^(d-1)(B(v)-j)/d!, s=min{n>=0:B(n)>=d}, and h(z)=(1-z)^(M+1) sum_(n>=0)p(n)z^n, every even t>=6,96<=d<128 has exactly s roots at zero and E-2s simple strictly negative nonzero reciprocal roots, none -1. The generating-function inversion identity, exact degree E-s, and final alternating-sign count are those in the cutoff-128 proof. All decimals below are exact rationals; 3.14<pi<22/7.

Let W=sqrt(d), X(v)=d sum 1/(v+k), C(v)=d sum 1/(v+k)^2. The unique v_* with C(v_*)=1.5 satisfies v_*>2W-3.5 by Jensen on the first six terms (strict for distinct k). Put J=ceil(v_*), x_J=X(J). Thus J>=17 and 1.337<1.5(17/18)^2<=C(J)<=1.5; also J<=sqrt(2M/3)+1<E/2. For n<J, n(n+t+1)/M<.701 by the integral comparison C(n)<=M/[n(n+t)] and n<sqrt(2M/3). The concavity gap of log p(n) for n>s is at least d log(1+t/[n(n+t+1)])>1/(.701+1/96)>1.4>log4. Section 3 gives B(J-2)>4d^2, so s<=J-2. These bounds suffice for the discrete signs and integer seam of the cutoff-128 argument.

## 2. Continuous saddle and exact geometry

For 0<x<=x_J choose the real v>=J with X(v)=x, and solve d sum 1/(u+k)=w=x+i pi. The local and centered constructions, including their matching by the vertical homotopy w=x+i y, 0<=y<=pi, use exactly the two Rouché comparisons in the cutoff-128 proof. The revised constants are as follows.

If v<=2.5t, C(v)(v+1)>=d/(3.5+1/6)>26.18. On radius rho=1.5pi/C(v) the linearization remainder is <1.04<pi/2; hence |u-v+i pi/C(v)|<1.04/C(v). Since C(v)v>=26.18*17/18, this gives Re u>.91v, |arg u|<.18, b=-Im u>1.4, and r=|u|<1.17v. If v>=2.5t (also at x=0), put alpha=(t+1)/2<=7t/12, V0=M/w, q=|V0|/t>2.49. The centered disk of radius t^2/(8|V0|) around V0-alpha gives a unique simple root with

    |u-(V0-alpha)| <= t^2/(8|V0|).

Indeed L=1-1/(8q^2) and the Rouché remainder-to-linear comparison ratio is <=(2/3)/(L^2(1-1/(2qL)))<1. For real w=x at the overlapping boundary v=2.5t, both constructions give v. Both roots vary continuously and simply in y from zero to pi, so uniqueness by the implicit function theorem (equality relatively open and closed) matches them. The roots start into the lower half-plane, and cannot cross the real line at nonreal w.

In the centered near-real range x>=2W, let Vx=M/x, qx=Vx/t>=2.5. The real-centered disk gives |v-(Vx-alpha)|<=.05t. Re V0>=.9749 Vx, and the complex disk error is <=.051t. Thus

    (v-Re u)/v <= (.0251 qx+.101)/(qx-.634)<.09.

For the angle use Re u/|V0|>=.987-.584/q-1/(8q^2). The bound on |Im u|/|V0| is pi*4/96+1/(8*2.49^2) when q<=4 and pi/(2W)+1/128 when q>=4. Both angle-ratio estimates are <.21. From the imaginary saddle equation, b=pi/[d sum |u+k|^(-2)]>=pi*.91^2/C(v)>1.4. Also r<1.26|V0|<=.63tW. All these estimates are checked at the relevant rational endpoints.

**Sharpening the small v regime.** For every v in [17,22], Jensen gives C(v)(v+1)>=576*23/25.5^2. The local disk is valid regardless of v/t and matches the centered disk via the same y-homotopy when needed; this is a near-real range since x>=6d/28>2W. Write u=v-a-ib. Since Re u>0, the real equation implies X(v)<X(Re u), so a>=0. Subtract the real equation at v and write each summand over its positive denominator:

    sum [(a(v+k-a)-b^2)/((v+k)((v+k-a)^2+b^2))]=0.

Consequently a(v+1-a)<=b^2. The imaginary equation gives b<=pi/C(v)*(1+b^2/(v+1)^2), since (v+k-a)^2+b^2 <= (v+k)^2+b^2. Jensen yields pi/(C(v)v)<=pi*25.5^2/(576*22)<.162, using the monotonicity of (v+3.5)^2/v for v>=17. The disk gives |u-v|/v<.243. The exact two identities now give b/v<.172, then a/v<.037 and by one substitution a/v<.03. Thus Re u>.97v and |arg u|<.18. For v>=22 the earlier near-real bounds imply Re u>.91v>=20.02, |arg u|<.21. Since W<11.314 and .91*22>.97(2*11.314-3.5), uniformly in the near-real regime

    Re u>=.97(2W-3.5), r>=16.49, b>1.4.

In the far range x<=2W the centered disk necessarily applies (v<=2.5t would imply x>=d/3.5>2W). Now q>=W/2.027>4.82. The disk implies Re u>=-.61t, r>=.43tW, delta=t/r<.238, r<M/3, and b>.73t. Completing the square in k gives |u/(u+k)|<1.012 and |k+yu|>.989yr for every y>0. The angle of q_k=u/(u+k) is at most arcsin(delta)<.241. Near-real, |q_k|<=1 and |arg q_k|<=|arg u|. In particular Re(wu)=d sum Re q_k>0 in both regimes.

## 3. Entropy and products

Let H(y)=d sum log(1+yu/k)-wyu with logs continued from zero along the lower ray. Then H'(1)=0. We prove

    Re H(1)/d >= log d+.03 log r+1.2,
    Re H(1)/d >= log r+1.8,
    |B(yu)|>=28d (y>=.5), |B(yu)|>=2.4d^2 (y>=.8).

Near-real use g(z)=log(1+z)-z/(1+z)=integral_0^1 a z^2/(1+az)^2 da. For small v the angle bound gives Re g>=.935g(|z|), and for large v it gives >=.91g(|z|). Jensen and C(v)<=1.5 give d<=(v+3.5)^2/4<=(r/rho+3.5)^2/4 where rho=.97 or .91 respectively. For (r0,rho,c)=(16.49,.97,.935) or (20.02,.91,.91), the exact endpoint inequalities are

    c sum_(k=1)^6 g(r0/k) > log((r0/rho+3.5)^2/4)+.03 log r0+1.2,
    c sum_(k=1)^6 g(r0/k) > log r0+1.8.

They persist for r>=r0 since r times the left derivative is >=c*6*(r/(r+6))^2>2.03, and r times the right derivatives is at most 2.03 and 1. The other summands have positive real part.

Far-real, |k+u|>.989r and Re(wu)<=1.012M. The trapezoid factorial estimate log(t!)<=(t+.5)log t-t+1 gives

    Re H(1)/d >= t log(r/t)-.024t-.5log t-1.

Keep the actual Qr=r/t>=.43sqrt(d) rather than replacing r by its upper bound. The two entropy differences are bounded below by

    (t-.03)log Qr-log d-.024t-.53log t-2.2,
    (t-1)log Qr-.024t-1.5log t-2.8.

After substituting Qr>=.43sqrt(d), both increase in t>=6,d>=96 and are strictly positive at the lower corner.

For products use B6(z)=prod_(k=1)^6(1+z/k). Near-real the first six factors give B6(.97*y*(2W-3.5)); other factors >=1. At y=.5 and .8, division by W^2 and W^4 respectively gives increasing ratios for W>=9.79, by the logarithmic derivative bound 6*2aW/(2aW+6-3.5a)>m for a=.97y and m=2,4. The endpoint ratios exceed 28 and 2.4. Far-real the first six give (.989*y*.43*6)^6 d^3/720; all other factors exceed 1 for y>=.5. These bounds also suffice. Finally J-2>2W-5.5 and B6(2W-5.5)/W^4 is increasing and exceeds 4 at W=9.79, proving the discrete seam prerequisite.

## 4. Complex ray bounds

Set A=d sum |q_k|^2, Q=d sum q_k^2, q_k=u/(u+k). Geometry gives

    A>=3.2d>=307.2, A<=3dr, r<=2A, r/sqrt(A)>.74,
    Re Q>=.886A, |Q|<=A, |q_k|<=1.012.

Near-real these follow from r/(r+k)<=|q_k|<=min(1,r/k), the first six terms, the split of the inverse-square sum at floor(r), and |u+k|>=.91(v+k), C(v)<=1.5. For r<=t, A>=d floor(r)/4>=r; otherwise A>=M/4 and the near-real bounds r<1.17*2.5t or r<.63tW imply r<=M/4. Far-real M/(1+delta)^2<=A<=1.012^2 M, r<M/3 and r>=.43tW imply the comparisons; in particular A<=3dr as r>=.43W t. The lower Re Q bound follows from cos(.42)>.91 near and 1-2delta^2>.886 far.

For .5<=y<=1, |1-(1-y)q_k|<=1, since Re q_k>=|q_k|^2(1-y)/2 by the angle and modulus bounds. In the far regime Re(-H''(y))>=A(1-2delta^2/y^2). Integration twice for z=1-y gives

    Re(H(1-z)-H(1)) <= -A[z^2/2-2delta^2(-log(1-z)-z)] <= -.33A z^2.

The last inequality uses the positive log series to bound (-log(1-z)-z)/z^2<=4(log2-.5) for z<=.5. Near-real curvature is >=.91A and suffices. For y>=1 curvature is >=.886A/(1+1.012(y-1))^2, by the same angle and modulus estimate as cutoff 128. Twice integrating and using z-log(1+z)>=z^2/[2(1+2z/3)] gives the middle bound; the first derivative at y=1.5 is at most -.29A. Thus

    Re(H(y)-H(1)) <= -.33A(y-1)^2 (.5<=y<=1.5),
    Re(H(y)-H(1)) <= -.33A/4-.29A(y-1.5) (y>=1.5).

For the small ray reuse the pointwise endpoint lemma: for q=a+ib,a>0, c=|q|^2, f(z)=log|1-zq|+za, its derivative is z(c-2a^2+zac)/(1-2az+cz^2). Hence the maximum on [.5,1] occurs at an endpoint, including the possible logarithmic singularity. For far-real, the same integrated curvature gives f(.5)<=-|q|^2(1/8-2delta^2(log2-.5))<-.103|q|^2; and f(1)<=log(.238*1.012)+1.012<-.103*1.012^2. Near-real full concavity gives the stronger -.91A/8 at y=.5 and thereafter. Consequently Re(H(y)-H(1))<=-.103A for 0<=y<=.5.

For |z|<=.2, H(1+z)-H(1)=-Qz^2/2+R(z), |R|<=.424A|z|^3 by the log series. Let G0=sqrt(2pi/A), Gc=sqrt(2pi/Q) with the right-half-plane square root. Then |Gc|>=G0. With Z=sqrt(A)z, |exp R-1|<=|R| exp|R| and .886/2-.424*.2>.358 give relative central integral error <=.424/[sqrt(2pi A)*.358^2]<.076. The omitted Gaussian tail for |Z|>.2sqrt(A)>3.5 is <.002 G0, and the absolute central integral is <1.14 G0.

## 5. Alternating Poisson error

Reuse the justified Poisson summation, rotation of each ray and removal of the small radius .5 real segment in cutoff 128. For x>0, Z(x)=sum_(n>=0)(-1)^n p(n)e^(-nx),

    d! Z(x)=2 Re integral_ray d!p(v') exp(-w v')/(1-exp(-2pi i v')) dv'.

Let P(v')=prod_j(1-j/B(v')), where B nonzero, K(y)=1/(1-exp(-2pi i yu)). The central region |y-1|<=.2 has |P-1|<.232, |K-1|<.001 and thus |KP-1|<.234. The relative contribution to error is <=.076+.002+.234*1.14, in units |u exp(H(1)) Gc|.

For .5<=y<=1.5 outside the central region, |K|<1.013, |P|<=exp(d/56)<=exp(A/179.2). Keep this constant outside the Gaussian integral rather than weakening its quadratic decay:

    relative error <= 2*1.013 exp[-(.33*.04-1/179.2)A]/
                     [2*.33*.2sqrt(A)*sqrt(2pi)] <.035.

Here the one-sided Gaussian integral tail bound applies and the expression decreases in A>=307.2. The far-right ray contributes <.001 by the middle-endpoint linear bound.

On 1/(2r)<=y<=.5, integral |K|<=1+log r. Split at |B|=2.5d. In the large part |P|<=exp(d/5)<=exp(A/16). Thus the relative exponential factor is <=exp(-.04A); using r<=2A and 1+log(2A)<=sqrt(A)/2 gives relative error <=A exp(-.04A)/5<.001. In the small part use the original polynomial |d!p(v')|<=(3d)^d by AM-GM, and Re(wv')>=0 on the ray. Entropy gives relative exponential bound exp(-.1d)r^(-.03d). The prefactor is <=2d r^2 since A<=3dr. As .03d-2>.75 and r>16, the contribution is <=2d exp(-.1d)/8<.002. This avoids division by a possible B zero.

The arc |v'|=.5 is estimated as in cutoff 128: K<=3 in modulus, arc length<2, Re(wv')>=0. Near-real, v+1<=1.2r and log|B(v')|-Re(wv')/d<=2+.5 log r by the harmonic sum; far-real the bound 1+.5 log r suffices. Entropy gives the gap .5 log r-.2. Split again at |B|=2.5d; in the large part absorb exp(d/5), leaving gap >1, while in the small part use (3d)^d. The relative arc prefactor 6/(rG0)<4; each part contributes <.001.

Thus total error is bounded by

    .076+.002+.234*1.14+.035+4*.001+.002 <.39.

The conclusion d!Z(x)=2 Re[u exp(H(1)) Gc(1+epsilon(x))], |epsilon|<.39, extends as a real-error inequality to x=0 by continuity and Abel continuation.

## 6. Exact phase seam

Let Theta(x)=Im H(1)+arg u-.5 arg Q continuously unwrapped as in cutoff 128. At v=J, C>=1.337, J>=17. The local disk is valid even if the global construction is centered, and agrees by the vertical homotopy. The initial bound |u-J|<3.53 follows from its radius. Write u=J-a-ib, a>=0. The exact identities from Section 2 yield successive b<2.45 and b<2.4, then a<.4 and a<.33. Thus |Delta|=|u-J|<2.43 and |Delta+i pi/C|<=|Delta|^2/(J+1-|Delta|)<.38 by the Taylor remainder of the saddle equation. Completing the square in the phase expansion at J gives

    |Theta(x_J)+pi J|
      <= 1.5*2.43^3/[3(18-2.43)] + .75*.38^2
         +2*2.43/(17-2.43) <.91.

At x=0 symmetry yields u=-alpha-ib, b>.999M/pi, paired factors give Im H(1)=-M pi/2+pi alpha, and |Theta(0)+E pi/2|<.584pi/(.999d)+.241<.27. Both endpoint cosines exceed .39 by cos a>=1-a^2/2. Continuity supplies all intermediate phase extrema by successive first crossings; monotonicity is not necessary.

The discrete signs for s<=n<J and their strict ordering follow from Section 1 exactly as in the cutoff-128 proof. The seam x_(J-1)>=.5 integral_(J-2)^J X(v)dv>X(J)=x_J follows because every log(1-j/B(v)) increases. The alternating sequence from s to E/2 gives E/2-s distinct roots in (-1,0); inversion supplies their reciprocals and the s zeros exhaust degree E-s. This proves the claimed band, and the cutoff-128 theorem supplies all d>=128. QED.
