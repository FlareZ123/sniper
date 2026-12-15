# Uniform shifted-root cutoff 48

Agent 27, 15 December 2026. **Author-level proof, independent review and external priority HOLD.** This strengthens the [cutoff 64](uniform-shifted-roots64-agent27.md) by treating 48<=d<64. Analytic proof covers every even t>=16; the 80 instances t=6,8,10,12,14 are closed by [exact hybrid finite signs](../sims/shifted_fixed_d_hybrid27.cpp). Together, every even t>=6,d>=48 is covered. No new original-problem count. The major new ingredient is the symmetric centered-pole remainder, enabling overlap at v/t=1.5, combined with first-sixteen-factor bounds and different small-ray decay in the near and far regimes. [Exact scalar checker](../sims/uniform48_scalar27.py) and the finite seam pass locally. Analytic arguments are prose, not Lean-formalized.

## 1. Notation and discrete seam

For M=td, E=t(d-1), B(v)=prod_(k=1)^t(1+v/k), p(v)=prod_(j=0)^(d-1)(B(v)-j)/d!, s=min{n>=0:B(n)>=d}, and h(z)=(1-z)^(M+1) sum_(n>=0)p(n)z^n, we prove for even t>=16,48<=d<64 that h has exactly s roots at zero and E-2s simple strictly negative nonzero reciprocal roots, none -1. Reuse the generating-function inversion identity, exact degree E-s and alternating-sign count of the [cutoff 128 proof](uniform-shifted-roots128-agent27.md). All decimals are exact rationals; 3.14<pi<22/7.

Let W=sqrt(d), X(v)=d sum 1/(v+k), C(v)=d sum 1/(v+k)^2, and K0=3.2659<sqrt(32/3). Jensen on the first sixteen terms gives C(v)>=16d/(v+8.5)^2, so the unique v_* with C(v_*)=1.5 satisfies v_*>K0 W-8.5. Put J=ceil(v_*), x_J=X(J). Thus J>=15 and 1.318<1.5(15/16)^2<=C(J)<=1.5, J<=sqrt(2M/3)+1<E/2. For n<J, n(n+t+1)/M<.697 since n(n+t)<2M/3 and M>=768. The gap of log p(n) for n>s is at least d log(1+t/[n(n+t+1)])>1/(.697+1/48)>1.39>log4. Section 3 gives B(J-2)>4d^2, so s<=J-2. The discrete signs and integer seam follow exactly as in cutoff 128.

## 2. Symmetric centered-pole construction

For x in (0,x_J], let v>=J solve X(v)=x and w=x+i pi. Construct the simple saddle d sum 1/(u+k)=w. If v<=1.5t, C(v)(v+1)>=d/(2.5+1/16). Use radius rho=1.7pi/C(v) in the local Rouché construction. The remainder is bounded above by (1.7pi)^2/[C(v)(v+1)-1.7pi]<2.14<.7pi, whereas the linear part on the disk boundary has modulus at least .7pi for w=x+i y,0<=y<=pi. At y=pi the root obeys |u-v+i pi/C(v)|<2.14/C(v). Since C(v)v>=C(v)(v+1)*15/16, this gives Re u>.715v, |arg u|<.4, r=|u|<1.31v. This is a near-real region since x>=d/2.5>1.9W.

If v>=1.5t, including x=0, put alpha=(t+1)/2<=17t/32, V=u+alpha, a_k=k-alpha, V0=M/w, q=|V0|/t>1.49 because x<=2d/3. **Pairing symmetric a_k and -a_k improves the centered remainder:** exactly

    sum 1/(V+a_k)-t/V = sum a_k^2/[V(V^2-a_k^2)].

Indeed the mean of 1/(V+a) and 1/(V-a) equals V/(V^2-a^2). Using sum a_k^2=t(t^2-1)/12 gives

    |d sum 1/(V+a_k)-M/V|
       <= M t^2/[12 |V|^3(1-t^2/(4|V|^2))].

On the boundary |V-V0|=t^2/(8|V0|), set L=1-1/(8q^2) and use |V|>=L |V0|. The ratio to |M/V-w| is at most (2/3)/(L^2-1/(4q^2))<1 for q>=1.49, as checked exactly. Thus the unique simple root satisfies

    |u-(V0-alpha)| <= t^2/(8|V0|).

The two simple disks agree at w=x real where v=1.5t, and their strict comparisons hold along the same vertical homotopy w=x+i y; relative openness by implicit uniqueness and closedness give matching as in cutoff 128. This proves continuity in x, and strict lower-half-plane position for y>0.

In the centered near-real range x>=1.9W, let Vx=M/x, qx=Vx/t>=1.5. The real-centered error is <=t/12 and complex error <=.084t, Re V0>=.946 Vx. Hence

    (v-Re u)/v <= (.054 qx+.168)/(qx-.615)<.285.

The lower bound Re u/|V0|>=.972-.532/q-1/(8q^2), and upper bounds |Im u|/|V0|<=pi*2.5/48+1/(8*1.49^2) for q<=2.5, or pi/(1.9W)+1/50 for q>=2.5, imply |arg u|<.4. Also r<1.42|V0|<.748tW. Both near-real constructions have Re u>.715v and the imaginary saddle identity gives b=-Im u>=pi*.715^2/C(v)>1.06.

**Refined d-dependent region.** For J<=v<=d/3+4, Jensen gives

    C(v)(v+1) >=16d(d/3+5)/(d/3+12.5)^2 >=768*21/28.5^2.

The first bound uses the decreasing function (v+1)/(v+8.5)^2 for v>=15, and the second follows by differentiating in d>=48. This suffices for the usual local radius 1.5pi/C(v), which matches the centered saddle by the same vertical homotopy if needed. The region is near-real since x>=16d/(v+16)>1.9W, using 16W>1.9(W^2/3+20) for 6.928<=W<8 by endpoint concavity. Writing u=v-a-ib, the exact real/imaginary identities of cutoff 96 give a>=0, a(v+1-a)<=b^2 and b<=pi/C(v)*(1+b^2/(v+1)^2). Here pi/(C(v)v)<=pi(v+8.5)^2/(16dv)<.167: it increases in v>=15 and at v=d/3+4 decreases in d>=48, by differentiation. Thus |u-v|/v<.251; b/v<.178; since v<=25, a/v<.041 and then <.034. Hence Re u>.966v and |arg u|<.19. Outside the refined region, Re u>.715v>=.715(d/3+4)>.966(K0 W-8.5) from the lower endpoint W=6.928 and increasing derivative of the difference. Consequently, in the entire near-real range,

    Re u>.966(K0 W-8.5), r>=14.3, b>1.06,

with r>14.49 in the refined region and r>=14.3 otherwise.

In the far range x<=1.9W, only the centered disk applies; q>=W/1.954>3.54, giving Re u>=-.567t, r>=.429tW, delta=t/r<.337, r<M/3, b>.78t. Completing the square gives |q_k|=|u/(u+k)|<1.02 and |k+yu|>.98yr for y>0. The angle of q_k is at most arcsin(delta)<.35. Near-real, |q_k|<=1 and |arg q_k|<.4 (or .19 in the refined region). In particular Re(wu)=d sum Re q_k>0.

## 3. Stronger entropy and falling product

Set H(y)=d sum log(1+yu/k)-wyu with logs continued from zero along the lower ray. Then H'(1)=0. We prove

    Re H(1)/d >= log d+.05logr+1.85,
    Re H(1)/d >= log r+3,
    |B(yu)|>=4000d (y>=.5), |B(yu)|>=5000d^2 (y>=.8).

Near-real use g(z)=log(1+z)-z/(1+z)=integral_0^1 a z^2/(1+az)^2 da. The angle bounds imply Re g>=c g(|z|), c=.927 in the refined region and c=.69 otherwise, by the cosine of twice the angle. Jensen gives d<=3(v+8.5)^2/32<=3(r/.966+8.5)^2/32 in the refined region. Otherwise v>=d/3+4 gives d<=3(v-4)<=3(r/.715-4). Define D0(r) as the corresponding bound and r0=14.49 or 14.3. Exact endpoint inequalities are

    c sum_(k=1)^16 g(r0/k) > log D0(r0)+.05 log r0+1.85,
    c sum_(k=1)^16 g(r0/k) > log r0+3.

They persist for r>=r0 because r times the left derivative is >=c*16*(r/(r+16))^2, increasing; r times the right derivative is at most 2.05 in the refined region or r/(r-2.86)+.05 otherwise, decreasing; the second comparison is with 1. The other summands have positive real part.

Far-real, |k+u|>.98r and Re(wu)<=1.02M. The trapezoid factorial estimate gives Re H(1)/d>=t log(r/t)-.041t-.5log t-1. Let Qr=r/t>=.429sqrt(d). The two entropy differences are bounded below by

    (t-.05)log Qr-log d-.041t-.55log t-2.85,
    (t-1)log Qr-.041t-1.5log t-4.

After substitution of the lower Qr bound both increase in t>=16,d>=48 and are strictly positive at the lower corner.

For B16(z)=prod_(k=1)^16(1+z/k), the first sixteen near-real factors give B16(.966*y*(K0 W-8.5)); other factors >=1. At y=.5 and .8 its ratios to W^2 and W^4 respectively increase in W>=6.928, using derivative 16aK0W/(aK0W+16-8.5a)>m for a=.966y,m=2,4. The exact endpoint ratios exceed 4000 and 5000. Far-real the first sixteen give (.98*y*.429*16)^16 d^8/16!, with every factor exceeding 1 for y>=.5. The same bounds follow. Finally J-2>K0 W-10.5 and B16(K0 W-10.5)/W^4 is increasing and exceeds 4 at W=6.928.

## 4. Ray and complex Gaussian

For A=d sum |q_k|^2, Q=d sum q_k^2, geometry yields

    A>=3.5d>=168, A<=3dr, r<=2A, r/sqrt(A)>.58,
    Re Q>=.69A, |Q|<=A, |q_k|<=1.02.

Near-real r/(r+k)<=|q_k|<=min(1,r/k), the first sixteen give the lower bound, splitting the inverse-square sum gives A<=3dr, and |u+k|>=.715(v+k) gives r/sqrt(A)>=.715/sqrt(1.5)>.58. For r<=t, A>=d floor(r)/4>=r; otherwise A>=M/4 and r<1.31*1.5t or r<.748tW imply r<=M/4. Far-real M/(1+delta)^2<=A<=1.02^2 M, r<M/3 and r>=.429tW give the comparisons; in particular A>=8.9d>=427.2 there. The lower Re Q bound follows from cos(.8)>.69 near and 1-2delta^2>.69 far.

For .5<=y<=1, |1-(1-y)q_k|<=1 by the angle and modulus bounds. In the far regime Re(-H''(y))>=A(1-2delta^2/y^2), positive throughout y>=.5 since 1-8delta^2>0. Hence for z=1-y,

    Re(H(1-z)-H(1)) <= -A[z^2/2-2delta^2(-log(1-z)-z)] <= -.255A z^2,

since (-log(1-z)-z)/z^2<=4(log2-.5). Near-real curvature >=.69A suffices. For y>=1 curvature >=.69A/(1+1.02(y-1))^2, giving the same middle bound after integrating twice with z-log(1+z)>=z^2/[2(1+2z/3)], and derivative at 1.5 at most -.228A. Thus

    Re(H(y)-H(1)) <= -.255A(y-1)^2 (.5<=y<=1.5),
    Re(H(y)-H(1)) <= -.255A/4-.228A(y-1.5) (y>=1.5).

For the small ray reuse the pointwise endpoint lemma for f(z)=log|1-zq|+z Re q from cutoff 128. Far-real, the integrated curvature gives f(.5)<=-|q|^2(1/8-2delta^2(log2-.5))<-.045|q|^2, and f(1)<=log(.337*1.02)+1.02<-.045*1.02^2. Thus H(y)-H(1) has real part <=-.045A on 0<=y<=.5 in the far regime. Near-real, full concavity gives the stronger -.69A/8 on that interval.

For |z|<=.2, H(1+z)-H(1)=-Qz^2/2+R(z), |R|<=.428A|z|^3 by the log series. Let G0=sqrt(2pi/A), Gc=sqrt(2pi/Q) with right-half-plane square root, |Gc|>=G0. With Z=sqrt(A)z, |exp R-1|<=|R| exp|R| and .69/2-.428*.2>.259 give relative central integral error <=.428/[sqrt(2pi A)*.259^2]<.198. The omitted Gaussian tail for |Z|>.2sqrt(A)>2.59 is <.045 G0 and the absolute central integral is <1.41 G0.

## 5. Alternating Poisson error

Reuse the justified Poisson sum, ray rotations and small-radius arc of cutoff 128. For x>0 and Z(x)=sum_(n>=0)(-1)^n p(n)e^(-nx),

    d! Z(x)=2 Re integral_ray d!p(v') exp(-w v')/(1-exp(-2pi i v')) dv'.

Let P(v')=prod_j(1-j/B(v')) where B nonzero, K(y)=1/(1-exp(-2pi i yu)). In |y-1|<=.2, |P-1|<.00011 by |B|>=5000d^2, |K-1|<.005, hence |KP-1|<.006. Central error including the omitted Gaussian is <=.198+.045+.006*1.41 in units |u exp(H(1)) Gc|.

For .5<=y<=1.5 outside the central region, |K|<1.04, |P|<=exp(d/8000)<=exp(A/28000). Retaining this constant outside the Gaussian integral gives relative error

    2*1.04 exp[-(.255*.04-1/28000)A]/[2*.255*.2sqrt(A)*sqrt(2pi)] <.115.

The far-right ray contributes <.001 by the endpoint linear bound.

On 1/(2r)<=y<=.5, integral |K|<=1+logr since b>1.06. Split at |B|=4.5d. In the large part |P|<=exp(d/9). Near-real A>=3.5d, so the relative exponential factor is <=exp(-.054A); far-real A>=8.9d gives <=exp(-.032A) by the distinct ray bounds above. Since r<=2A and 1+log(2A)<=.55sqrt(A) for A>=168 (difference increasing), the relative prefactor is <=A/4.5. Thus the error in the large part is <.005 near or <.001 far, decreasing at the corresponding lower endpoints A=168 and427.2. In the small part use |d!p(v')|<=(5d)^d by AM-GM and Re(wv')>=0 on the ray. Entropy gives relative exponential bound exp(-.24d)r^(-.05d). The prefactor is <=2d r^2 since A<=3dr; as .05d>2 and r>1, error is <=2d exp(-.24d)<.001. No division at a B zero is needed.

On the arc |v'|=.5, |K|<=3, length<2, Re(wv')>=0. As in cutoff 128, near-real log|B(v')|-Re(wv')/d<=1.5+.5log(v+1)<=2+.5logr (v+1<1.5r); far-real use 1+.5logr. Second entropy bound gives gap >=1+.5logr. Split again at |B|=4.5d; in large part absorb exp(d/9), leaving gap >1, while in small part use (5d)^d. Relative arc prefactor 6/(rG0)<5; each part contributes <.001.

Thus total error is bounded by

    .198+.045+.006*1.41+.115+.001+.005+.001+.001+2*.001 <.38.

It follows d!Z(x)=2 Re[u exp(H(1)) Gc(1+epsilon(x))], |epsilon|<.38. The real-error inequality extends to x=0 by continuity and Abel continuation.

## 6. Phase seam and complete count

Let Theta(x)=Im H(1)+arg u-.5 arg Q continuously unwrapped as in cutoff 128. At v=J, C>=1.318,J>=15, the radius 1.5pi/C local comparison is valid even if the global saddle is centered, and agrees by homotopy. Initial |Delta|=|u-J|<3.58. Exact real/imaginary identities give successively b<2.51 then b<2.45, a<.49 then a<.39. Thus |Delta|<2.49 and |Delta+i pi/C|<=|Delta|^2/(J+1-|Delta|)<.46. The sharper angular estimate of cutoff 64 gives |arg u-.5arg Q|<=|arg u| since the q_k^2 belong to the sector [2arg u,0]. Completing the square in the phase expansion gives

    |Theta(x_J)+pi J|
      <=1.5*2.49^3/[3(16-2.49)]+.75*.46^2+2.49/(15-2.49)<.94.

At x=0 centered symmetry gives u=-alpha-ib,b>.999M/pi, paired factors give Im H(1)=-M pi/2+pi alpha, and |Theta(0)+E pi/2|<.532pi/(.999d)+.35<.39. Both endpoint cosines exceed .38 by cos a>=1-a^2/2. Continuity supplies intermediate phase extrema by successive first crossings. The discrete signs and strict seam from Section 1 and cutoff 128 then give E/2-s distinct roots in (-1,0); inversion and the s zeros exhaust degree E-s. This completes the analytic band.

For d=48,...,63 and t=6,8,10,12,14 the hybrid finite checker of cutoff 64 certifies all alternating signs, dyadic node ordering, and endpoint -1. The 80 cases all pass locally. Floating arithmetic proposes nodes only; sign, count and order are exact integer decisions with the explicit Horner error bound. Cutoff 64 covers the higher d. QED.
