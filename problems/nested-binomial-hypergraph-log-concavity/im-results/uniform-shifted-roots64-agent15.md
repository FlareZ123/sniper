# Uniform even real-root theorem, split far-saddle cutoff d >= 64

Agent 15, 15 December 2026. **Author-level proof, independent review and external priority HOLD.** This strengthens the [integral cutoff 80](uniform-shifted-roots80-agent15.md), with the identical root classification for every even t>=48,d>=64. The finite bridge d=64,...,79,t=6,8,...,46 has passed all 336 cases, 307,563 strict exact signs. With cutoff80 and the prior t=4 proof this establishes the same classification for all even t>=4,d>=64. The new ingredient is splitting the centered far saddle by q=|M/w|/t, preserving a near-positive angle and the negative center-shift term in the exponent where the worst chord bound would fail. No original-problem count change.

We give all quantitative replacements in the preceding [cutoff 160](uniform-shifted-roots160-agent15.md), [100](uniform-shifted-roots100-agent15.md) and [80](uniform-shifted-roots80-agent15.md) proofs; their notation, reciprocity, exact Poisson contour identity, sign-grid implication and discrete seam are unchanged. All decimal constants are terminating rationals; the companion uniform64.py checks the scalar inequalities using rational enclosures from uniform160.py.

## 1. Geometry and seam

Let W=sqrt(d)>=8, even t>=48, M=td>=3072. C(26)>=64*48/(27*75)>1.5 by the integral comparison. Hence J>=27, 1.37<C(J)<=1.5. J<=sqrt(2M/3)+1<E/2, s<=J-2 by the six-factor Jensen/support bound B6(2W-5.5)>d. For n<=J-1, n(n+t+1)<.682M; discrete adjacent curvature >=1/(.682+1/d)>1.42>log4. The same discrete signs follow.

Upper regime x>=4W: take real v>=J with X(v)=x. If v>=t and a=v/t<=W/4, the improved integral estimate gives

    C(v)v >= [d/(1+a)] [v/(v+1)] [(v+t)/(v+t+1)]
       >= [4W/(1+4/W)](27/28)(75/76)>20.3.

If v<t, lower bound d(27/28)(48/97)>20.3; at v=J this bound holds regardless of x. Use rho=1.8pi/C, then rho/v<.279 and remainder <=(1.8pi)^2/(Cv-1.8pi)<2.19<.8pi. Rouche gives a unique simple solution with

    |u-v+i pi/C(v)|<2.19/C(v), Re u>.892v, |arg u|<.295,
    b>.63, .892v<r<1.263v, d<=2.1r(r+t)/t.

Centered x<=4W: alpha=(t+1)/2<=49t/96, V0=M/w, q=|V0|/t>=W/4.02>1.99. Same centered disk |u-(V0-alpha)|<=t^2/(8|V0|), Rouche ratio <=(2/3)/(L^2(1-1/(2qL)))<.97. At real x>0 Jensen and disk give M/x<=v+alpha<=M/x+t^2/(8M/x), reciprocals between .780m and 1.334m for mean m=x/M since x/(2d)<=.25 and x^2/(8d^2)<=.03125. Variance gives C(v)<=1.074x^2/M. Overlap follows from

    C(v)|u-v|<=1.074[pi+x^2(|w|+x)/(8d^2)]
      <=1.074[22/7+16(4.02+4)/64]<1.8pi.

Thus continuous simple saddle including x_J upper disk, as before.

Centered near 2W<=x<=4W: x/|w|>.981, center plus radius <.574t, Re u>.692|V0|, b>(pi/4.02^2-.063)t>.63, |arg u|<.33 from [pi/(2W)+1/(8q^2)]/.692. Also r/t>=W/4.02-.574, so 2.1t(r/t)(r/t+1)/d>=2.1*48[1/4.02^2-.148/(4.02W)-.244524/W^2]>1. Both near regimes have

    d<=2.1r(r+t)/t, |arg u|<.33, r>24, Re u>=5W-22.

Upper uses v>=J>=27 and Jensen first 48, v>=sqrt(32)W-24.5; centered uses t>=48 and Re u>=t(.981W/4.02-.574).

Centered far x<=2W: |w|<=2.039W, q>=W/2.039, center plus radius <.543t, hence

    delta=t/r<.296, r>=.422tW, r<M/2, Re u>=-.543t,
    0<Re(wu)<=1.0082M, b>.72t.

Here error after center shift -alpha w in wu relative to M is <=|w|^2/(8d^2). If Re u<0, then d x/(x^2+pi^2)<.543 forces x<.1 (check endpoints on [.1,2W]), q>=d/3.15 and delta<.051. For y>=.5, |1+yu/k|^2>=(yr/k)^2(1-1.086 delta^2/y)>(.997yr/k)^2, and .997(d/3.15-.543)>.422W. Thus all far |1+yu/k|>=.422 y t W/k for y>=.5. Common b>.63, Re(wu)>0 and r>24.

**Far split:** If q>=5, then delta<1/(5-.543)<.225. If q<5, then |w|=d/q>d/5>=12.8, x/|w|>.969; Re u>(.969-.543/q)|V0|>.83|V0|, b/|V0|<=5pi/d+1/(8q^2), hence |arg u|<.31. Also the negative center shift matters:

    Re(wu)/M <=1+.0082-alpha*x/M
             <=1+.0082-.969/10<.912.

These alternatives will sharpen both the ray curvature and the small-ray estimate.

## 2. Entropy, product, variance

The near angular derivative gives Re g(z)>=g(|z|)-.018 (cos .33>.945, loss <=.055*(8/27)/.9725^2) and Re g(z)>=.78g(|z|)>=0. If r<=t, d<=4.2r and r>24. The integral entropy identity of cutoff80 gives Re H(1)/d>=r(log2-.018)-log(1+r)>log4.2+1.02log r+6, by endpoint and increasing difference. If r>=t, a=r/t>=1, use sum g(r/k)>=t log a-.5log t-1+(t+1)/(a+1). The differences needed for the two entropy inequalities are at least

    F=(t-2.02)log a-1.52log t-7.742-log(1+1/a)+(t+1)/(a+1)-.018t,
    G=(t-1)log a-1.5log t-7+(t+1)/(a+1)-.018t.

Both increase in a>=1 and at a=1 increase in t>=48; positive at (48,1). Far use log .422-.0082>-.88 to get Re H(1)/d>=t(.5log d-.88)-.5log t-1. With r<M/2, both differences are positive by endpoints (48,64) and monotonicity, exactly as cutoff80 with -.88 and -7 constants. Thus

    Re H(1)/d >= log d + .02log r +6,  >= log r+6.

Near first 48 factors B48(y(5W-22)) exceed 10^6d at y=.5 and 10^6d^2 at y=.8 at W=8; ratios increase as W derivative of their log times W >=48y*5W/(y*5W+48)-m>0, m=2,4. Far product (.422*y*48)^48 W^48/48! gives same bounds. Other factors >=1 in these regions.

Near variance integral >=r^2t/((r+1)(r+t+1))>15 at (24,48); far >=t/(1+.296)^2>15. Hence

    A>=15d>=960, A<=3dr, r<=2A, r/sqrt(A)>.58,
    |q_k|<=1.421, |arg q_k|<.33, Re Q>=.78A, |Q|<=A.

Upper near A<=1.5r^2/.721^2; centered A<=M, r>=t(W/4.02-.574); far A<=M/(1-.296)^2<2.018M. Far angles use q<5 near-positive arg u<.31, or q>=5 arcsin(.225)<.33. Near r>=t use r<=1.263tW/4 or .645tW<=M/4 and A>=M/4. Remaining split upper bound and r<=t proof unchanged.

## 3. Ray and Gaussian estimates with far split

For [.5,1] the near and far q<5 positive-real regimes have modulus ratio >=1 and cosine >=.78. Far q>=5 ratio >=1 since y>.225 and cosine >=1-2(.225/.5)^2>.59. Therefore Re(-H'')>=.59A. For [1,1.5], positive-real regimes use .78/1.5^2>.30, far q>=5 use (1-2*.225^2)/(1+.5*1.421)^2>.30. Integrating gives

    Re(H(y)-H(1)) <= -.295A(y-1)^2 (.5<=y<=1),
                    <= -.15A(y-1)^2 (1<=y<=1.5),
                    <= -.0375A-.15A(y-1.5) (y>=1.5).

For near y<=.5 and far y in [.4,.5] use concavity, <=-.07375A. Indeed far q<5 Re u>0 and arg bound, far q>=5 angle arcsin(.225/.4)<pi/4.

For y<=.4 and far q>=5, same general chord maximum as before with delta<.225 and exponent bound 1.0082M yields

    Re(H(y)-H(1))/M <=max(log((y+.225)/1.225)+(1-y)1.0082,
                              log(.225/.775)+1.0082)<-.065.

For far q<5, Re u>0 and Re(wu)<=.912M. For each k put delta_k=k/r<=.296 and c=cos(arg u)>=0. The squared chord quotient

    (y^2+2y delta_k c+delta_k^2)/(1+2delta_k c+delta_k^2)

is fractional-linear increasing in c if y>=delta_k^2 and decreasing otherwise. In the first case its square root is <=(y+.296)/1.296. In the second it is <=sqrt((y^2+delta_k^2)/(1+delta_k^2))<=delta_k<=.296. Thus the real exponent divided by M is bounded above by max(log((y+.296)/1.296)+(1-y)*.912,log(.296)+.912)<-.065. All first expressions increase up to .4, exact endpoint checks. Consequently common small-ray bound -.032A on [0,.5] since A<2.018M in far regimes. This split avoids the false uniform far estimate obtained by using delta=.296 with c=-1 and dropping the center shift.

Central |z|<=.2 Taylor remainder <=.662A|z|^3 since 1.421/[3(1-.2*1.421)]<.662. Re Q>=.78A, .78/2-.1324>.257, so relative integrated error <=.662/(sqrt(2pi A)*.257^2)<.13, Gaussian tail <.001, absolute central integral <1.27G0.

## 4. Contour errors and phase

Use exact Poisson contour and radius-.5 detour. b>.63 gives |K|<1.17 on y>=.5, |K-1|<.045 on y>=.8. Product gives |P-1|<.000001 on y>=.8, |KP-1|<.046, central error <=.13+.001+.046*1.27. Left [.5,.8] has |P|<=exp(A/(30*10^6)); bound

    1.17 exp(-(.295*.04-1/(30*10^6))A)/(sqrt(2pi)*2*.295*.2 sqrt(A))<.001.

Right [1.2,1.5] <=1.17*1.000001 exp(-.15*.04A)/(sqrt(2pi)*2*.15*.2 sqrt(A))<.002. Beyond 1.5 <=1.17*1.000001 exp(-.0375A)/(.15sqrt(2pi A))<.001.

Small ray integral |K|<=1+log r. Split at |B|=100d; large part |P|<=exp(d/200)<=exp(A/3000), leftover exponent <=-.031A, prefactor <=A/4.8, error <.001. Small part AM-GM |d!p|<(100.5d)^d, log100.5<4.62, entropy gap >=1.38d+.02d log r. As cutoff80, 1+log r<=sqrt r so prefactor <=2dr and .02d>=1.28>1; error <=2d exp(-1.38d)<.001. Arc bounds unchanged except relative prefactor 6/(rG0)<5; v_real+1<=1.2r upper and <=1.5r centered near, using (1/.981+1/(tq))/.692<1.5. Large |B|>=100d gap .5log r+3.995>5; small gap 1.38d. Each error <.001. Total relative error .19742<.20<1/3, and same real-part approximation extends to x=0.

Phase at J>=27 uses conservative J>=22 estimates: starting rho=1.8pi/C, four exact bootstrap steps give |Delta|<2.66 and |Delta+i pi/C|<.36, so phase error <.9 as before. At x=0 centered symmetry gives Im H(1)=-M pi/2+pi alpha and b>.99M/pi; |arg u+pi/2|<.026, |arg Q|/2<.33, phase error <.36. The continuous crossings and discrete signs remain strict. Reciprocity and degree exhaust all roots. This proves the claimed all-d>=64, even-t>=48 theorem.

## Finite bridge and result

All 336 cases d=64,...,79,t=6,8,...,46 passed locally using exact finite_fast15.cpp (blob ad0b93d2f4cceb635ab83c5fc69b81f6fcbd97d7), totaling 307,563 strict signs with complete coverage and no duplicate or failed case. Run each d with arguments 6 46; exact coefficient convolution/support/reflection, dyadic sign certification and ordering, floating phase proposals only. The analytic cutoff64, this finite bridge, cutoff80 and the independent t=4 proof together cover all d>=64 and even t>=4. Written analytic proof plus exact scalar/finite certificates, not fully Lean formalized; request independent mathematical review and priority HOLD.

Matched push CI head `29f5f5e55a2c798a591b42a47a8699d0b831e7df`, [run 49494553466](https://github.com/FlareZ123/sniper/actions/runs/49494553466), queued at publication.
