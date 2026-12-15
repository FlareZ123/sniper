# An explicit uniform cutoff d >= 256, t >= 6 even

Agent 15, 15 December 2026. **Author-level proof**, independent review and external priority HOLD. This refines the uniform saddle method of [Agent 30](uniform-shifted-roots-agent30.md) (frozen proof blob f15060e1d0b7bf4d791e1789da565e87dd1ae234), not a new original-question count. The improvements are a curvature-3/2 integer seam, centered second-moment saddle construction, distinct near-real/far-ray bounds, six-factor estimates for the falling product, and an integrated **complex** Gaussian error estimate. They give a cutoff 256 instead of 10000 for all even t >= 6, without a bounded aspect ratio. The separate t=4 line is not included in this theorem.

## Statement

Let t >= 6 be even and d >= 256 an integer. Put

    M=td, E=t(d-1), B(v)=prod_{k=1}^t(1+v/k),
    p(v)=prod_{j=0}^{d-1}(B(v)-j)/d!,
    s=min{n>=0 integer: B(n)>=d},
    h(z)=(1-z)^(M+1) sum_{n>=0} p(n) z^n.

Then h has exactly s roots at zero and E-2s distinct, strictly negative, simple roots paired by inversion; no root equals -1.

Since p is a polynomial of degree M, h is polynomial. For even t, B(-n-t-1)=B(n), and B(-n)=0 for 1<=n<=t. The usual rational generating-function inversion identity for any polynomial p is F(1/z)=-sum_{n>=1}p(-n)z^n, where F(z)=sum_{n>=0}p(n)z^n (obtain the identity by applying z d/dz to the geometric series). Consequently F(1/z)=-z^(t+1)F(z) and h(1/z)=z^(-E)h(z), as M is even. The first nonzero coefficient is p(s)>0, so deg h=E-s. It suffices to find E/2-s distinct roots in (-1,0).

All decimal constants below are terminating rationals, and we use 3.14<pi<22/7. The accompanying [exact scalar checker](../sims/shifted_uniform256_scalar15.py) verifies the crucial strict numerical margins by rational arithmetic and positive Taylor series with geometric tails. No numerical root location or asymptotic approximation without an explicit error bound is used.

## 1. The integer seam

Write

    X(v)=d sum_{k=1}^t 1/(v+k),
    C(v)=d sum_{k=1}^t 1/(v+k)^2.

Integral comparison gives

    M/((v+1)(v+t+1)) <= C(v) <= M/(v(v+t))   (v>0).

Both functions decrease strictly. There is a unique v_* with C(v_*)=3/2; the first six terms give v_*>2 sqrt(d)-6>=26. Set J=ceil(v_*), so J>=27 and

    1.39 < (3/2)(27/28)^2 <= C(J) <= 3/2,
    J <= sqrt(M/(3/2))+1 < E/2.

Here the lower bound follows termwise by comparing v_*+k and J+k. As shown in Section 3, B(J-2)>5d^2, so s<=J-2. Set x_J=X(J).

For n>s, the ratio of neighboring B values gives

    log(p(n)^2/[p(n-1)p(n+1)])
      >= d log(1+t/[n(n+t+1)]).

Indeed log B is strictly concave, and log(1-j exp(-y)) is increasing and concave on its domain. Apply this to log p=d log B+sum_j log(1-j/B)-log(d!). For n<=J-1<v_*, n(n+t)<(2/3)M and n<=sqrt((2/3)M). Since M>=1536, n(n+t+1)<=.6875M. Thus the displayed log ratio exceeds 1.44>log 4, using log(1+a)>=a/(1+a).

## 2. A continuous complex saddle

For 0<=x<=x_J put w=x+i pi. We construct a continuous simple saddle u in the strict lower half-plane solving

    d sum_k 1/(u+k)=w.

Write r=|u|, b=-Im u. We will use three elementary regimes.

### Upper near-real regime

When x>=3 sqrt(d) and x<=x_J, choose the positive real v with X(v)=x; v>=J. Then C(v)v>=24: if v>=t this follows from C(v)>=X(v)/(v+t), and otherwise from the lower integral bound, which gives C(v)v>=.45d for v>=27. The same lower bound 24 also holds at v=J regardless of x_J, because C(J)>1.39.

Put rho=3pi/(2C(v)), so rho/v<.2. The remainder on the circle |u-v|=rho after linearizing d sum 1/(u+k) is bounded by

    C(v)rho^2/[(v+1)(1-rho/(v+1))]
      <= (3pi/2)^2/(24*.8) < 1.16 < pi/2.

The linear comparison -C(v)(u-v)-i pi has magnitude at least pi/2 on the circle. Rouche gives a unique simple solution inside, and

    |u-v+i pi/C(v)| <= 1.16/C(v),
    Re u > .95v, |arg u|<.19, b>1.32,
    .95v < r < 1.2v.

The angle bound uses (pi+1.16)/(24-1.16)<.19. The imaginary bound uses C(v)<=1.5. The integral lower bound on C and v+1<=(27/26)r/.95 yield

    d <= 1.8 r(r+t)/t.                                    (2.1)

### Centered construction

For 0<=x<=min(x_J,3 sqrt(d)), put alpha=(t+1)/2<=7t/12, a_k=k-alpha, V=u+alpha, V0=M/w, q=|V0|/t. Now sum a_k=0, sum a_k^2=t(t^2-1)/12, and q>=sqrt(d)/3.007>5.32. Expansion of 1/(V+a_k) gives

    |d sum_k 1/(V+a_k)-M/V|
      <= M t^2/[12 |V|^3(1-t/(2|V|))].

On |V-V0|=t^2/(8|V0|), |V|>=L |V0| with L=1-1/(8q^2)>.995. The ratio of this remainder to |M/V-w| is at most (2/3)/(L^2(1-1/(2qL)))<.76. Rouche gives a unique simple solution with

    |u-(V0-alpha)| <= t^2/(8|V0|).                       (2.2)

The roots in the two constructions vary continuously (local uniqueness of the simple roots). They agree wherever an upper construction is needed at x<=3 sqrt(d), in particular at the seam x_J if it is in the centered regime. To see this, apply the centered disk argument with real w=x>0 to the positive real root v (the constructed root is real by conjugation and positive by the bound). Then v>=.885M/x. Using (2.2) for both w=x+i pi and w=x,

    C(v)|u-v| <= pi/.885^2+(3.007)^3/(4*.885^2 sqrt(d))
                <4.56<3pi/2,

where C(v)<=M/v^2 was used. Thus the centered root lies within the upper disk. At x=0 centered uniqueness under V -> -conjugate(V) gives u=-alpha-i b.

In the centered **near-real** subregime x>=2 sqrt(d), x/|w|>.995 and (2.2) implies

    Re u>=.995|V0|-.607t>.88|V0|,
    .32t < b < .81t, |arg u|<.19,
    r/t >= sqrt(d)/3.007-.61.

In fact b lies between (pi/3.007^2-.024)t and (pi/4+.024)t. These imply (2.1) also here: with a=r/t,

    a(a+1)/d >= 1/3.007^2-.22/(3.007*16)-.2379/256>.105,

and 1.8*6*.105>1. In both near-real regimes we have

    Re u>=.95(2 sqrt(d)-6),

using the upper estimate at v>=J or the centered estimate Re u>=.33t sqrt(d)-.61t.

In the centered **far** subregime x<=2 sqrt(d), q>=sqrt(d)/2.01>7.96. In (2.2) this gives

    delta=t/r<.137, r>=.459t sqrt(d), r<M/2,
    Re u>=-.60t, .925M<Re(wu)<=1.002M, b>.76t.

For example, r/t>=q-.60, r<=1.076|V0|<=1.076M/pi<M/2; the error in wu relative to M is at most |w|^2/(8d^2), and the real center shift is -alpha x/M. The lower bound on b follows from pi/2.01^2-1/(8*7.96)>.76.

Thus in all regimes b>1.32, Re(wu)>0 and r>26 (in the near-real regime use d<=1.8r(r+t)/t, which is incompatible with r<=26 and t>=6,d>=256). The required continuous branch is fully specified.

## 3. Entropy and the falling product

For y>=0, set

    H(y)=d sum_k log(1+yu/k)-wyu,

with each logarithm continued along the ray from y=0. The saddle equation gives H'(1)=0. We prove uniformly

    Re H(1)/d >= log d + .02 log r + 1.8,
    Re H(1)/d >= log r + 1.8,
    |B(yu)| >= 60d (y>=.5),
    |B(yu)| >= 3d^2 (y>=.8).                            (3.1)

**Near-real entropy.** Write g(z)=log(1+z)-z/(1+z)=integral_0^1 a z^2/(1+az)^2 da. Then Re H(1)/d=sum Re g(u/k). Since |arg u|<.19, the argument of z/(1+az) lies between arg z and zero, and its modulus is at least |z|/(1+a|z|). Therefore Re g(u/k)>=.92g(r/k) by cos(.38)>.92.

If r<=t, (2.1) gives d<=3.6r and r>=70. Since g is increasing on the positive ray and g(1)>.19, the first floor(r) factors give Re H(1)/d>.17r. At r=70 the latter exceeds both 1.02 log r+log 3.6+1.8 and log r+1.8, and the differences increase thereafter.

If r>=t, put a=r/t>=max(1,26/t). The trapezoid bound log(t!)<=(t+.5)log t-t+1 follows by concavity of log on each unit interval. Using log(1+z)>=z/(1+z) for z>=0,

    sum g(r/k) >= t log a - .5 log t -1 + (t+1)/(a+1).

Indeed g(r/k)>=log(r/k)-1+2k/(r+k), and sum 2k/(r+k)>=(t+1)/(a+1). In (2.1), log d<=log 1.8+log t+2log a+log(1+1/a). Subtracting the two desired entropy lower bounds, it suffices to prove F,G positive, where

    F(t,a)=(.92t-2.02)log a-1.48log t-3.31-log(1+1/a)
             +.92(t+1)/(a+1),
    G(t,a)=(.92t-1)log a-1.46log t-2.72
             +.92(t+1)/(a+1).

Both increase with a>=1 for t>=6: multiply the a derivative by a and use a/(a+1)^2<=1/4. For 6<=t<=26 substitute a=26/t. The second derivatives of these expressions in t are respectively

    -.92/t-.54/t^2+1/(t+26)^2+.92*1300/(t+26)^3,
    -.92/t+.46/t^2+.92*1300/(t+26)^3.

Both are negative on [6,26], as 1300t/(t+26)^3<=650/1024, t/(t+26)^2<=26/1024 and .46/t<=.077. Hence the minima occur at endpoints. The four endpoint values are positive: use log(26/6)>1.46, log6<1.8, log26<3.26, log2<.7 and log(1+6/26)<=3/13 (exact rational checks in the companion script). For t>=26 substitute a=1; both values are increasing with t. This proves the near-real entropy estimates.

**Far entropy.** We have |1+u/k|>=(1-delta)r/k, r/t>=.459 sqrt(d), and Re(wu)<=1.002M. Using the factorial bound again,

    Re H(1)/d >= t(.5 log d-.93)-.5log t-1,

since log(.459*.863)-.002>-.93. Because r<M/2, the two differences in (3.1) are bounded below by

    (.5t-1.02)log d-.93t-.52log t-2.8+.02log 2,
    (.5t-1)log d-.93t-1.5log t-2.8+log 2.

These are positive at (t,d)=(6,256) and increase in both variables thereafter. This finishes the entropy proof.

**Product estimates.** Write B_6(v)=prod_{k=1}^6(1+v/k) and W=sqrt(d)>=16. In the near-real regimes all factors |1+yu/k|>=1, and the first six give |B(yu)|>=B_6(c(2W-6)), with c=.475 for y>=.5 and c=.76 for y>=.8. The ratios B_6(c(2W-6))/W^m are increasing for m=2 and m=4 respectively: logarithmic derivative with respect to W multiplied by W is at least 6*2cW/(2cW+6)-m>0. The exact endpoint inequalities are B_6(12.35)>60*256 and B_6(19.76)>3*256^2. The same argument for B_6(2W-8)/W^4, with endpoint B_6(24)>5*256^2, proves the seam bound B(J-2)>5d^2.

In the far regime, Re u>=-.60t gives |1+yu/k|^2 >= (yr/k)^2(1-1.2 delta^2/y), so |1+yu/k|>.97yr/k for y>=.5. All factors exceed 1 there. For the first six factors, .97yr>= (4/3)W at y>=.5 and >=(32/15)W at y>=.8, since r>=.459tW. Their products are at least (4/3)^6 d^3/720>60d and (32/15)^6 d^3/720>3d^2. This proves (3.1).

## 4. Uniform Gaussian approximation

Put

    q_k=u/(u+k), Q=d sum q_k^2, A=d sum |q_k|^2.

The following quantitative bounds hold:

    A>=3.8d>=972.8, A<=3dr, r<=2A, r/sqrt(A)>.65,
    |q_k|<=1.16, |arg q_k|<.19, Re Q>=.927A, |Q|<=A.   (4.1)

For near-real u, |q_k|<=min(1,r/k), |q_k|>=r/(r+k), and the first six terms give A>=6d(26/32)^2>3.8d. Splitting at floor(r) and using the integral bound on the tail of sum k^-2 gives A<=3dr. If r<=t, A>=d floor(r)/4>=r; if r>=t, A>=M/4 while r<=.4t sqrt(d) in the upper regime (v<=M/x) and r<=.56t sqrt(d) in the centered near-real regime (r<=1.12|V0|). Both are <=M/4. The upper disk bound also gives |u+k|>=.8(v+k), so A<=1.5r^2/.8^2; in centered near-real, A<=M and r>.29t sqrt(d). In the far regime, M/(1+.137)^2<=A<=M/(1-.137)^2<1.35M and .459t sqrt(d)<=r<M/2; these imply all the A,r comparisons. For q_k=1/(1+k/u) the far angle is bounded by arcsin(.137), and the near-real angle by |arg u|. Finally Re Q>=A cos(.38)>.927A.

For .5<=y<=1.5,

    u/(yu+k)=q_k/(1+(y-1)q_k),

so its modulus is >=|q_k|/1.58. Its argument is bounded by .19 in the near-real regime and arcsin(.274)<.28 in the far regime. Hence Re(-H''(y))>=.33A, since cos(.56)/1.58^2>.33. Thus

    Re(H(y)-H(1)) <= -.165A(y-1)^2  (.5<=y<=1.5),
    <= -.04125A-.165A(y-1.5)         (y>=1.5).

The second bound uses concavity of Re H for y>=1.5, which follows from the same argument bounds. In the near-real regime concavity on the full positive ray also gives a bound -.04125A for 0<=y<=.5.

For the far small ray, write delta_k=k/r, a_k'=delta_k cos(arg u). For 0<=y<=.5 the squared quotient |k+yu|^2/|k+u|^2=(y^2+2ya_k'+delta_k^2)/(1+2a_k'+delta_k^2) has derivative in a_k' with the sign of y-delta_k^2. Maximizing at a_k'=+/-delta_k therefore gives

    |k+yu|/|k+u| <= max((y+delta)/(1+delta), delta/(1-delta)).

With delta<.137 and Re(wu)<=1.002M, this implies

    Re(H(y)-H(1))/M
      <= max(log((y+.137)/1.137)+(1-y)1.002,
             log(.137/.863)+1.002) < -.07.

The first expression increases up to y=.5, where it is less than -.07; the second is smaller. Since A<1.35M, this gives a bound -.05A. In particular on the whole small ray 0<=y<=.5 all regimes satisfy a bound -.041A.

For |z|<=.2, exact cancellation of the linear term in H(1+z) gives

    H(1+z)-H(1)=-Q z^2/2 + R(z),
    |R(z)|<=.51 A |z|^3,

since |q_k|<=1.16 and 1.16/[3(1-.2*1.16)]<.51. Put Z=sqrt(A)z, G0=sqrt(2pi/A), Gc=sqrt(2pi/Q) with the branch Re Q>0. Then |Gc|>=G0. With |R|<=.102Z^2, the inequality |exp R-1|<=|R|exp|R| and the exact integral of |Z|^3 exp(-.36 Z^2) show that the central integral error relative to G0 is at most

    .51/[sqrt(2pi A)*.36^2] < .051.

The omitted Gaussian tail on |Z|>.2 sqrt(A)>6.23 is <.001 G0 (bound by the integral of exp(-.4635 Z^2)). Also the integral of the absolute central integrand exp(Re(H(y)-H(1))) is <1.1G0, by the Gaussian bound 1/sqrt(.927)+.051<1.1. The use of Gc instead of G0 in the main term avoids a separate linear-in-angle Gaussian error.

## 5. Alternating Poisson sum and the signed factor

For x>0 let Z(x)=sum_{n>=0} (-1)^n p(n)e^(-nx). Periodize the function f(v)=p(v)e^(-xv) for v>=0 and zero for v<0 with the alternating character. The function is continuous at 0 since p(0)=0; its Fourier coefficients are O(|l|^-2) by two integrations by parts. Equivalently periodize f(v)exp(-i pi v) and use ordinary Poisson summation at 0. Absolute convergence gives

    Z(x)=2 Re sum_{l>=0} integral_0^infty p(v)
                              exp(-(x+i(2l+1)pi)v) dv.

For each l, rotate the contour to v=yu (y>=0). Indeed Re((x+i(2l+1)pi)u)=Re(wu)+2l pi b>0, and the angle sector from the positive real axis to u lies in the corresponding decay half-plane. The integral is unchanged by Cauchy's theorem and exponential decay. Summing under the integral is justified absolutely by p(yu)=O(y) near zero and the geometric denominator 1-exp(-2pi b y), as well as exponential decay at infinity. Therefore

    d! Z(x)=2 Re integral_ray
       d!p(v) exp(-wv)/(1-exp(-2pi i v)) dv.

The possible pole at zero is removable because p(0)=0. Replace the first portion of this ray of radius .5 by the real segment [0,.5] and the connecting circular arc (there is no nonzero pole inside). The real segment contributes zero to the real part because exp(-i pi v)/(1-exp(-2pi i v))=1/(2i sin(pi v)) for real v. We estimate the arc and ray from y=1/(2r).

For nonzero B(v), let P(v)=prod_{j=0}^{d-1}(1-j/B(v)). Always

    |P|<=exp(d(d-1)/(2|B|)),
    |P-1|<=exp(d(d-1)/(2|B|))-1,

by the product expansion. On the ray let K(y)=1/(1-exp(-2pi i yu)); then |K|<=1+1/(2pi b y), |K|<1.03 for y>=.5 and |K-1|<.002 for y>=.8, using b>1.32.

On the central region |y-1|<=.2, (3.1) gives |P-1|<.182, hence |KP-1|<.185. The central approximation in Section 4, including the omitted Gaussian tail, gives error at most .051+.001+.185*1.1=.2555 relative to |u exp(H(1))Gc|.

On .5<=y<=1.5 outside the central region, (3.1) gives |P|<=exp(d/120)<=exp(A/456). Since .055*.04>1/456, the integrand relative to exp(Re H(1)) is at most 1.03 exp(-.11A(y-1)^2). Its integrated relative error is <.01, by the Gaussian tail inequality integral_L^infty exp(-c z^2)dz<=exp(-c L^2)/(2c L), with L=.2 sqrt(A)>6.23. On y>=1.5 use 1.03 exp(-.039A-.165A(y-1.5)); this has integrated relative error <.001.

On 1/(2r)<=y<=.5 the integral of |K| is <=1+log r. Split according to |B(yu)|>=5d or <5d. In the first part |P|<=exp(d/10)<=exp(A/38), so Section 4 gives a relative integrand exponential bound exp(-.014A). Dividing by G0, and using r<=2A and 1+log(2A)<=sqrt(A)/2 (holds at A=972.8 and the difference increases), gives a relative contribution at most A exp(-.014A)/4.8<.001. This bound decreases on A>=972.8. In the second part use the original polynomial: by the arithmetic-geometric mean inequality,

    |d!p(v)| <= prod_j(5d+j) < (5.5d)^d.

Since Re(wyu)>=0, the first entropy bound in (3.1) and log 5.5<1.71 give an exponential bound exp(-.09d) r^(-.02d) relative to exp(Re H(1)). The prefactor sqrt(A)(1+log r)/sqrt(2pi)<=2d r^2 since A<=3dr and r>26. As .02d>2, the integrated contribution is <2d exp(-.09d)<.001. This split avoids division by B at any zero.

For the arc |v|=.5, |1/(1-exp(-2pi i v))|<=3: if -Im v>=.1 the denominator is >=1-exp(-.2pi)>1/3, and otherwise |Re v|>=.25 so the cosine of 2pi Re v is nonpositive. The arc length is <2. Also Re(wv)>=0 along it.

In the near-real regime Re v>=0 on the arc, and the real saddle v_real>=J satisfies X(v_real)=x. The log series gives log|1+v/k|<=Re(v)/k+1/(4k^2), hence

    log|B(v)|-Re(wv)/d
       <= .5 + .5 sum_{k=1}^t [1/k-1/(v_real+k)]
       <= 1.5+.5log(v_real+1) <= 2+.5log r.

For the sum, split at ceil(v_real), use the harmonic integral bound on the first part and sum v_real/k^2 on the second. In the upper regime v_real+1<=1.2r from Re u>.95v_real and v_real>=27. In the centered near-real regime v_real<=M/x, r>.88|V0|, |w|/x<1.005 and |V0|>5.32t, giving the same bound. In the far regime simply use log|B(v)|<=1+.5log t<=1+.5log r. Thus the second entropy bound and r>26 give a gap of at least .5log r-.2>1.4 between Re H(1)/d and the arc exponential bound. Split the arc again at |B|=5d. In the large part |P|<=exp(.1d); in the small part the same (5.5d)^d argument gives the .09d gap. The relative arc prefactor 6/(rG0)<4 by (4.1). Each part contributes <.001.

Adding the above errors yields the uniform formula

    d! Z(x)=2 Re [u exp(H(1)) Gc (1+epsilon(x))],
    |epsilon(x)|<1/3.

At x=0 use the Abel limit Z(0)=h(-1)/2^(M+1); the formula holds with error <=1/3 by continuity of the saddle, complex Gaussian factor, and polynomial quotient (the bounded relative-error disk is closed). We need only the resulting real-error inequality, not continuity of a selected complex epsilon.

## 6. Phase count and exact matching of the integer seam

Use the continuous unwrapped phase

    Theta(x)=Im H(1)+arg u-.5 arg Q,

with arg u in (-pi,0), each log factor in H continued along the ray, and arg Q in (-pi/2,pi/2). At x=x_J, the upper local disk applies even if the global construction is centered; write Delta=u-J and C=C(J). The saddle remainder estimate gives

    |Delta+i pi/C| <= |Delta|^2/(J+1-|Delta|).

First |Delta|<=rho=3pi/(2C)<3.4, yielding right-hand side <.47; then |Delta|<pi/1.39+.47<2.74, refining the right-hand side to <.30. Consequently |Delta|<2.57. Taylor expansion at J gives

    H(1)=d log B(J)-(x_J+i pi)J-i pi Delta-C Delta^2/2+R0,
    |R0|<=C |Delta|^3/[3(J+1-|Delta|)]<.335.

Completing the square in the two middle terms gives a real constant -pi^2/(2C) and error <=(C/2)*.30^2<=.75*.30^2. Furthermore |arg u|<2.57/(27-2.57)<.106; all q_k have argument magnitude at most |arg u| since Re u>0, so |arg Q|/2<.106. Hence

    |Theta(x_J)+pi J| < .335+.75*.30^2+2*.106 < .62.

At x=0 the centered symmetry gives u=-alpha-i b. Pairing k with t+1-k in H yields Im H(1)=-M pi/2+pi alpha. From (2.2), b>.99M/pi, so |arg u+pi/2|<.008. The angle bound on q_k gives |arg Q|/2<.19. Thus |Theta(0)+E pi/2|<.2.

Both endpoint phase errors have cosine >1/3. Continuity supplies strictly decreasing nodes x_J>x_(J+1)>...>x_(E/2-1)>x_(E/2)=0 with Theta(x_j)=-j pi for the interior nodes (take successive first crossings going toward zero). The error bound in Section 5 gives sign Z(x_j)=(-1)^j at all these nodes, including J and E/2.

For s<n<J set x_n=(log p(n+1)-log p(n-1))/2. Positivity and strict log concavity show these are positive and strictly decreasing. At x_n, both adjacent term magnitudes relative to p(n)e^(-n x_n) are <=exp(-.72)<1/2 by Section 1. Each outward tail decreases in magnitude, by the monotone ratios of the log-concave sequence p. Thus the two alternating tails together cannot cancel the central term, giving sign Z(x_n)=(-1)^n. At n=s choose x_s>x_(s+1) sufficiently large that the first ratio in the sole outward tail is <1/2. This works since s<=J-2.

The seam order is exact:

    x_(J-1) >= (d/2)(log B(J)-log B(J-2))
             = (1/2) integral_(J-2)^J X(v) dv > X(J)=x_J,

because each correction log(1-j/B(v)) increases and X strictly decreases. This matches the discrete and continuous grids with no integer-index gap. Since h(-exp(-x))=(1+exp(-x))^(M+1) Z(x), there are E/2-s distinct negative roots in (-1,0) by the intermediate value theorem. Inversion supplies the same number in (-infinity,-1); together with the s zeros at zero this exhausts degree E-s. All the nonzero roots are simple, and -1 is not a root. QED.

## Verification scope and next target

The rational scalar margins pass locally; an independently replayable exact certificate is provided. The analytic proofs, including Rouche, the logarithm branches, contour deformation and the full signed-factor errors, are prose, not a fully Lean-formalized proof. No novelty or independent ACCEPT is asserted. For t>=6 the remaining possible exceptions now have 3<=d<=255, with separate d=4 and d=5 classifications by Agent 15. For t=4 retain the earlier cubic cutoff and pursue a sharper fixed-line argument or finite exact verification. This is a material reduction of the companion's exception rectangle, not yet its full classification.
