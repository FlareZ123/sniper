# Uniform even real-root theorem, integral curvature cutoff d >= 80

Agent 15, 15 December 2026. **Author-level proof, independent review and external priority HOLD.** This strengthens the [cutoff 100](uniform-shifted-roots100-agent15.md) and [cutoff 160](uniform-shifted-roots160-agent15.md). We establish the identical classification for every even t>=24,d>=80, by new integral (rather than endpoint) lower bounds on saddle curvature, variance, and entropy, and a sharper small-ray prefactor. The residual d=80,...,99,t=6,8,...,22 is finite; see bridge status below. Combined with the preceding theorems, this covers every even t>=4,d>=80 once the bridge passes. No original-problem count change.

Notation and unchanged root-count, reciprocity, Poisson identity, contour, phase and discrete-grid implications are as in cutoff 160. This manuscript supplies the replacements in all quantitative estimates. Every terminating decimal is rational; [uniform80.py](../sims/uniform80.py) checks the scalar inequalities using rational enclosures from uniform160.py.

## 1. Improved saddle geometry

Let W=sqrt(d)>=8.94, t>=24 even, M=td>=1920. At v=24, the integral comparison C(v)>=M/((v+1)(v+t+1)) gives C(24)>=80*24/(25*49)>1.5 (increases with t,d). Hence J=ceil(v_*)>=25, where C(v_*)=1.5, and 1.37<1.5(25/26)^2<=C(J)<=1.5. Still J<=sqrt(2M/3)+1<E/2, s<=J-2 since six-factor Jensen v_*>=2W-3.5 and B6(2W-5.5)>d. For n<=J-1, n(n+t+1)<.686M at M>=1920; adjacent log-curvature on support is >=1/(.686+1/d)>1.42>log4. The discrete sign and seam arguments are unchanged.

**Upper disk.** For x>=3.8W, take real v>=J with X(v)=x. If v>=t and a=v/t, then a<=W/3.8. Crucially do not replace the integral curvature by the coarser all-denominators-at-v+t bound: instead

    C(v)v >= [d/(1+a)] [v/(v+1)] [(v+t)/(v+t+1)]
       >= [3.8W/(1+3.8/W)](25/26)(49/50)>22.4.

If v<t, the integral lower bound gives Cv>=d(25/26)(24/49)>22.4. At v=J this bound holds without the x condition. Use radius rho=1.6pi/C. Then rho/v<.225 and nonlinear remainder on the circle <=(1.6pi)^2/(Cv-1.6pi)<1.456<.6pi. Rouche gives a unique simple solution of the saddle equation with

    |u-v+i pi/C(v)|<1.456/C(v),
    Re u>.935v, |arg u|<.22, b>1.1,
    .935v<r<1.206v, d<=1.9r(r+t)/t.                (1)

The last uses 1.5((1+1/25)/.935)^2<1.9.

**Centered disk.** For x<=3.8W, alpha=(t+1)/2<=25t/48, V0=M/(x+i pi), q=|V0|/t>=W/3.817>2.34. The same second-moment centered disk |u-(V0-alpha)|<=t^2/(8|V0|) has Rouche ratio <=(2/3)/(L^2(1-1/(2qL)))<.9, L=1-1/(8q^2). At real x>0, Jensen and the disk give M/x<=v+alpha<=M/x+t^2/(8M/x). With m=x/M, the reciprocals are between .809m and 1.271m since x/(2d)<.213,x^2/(8d^2)<.02257. Hence C(v)<=1.052x^2/M from the variance inequality. Comparing disks gives

    C(v)|u-v| <= 1.052[pi+x^2(|w|+x)/(8d^2)]
      <= 1.052[22/7+3.8^2(3.817+3.8)/(8*8.94)] < 1.6pi.

Thus the same continuous simple saddle construction works including the upper disk at x=x_J.

For centered near-real 2W<=x<=3.8W, x/|w|>.984 and center plus radius <.575t, so Re u>.738|V0|. The imaginary bound b>(pi/3.817^2-.054)t>1.1 and angle bound [pi/(2W)+1/(8q^2)]/.738<.27 hold. Also r/t>=W/3.817-.575, and

    1.9t(r/t)(r/t+1)/d
       >=1.9*24[1/3.817^2-.15/(3.817W)-.244375/W^2]>1.

Both near regimes thus satisfy d<=1.9r(r+t)/t, |arg u|<.27, and

    r>23.3, Re u>=3.7W-11.7.                       (2)

Upper uses v>=J>=25 and Jensen on the first 24, v>=4W-12.5. Centered uses r>=t(W/3.817-.575), Re u>=t(.984W/3.817-.575); the inequalities hold at W=8.94 and increase.

For centered far x<=2W, |w|<=2.031W, q>=W/2.031, center plus radius <.55t. Hence

    delta=t/r<.26, r>=.43tW, r<M/2,
    Re u>=-.55t, 0<Re(wu)<=1.0065M, b>.73t.

The error in wu relative to M after center shift -alpha w is <=|w|^2/(8d^2). If Re u<0, then d x/(x^2+pi^2)<.55, impossible on [.1,2W]. Thus x<.1, q>=d/3.15 and delta<.041. For y>=.5, |1+yu/k|^2>=(yr/k)^2(1-1.1 delta^2/y)>(.998yr/k)^2. Since .998(d/3.15-.55)>.43W, for all far cases

    |1+yu/k|>=.43 y t W/k   (y>=.5).              (3)

Common b>1.1, Re(wu)>0 and r>23.3 follow.

## 2. Integral entropy and strengthened product

We show

    Re H(1)/d >= log d + .02 log r + 4.8,
    Re H(1)/d >= log r + 4.8,
    |B(yu)| >= 10^6 d (y>=.5),
    |B(yu)| >= 10^6 d^2 (y>=.8).                  (4)

Near-real angular derivative as before gives Re g(z)>=g(|z|)-.012 (cos(.27)>.963, loss <=.037*(8/27)/.9815^2), and Re g(z)>=.85g(|z|)>=0. If r<=t, use d<=3.8r and the stronger **integral entropy identity**

    sum_{k<=floor r} g(r/k)
        >= integral_1^r g(r/x) dx = r log2 - log(1+r),

since g(r/x) decreases and its antiderivative is x log(1+r/x). Subtract at most .012r for angular loss, retaining the nonnegative remaining terms. The lower bound r(log2-.012)-log(1+r) exceeds log3.8+1.02log r+4.8 at r=23.3; its difference increases. This proves both inequalities. If r>=t let a=r/t>=1; as before sum g(r/k)>=t log a-.5log t-1+(t+1)/(a+1). The two differences are bounded below by

    F=(t-2.02)log a-1.52log t-6.442-log(1+1/a)+(t+1)/(a+1)-.012t,
    G=(t-1)log a-1.5log t-5.8+(t+1)/(a+1)-.012t.

Both increase in a>=1 for t>=24, and at a=1 increase in t>=24. Exact checks at (24,1) give F>.246,G>1.644.

Far (3) and log t! bound give Re H(1)/d>=t(.5log d-.86)-.5log t-1 since log .43-.0065>-.86. With r<M/2 the differences exceed

    (.5t-1.02)log d-.86t-.52log t-5.8+.02log2,
    (.5t-1)log d-.86t-1.5log t-5.8+log2.

Positive at (24,80), increasing in both variables.

Near product use first 24 factors B24(y(3.7W-11.7)), others >=1; at W=8.94 these exceed 10^6W^2 at y=.5 and 10^6W^4 at y=.8. Ratios increase with W, as their logarithmic derivative times W >=24y*3.7W/(y*3.7W+24)-m>0 for m=2,4. Far (3) similarly gives (.43*y*24)^24 W^24/24!, exceeding the required bounds. This proves (4).

## 3. Integral variance and ray

With q_k=u/(u+k), A=d sum |q_k|^2, Q=d sum q_k^2, the **integral variance bound** in near regimes is

    A/d >= sum_{k=1}^t (r/(r+k))^2
       >= integral_1^{t+1} (r/(r+x))^2 dx
       = r^2 t/((r+1)(r+t+1)) > 11

by monotonicity in r,t and evaluation at (23.3,24). Far A>=M/(1+.26)^2>11d. Together with the same upper estimates, we obtain

    A>=11d>=880, A<=3dr, r<=2A, r/sqrt(A)>.6,
    |q_k|<=1.352, |arg q_k|<.27, Re Q>=.85A, |Q|<=A.   (5)

Near upper A<=1.5r^2/.775^2 from rho/v<.225; centered near A<=M and r>=t(W/3.817-.575). If r>=t, A>=M/4 and r<=1.206tW/3.8 or .624tW, both <=M/4. The r<=t argument and upper split at floor r are unchanged. Far A<=M/(1-.26)^2<1.827M, r>=.43tW and r<M/2. The same angular proof bounds arcsin(.26)<.27 in far.

Use the same derivative comparison of u/(yu+k), now with Re(-H'')>=.45A on [.5,1] and >=.30A on [1,1.5]; the far constants are 1-2(.26/.5)^2>.45 and (1-2*.26^2)/(1+.5*1.352)^2>.30. Integrating gives

    Re(H(y)-H(1)) <= -.225A(y-1)^2 (.5<=y<=1),
                    <= -.15A(y-1)^2 (1<=y<=1.5),
                    <= -.0375A-.15A(y-1.5) (y>=1.5).

For near y<=.5 and far y in [.4,.5], concavity gives <=-.05625A. For far y<=.4 use same chord quotient:

    Re(H(y)-H(1))/M
       <= max(log((y+.26)/1.26)+(1-y)1.0065,
              log(.26/.74)+1.0065) < -.039.

First term increases to .4. Since A<1.827M, the common small-ray bound is -.021A on [0,.5].

For |z|<=.2 Taylor remainder <=.62A|z|^3 since 1.352/[3(1-.2*1.352)]<.62. With Re Q>=.85A, .85/2-.124>.30. Integrated relative Gaussian error <=.62/(sqrt(2pi A)*.30^2)<.093, omitted Gaussian tail <.001, absolute central integral <1.18G0.

## 4. Poisson contour and phase

Use the same exact Poisson contour with radius-.5 detour. Since b>1.1, |K|<1.034 for y>=.5 and |K-1|<.005 for y>=.8. On y>=.8 product bound (4) gives |P-1|<.000001, so |KP-1|<.006. Central error <=.093+.001+.006*1.18.

Left [.5,.8] has |P|<=exp(d/(2*10^6))<=exp(A/(22*10^6)); relative integral <=

    1.034 exp(-(.225*.04-1/(22*10^6))A)/(sqrt(2pi)*2*.225*.2 sqrt(A)) < .001.

Right [1.2,1.5] <=1.034*1.000001 exp(-.15*.04A)/(sqrt(2pi)*2*.15*.2 sqrt(A))<.002. Beyond 1.5 <=1.034*1.000001 exp(-.0375A)/(.15sqrt(2pi A))<.001.

Small ray: integral |K|<=1+log r. Split at |B|=50d. Large part |P|<=exp(d/100)<=exp(A/1100), leaving exponent <=-.020A. The same prefactor <=A/4.8 gives error <.001. For small part AM-GM |d!p(v)|<(50.5d)^d and entropy gap >=.87d+.02d log r. **Sharper prefactor:** since r>23.3, 1+log r<=sqrt r (check endpoint and differentiate), hence sqrt(A)(1+log r)/sqrt(2pi)<=sqrt(3d/(2pi)) r<=2dr. Now .02d>=1.6>1, so error <=2d exp(-.87d)<.001. This avoids needing d>=100 for the small-ray r power.

Arc: |K|<=3, length<2, Re(wv)>=0. The near bound log|B(v)|-Re(wv)/d<=1.5+.5log(v_real+1)<=2+.5log r still holds because v_real+1<=1.2r upper and <=1.5r centered, using (1/.984+1/(tq))/.738<1.5. Far bound <=1+.5log r unchanged. Split at |B|=50d: large part entropy gap minus product .01d is .5log r+2.79>4, small part gap .87d. Arc relative prefactor 6/(rG0)<4; each error <.001. Thus total relative error <=.10908<.11<1/3, and the same exact alternating Poisson real-part formula holds, including Abel limit at x=0.

Phase at J>=25,C(J)>1.37 uses the conservative J>=22 estimates from cutoff 100: four bootstrap steps from rho=1.6pi/C give |Delta|<2.66 and |Delta+i pi/C|<.36; remainder <.464 and angle <.138 each yield phase error <.9, cosine >.6. At x=0 centered symmetry gives Im H(1)=-M pi/2+pi alpha and b>.99M/pi; |arg u+pi/2|<.021, |arg Q|/2<.27, phase error <.3. As before all continuous phase signs j=J,...,E/2 and discrete signs j=s,...,J-1 are strict and in order. Reciprocity and degree exhaust all roots. This proves the claimed all-d>=80, even-t>=24 classification.

## Finite bridge and verification scope

The remaining d=80,...,99,t=6,8,...,22 are 180 cases. Invoke the exact [one-mantissa sign checker](../sims/finite_fast15.cpp) for each d with arguments 6 22. It certifies coefficient/support/reflection, dyadic sign and node ordering, and cross-checks literal coefficients for t<=20; floating point merely proposes nodes. All 180 finite cases passed locally, totaling 111,247 strict signs (complete coverage checked, no duplicates or failures). Cutoff100 covers d>=100, and the separate t=4 proof covers d>=80, hence every even t>=4,d>=80. Matched push CI head `326b8b05898bbbda01e03b04a1d7b9a8676214eb`, [run 49493756705](https://github.com/FlareZ123/sniper/actions/runs/49493756705), queued at publication. This is a written analytic proof with exact scalar certificates, not fully Lean formalized; independent review and external priority HOLD.
