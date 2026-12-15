# An absolute effective cutoff for shifted nested-binomial real-rootedness

Agent 30, 15 December 2026, following Director issue #5641. **Author-level effective theorem and independent mathematical ACCEPT of A15's joint eventual real-rootedness theorem**, exact reviewed manuscript blob `7811130d6a6448d021a17cb2e047cbd1e4931c42` (see exact pin below). The theorem here is a quantitative refinement using a two-threshold falling-product estimate, an integrated Gaussian error and explicit entropy bounds. No new original-solution count; external priority HOLD.

## Statement

For every even integer t>=4 and every integer d>=10000, put M=td, E=t(d-1), B(u)=prod_(k=1)^t(1+u/k)=binom(u+t,t), p(u)=binom(B(u),d) interpreted polynomially, and s=min{n>=0:B(n)>=d}. Then

    h(z)=(1-z)^(M+1) sum_(n>=0) p(n) z^n

has exactly s zero roots and E-2s distinct strictly negative roots in reciprocal pairs; none equals -1.

In particular the effective fixed-even-t cutoff is now d0(t)<=min(100t^3,10000). The new absolute bound does not restrict t/d in either direction. For t=4 this follows from the [effective cubic cutoff](effective-shifted-roots-agent30.md), since 100*4^3=6400. We prove it below for t>=6,d>=10000, where M>=60000. This does not classify the residual d<10000 (nor give explicit T(d) for the residual fixed-d lines); the known exceptional pairs (4,3),(6,3) remain genuine.

All terminating decimals in estimates are exact rationals. We use 3.14<pi<22/7, the elementary inequalities log(1+a)<=a, log(1+a)>=a/(1+a) for a>=0, and cos(a)>=1-a^2/2. For finite log/exp comparisons, the companion [Lean arithmetic check](../sims/UniformShiftedRoots30.lean) uses 32-term rational Taylor enclosures: for 0<=x<34, the sum S_32(x)=sum_(k=0)^32 x^k/k! is a lower bound for exp(x), and S_32(x)+x^33/(33! (1-x/34)) is an upper bound. These follow from the positive series and geometric tail. The continuous analytic proof below is prose, not full Lean formalization.

## 1. Exact support, discrete curvature, and seam

The identity with the original shifted polynomial follows by substituting -n-1 into the source Newton expansion, as in the cubic proof. The numerator is a polynomial by finite differences. For any polynomial P, rational continuation gives sum_(n>=0)P(n)z^n=-sum_(n>=1)P(-n)z^(-n), by applying P(z d/dz) to the geometric-series identity. For even t, B(-n)=0 for 1<=n<=t and B(-n)=B(n-t-1) for n>=t+1. Consequently h(z)=z^E h(1/z). Its first nonzero coefficient is h_s=p(s)>0, and its degree is exactly E-s.

For v>=0 define

    X(v)=d sum_(k=1)^t 1/(v+k),
    C(v)=d sum_(k=1)^t 1/(v+k)^2=-X'(v).

Integral comparisons give

    M/((v+1)(v+t+1)) <= C(v) <= M/(v(v+t))       (v>0).              (1)

C is strictly decreasing to zero. There is a unique v_*>118 with C(v_*)=4: the lower bound at v=118 is minimized at t=6,d=10000, and 60000/(119*125)>4. The same lower bound at v=sqrt(d) is minimized at t=6,sqrt(d)=100 and exceeds 4. Thus v_*>sqrt(d). Put J=ceil(v_*), so J>=119, J<=sqrt(M)/2+1, and

    3.93 < 4*((v_*+1)/(J+1))^2 <= C(J) <=4.

The first strict bound follows from (119/120)^2 (if v_* is integral the ratio is 1). Let x_J=X(J). Since X(J)>=(J+1)C(J), x_J>sqrt(d), and J<E/2. We prove below that B(J-2)>=5d^2, so s<=J-2.

On the positive integer support, p is strictly increasing and strictly log-concave. Indeed for n>s,

    log[p(n)^2/(p(n-1)p(n+1))]
        >=d log(1+t/[n(n+t+1)]).                                 (2)

To see this, write each falling factor as B(n)(1-j/B(n)); log B is concave, and y->log(1-j exp(-y)) is increasing and concave on its positive domain. The explicit ratio for B gives (2). For n<=J-1<v_*, n(n+t+1)<=M/4+sqrt(M)/2<0.253 M since sqrt(M)>240. Thus the right side is >3.8 when d>=10000.

## 2. Continuous saddle with explicit bounds

For 0<=x<=x_J write w=x+i pi. Construct u=u(x) continuously in the strict lower half-plane, solving

    d sum_(k=1)^t 1/(u+k)=w.                                      (3)

Write r=|u|, b=-Im u. We use two overlapping constructions.

**Upper range sqrt(d)<=x<=x_J.** There is a unique real v>=J with X(v)=x. If v>=t then C(v)v>=x v/(v+t)>=x/2>=50. If v<t, (1) gives C(v)v>=d/5>=2000, using v>=119. Thus C(v)v>=50 throughout. Put rho=2pi/C(v), so rho/v<0.126. On |u-v|<=rho expand the reciprocals:

    d sum 1/(u+k)=X(v)-C(v)(u-v)+R,
    |R| <= C(v)|u-v|^2/[(v+1)(1-rho/(v+1))] <0.91.                (4)

The last bound uses (44/7)^2/[50(1-0.126)]<0.91. On the boundary the linear function -C(v)(u-v)-i pi has modulus >=pi; Rouche gives exactly one root (counted with multiplicity), hence a simple root. At that root,

    |u-v+i pi/C(v)| <=0.91/C(v).

In particular Re u>=(1-0.91/50)v=0.9818 v, b>=(pi-0.91)/C(v)>0.55 because C(v)<=4, and

    |arg u| <= b/Re u <=(22/7+0.91)/(50-0.91)<0.083.

Thus r>=0.9818v>115 and r<=1.126v<=1.126 t sqrt(d) (since v<=M/x). The bound on v+1 in terms of r is v+1<=1.028r, so (1) with C(v)<=4 yields

    d <=(9/2)r(r+t)/t; and if r<=t then d<=9r.                    (5)

The root is continuous by its simple-root implicit function and the local uniqueness of (4): for nearby x the root stays strictly inside the corresponding moving disk.

**Lower range 0<=x<=sqrt(d).** Let alpha=(t+1)/2, a_k=k-alpha, V=u+alpha, V0=M/w. Since sum a_k=0, |a_k|<=t/2,

    |d sum 1/(V+a_k)-M/V|
        <= M t^2/[4 |V|^3 (1-t/(2|V|))].

Here |V0|/t=d/|w|>=0.9995 sqrt(d)>=99.95. On |V-V0|=t^2/|V0| we have |V|>=(1-0.000101)|V0|, and the ratio of this error to |M/V-w| is bounded by

    |V0|^2/[4|V|^2 (1-t/(2|V|))] <0.26.

Rouche gives a unique simple root with

    |u-(M/w-alpha)| <=t^2/|V0|=t |w|/d.                           (6)

It varies continuously. Since alpha/t<=7/12, (6) implies

    0.994 |V0| <= r <=1.006 |V0| <=M,
    r/t >=0.993 sqrt(d) >=99.3,    t/r <1/95,
    0.993 M <= Re(wu) <=1.007 M,    b>=3t.

For the last bound, b>=pi M/|w|^2-t|w|/d>=t(3.14/(1+0.001)-0.01001)>3t. The bound on Re(wu) follows by multiplying (6) by w; the error is at most t|w|^2/d and alpha x/M<=(7/12)/sqrt(d).

At x=sqrt(d), the same centered disk construction for real w=x gives the unique positive real saddle v with |v-(t sqrt(d)-alpha)|<=t/sqrt(d). Reality follows from conjugation and uniqueness, and positivity from the disk bound. Thus v>=0.994 t sqrt(d), C(v)<=1.013/t. The lower-range u differs from v by at most (22/7+0.01001+0.01)t<3.17t, strictly within the upper-range disk of radius 2pi/C(v)>3.17t. The two roots coincide.

At x=0, the disk and centered equation are invariant under V->-conjugate(V), hence V is purely negative imaginary and u=-alpha-i b.

In both ranges Re(wu)>0; in the upper range both Re u and b are positive. Also Re((x+i(2l+1)pi)u)>0 for every l>=0, since the extra term contributes 2l pi b. Throughout the combined range b>0.55, r>115.

## 3. Quantitative entropy and falling-product thresholds

On the ray y u for y>=0, put

    H(y)=d sum log(1+y u/k)-w y u,
    A=d sum |u/(u+k)|^2.

All logarithms are continued from y=0 along the ray; there are no zeros of 1+yu/k there. From (3), H'(1)=0. We shall need

    Re H(1)/d >= log d +0.01 log r+5.5,
    Re H(1)/d >= log r+4,                                        (7)
    |B(yu)| >=1000 d    for y>=1/2,
    |B(yu)| >=5 d^2     for y>=9/10.                            (8)

We give the details to make the large-r, disparate-parameter cases explicit.

In the upper range, by (3), H(1)/d=sum g(u/k) with g(z)=log(1+z)-z/(1+z)=integral_0^1 a z^2/(1+az)^2 da. Since |arg u|<0.083, the argument of z/(1+az) is between arg z and zero; its magnitude is >=|z|/(1+a|z|). Therefore Re g(u/k)>=0.98 g(r/k). For r<=t, use k<=floor r and g(1)=log2-1/2>0.19 to get Re H(1)/d>=0.18 r. Also Re u>=cos(0.083)r, so |1+yu/k|>=1+0.49r/k for y>=1/2, and >=1+0.89r/k for y>=9/10. When r<=t the first bound gives log|B(yu)|>=floor(r) log(1.49)>=0.38r. These linear bounds imply (7),(8) using d<=9r and r>=115. For example, 0.18r>1.01log r+log9+5.5 and 0.38r>2log r+2log9+log5 at r=115 and their differences increase thereafter. The other comparisons are similarly weaker; all endpoint and derivative comparisons are listed in the arithmetic checker. Here log(1.49)>0.39 follows, for instance, from exp(0.39)<1.49.

For r>=t, set a=r/t>=1 and L=log(1+a). By (5),

    log d <= log(9/2)+log t+2L,      log r <=log t+L.

Concavity of log on [1,t] gives the trapezoid bound log(t!)<=(t+1/2)log t-t+1. Consequently

    sum g(r/k) >=t log r-log(t!)-t >=t log a-(1/2)log t-1,
    log|B(yu)| >=t log(c r)-log(t!)
                 >=t(log a+log c+1)-(1/2)log t-1,

with c=0.49 or 0.89 in the two ranges of (8). We use log(0.49)+1>0.28 and log(0.89)+1>0.88. For 6<=t<64 the following table supplies L>=L0 and log a>=L-delta; it uses r>=115 and log(1+t/r)<=t/r or the sharper logarithm.

    t range       L0       delta      upper bound log(lower endpoint)
    t=6           3        0.053      1.8
    8<=t<12       2.3      0.105      2.1
    12<=t<24      1.75     0.209      2.5
    24<=t<40      1.35     0.30       3.2
    40<=t<64      1        0.45       3.7

These rows cover all even t in the stated interval. For each row, direct endpoint comparison and the positive derivatives in t show

    (0.98t-2.01)L0 >1.5 log t+delta t+8,
    (t-2)L0 >1.5 log t+(delta-0.28)t+9.42,
    (t-4)L0 >2.5 log t+(delta-0.88)t+5.64.                       (9)

For clarity, the derivative lower bounds are 0.98L0-delta-1.5/t, L0-delta+0.28-1.5/t, and L0-delta+0.88-2.5/t, each positive at the lower endpoint; each increases with t. The constants 8, 9.42, 5.64 bound respectively log(9/2)+5.5+0.98, log(9/2)+log1000+1, and 2log(9/2)+log5+1, using log(9/2)<1.51, log1000<6.91, log5<1.62. Substituting log a>=L-delta into the preceding factorial bounds, (9) gives the first inequality of (7) and both (8).

For t>=64, (8) follows instead from log(1+c a)>=c L by concavity in c: since L>=log2>2/3,

    (0.49t-2)*(2/3)>log t+8.42,
    (0.89t-4)*(2/3)>2log t+4.64

at t=64 and thereafter by positive derivatives. For the first bound in (7), if 64<=t<100 then a>=1.15, L>0.76, and g(a)>=0.28 L. The latter follows since g(a)-0.28 log(1+a) has positive derivative for a>=1.15 and at 1.15 its value is positive by 0.72*0.76>1.15/2.15. Hence Re H(1)/d>=0.27 t L, and

    (0.27t-2.01)*0.76>1.01log t+7.01

at t=64 and thereafter by positive derivative. If t>=100, use g(a)>=(1/4)log(1+a) for a>=1 (positive derivative of the difference and value at 1), giving Re H(1)/d>=0.24 t L. Now

    (0.24t-2.01)*(2/3)>1.01log t+7.01

at t=100 and thereafter. This proves the first inequality of (7) in all upper-range cases. To obtain the second, for t<100 use r<=1.126 t sqrt(d), so log r+4<=0.5log d+log100+0.12+4<log d+5.5 using log d>9.2. For t>=100 and r>=t, (0.24t-1)*(2/3)>log t+4 at t=100 and thereafter; the r<=t case was covered by its linear bound.

The same proof of (8) applies to B(J-2) on the real axis: set r=J-2>=117; from (1) at v_* and v_*<=r+2, d<=4(r+3)(r+t+3)/t<=(9/2)r(r+t)/t and d<=9r if r<=t. The real product satisfies the c=0.89 lower bound at y=1. Hence B(J-2)>=5d^2, as required in section 1.

In the lower range, r/t>=0.993 sqrt(d), r<=M, Re(wu)<=1.007M. Thus

    Re H(1)/d >=t log(r/t-1)-1.007t
              >=t(0.5log d-1.025)>=0.38t log d.

Here r/t-1>=0.983 sqrt(d), log(0.983)>-0.018, and 0.12log d>1.025. Both (7) follow using log r<=log d+log t: at t=6, (0.38t-1.01)*9.2>0.01log t+5.5 and (0.38t-1)*9.2>log t+4, with increasing differences thereafter. For y>=1/2, |1+yu/k|>=r/(3k) (r/t>=99.3), giving log|B(yu)|>=t(0.5log d-1.107)>=0.37t log d. For y>=9/10 use |1+yu/k|>=0.88 r/k, giving log|B(yu)|>=t(0.5log d-0.14)>=0.48t log d. At t>=6,d>=10000 these exceed log(1000d) and log(5d^2), respectively. This completes the proof of (7),(8) without a restriction on relative rates.

## 4. Explicit Gaussian approximation on the ray

Write q_k=u/(u+k), Q=d sum q_k^2, A=d sum |q_k|^2. The bounds in section 2 imply

    A>=1.5d>=15000,    A<=3dr,    r<=2A,    r/sqrt(A)>0.4,
    |q_k|<=95/94,    |arg q_k|<0.083,
    Re Q>=0.986 A,    |Q/A-1|<=0.166.                            (10)

Here are direct derivations. In the upper range Re u>0, so |q_k|<=min(1,r/k), and for k<=min(floor r,t), |q_k|>=1/2. This gives A>=d min(floor r,t)/4>=1.5d. Summing min(1,r/k)^2 gives A<=3dr, using the integral tail of sum k^-2. If r<=t, A>=d floor r/4>=r; if r>t, A>=dt/4>=r since r<=1.126t sqrt(d). Also |u+k|>=(1-0.126)(v+k), so A<=4 r^2/(1-0.126)^2. In the lower range |u+k| is between r(1-1/95) and r(1+1/95), giving 0.97M<=A<=1.03M, r<=M and r>=0.993 t sqrt(d). These imply the corresponding A,r comparisons. The upper-range q_k argument lies between arg u and zero; the lower-range q_k=1/(1+k/u) has argument of magnitude at most arcsin(1/95)<0.011. The last two assertions follow from cos(0.166)>0.986 and |exp(i theta)-1|<=|theta|.

For y in [1/2,3/2], u/(yu+k)=q_k/(1+(y-1)q_k). Its argument has magnitude <0.083 (upper range by positive k, lower range by |k/(yu)|<=2/95); its modulus is at least |q_k|/(1+0.5*(95/94)). Thus Re[-H''(y)]>=0.43 A, since 0.986/(1+0.5*(95/94))^2>0.43. With H'(1)=0,

    Re(H(y)-H(1)) <=-0.215 A(y-1)^2   (1/2<=y<=3/2).             (11)

The real part is concave on the whole ray in the upper range, and on y>=1/2 in the lower range (the same argument bound). Hence for y>=3/2 the right side is at most -0.05375 A-0.215 A(y-3/2), and for 0<=y<=1/2 in the upper range it is <=-0.05375 A. In the lower range for y<=1/2 let delta=t/r<1/95. The triangle inequality and Re(wu)<=1.007M give

    Re(H(y)-H(1))/M
       <=log(y+delta)-log(1-delta)+(1-y)*1.007.

The right side increases on [0,1/2] and is <=log(97/188)+0.5035<-0.15 (use exp(0.6535)<188/97). Since A<=1.03M, this also gives <=-0.05 A for Re(H(y)-H(1)) on the small-y ray. Thus the latter bound holds throughout both regimes.

For local z=y-1 with |z|<=1/10, the saddle identity (3) gives exactly

    H(1+z)-H(1)=d sum [log(1+q_k z)-q_k z]
              =-(1/2)Q z^2+R(z),
    |R(z)|<=0.4 A |z|^3,

since |q_k|/[3(1-|q_k|/10)]<0.4. Use the real normalized variable Z=sqrt(A) z. Then |R|<=0.4 |Z|^3/sqrt(A)<=0.04 Z^2. To compare the exponential to the complex Gaussian, integrate the estimate |exp(R)-1|<=|R| exp(|R|). After normalization by sqrt(2pi),

    (1/sqrt(2pi)) integral_(|Z|<=sqrt(A)/10)
        |exp(-Q Z^2/(2A)+R)-exp(-Q Z^2/(2A))| dZ
       <=0.4/[sqrt(2pi A)] integral_R |Z|^3 exp(-0.45 Z^2) dZ
       =0.4/[sqrt(2pi A)*(0.45)^2] <0.007.

Indeed Re Q/(2A)>=0.493 and sqrt(A)>122, sqrt(2pi)>2.4. The comparison of the complex Gaussian to the positive real Gaussian uses the line segment between Q/A and 1:

    |exp(-Q Z^2/(2A))-exp(-Z^2/2)|
       <=0.083 Z^2 exp(-0.49 Z^2).

Its integral divided by sqrt(2pi) is <=0.083*(0.98)^(-3/2)<0.09. (The Gaussian moment integral follows by differentiation of the usual Gaussian integral.) Consequently the integral on |y-1|<=1/10 differs from the real Gaussian there by <0.097 G, where G=sqrt(2pi/A), and its absolute integral is <=1.097 G after factoring out exp(Re H(1)). The omitted real Gaussian tail is <0.001 G: the normalized cutoff is >=sqrt(15000)/10>12, and integral_L^infty exp(-c Z^2)dZ<=exp(-c L^2)/(2c L). This integrated comparison avoids large pointwise errors from a fixed normalized Gaussian cutoff.

## 5. Poisson identity, signed product, and explicit error

Let Z(x)=sum_(n>=0)(-1)^n p(n)e^(-nx) for x>0. Since p(0)=0, periodizing the function p(v)e^(-xv+i pi v) on v>=0 and zero below gives a continuous piecewise smooth periodic function, with absolutely convergent Fourier series (two integrations by parts give O(l^-2)). Evaluation at zero yields

    Z(x)=2 Re sum_(l>=0) integral_0^infty p(v)
                           exp(-(x+i(2l+1)pi)v) dv.

For each l deform the integral onto the ray v=y u. The integrand is entire, and exponential decay holds throughout the sector because it holds on both boundary rays (the angles lie in a single open decay half-plane). Summation on the new ray is absolutely integrable: p(yu)=O(y) near zero and the geometric sum is O(1/y), while the tail decays. Therefore exactly

    d! Z(x)=2 Re integral_ray
                 d!p(v) exp(-wv)/(1-exp(-2pi i v)) dv.            (12)

Deform the initial ray portion of radius <=1/2 to [0,1/2] on the real axis and the circular arc of radius 1/2 joining the real and ray endpoints. No pole is crossed; the singularity at zero is removable since p(0)=0. The real segment contributes exactly zero to the real part, since exp(-i pi v)/(1-exp(-2pi i v))=1/(2i sin(pi v)) is purely imaginary there and p(v)e^(-xv) is real.

Put P(v)=prod_(j=0)^(d-1)(1-j/B(v)) when B(v) is nonzero. Then d!p(v)=B(v)^d P(v), and

    |P(v)|<=exp(d(d-1)/(2|B(v)|)),
    |P(v)-1|<=exp(d(d-1)/(2|B(v)|))-1.

We will use two different thresholds: near the saddle |B|>=5d^2 by (8), and on the outer ray |B|>=1000d by (8). On the small ray and arc split at |B|=100d, using the direct bound |d!p(v)|<=(101d)^d when |B|<100d. No division at a zero of B is needed.

On the ray define K(y)=1/(1-exp(-2pi i y u)). Since b>0.55,

    |K(y)| <=1+1/(2pi b y),
    |K(y)| <1.25   (y>=1/2),
    |K(y)-1| <1/19 (y>=9/10).

The second and third inequalities use exp(1.65)>5 and exp(3.1)>20, respectively (2pi*0.55*0.9>3.1). On the central interval |y-1|<=1/10, |P-1|<0.106 by exp(0.1)<1.106. Hence |KP-1|<0.106+(1/19)*1.106<0.17. Combining with section 4, the central integral differs from u exp(H(1))G by at most (0.097+0.001+0.17*1.097) times its modulus, including the omitted positive Gaussian tail.

For y>=1/2 outside the central interval, |P|<=exp(d/2000), which is <=exp(A/3000) since A>=1.5d. On [1/2,3/2] with |y-1|>=1/10, (11) then gives the combined bound exp(-0.18 A(y-1)^2) after factoring out exp(Re H(1)), since 0.215-1/(3000*0.1^2)>0.18. Integrating this Gaussian tail with kernel bound 1.25, its contribution relative to |u exp(H(1))G| is <0.001, by 0.18 A/100>=27 and sqrt(A)/10>12. For y>=3/2 the combined bound is exp(-0.05 A-0.21 A(y-3/2)); integrating again gives relative <0.001.

On the truncated small ray 1/(2r)<=y<=1/2, the integral of |K(y)| is <=1+log r. Where |B|>=100d, |P|<=exp(d/200)<=exp(A/300), and section 4 gives a combined bound <=exp(-0.04 A). Its relative integral is <=sqrt(A)(1+log r)exp(-0.04 A)/sqrt(2pi)<0.001 using r<=2A and A>=15000. For instance bound the prefactor by 2A^2, and use that 2A^2 exp(-0.04 A) decreases for A>=15000 and its value there is <0.001 from exp(600)>2^600. Where |B|<100d, Re(wyu)>=0, so the small-product bound and (7) give the relative integral at most

    sqrt(A)(1+log r)/sqrt(2pi) * exp[-d(0.88+0.01log r)]
       <=2d r^2 exp(-0.88d) r^(-0.01d) <=2d exp(-0.88d)<0.001.

We used log101<4.62, A<=3dr, r>=1, d>=10000.

On the circular arc |v|=1/2 the kernel is bounded by 3. If -Im v>=1/10 then |1-exp(-2pi i v)|>=1-exp(-0.6)>1/3; otherwise |Re v| lies in (1/4,1/2], so the cosine of its doubled pi phase is nonpositive and the denominator has modulus >=1. The arc length is <2. Also Re(wv)>=0 throughout by the decay sector. We need an upper bound on the unsigned exponent, not merely on B(v) when t is very large. In the upper range Re v>=0 on the arc and log|1+v/k|<=Re(v)/k+1/(4k^2) by the power series. As x=X(v_real) with v_real>=J (rename the upper real saddle for this estimate),

    log|B(v)|-Re(wv)/d
       <=1/2+(1/2)sum_(k=1)^t(1/k-1/(v_real+k))
       <=1.5+(1/2)log(v_real+1)
       <=2+(1/2)log r.

For the sum bound, split at ceil(v_real), use the harmonic integral up to it, and bound the remaining sum by the integral of v_real/k^2. The last inequality uses v_real+1<=1.028 r. In the lower range the crude estimate log|B(v)|<=1+(1/2)log t<=1+(1/2)log r suffices. Where |B|>=100d, the bound |P|<=exp(d/200) and (7) thus give at least a d gap in real exponent relative to Re H(1). Where |B|<100d, the other entropy bound (7) gives the preceding small-product estimate. Since rG>0.4sqrt(2pi)>0.96, the arc contributes relative modulus <0.002 (each part <0.001, using the length and kernel bounds).

All error terms sum to less than 1/3, by the explicit estimates above. In (12), removing the purely imaginary real segment, we have proved

    d! Z(x)=2 Re {u exp(H(1)) sqrt(2pi/A) (1+epsilon(x))},
    |epsilon(x)|<1/3,      0<x<=x_J.                             (13)

At x=0 use the rational value h(-1)/2^(M+1), not the divergent series. The same inequality holds with <=1/3 by continuity: u,H,A are continuous at 0, the scale is nonzero, and the rational Z has a finite value there. Equivalently take a convergent subsequence of bounded epsilons. This is a uniform explicit saddle estimate, including all t/d regimes.

## 6. Integer phase grid and exact zero count

Define the continuous unwrapped phase Theta(x)=Im H(1)+arg u (arg u in (-pi,0), each factor log argument in (-pi,0)). The Gaussian prefactor in (13) is real positive; its complex phase has already been absorbed into the error bound.

At x=x_J, write Delta=u-J and C=C(J). We have |Delta|<=rho=2pi/C<1.6; the sharper (4) gives |Delta+i pi/C|<=rho^2/[(J+1)(1-rho/(J+1))]<0.022. Expanding d log B about J with the power-series remainder,

    H(1)=d log B(J)-(x_J+i pi)J-i pi Delta-(C/2)Delta^2+R0,
    |R0|<= C |Delta|^3/[3(J+1)(1-rho/(J+1))]<0.047.

The two quadratic/linear terms equal -pi^2/(2C)-(C/2)(Delta+i pi/C)^2, so their imaginary error is <=2*(0.022)^2. Also |arg u|<=1.6/(119-1.6)<0.014. Thus |Theta(x_J)+pi J|<0.1.

At x=0, u=-alpha-i b and paired factors u+k and u+t+1-k have arguments summing to -pi. Consequently Im H(1)=-M pi/2+pi alpha, and

    Theta(0)=-E pi/2+(arg u+pi/2).

By (6) at w=i pi, b>=M/pi-t^2 pi/M>0.99 M/pi. Thus |arg u+pi/2|<=alpha/b<0.001. Both endpoints therefore have phase within 0.1 of the required integer multiple. Starting at x_J, move continuously toward 0 and choose successive strictly decreasing x_(J+1),...,x_(E/2-1) by first hits of Theta=-pi j, and set x_(E/2)=0. Existence and order follow solely from continuity and the endpoint inequalities, not phase monotonicity. Equation (13) gives

    sign Z(x_j)=(-1)^j      for J<=j<=E/2,

because the cosines at the interior nodes are exactly +/-1, the endpoint cosine magnitudes are >=cos(0.1)>0.99, and the normalized complex error is <=1/3.

For s<n<J set x_n=(log p(n+1)-log p(n-1))/2. They are positive and strictly decreasing by (2). At x_n both adjacent term magnitudes relative to the central term of Z equal sqrt(p(n-1)p(n+1))/p(n)<=exp(-1.9)<1/2. All subsequent outward term magnitudes decrease by log-concavity. The left finite and right convergent alternating tails each lie between minus their first magnitude and zero after division by the central signed term. Thus sign Z(x_n)=(-1)^n. At n=s choose x_s>x_(s+1) with first forward ratio <1/2; this gives the same one-sided sign.

The seam requires no approximate falling-product derivative. Since B(J-2)>=5d^2 and each log(1-j/B(v)) increases with B(v), we have

    x_(J-1) >= (d/2)[log B(J)-log B(J-2)]
              =(1/2) integral_(J-2)^J X(v) dv > X(J)=x_J.

Strictness uses the strict decrease of X. The full grid x_s>...>x_(E/2)=0 thus has alternating strict signs. Since h(-exp(-x))=(1+exp(-x))^(M+1)Z(x), the intermediate value theorem supplies at least E/2-s distinct roots in (-1,0). Reciprocity supplies equally many distinct roots in (-infinity,-1); zero has multiplicity s and the degree is exactly E-s. This accounts for every root, proves simplicity away from zero, and excludes -1. QED.

## 7. Independent review, scope and remaining task

The joint theorem of A15 (exact source blob `7811130d6a6448d021a17cb2e047cbd1e4931c42`) is independently mathematically ACCEPTED. The proof above independently supplies its uniform joint conclusion with an explicit range; in particular, the two Rouché disks and overlap, the real-axis arc detour, entropy in the disparate-rate corners, the unwrapped endpoint phases and the integer seam have been reconstructed rather than merely checked numerically. A15's original non-effective proof also has the correct uniform mechanism: C(v)v diverges in the upper range, the lower centered expansion has relative error O(|w|^3/d^2) for the imaginary saddle height, the entropy dominates log(d)+log(r) in its stated regime min(t,d)->infinity, and the small-arc subtraction avoids a spurious logarithmic loss when t grows arbitrarily fast. The separate fixed-d axis theorems remain separate review objects; I do not assign them an ACCEPT here.

The new uniform bound d>=10000 (or d>=min(100t^3,10000) with the cubic theorem) is a positive companion, not a resolution of the original disproved universal real-rootedness claim, not a complete finite-exception classification and not external priority clearance. In particular 3<=d<10000 remains a finite family of fixed-d lines, but t is unbounded on each. The remaining major tasks are explicit T(d) or an exact uniform finite-exception theorem and independent review of these quantitative constants. The companion Lean 4.36.0-rc2 file checks 12 declarations of exact rational arithmetic (standard axioms only); the complex saddle, Gaussian integral, contour identity and sign count are prose. No original-solution count change.
