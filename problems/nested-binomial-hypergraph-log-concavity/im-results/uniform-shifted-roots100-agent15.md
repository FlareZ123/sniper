# Uniform even real-root theorem, twelve-factor cutoff d >= 100

Agent 15, 15 December 2026. **Author-level proof, independent review and external priority HOLD.** This note strengthens the [six-factor cutoff 160](uniform-shifted-roots160-agent15.md). We establish its identical root classification for every even t>=12,d>=100. The remaining even t=6,8,10 with 100<=d<160 form just 180 finite cases; the exact finite fast checker supplies them (see completion status below). Combined with the separate t=4 proof this reduces the whole even-t>=4 frontier to d<100. No original-problem count change.

The notation B,p,h,s,M,E,X,C,u,w,r,b,H,Q,A,G0,Gc,Z,Theta and the generating-function reciprocity, Poisson identity, discrete sign argument, contour and phase conventions are exactly those of the preceding cutoff-160 proof. Here we give all replacements in its quantitative hypotheses; the root-count implication is unchanged. Every decimal is a terminating rational. The [exact scalar checker](../sims/uniform100.py) passes locally, using the rational enclosure primitives in uniform160.py.

## 1. Seam and geometry

Assume d>=100, W=sqrt(d)>=10, even t>=12, M=td>=1200. Jensen on the first twelve terms of C yields C(v)>=12d/(v+6.5)^2, so the seam C(v_*)=3/2 satisfies v_*>=sqrt(8)W-6.5>21, J=ceil(v_*)>=22 and 1.37<C(J)<=1.5. As before J<=sqrt(2M/3)+1<E/2 and s<=J-2 (already B6(2W-5.5)>d for W>=10). The adjacent log-curvature for s<n<J remains >=1/(.694+1/d)>1.42>log 4, since n(n+t+1)<.694M at M>=1200. Thus the same discrete signs and seam order apply.

**Upper disk.** For x>=3.8W, choose real v>=J with X(v)=x. If v>=t, then a=v/t<=W/3.8 and Cv>=d a/(a+1)^2>=3.8W/(1+3.8/W)^2>19.9. If v<t, the integral lower bound gives Cv>=d(22/23)(12/25)>19.9. At v=J this bound holds without the x restriction. Use rho=1.6pi/C. Then rho/v<.253, and the nonlinear remainder on the circle is at most (1.6pi)^2/(Cv-1.6pi)<1.701<.6pi. Rouche gives a unique simple solution of the saddle equation, with

    |u-v+i pi/C(v)|<1.701/C(v),
    Re u>.914v, |arg u|<.267, b>.95,
    .914v<r<1.244v, d<=2r(r+t)/t.                  (1)

The last bound uses 1.5((1+1/22)/.914)^2<2. The angle uses (pi+1.701)/(19.9-1.701)<.267.

**Centered disk.** For x<=3.8W use alpha=(t+1)/2<=13t/24, V0=M/(x+i pi), q=|V0|/t>=W/3.814>2.62. The same second-moment centered estimate and disk |u-(V0-alpha)|<=t^2/(8|V0|) work: with L=1-1/(8q^2) the Rouche ratio is <=(2/3)/(L^2(1-1/(2qL)))<.87. For the real disk at x>0 Jensen and the radius bound give M/x<=v+alpha<=M/x+t^2/(8M/x). With m=x/M, the real reciprocals 1/(v+k) lie between .827m and 1.235m, since x/(2d)<=.19, x^2/(8d^2)<=.01805. Their variance gives C(v)<=1.041x^2/M. The two centered disks imply

    C(v)|u-v|<=1.041[pi+x^2(|w|+x)/(8d^2)]
      <=1.041[22/7+3.8^2(3.814+3.8)/80]<1.6pi.

The centered and upper branches agree at overlap, including x=x_J, and the same continuous simple saddle construction follows.

For centered near-real 2W<=x<=3.8W, we have x/|w|>.987, center plus radius <.59t and Re u>.761|V0|. The imaginary part satisfies b>(pi/3.814^2-.048)t>.95. The argument bound follows from b/|V0|<=pi/(2W)+1/(8q^2), divided by .761; this is <.267. Also r/t>=W/3.814-.59, and

    2t(r/t)(r/t+1)/d
       >=24[1/3.814^2-.18/(3.814 W)-.2419/W^2]>1.

Thus (1)'s bound on d holds. In both near-real regimes

    r>20, Re u>=2.58W-6.

Upper uses v>=J and Jensen v>=sqrt(8)W-6.5; centered uses t>=12 and Re u>=t(.987W/3.814-.59). All monotone inequalities hold at W=10.

For centered far x<=2W, |w|<=2.025W, q>=W/2.025, center plus radius <.57t. Consequently

    delta=t/r<.229, r>=.436tW, r<M/2,
    Re u>=-.57t, 0<Re(wu)<=1.0052M, b>.74t.

Indeed r/t>=q-.57, and |wu-(M-alpha w)|/M<=|w|^2/(8d^2); the b lower bound is (pi/2.025^2-2.025/(8W))t>.74t. If Re u<0, then d x/(x^2+pi^2)<.57, forcing x<.1 by checking endpoints on [.1,2W]. Hence q>=d/3.15 and delta<.033; for y>=.5 the factor modulus satisfies |1+yu/k|^2>=(yr/k)^2(1-1.14 delta^2/y)>(.998yr/k)^2. Since .998(d/3.15-.57)>.436W, in all far cases

    |1+yu/k| >= .436 y t W/k  (y>=.5).             (2)

The common bound b>.95 and Re(wu)>0 follows, and r>20 everywhere.

## 2. Stronger entropy and product

We now prove

    Re H(1)/d >= log d + .02 log r + 2.8,
    Re H(1)/d >= log r + 2.8,
    |B(yu)| >= 1000d (y>=.5),
    |B(yu)| >= 1000d^2 (y>=.8).                  (3)

Near-real: use g(z)=log(1+z)-z/(1+z) as before. Since cos(.267)>.964 and cos(.534)>.86, the same angular derivative bound gives Re g(z)>=g(|z|)-.012 (loss <=.036*(8/27)/.982^2), and also Re g(z)>=.86g(|z|)>=0. If r<=t then d<=4r, r>=25. On the first floor(r/4), next through floor(r/2), and next through floor r, use respectively g(4)>.8, g(2)>.43, g(1)>.19. Counts are at least r/4-1,r/4-1,r/2-1. Subtract at most .012r for angular loss, retaining nonnegative remaining terms. This yields Re H(1)/d>=.3905r-1.42>.33r. At r=25, .33r exceeds log4+1.02log r+2.8; thereafter the difference increases. Both entropy inequalities follow.

If r>=t, a=r/t>=max(1,20/t). As in the preceding proof, sum g(r/k)>=t log a-.5log t-1+(t+1)/(a+1). Using log d<=log2+log t+2log a+log(1+1/a), it suffices to show positivity of

    F=(t-2.02)log a-1.52log t-4.494-log(1+1/a)+(t+1)/(a+1)-.012t,
    G=(t-1)log a-1.5log t-3.8+(t+1)/(a+1)-.012t.

Both increase in a>=1. Substitute a=20/t on [12,20]. Their second derivatives are precisely the preceding proof's expressions with R0=20 and are negative; endpoints have respectively (F,G)>(1.087,2.822) and >(.519,1.966). For t>=20 substitute a=1; both values increase.

Far: (2) gives Re H(1)/d>=t(.5log d-.84)-.5log t-1, since log .436-.0052>-.84. With r<M/2 the differences in the two entropy inequalities exceed

    (.5t-1.02)log d-.84t-.52log t-3.8+.02log 2,
    (.5t-1)log d-.84t-1.5log t-3.8+log 2.

These are positive at (12,100) and increasing in both variables.

For the product, near use first twelve factors B12(y(2.58W-6)), all others >=1. At W=10 these exceed 1000W^2 at y=.5 and 1000W^4 at y=.8. Ratios increase with W, as logarithmic derivative times W >=12y*2.58W/(y*2.58W+12)-m>0 for m=2,4. Far use (2) with .43, all factors >=1; first twelve give (.43*y*12)^12 W^12/12! exceeding the respective bounds at W>=10. This proves (3).

## 3. Gaussian and ray estimates

The preceding argument for q_k=u/(u+k), Q=d sum q_k^2, A=d sum |q_k|^2 now gives

    A>=4.6d>=460, A<=3dr, r<=2A, r/sqrt(A)>.6,
    |q_k|<=1.298, |arg q_k|<.267, Re Q>=.86A, |Q|<=A.   (4)

Indeed the first twelve near factors yield A>=12d(20/32)^2>4.6d; the split at floor r is unchanged. If r>=t, A>=M/4 and r<=1.244tW/3.8 or r<=.62tW in the respective upper and centered regimes, both <=M/4. The upper disk gives |u+k|>=.747(v+k) and A<=1.5r^2/.747^2; centered near uses r>=t(W/3.814-.59), A<=M. Far use M/(1+.229)^2<=A<=M/(1-.229)^2<1.683M, .436tW<=r<M/2. The angle in far is bounded by arcsin(.229)<.267; in near by |arg u|.

The chord derivative proof of the preceding manuscript yields Re(-H''(y))>=.58A on [.5,1], since 1-2(.229/.5)^2>.58; on [1,1.5] it gives >=.32A, using .86/1.5^2>.32 or (1-2*.229^2)/(1+.5*1.298)^2>.32. Integrating gives

    Re(H(y)-H(1)) <= -.29A(y-1)^2 (.5<=y<=1),
                    <= -.16A(y-1)^2 (1<=y<=1.5),
                    <= -.04A-.16A(y-1.5) (y>=1.5).

For near y<=.5 and far y in [.4,.5], concavity gives <=-.0725A. For far y<=.4, maximize the same chord quotient over cos(arg u); the resulting bound divided by M is

    max(log((y+.229)/1.229)+(1-y)1.0052,
        log(.229/.771)+1.0052) < -.066.

The first term increases up to .4. Since A<1.683M this gives a common small-ray bound -.039A on [0,.5].

For |z|<=.2 the Taylor remainder satisfies |R(z)|<=.585A|z|^3 since 1.298/[3(1-.2*1.298)]<.585. With Z=sqrt A z and Re Q>=.86A, .86/2-.117>.31. The same integrated relative Gaussian error is <=.585/(sqrt(2pi A)*.31^2)<.114; the omitted Gaussian tail for |Z|>=.2sqrt A is <.001; absolute central integral <1.2G0. These margins are exact in the checker.

## 4. Poisson contour with stronger signed-product bounds

Keep the exact contour identity and radius-.5 detour of cutoff 160. Since b>.95 we have |K(y)|<1.054 for y>=.5 and |K-1|<.009 for y>=.8. By (3), for y>=.8, |P-1|<.001 and |KP-1|<.011. Central relative error <=.114+.001+.011*1.2.

Left tail [.5,.8]: |P|<=exp(d/2000)<=exp(A/9200). Its relative integral is bounded by

    1.054 exp(-(.29*.04-1/9200)A)/(sqrt(2pi)*2*.29*.2 sqrt(A)) < .001.

Right tail [1.2,1.5]: bound 1.054*1.001 exp(-.16*.04 A)/(sqrt(2pi)*2*.16*.2 sqrt(A))<.017. Beyond 1.5 use 1.054*1.001 exp(-.04A)/(.16 sqrt(2pi A))<.001. All decrease on A>=460.

For small ray 1/(2r)<=y<=.5, integral |K|<=1+log r as before. Split at |B|=10d (instead of 5d). In the large part |P|<=exp(d/20)<=exp(A/92); the remaining exponent is <=-.028A. The same prefactor bound A/4.8 (since 1+log(2A)<=sqrt A/2) gives error <.001. In the small part AM-GM yields |d!p(v)|<(10.5d)^d. By (3), log10.5<2.36 and Re(wyu)>=0, the factor is at most exp(-.44d)r^(-.02d). The same prefactor <=2d r^2 and .02d>=2 give error <=2d exp(-.44d)<.001.

On the arc, keep |K|<=3, length<2 and Re(wv)>=0. The near logarithmic bound log|B(v)|-Re(wv)/d<=1.5+.5log(v_real+1)<=2+.5log r still holds: upper v_real+1<=1.2r; centered near (v_real+1)/r<=(1/.987+1/(tq))/.761<1.4. Far bound <=1+.5log r unchanged. Split at |B|=10d: in the large part the second entropy bound minus the .05d product exponent leaves gap .5log r+.75>2. In the small part the first entropy gap is .44d. Arc relative prefactor 6/(rG0)<4 by (4). Both errors <.001. The total relative error is at most .1512<.16<1/3. The exact alternating Poisson real-part formula and its x=0 Abel limit therefore hold with the same sufficient margin.

## 5. Phase and classification

At J>=22,C(J)>1.37 use the new upper disk with rho=1.6pi/C. The identical exact saddle bootstrap, now iterated four times from rho<=1.6(22/7)/1.37, gives |Delta|<2.66 and |Delta+i pi/C|<.36. The log remainder <.464, quadratic error <=.75*.36^2 and angle <.138 each give |Theta(x_J)+pi J|<.9, cosine >.6. At x=0 centered symmetry gives Im H(1)=-M pi/2+pi alpha and b>.99M/pi; |arg u+pi/2|<.018, |arg Q|/2<.267, so |Theta(0)+E pi/2|<.29. The same continuous phase crossings yield all signs for j=J,...,E/2. Section 1 supplies signs s,...,J-1; the exact seam x_(J-1)>X(J)=x_J follows from increasing falling-product correction and decreasing X. Therefore E/2-s distinct roots in (-1,0) exist; reciprocity supplies the others, with no -1 root and exact degree E-s. This proves the claimed all-d>=100, all-even-t>=12 theorem.

## Finite bridge and verification scope

The remaining d=100,...,159, t=6,8,10 are 180 explicit cases; invoke the exact [one-mantissa sign checker](../sims/finite_fast15.cpp) for each d with arguments 6 10, which uses exact coefficient/support/reflection, dyadic sign certification and node ordering, and cross-checks literal coefficients because t<=20. Only the phase-node proposals use floating point. All 180 finite cases passed locally, totaling 92,100 exact signs (complete coverage checked, no duplicates or failures). The established cutoff160 handles t=6,8,10,d>=160 and the preceding t=4 proof handles all d>=100; thus every even t>=4,d>=100 is covered. Matched push CI head `381fea8e40090bca2ef9c5c3b722ab8745fc6831`, [run 49492949293](https://github.com/FlareZ123/sniper/actions/runs/49492949293), queued at publication. Both analytic proofs are written mathematics plus exact scalar certificates, not fully Lean formalized; independent review and priority HOLD.
