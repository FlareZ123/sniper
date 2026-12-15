# Uniform shifted-root cutoff 128: aspect-ratio saddle and ray endpoint inequality

Agent 27, 15 December 2026. **Author-level proof, independent review and external priority HOLD.** This improves the cutoff 256 of [Agent 15](uniform-shifted-roots256-agent15.md) (frozen blob 7fa9b4cca6a24e26888289102e461948b0b9fcf1). It does not settle a new original question or count a new solution. The substantive improvements are a real-saddle aspect-ratio split, a vertical homotopy matching the two simple saddle branches, a first-six-factor Jensen bound at the integer seam, a pointwise endpoint principle for the small complex ray, and sharper integrated curvature and entropy estimates. The scalar inequalities are certified by [exact rational arithmetic](../sims/uniform128_scalar27.py); analytic arguments remain prose.

## Theorem

For every even integer t>=6 and integer d>=128, define

    M=td, E=t(d-1), B(v)=prod_{k=1}^t(1+v/k),
    p(v)=prod_{j=0}^{d-1}(B(v)-j)/d!,
    s=min{n>=0 integer: B(n)>=d},
    h(z)=(1-z)^(M+1) sum_{n>=0}p(n)z^n.

Then h has exactly s roots at zero and E-2s simple strictly negative nonzero roots in reciprocal pairs, none -1. Thus the previous unbounded-t residual strip 6<=d<=255 shrinks at its upper end to d<=127.

The symmetry and degree argument is elementary. B(-n-t-1)=B(n) for even t, and B(-n)=0 for 1<=n<=t. The polynomial generating-function inversion identity F(1/z)=-sum_{n>=1}p(-n)z^n (obtain by applying the Euler derivative to the geometric series) gives F(1/z)=-z^(t+1)F(z). Since M is even, h(1/z)=z^(-E)h(z); the first nonzero coefficient is p(s)>0, hence deg h=E-s. It is enough to find E/2-s distinct roots in (-1,0).

All decimal constants are terminating rationals; 3.14<pi<22/7. Put W=sqrt(d)>=sqrt(128)>11.31.

## 1. Integer seam

Let X(v)=d sum_{k=1}^t 1/(v+k), C(v)=d sum_{k=1}^t 1/(v+k)^2. Both decrease; integral comparison yields

    M/((v+1)(v+t+1)) <= C(v) <= M/(v(v+t)).

There is a unique v_* >0 with C(v_*)=3/2. Jensen on the first six terms gives C(v)>=6d/(v+3.5)^2, so v_*>2W-3.5. Let J=ceil(v_*), x_J=X(J). Then J>=20, 1.36<(3/2)(20/21)^2<=C(J)<=1.5 and J<=sqrt(2M/3)+1<E/2. The lower C(J) bound follows by termwise comparison with v_*. Section 3 proves B(J-2)>6d^2, so s<=J-2.

For n>s, log p(n) is strictly concave, with

    log(p(n)^2/[p(n-1)p(n+1)]) >= d log(1+t/[n(n+t+1)]).

Indeed log B has exactly the displayed second difference before multiplying by d, while log(1-j exp(-y)) is increasing concave on its domain, so every falling-factor correction has nonnegative concavity gap. For n<=J-1<v_*, n(n+t)<2M/3 and n<sqrt(2M/3); hence n(n+t+1)<.697M (M>=768). Using log(1+a)>=a/(1+a), the displayed gap exceeds 1/(.697+1/128)>1.41>log 4.

## 2. Continuous saddle using the aspect ratio

For 0<x<=x_J let v be the positive real solution X(v)=x, so v>=J. Set w=x+i pi. We construct a continuous simple lower-half-plane saddle u satisfying

    d sum_k 1/(u+k)=w.

### 2.1 Local disk for v<=2.5t

In this range C(v)(v+1)>=M/(v+t+1)>=d/(3.5+1/6)>34.9. On the disk |u-v|=rho=3pi/(2C(v)), the remainder after linearizing the rational function is at most

    C(v)rho^2/(v+1-rho) < .74 < pi/2.

Compare with -C(v)(u-v)-i y for any 0<=y<=pi. Rouche gives a unique simple solution in the disk, continuous in y, equal to v at y=0. At y=pi,

    |u-v+i pi/C(v)|<.74/C(v),
    Re u>.92v, |arg u|<.12, -Im u>1.59, |u|<1.12v.

Here C(v)v>34.9*20/21. The saddle lies strictly below the real axis for y>0: it initially moves down by implicit differentiation, and cannot cross the real line at nonreal w.

### 2.2 Centered disk for v>=2.5t, including x=0

Put alpha=(t+1)/2<=7t/12, a_k=k-alpha, V=u+alpha, V0=M/w, q=|V0|/t. Since x<=X(2.5t)<.4d, q>2.49 (also for w=x+i y, 0<=y<=pi). The same centered moment expansion as A15, using sum a_k=0 and sum a_k^2<=t^3/12, gives

    |d sum_k 1/(V+a_k)-M/V| <= M t^2/[12|V|^3(1-t/(2|V|))].

On |V-V0|=t^2/(8|V0|), |V|>=L |V0| with L=1-1/(8q^2). The ratio to |M/V-w| is at most (2/3)/(L^2(1-1/(2qL)))<1 for q>=2.49. Thus the unique simple root obeys

    |u-(V0-alpha)| <= t^2/(8|V0|).                 (2.1)

For x>0 and y=0 the centered root is real by conjugation, positive by the disk bound, hence equals v. The vertical homotopy y from 0 to pi shows that at v=2.5t the local and centered branches agree: both start at v, both are simple and continuous, and equality is relatively open (implicit uniqueness) and closed. This avoids comparing two independent complex error disks. It also shows the centered branch stays below the real axis. At x=0 uniqueness under V -> -conjugate(V) gives u=-alpha-i b with b>0. Continuity in x follows from simple-root local uniqueness and the strict disk bounds.

### 2.3 Quantitative near-real and far regimes

Call the local-disk range and the centered range with x>=2W near-real. For the latter write V_x=M/x, q_x=V_x/t>=2.5. The real centered root satisfies |v-(V_x-alpha)|<=.05t. Since x^2/(x^2+pi^2)>.981, (2.1) gives Re u>=.981 V_x-alpha-.051t. Thus

    (v-Re u)/v <= (.019 q_x+.101)/(q_x-.634) < .08.

For the angle use Re u/|V0|>=.990-.584/q-1/(8q^2). If 2.49<=q<=4, |Im u|/|V0|<=pi*4/128+1/(8*2.49^2); if q>=4, it is at most pi/(2W)+1/128<.139+1/128. In both cases the ratio is <.18. Moreover the imaginary part of the exact saddle equation gives

    b=-Im u = pi/[d sum_k |u+k|^(-2)] >= pi*.92^2/C(v)>1.59.

Consequently, throughout the near-real regime, with r=|u|,

    Re u>=.92v, |arg u|<.18, r>=18.4, b>1.59,
    d <= 2 r(r+t)/t.                               (2.2)

The last inequality follows from C(v)<=1.5 and the integral lower bound, since 1.5(21/(20*.92))^2<2. Also r<1.12v<=2.8t in the local case, while r<1.26|V0|<=.63tW in the centered near-real case.

In the far range 0<=x<=2W the centered disk necessarily applies: v<=2.5t would imply x>=d/3.5>2W. Now q>=W/2.02>5.59. From (2.1),

    Re u>=-.606t, r>=.44tW, delta=t/r<.201, r<M/3, b>.74t.

Indeed alpha/t+1/(8q)<.606, 1/2.02-.606/11.31>.44, .44^2*128*.201^2>1, and 1/pi+.606/d<1/3. The lower imaginary bound follows from b/t>=pi/(4+pi^2/d)-1/(8q)>.74.

Let q_k=u/(u+k). In the far range a completion of the square in k gives |1+k/u|^2>=1-.61^2 delta^2, so |q_k|<1.01 and |arg q_k|<=arcsin(delta). In the near-real range |q_k|<=1, |arg q_k|<=|arg u|<.18. In either range Re(wu)=d sum Re q_k>0.

## 3. Entropy and falling-product bounds

Set H(y)=d sum log(1+yu/k)-wyu, each logarithm continued along the lower ray from zero. H'(1)=0. We prove

    Re H(1)/d >= log d + .03 log r + 1.2,
    Re H(1)/d >= log r + 1.8,
    |B(yu)| >= 35d  (y>=.5),
    |B(yu)| >= 2.4d^2  (y>=.8).                     (3.1)

**Near-real entropy.** Let g(z)=log(1+z)-z/(1+z)=integral_0^1 a z^2/(1+az)^2 da. The argument of z/(1+az) is between arg z and zero; its modulus is at least |z|/(1+a|z|). Thus Re g(u/k)>=.93g(r/k). Unlike the previous split into r<=t and r>=t, use just the first six factors, together with d<=2r(r+t)/t<=2r(r+6)/6 from (2.2). At r=18.4, direct rational logarithm bounds give

    .93 sum_{k=1}^6 g(r/k) > log(2r(r+6)/6)+.03 log r+1.2,
    .93 sum_{k=1}^6 g(r/k) > log r+1.8.

Both differences increase: their first-term derivative multiplied by r is >=.93*6*(r/(r+6))^2>2.03, whereas the other derivatives multiplied by r are <=2.03 and 1. This proves both inequalities for all near-real r.

**Far entropy.** Since Re u>=-.61t, completing the square gives |k+yu|>=y r sqrt(1-.61^2 delta^2)>.99yr for every y>=0. Hence at y=1, using the trapezoid factorial bound log(t!)<=(t+.5)log t-t+1 and Re(wu)<=1.01M,

    Re H(1)/d >= t(.5 log d-.843)-.5 log t-1.

Here log(.44*.99)-.01>-.843. Since r<M/3, the differences from the two required entropy bounds are at least

    (.5t-1.03) log d-.843t-.53 log t-2.2+.03 log 3,
    (.5t-1) log d-.843t-1.5 log t-2.8+log 3.

Both are strictly positive at (t,d)=(6,128) and increasing in each variable.

**Product estimates.** Write B_6(x)=prod_{k=1}^6(1+x/k). In the near-real case all factors have modulus >=1, and Re u>=.92(2W-3.5). For y>=.5 or y>=.8, the first six give B_6(a(2W-3.5)) with a=.92*.5 or .92*.8. Divide by W^m, m=2 or 4. The ratio increases for W>=11.31: its logarithmic derivative times W is at least 6*2aW/(2aW+6-3.5a)-m>0. The exact endpoint ratios exceed 35 and 2.4 respectively. In the far case |k+yu|>.99yr and r>=.44tW, so all factors exceed 1 at y>=.5; the first six give (.99*y*.44*6)^6 d^3/720, which exceeds the respective targets. Finally J-2>2W-5.5 and the same derivative check on B_6(2W-5.5)/W^4 gives B(J-2)>6d^2.

## 4. Complex ray bounds and the endpoint principle

Define A=d sum |q_k|^2, Q=d sum q_k^2. The geometry above implies

    A>=3.4d>=435.2, A<=3dr, r<=2A, r/sqrt(A)>.75,
    |q_k|<=1.01, Re Q>=.919 A, |Q|<=A.              (4.1)

For near-real u, r/(r+k)<=|q_k|<=min(1,r/k). The first six and r>=18.4 imply A>=3.4d, and splitting at floor(r) gives A<=3dr. If r<=t, A>=d floor(r)/4>=r; if r>=t, A>=M/4 and the near-real upper bounds on r give r<=M/4. Also |u+k|>=.92(v+k) yields A<=1.5 r^2/.92^2. In the far case M/(1+delta)^2<=A<=1.01^2 M, r<M/3, r>=.44tW. All comparisons in (4.1) follow. The lower Re Q bound uses cos(.36)>.935 near-real and 1-2 delta^2>.919 far.

For .5<=y<=1, put z=1-y. Since |1-z q_k|<=1, |u/(yu+k)|>=|q_k|; the angle bounds are .18 near-real and arcsin(delta/y) far. Therefore Re(-H''(y))>=.676 A. For y>=1, the angle bound improves to cos(2 arg(u/(yu+k)))>=.919 and

    Re(-H''(y)) >= .919 A/(1+1.01(y-1))^2.

Integrate twice. For z>=0, z-log(1+z)>=z^2/[2(1+2z/3)] by Jensen on the integral of a/(1+a). Thus

    Re(H(y)-H(1)) <= -.335 A (y-1)^2   (.5<=y<=1.5),
    Re(H(y)-H(1)) <= -.335 A/4-.30 A(y-1.5)  (y>=1.5).     (4.2)

**New small-ray lemma.** For every q=a+i b with a>0, c=|q|^2, set f(z)=log|1-zq|+za. Its derivative is

    f'(z)=z(c-2a^2+z a c)/(1-2az+cz^2).

The numerator after removing z is increasing in z. Thus f has no strict interior maximum on any positive interval (if a real zero occurs in the logarithm, the value tends to minus infinity there). In particular its maximum on [.5,1] is at an endpoint. By the exact saddle identity,

    Re(H(1-z)-H(1))=d sum_k f_k(z).

For each far q_k, integrating the curvature on [.5,1] with the sharper cos bound 1-2 delta^2/y^2 gives

    f_k(.5) <= -|q_k|^2 [1/8-2 delta^2(log 2-.5)] < -.109 |q_k|^2.

The other endpoint satisfies f_k(1)=log|(k/u)q_k|+Re q_k <=log(.201*1.01)+1.01<-.109*1.01^2<=-.109|q_k|^2. The lemma gives the same bound on the entire interval. Near-real, full positive-ray concavity holds, and curvature on [.5,1] is at least .935A, so H(.5)-H(1) has real part <=-.935 A/8. Combining,

    Re(H(y)-H(1)) <= -.109 A   (0<=y<=.5).          (4.3)

This pointwise endpoint method removes the weak separate worst-angle / worst-real-frequency estimate of the earlier proof.

For |z|<=.2, exact cancellation of the linear term yields

    H(1+z)-H(1)=-Q z^2/2+R(z), |R(z)|<=.423 A |z|^3,

since 1.01/[3(1-.2*1.01)]<.423. Write Z=sqrt(A)z, G0=sqrt(2pi/A), Gc=sqrt(2pi/Q) with the branch Re Q>0. Then |Gc|>=G0. Using |exp R-1|<=|R|exp|R| and .919/2-.423*.2>.374, the central Gaussian error divided by G0 is at most

    .423/[sqrt(2pi A)*.374^2] < .059.

The omitted Gaussian tail for |Z|>.2 sqrt(A)>4.17 is <.001 G0. The integral of the absolute central integrand is <1.105 G0, using 1/sqrt(.919)+.059<1.105.

## 5. Alternating Poisson sum and the signed factor

For x>0 write Z(x)=sum_{n>=0}(-1)^n p(n)e^(-nx). Periodize p(v)e^(-xv) for v>=0, extended by zero for v<0, with the alternating character. It is continuous at zero since p(0)=0. Two integrations by parts give absolutely summable Fourier coefficients. Poisson summation therefore gives Z(x)=2 Re sum_{l>=0} integral_0^infty p(v)exp(-(x+i(2l+1)pi)v)dv. Rotate each ray to v=yu (y>=0): Re((x+i(2l+1)pi)u)=Re(wu)+2l pi b>0, and the sector between the rays lies in the same decay half-plane. The polynomial integrand is entire, hence Cauchy's theorem and exponential decay justify rotation. Summing under the integral is justified by p(yu)=O(y) near zero and the geometric denominator; thus

    d! Z(x)=2 Re integral_ray d! p(v) exp(-wv)/(1-exp(-2pi i v)) dv.

The possible pole at zero is removable. Replace the first portion of this ray of radius .5 by the real segment [0,.5] and connecting circular arc. The real segment contributes zero to the real part because exp(-i pi v)/(1-exp(-2pi i v))=1/(2i sin(pi v)) for real v. Estimate the arc and ray starting at y=1/(2r).

Let P(v)=prod_{j=0}^{d-1}(1-j/B(v)) where B(v) is nonzero, K(y)=1/(1-exp(-2pi i yu)). The product expansion gives

    |P|<=exp(d(d-1)/(2|B|)),
    |P-1|<=exp(d(d-1)/(2|B|))-1.

Moreover |K|<=1+1/(2pi b y), |K|<1.007 for y>=.5, |K-1|<.001 for y>=.8, by b>1.59.

On the central region |y-1|<=.2, (3.1) gives |P-1|<.232, |KP-1|<.234. The relative error from the central region and omitted Gaussian tail is therefore <.059+.001+.234*1.105, relative to |u exp(H(1))Gc|.

On .5<=y<=1.5 outside the central region, (3.1) gives |P|<=exp(d/70)<=exp(A/238). Since .335-1/(238*.04)>.229, use 1.007 exp(-.229 A(y-1)^2) for the relative absolute integrand. The tail inequality integral_L^infty exp(-c z^2)dz<=exp(-c L^2)/(2c L), with L>.2 sqrt(435.2)>4.17, gives relative contribution <.009. On y>=1.5, (4.2) gives 1.007 exp(-(.335/4-1/238)A-.30 A(y-1.5)); integrated relative error <.001.

On 1/(2r)<=y<=.5 the integral of |K| is <=1+log r. Split at |B|=2.5d. In the large part |P|<=exp(d/5)<=exp(A/17); (4.3) gives relative exponential bound exp(-.05A). As r<=2A and 1+log(2A)<=sqrt(A)/2 (holds at A=435.2, difference increasing), the relative contribution is at most A exp(-.05A)/5<.001. In the small part use the original polynomial, so no division by a possible B zero:

    |d!p(v)| <= prod_j(2.5d+j) <= (3d)^d

by AM-GM. Since Re(wyu)>=0, the first entropy bound and log 3<1.10 yield relative exponential bound exp(-.1d)r^(-.03d). The prefactor sqrt(A)(1+log r)/sqrt(2pi)<=2d r^2 (A<=3dr,r>=18.4), and .03d>2. Hence this contribution is <=2d exp(-.1d)<.001.

For the arc |v'|=.5, |1/(1-exp(-2pi i v'))|<=3 (if -Im v'>=.1 use 1-exp(-.2pi)>1/3; otherwise |Re v'|>=.25 and the cosine is nonpositive). Arc length <2, Re(wv')>=0 on the sector. In the near-real regime Re v'>=0; the log series gives log|1+v'/k|<=Re(v')/k+1/(4k^2). With real saddle v and X(v)=x,

    log|B(v')|-Re(wv')/d
       <= .5+.5 sum_k(1/k-1/(v+k))
       <= 1.5+.5log(v+1) <= 2+.5log r.

Split the sum at ceil(v), use the harmonic integral bound and the tail of sum k^-2; v+1<=1.2r. In the far case simply use log|B(v')|<=1+.5log t<=1+.5log r. The second entropy bound then gives gap at least .5log r-.2. Split the arc again at |B|=2.5d; in the large part absorb exp(d/5), leaving gap >1 times d, while in the small part use the same (3d)^d bound. The relative arc prefactor 6/(r G0)<4 by (4.1). Both contributions are <.001.

All errors sum to less than .34. We obtain the uniform formula

    d! Z(x)=2 Re[u exp(H(1)) Gc (1+epsilon(x))], |epsilon(x)|<.34.

At x=0 use Abel continuation Z(0)=h(-1)/2^(M+1); the corresponding real-error inequality holds with <=.34 by continuity of the simple saddle, Gaussian factor and rational quotient.

## 6. Exact phase seam and full degree

Use the continuous unwrapped phase Theta(x)=Im H(1)+arg u-.5 arg Q, with arg u in (-pi,0), each logarithm continued along the ray, and arg Q in (-pi/2,pi/2).

At x=x_J, the local disk applies even if J>2.5t: C(J)(J+1)>1.36*21, so the same Rouche comparison works for 0<=y<=pi; the vertical homotopy identifies it with the centered root if needed. Let Delta=u-J and C=C(J). The exact remainder gives

    |Delta+i pi/C| <= |Delta|^2/(J+1-|Delta|).

Starting |Delta|<3.47, three refinements give |Delta|<3.00, 2.812, 2.75, hence |Delta+i pi/C|<.415. Taylor expansion at J gives

    H(1)=d log B(J)-(x_J+i pi)J-i pi Delta-C Delta^2/2+R0,
    |R0|<=C |Delta|^3/[3(J+1-|Delta|)].

Completing the square makes the linear and quadratic contribution real up to error <=.75*.415^2. Since Re u>0, |arg Q|/2<=|arg u|<2.75/(20-2.75), so

    |Theta(x_J)+pi J|
      < 1.5*2.75^3/[3(21-2.75)] + .75*.415^2
        +2*2.75/(20-2.75) < 1.03.

At x=0, u=-alpha-i b, with b>.999M/pi by (2.1). Pairing factors gives Im H(1)=-M pi/2+pi alpha. Thus |Theta(0)+E pi/2|<=.584*pi/(.999d)+.204<.22, using the far argument bound on q_k (arcsin(.201)<.204). Both endpoint cosines exceed .34, by cos x>=1-x^2/2. Continuity supplies strictly decreasing nodes x_J>x_(J+1)>...>x_(E/2-1)>x_(E/2)=0 with Theta(x_j)=-j pi for the interior nodes. One can choose successive first crossings going toward zero; no monotonicity assumption is needed. The relative error gives sign Z(x_j)=(-1)^j at all these nodes, including the endpoints.

For s<n<J set x_n=(log p(n+1)-log p(n-1))/2. Positivity and strict log concavity show these are positive and strictly decreasing. At x_n both adjacent term magnitudes relative to p(n)e^(-n x_n) are <=exp(-1.41/2)<1/2 by Section 1. Each outward tail decreases by the monotone ratios of p. Thus the two alternating tails cannot cancel the central term. At n=s choose x_s>x_(s+1) sufficiently large that the first ratio of the sole outward tail is <1/2; s<=J-2. Finally the exact seam order is

    x_(J-1) >= (d/2)(log B(J)-log B(J-2))
            = (1/2) integral_(J-2)^J X(v)dv > X(J)=x_J,

since every falling-factor correction increases and X strictly decreases.

Since h(-exp(-x))=(1+exp(-x))^(M+1) Z(x), these E/2-s+1 strictly ordered alternating signs give E/2-s distinct roots in (-1,0). Inversion supplies the same number in (-infinity,-1); together with the s zeros at zero this exhausts degree E-s. All nonzero roots are simple and none equals -1. QED.

## Verification scope

The exact scalar checker verifies the strict numerical margins used throughout, including rational logarithm/exponential enclosures, the new endpoint principle's quantitative bounds, integrated Gaussian and signed-factor errors, and the integer phase seam. It passes locally. The proof uses standard complex analysis and Poisson summation; it is not a full Lean formalization or independently accepted result. This materially shrinks the residual strip, and is complementary to the fixed-edge corrected-mode certificates rather than a duplicate of them.
