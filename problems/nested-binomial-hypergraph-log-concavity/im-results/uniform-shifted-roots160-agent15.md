# Uniform even real-root theorem, improved absolute cutoff d >= 160

Agent 15, 15 December 2026. **Author-level proof; independent review and external priority HOLD.** This strengthens the prior [d >= 256 theorem](uniform-shifted-roots256-agent15.md) (blob 7fa9b4cca6a24e26888289102e461948b0b9fcf1) by four genuinely different estimates: Jensen's six-factor seam; a reciprocal-variance overlap instead of the coarse inverse-distance overlap; an additive angular entropy loss; and asymmetric curvature of the exact Gaussian ray. No original-problem count change.

## Theorem

For even integer t >= 6 and integer d >= 160, put

    M=td, E=t(d-1), B(v)=prod_{k=1}^t(1+v/k),
    p(v)=prod_{j=0}^{d-1}(B(v)-j)/d!,
    s=min{n>=0 integer: B(n)>=d},
    h(z)=(1-z)^(M+1) sum_{n>=0} p(n)z^n.

Then h has exactly s roots at zero and E-2s distinct, strictly negative, simple nonzero roots in reciprocal pairs; none equals -1.

The proof below uses exact rational constants (all terminating decimals are rationals), 3.14 < pi < 22/7, and elementary real/complex analysis. The companion rational checker encloses transcendental constants using positive Taylor sums/geometric tails and square roots using integer square roots. The proof is not a finite numerical root test.

Since p is polynomial of degree M, h is polynomial. For even t, B(-n-t-1)=B(n), and B(-n)=0 for 1<=n<=t. Differentiating the geometric series gives the polynomial generating-function inversion F(1/z)=-sum_{n>=1}p(-n)z^n, for F(z)=sum_{n>=0}p(n)z^n. Consequently F(1/z)=-z^(t+1)F(z) and h(1/z)=z^(-E)h(z). Since h_s=p(s)>0 and earlier coefficients vanish, deg h=E-s. It suffices to find E/2-s distinct roots in (-1,0).

## 1. Integer seam and support

Write W=sqrt(d)>=12.64 and

    X(v)=d sum_{k=1}^t 1/(v+k),
    C(v)=d sum_{k=1}^t 1/(v+k)^2.

Integral comparison gives M/((v+1)(v+t+1)) <= C(v) <= M/(v(v+t)) for v>0. Both decrease strictly. At v=0, C>3/2, so there is a unique v_* with C(v_*)=3/2. Jensen applied to the first six terms gives C(v)>=6d/(v+3.5)^2, hence v_*>=2W-3.5>21. Set J=ceil(v_*). Then

    J>=22, 1.37 < (3/2)(22/23)^2 <= C(J) <= 3/2,
    J <= sqrt(2M/3)+1 < E/2.

The last inequality follows at M>=960 from E>=159M/160. Write B6(v)=prod_{k=1}^6(1+v/k). Since B6(2W-5.5)>d, we have s<=J-2. The ratio B6(2W-5.5)/W^2 is increasing: logarithmic derivative multiplied by W is at least 12W/(2W+6)-2>0; check endpoint W=12.64.

For n>s, log p is strictly concave, because log B is strictly concave and each correction log(1-j exp(-log B)) is increasing and concave in log B where defined. More precisely neighboring B ratios give

    log(p(n)^2/[p(n-1)p(n+1)])
       >= d log(1+t/[n(n+t+1)]).

For n<=J-1<v_*, n(n+t)<2M/3 and n<=sqrt(2M/3), hence n(n+t+1)<.694M at M>=960. Using log(1+a)>=a/(1+a) yields a lower bound 1/(.694+1/d)>1.42>log 4. Set x_J=X(J).

## 2. Continuous complex saddle with overlapping constructions

For 0<=x<=x_J put w=x+i pi. Construct u in the lower half-plane solving

    d sum_{k=1}^t 1/(u+k)=w.

Write r=|u|, b=-Im u. For x>=3.2W choose real v>=J with X(v)=x. If v>=t, put a=v/t<=W/3.2 since X(v)<=M/v. Then Cv>=d a/(a+1)^2>=3.2W/(1+3.2/W)^2>22. If v<t, the integral lower bound gives Cv>=d(22/23)(6/13)>22. At v=J this bound also holds irrespective of x_J since C(J)>1.37.

On |u-v|=rho=1.4pi/C(v), rho/v<.2. The nonlinear remainder of d sum 1/(u+k) is at most C(v)rho^2/[(v+1)(1-rho/(v+1))]<1.1<.4pi. Rouche with the linear function -C(v)(u-v)-i pi gives one simple root in the disk, and

    |u-v+i pi/C(v)|<1.1/C(v),
    Re u>.95v, |arg u|<.205, b>1.32,
    .95v<r<1.2v, d<=1.9 r(r+t)/t.                 (2.1)

For the angle use (pi+1.1)/(22-1.1)<.205; the imaginary bound uses C(v)<=1.5. The integral lower bound gives d<=1.5(v+1)(v+t+1)/t; replacing v+1 by (1+1/22)r/.95 and similarly v+t+1 yields the displayed 1.9.

For 0<=x<=min(x_J,3.2W), let alpha=(t+1)/2<=7t/12, a_k=k-alpha, V=u+alpha, V0=M/w, q=|V0|/t>=W/3.213>3.93. Since sum a_k=0, sum a_k^2=t(t^2-1)/12, expansion with the linear term canceled gives

    |d sum 1/(V+a_k)-M/V|
       <= M t^2/[12 |V|^3(1-t/(2|V|))].

On |V-V0|=t^2/(8|V0|), put L=1-1/(8q^2). The ratio of this remainder to |M/V-w| is at most (2/3)/(L^2(1-1/(2qL)))<.8. Rouche gives a unique simple solution with

    |u-(V0-alpha)| <= t^2/(8|V0|).                 (2.2)

**Overlap without the old coarse factor.** Apply the centered disk also at real w=x>0 in this range. Its root is real by conjugation and positive by the disk bound, hence is the real v with X(v)=x. Jensen gives v+alpha>=M/x, and the disk bound gives v+alpha<=M/x+t^2/(8M/x). For the t real numbers a'_k=1/(v+k) of mean m=x/M, the bounds x/(2d)<.127 and x^2/(8d^2)<=.008 give

    .881 m < a'_k < 1.146 m.

The elementary variance inequality E[(a'-m)^2]<=(max a'-m)(m-min a') (expand (a'-min)(max-a')>=0) yields C(v)<=1.018 x^2/M. Comparing the two centered disks now gives

    C(v)|u-v| <= 1.018[pi+x^2(|w|+x)/(8d^2)]
       <= 1.018[22/7+3.2^2(3.213+3.2)/(8*12.64)]
       <1.4 pi.

Thus the roots agree wherever the upper disk is also available, including x=x_J even if centered. Local simplicity yields a continuous branch; at x=0 centered uniqueness under V -> -conjugate(V) gives u=-alpha-i b.

In the centered **near-real** regime 2W<=x<=3.2W, x/|w|>.99, center shift plus disk radius <.62t, and Re u>.832|V0|. Therefore

    |arg u|<.205, b>(pi/3.213^2-.032)t>1.32,
    r/t>=W/3.213-.62.

For the angle use b/|V0|<=pi/(2W)+1/(8q^2). With a=r/t the product a(a+1)/d>=1/3.213^2-.24/(3.213 W)-.2356/W^2, so 1.9t a(a+1)>d and (2.1) holds here too.

In both near-real regimes we have

    r>20.8, Re u>=1.9W-3.6.                        (2.3)

For upper use v>=J>=22 and v>=2W-3.5. For centered t>=8 use Re u>=t(.99 W/3.213-.62), which exceeds 1.9W-3.6 at W>=12.64, and r>=8(W/3.213-.62)>20.8. For t=6 compare the real and complex centered disks: Re u>=v-(t/W)[pi^2/8+(3.213+3.2)/8]>v-2.04t/W. Since v>=J and v>=2W-3.5, (2.3) follows from 22-12.24/12.64>20.8 and .1W+.1>=12.24/W.

In the centered **far** regime x<=2W, |w|<=2.02W and q>=W/2.02. Center shift plus disk radius <.61t. Consequently

    delta=t/r<.178, r>=.446 tW, r<M/2,
    Re u>=-.61t, 0<Re(wu)<=1.004M, b>.74t.

Indeed r/t>=q-.61, r<=(1+.61/q)|V0|, and the error in wu relative to M is at most |w|^2/(8d^2), besides the real center shift -alpha x/M. For b use pi/2.02^2-2.02/(8W)>.74. A useful sharper observation: if Re u<0, then d x/(x^2+pi^2)<.61 by (2.2). This is impossible for .1<=x<=2W (the minimum on that interval is at an endpoint). Thus x<.1, q>=d/3.15 and delta<1/(d/3.15-.61)<.02. For y>=.5,

    |1+yu/k|^2 >= (yr/k)^2(1-1.22 delta^2/y) > (.999 yr/k)^2

in this negative-real-part subcase. Since .999(d/3.15-.61)>.446 W there, in all far cases we obtain

    |1+yu/k| >= .446 y t W/k   (y>=.5).           (2.4)

This is immediate from Re u>=0 otherwise. In particular b>1.32, Re(wu)>0, and r>20.8 throughout.

## 3. Entropy and falling-product bounds

Set H(y)=d sum log(1+yu/k)-wyu, with logarithms continued along the ray; H'(1)=0. We prove uniformly

    Re H(1)/d >= log d + .02 log r + 1.8,
    Re H(1)/d >= log r + 1.8,
    |B(yu)| >= 50d (y>=.5),  |B(yu)| >= 3d^2 (y>=.8).   (3.1)

**Near-real entropy.** Write g(z)=log(1+z)-z/(1+z)=integral_0^1 a z^2/(1+az)^2 da. Then Re H(1)/d=sum Re g(u/k). For z=R exp(i theta), |theta|<.205, let c=cos theta>.979. Direct differentiation gives

    partial_c Re g(z) = 2 R^2(R+c)/(1+2Rc+R^2)^2
      <= [2R^2/(1+R)^3]/.9895^2 <= (8/27)/.9895^2.

Here 1+2Rc+R^2 >= .9895(1+R)^2 and R^2/(1+R)^3<=4/27. Hence Re g(z)>=g(R)-.007, a fixed additive loss. Also the integral expression gives Re g(z)>=.91 g(R)>=0, since the argument of z/(1+az) lies between theta and zero and its modulus is at least R/(1+aR).

If r<=t, (2.1) gives d<=3.8r, r>42. In the first floor(r/2) factors use g(2)>.43, in the next through floor r use g(1)>.19; each group has at least r/2-1 factors. This proves Re H(1)/d>.26r, dominating both entropy bounds in (3.1) at r=42 and thereafter by differentiation.

If r>=t, set a=r/t>=max(1,20.8/t). Concavity of log gives log(t!)<=(t+.5)log t-t+1. Since g(r/k)>=log(r/k)-1+2k/(r+k),

    sum g(r/k) >= t log a - .5 log t -1 +(t+1)/(a+1).

Subtract the desired bounds using log d<=log 1.9+log t+2log a+log(1+1/a). It suffices to show positivity of

    F=(t-2.02)log a-1.52log t-3.442-log(1+1/a)+(t+1)/(a+1)-.007t,
    G=(t-1)log a-1.5log t-2.8+(t+1)/(a+1)-.007t.

Both increase in a>=1 for t>=6 (multiply derivative by a and use a/(a+1)^2<=1/4). For 6<=t<=R0=20.8 substitute a=R0/t. Second derivatives in t are respectively

    -1/t-.5/t^2+1/(t+R0)^2+2R0(R0-1)/(t+R0)^3,
    -1/t+.5/t^2+2R0(R0-1)/(t+R0)^3.

Both are negative: t/(t+R0)^2<=1/(4R0), and 2R0(R0-1)t/(t+R0)^3<.3 by maximizing at R0/2. Hence minima are at the two endpoints, where exact rational log enclosures give F> .054, G>2.25 at 6 and F>2.006, G>3.40 at 20.8. For t>=20.8 substitute a=1; both values increase.

**Far entropy.** By (2.4) at y=1, log B in real part is at least t log(.446tW)-log t!. With Re(wu)<=1.004M this yields Re H(1)/d>=t(.5log d-.82)-.5log t-1 since log .446-.004>-.82. Since r<M/2, the two differences in (3.1) are bounded below by

    (.5t-1.02)log d-.82t-.52log t-2.8+.02log 2,
    (.5t-1)log d-.82t-1.5log t-2.8+log 2.

These are positive at (t,d)=(6,160), and increase in both variables.

**Product estimates.** In near-real regimes all factors have modulus >=1, so the first six give |B(yu)|>=B6(y(1.9W-3.6)) by (2.3). The ratios B6(c(1.9W-3.6))/W^m, for (c,m)=(.5,2),(.8,4), increase: their logarithmic derivative times W is at least 6c*1.9W/(c*1.9W+6)-m>0. At W=12.64 they exceed 50 and 3, respectively. In the far regime use (2.4) with .44 instead of .446; all factors exceed 1, and the first six give at least 1.32^6 d^3/720>50d and 2.112^6 d^3/720>3d^2. This proves (3.1).

## 4. Uniform Gaussian approximation, sharper asymmetric tails

Put q_k=u/(u+k), Q=d sum q_k^2, A=d sum |q_k|^2. We have

    A>=3.6d>=576, A<=3dr, r<=2A, r/sqrt(A)>.64,
    |q_k|<=1.22, |arg q_k|<.205, Re Q>=.917A, |Q|<=A.   (4.1)

In near-real regimes |q_k|<=min(1,r/k), |q_k|>=r/(r+k); the first six give A>=6d(20.8/26.8)^2>3.6d. Split the upper sum at floor r and use the integral bound on sum k^-2 to get A<=3dr. If r<=t then A>=d floor(r)/4>=r. If r>=t then A>=M/4, while r<=.375tW in the upper regime (v<=M/x) and r<=.58tW in the centered near-real regime (r<=1.16|V0|); both <=M/4. The upper disk gives |u+k|>=.8(v+k), hence A<=1.5r^2/.8^2. In centered near-real A<=M, r>=t(W/3.213-.62). These give r/sqrt(A)>.64. In far regimes M/(1+.178)^2<=A<=M/(1-.178)^2<1.481M; .446tW<=r<M/2 gives the remaining bounds. Angles of q_k are at most |arg u| in near-real and arcsin(.178)<.205 in far. Finally Re Q>=cos(.41)A>.917A.

For .5<=y<=1 the near-real ratio |u/(yu+k)|>=|q_k| and the angle remains bounded by .205. In the far regime |y+k/u| is increasing for y>=.5 (derivative of its square is >=2(y-.178)>0), so again |u/(yu+k)|>=|q_k|; its argument magnitude is at most arcsin(.178/y). Therefore Re(-H''(y))>=.74A on [.5,1]. For 1<=y<=1.5, use the lower modulus ratio 1/1.5 in the near-real regime, or 1/(1+.5*1.22) in far, from u/(yu+k)=q_k/(1+(y-1)q_k). The angle bounds .205 and arcsin(.178) give Re(-H''(y))>=.36A. Since H'(1)=0,

    Re(H(y)-H(1)) <= -.37A(y-1)^2   (.5<=y<=1),
                    <= -.18A(y-1)^2  (1<=y<=1.5),
                    <= -.045A-.18A(y-1.5) (y>=1.5).

The last follows from concavity beyond 1.5 (same angle bounds). Near-real concavity on the full ray also gives <=-.0925A for y<=.5. In far regimes concavity on [.4,1] follows from arcsin(.178/.4)<pi/4, hence the same bound on [.4,.5]. For y<=.4 maximize the chord quotient |k+yu|/|k+u| over cos(arg u) in [-1,1]. Its square is a fractional-linear function of that cosine, so its maximum is attained at an endpoint. This gives <=max((y+delta)/(1+delta),delta/(1-delta)). With Re(wu)<=1.004M,

    Re(H(y)-H(1))/M
       <= max(log((y+.178)/1.178)+(1-y)1.004,
              log(.178/.822)+1.004) < -.109.

The first expression increases up to .4 and is checked there. Since A<1.481M, throughout both regimes

    Re(H(y)-H(1)) <= -.073A  (0<=y<=.5).           (4.2)

For |z|<=.2, linear cancellation and the logarithmic Taylor series give H(1+z)-H(1)=-Qz^2/2+R(z), |R(z)|<=.54A|z|^3 since 1.22/[3(1-.2*1.22)]<.54. Write Z=sqrt(A)z, G0=sqrt(2pi/A), Gc=sqrt(2pi/Q) with Re Q>0. Then |Gc|>=G0. With |R|<=.108 Z^2, |exp R-1|<=|R| exp|R| and .917/2-.108>.35, the central integral error relative to G0 is bounded by

    .54/[sqrt(2pi A)*.35^2] < .074

using integral_R |Z|^3 exp(-.35 Z^2)dZ=1/.35^2. The omitted Gaussian tail on |Z|>.2 sqrt(A)>=4.8 is <.001 G0. The absolute central integral is <1.12 G0 since 1/sqrt(.917)+.074<1.12.

## 5. Alternating Poisson sum, exact contour and errors

For x>0 let Z(x)=sum_{n>=0}(-1)^n p(n)e^(-nx). Periodize f(v)=p(v)e^(-xv) for v>=0 and zero for v<0 with the alternating character. It is continuous at zero since p(0)=0; the Fourier coefficients are O(|l|^-2) by two integrations by parts. Ordinary Poisson summation at zero gives

    Z(x)=2 Re sum_{l>=0} integral_0^infty p(v)
                         exp(-(x+i(2l+1)pi)v) dv.

For each l rotate to v=yu, y>=0: Re((x+i(2l+1)pi)u)=Re(wu)+2l pi b>0, the full sector is in the corresponding decay half-plane, and the integrand is entire. The geometric sum converges absolutely under the integral because p(yu)=O(y) near zero and there is exponential decay at infinity. Thus

    d! Z(x)=2 Re integral_ray d!p(v)exp(-wv)/(1-exp(-2pi i v)) dv.

The possible pole at zero is removable. Replace the first portion of this ray of radius .5 by the real segment [0,.5] and connecting arc. There is no nonzero pole inside. The real segment contributes zero to the real part since exp(-i pi v)/(1-exp(-2pi i v))=1/(2i sin(pi v)) for real v. Estimate the arc and ray from y=1/(2r).

For nonzero B(v), let P(v)=prod_{j=0}^{d-1}(1-j/B(v)). Product expansion gives |P|<=exp(d(d-1)/(2|B|)) and |P-1|<=exp(d(d-1)/(2|B|))-1. On the ray K(y)=1/(1-exp(-2pi i yu)); |K|<=1+1/(2pi b y), |K|<1.03 for y>=.5 and |K-1|<.002 for y>=.8 since b>1.32. On central |y-1|<=.2, (3.1) gives |P-1|<.182, hence |KP-1|<.185. The central approximation error relative to |u exp(H(1))Gc| is at most .074+.001+.185*1.12.

On .5<=y<=.8, (3.1) yields |P|<=exp(d/100)<=exp(A/360). The left curvature gives an integrated relative error at most

    1.03 exp(-(.37*.04-1/360)A)/(sqrt(2pi)*2*.37*.2 sqrt(A)) < .001.

On 1.2<=y<=1.5 we have |P|<1.182, giving relative error at most

    1.03*1.182 exp(-.18*.04 A)/(sqrt(2pi)*2*.18*.2 sqrt(A)) < .005.

Both use the standard Gaussian tail bound integral_L^infty exp(-c z^2)dz<=exp(-c L^2)/(2c L), and decrease for A>=576. On y>=1.5 the bound 1.03*1.182 exp(-.045A)/( .18 sqrt(2pi A))<.001 follows from the linear tail.

On 1/(2r)<=y<=.5 the integral of |K| is <=1+log r. Split at |B(yu)|=5d. In the large part |P|<=exp(d/10)<=exp(A/36); (4.2) leaves exp(-.045A). Dividing by G0 and using r<=2A, 1+log(2A)<=sqrt(A)/2 (holds at 576 and the difference increases), gives error <=A exp(-.045A)/4.8<.001. In the small part use the original polynomial, avoiding division by zero: AM-GM gives |d!p(v)|<=prod_j(5d+j)<(5.5d)^d. By Re(wyu)>=0, (3.1), and log 5.5<1.71, the relative exponential factor is at most exp(-.09d) r^(-.02d). Since sqrt(A)(1+log r)/sqrt(2pi)<=2d r^2 from A<=3dr and r>20.8, and .02d>2, the contribution is <=2d exp(-.09d)<.001 for d>=160.

On the arc |v|=.5, |K|<=3: if -Im v>=.1 then denominator magnitude >=1-exp(-.2pi)>1/3; otherwise |Re v|>=.25, so cos(2pi Re v)<=0. Arc length <2 and Re(wv)>=0. In near-real regime Re v>=0 on the arc, and the real v_real>=J with X(v_real)=x gives, by log-series expansion,

    log|B(v)|-Re(wv)/d
       <= .5 + .5 sum_{k=1}^t [1/k-1/(v_real+k)]
       <= 1.5+.5log(v_real+1) <= 2+.5log r.

For the sum, the decreasing positive function f(x)=v_real/[x(x+v_real)] gives sum_{k>=1} f(k)<=f(1)+integral_1^infinity f(x) dx=v_real/(1+v_real)+log(1+v_real)<1+log(1+v_real). This proves the displayed harmonic bound directly. For upper saddle v_real+1<=1.2r; for centered near-real v_real<=M/x, r>.832|V0|, x/|w|>.99 and t>=6, q>3.93 give v_real+1<=1.3r. In the far regime simply log|B(v)|<=1+.5log t<=1+.5log r. The second entropy bound gives a gap >=.5log r-.2. Split the arc again at |B|=5d. In the large part |P|<=exp(.1d) leaves gap .5log r-.3>1.2. In the small part use the AM-GM bound and the first entropy gap .09d. The relative arc prefactor 6/(rG0)<4 follows from (4.1). Each part contributes <.001.

The sum of all errors is at most .2932 <1/3, giving the uniform real-part approximation

    d! Z(x)=2 Re [u exp(H(1)) Gc (1+epsilon(x))], |epsilon(x)|<1/3.

At x=0 use the Abel limit Z(0)=h(-1)/2^(M+1); the real-error inequality extends by continuity of u, H, Gc and polynomial quotient. No continuity of a selected complex epsilon is needed.

## 6. Phase, integer signs and full degree

Use continuous unwrapped phase Theta(x)=Im H(1)+arg u-.5 arg Q, arg u in (-pi,0) and arg Q in (-pi/2,pi/2). At x=x_J use the upper disk even if the global branch is centered. Put Delta=u-J and C=C(J). The exact saddle remainder gives

    |Delta+i pi/C| <= |Delta|^2/(J+1-|Delta|).

Starting |Delta|<=1.4pi/C<3.212 and iterating the right-hand bound three times with C>1.37 and J>=22 gives |Delta|<2.66 and |Delta+i pi/C|<.36. Taylor expansion at J yields

    H(1)=d log B(J)-(x_J+i pi)J-i pi Delta-C Delta^2/2+R0,
    |R0|<= C |Delta|^3/[3(J+1-|Delta|)]<.464.

Completing the square makes the leading quadratic correction the real constant -pi^2/(2C) with error <=.75*.36^2. Also |arg u|<=2.66/(22-2.66)<.138 and |arg Q|/2<=|arg u| since Re u>0. Thus |Theta(x_J)+pi J|<.9, with cosine >.6>1/3.

At x=0 the centered symmetry gives u=-alpha-i b. Pair k with t+1-k in the continued logs to get Im H(1)=-M pi/2+pi alpha. From (2.2), b>.99M/pi, so |arg u+pi/2|<.012; |arg Q|/2<.205. Therefore |Theta(0)+E pi/2|<.22, again cosine >1/3. The continuous unwrapped phase supplies decreasing nodes x_J>x_(J+1)>...>x_(E/2-1)>x_(E/2)=0 with Theta(x_j)=-j pi for interior nodes (successive first crossings toward zero). The relative error gives sign Z(x_j)=(-1)^j at all nodes including the endpoints.

For s<n<J set x_n=(log p(n+1)-log p(n-1))/2. Positivity, strict increase and strict log concavity give x_n positive and strictly decreasing. At x_n both adjacent term magnitudes relative to p(n)e^(-nx_n) are <=exp(-.71)<1/2 by Section 1. Outward tails decrease by the monotone ratios of the log-concave sequence; their alternating sums together cannot cancel the central term. Hence sign Z(x_n)=(-1)^n. At n=s choose x_s>x_(s+1) large enough for the first outward ratio <1/2. Since s<=J-2 this is well-defined. The seam order is exact:

    x_(J-1) >= (d/2)(log B(J)-log B(J-2))
             = (1/2) integral_(J-2)^J X(v) dv > X(J)=x_J.

Each correction log(1-j/B(v)) increases where positive support begins, and X decreases strictly. Thus the discrete and continuous grids match with no index gap. Since h(-exp(-x))=(1+exp(-x))^(M+1) Z(x), there are E/2-s distinct roots in (-1,0). Reciprocity supplies the same number in (-infinity,-1); together with s zeros at zero this exhausts degree E-s. All nonzero roots are simple; none equals -1. QED.

## Verification scope

Companion exact rational scalar checks are in [sims/uniform160.py](../sims/uniform160.py). The scalar margins passed locally; the complex-analytic proof is prose, not Lean. This removes d=160,...,255 (96 entire fixed-d lines) from the remaining even-t>=6 real-root classification, independently of the separate fixed-edge d=8,9,10 effort. The original source/priority gate remains HOLD; request independent mathematical review, particularly saddle continuity, entropy and Poisson contour/phase. No change to original-problem solution count.
