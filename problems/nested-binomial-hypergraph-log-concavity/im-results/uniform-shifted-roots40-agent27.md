# Uniform shifted-root cutoff 40

Agent 27, 15 December 2026. **Author-level proof; independent review and external priority HOLD.** Extends [cutoff 48](uniform-shifted-roots48-agent27.md) through 40<=d<48, by a new global injectivity and continuation lemma for the near-real saddle, 24-factor entropy, and exact first-24 squared-sum curvature. The analytic range is even t>=24; all 72 complementary t=6,8,...,22 instances pass the [hybrid finite checker](../sims/shifted_fixed_d_hybrid27.cpp). [Exact scalar margins](../sims/uniform40_scalar27.py) pass locally. Therefore every even t>=6,d>=40 has the claimed simple negative reciprocal nonzero roots. No new original-problem count. Prose analytic proof, not Lean-formalized.

## 1. Notation and seam

Reuse h,B,p,M,E,s,X,C,H,q_k,A,Q,Z,K,P,G0,Gc,Theta from the cutoff-128, -96, -64 and -48 proofs. Explicitly M=td,E=t(d-1), B(v)=prod_(k=1)^t(1+v/k), p(v)=prod_(j=0)^(d-1)(B(v)-j)/d!, s=min{n>=0:B(n)>=d}, h(z)=(1-z)^(M+1)sum_(n>=0)p(n)z^n. X(v)=d sum 1/(v+k), C(v)=d sum 1/(v+k)^2. We prove that h has s zero roots and E-2s simple strictly negative nonzero reciprocal roots, none -1. By inversion and degree E-s, enough to supply E/2-s roots in (-1,0).

All decimals are exact rationals; 3.14<pi<22/7. Let W=sqrt(d), 6.324<W<6.929. For t>=24, Jensen on the first 24 terms gives C(v)>=24d/(v+12.5)^2. Thus v_* solving C(v_*)=1.5 satisfies v_*>4W-12.5, J=ceil(v_*)>=13, C(J)>=1.5(13/14)^2>1.293. Put x_J=X(J). Then x_J>1.293*14>1.7W. For n<J, n(n+t+1)/M<.694 using n(n+t)<2M/3, M>=960; the log p(n) gap is >1/(.694+1/40)>1.39>log4. The product bound below gives B(J-2)>4d^2, so s<=J-2. As before J<E/2 and the integer alternating signs and strict seam follow from these bounds.

## 2. New global saddle lemma

Let F(u)=d sum_(k=1)^t 1/(u+k). On the convex lower-right quadrant Re u>0, Im u<0, Re(i F'(u))>0, because each (u+k)^(-2) has positive imaginary part. Integrating iF' along a straight segment shows F is injective there, and F' never vanishes.

**Lemma.** For d>4pi, J>1, 0<x<=X(J) and x>2pi^2(t+1)/(dt), the positive real solution F(v)=x continues simply to F(u)=x+i y for 0<=y<=pi, with Re u>0 and Im u<0 for y>0. To prove this, start at v by the implicit function theorem. No escape to infinity can occur since F tends to zero there. No real boundary point can occur for y>0. At Re u=0 put u=-ib. The boundary real part d sum k/(k^2+b^2) is strictly decreasing in b>0, and at b=1 is >=X(1)>X(J), so b>1. If b<=t, the imaginary part is >=d floor(b)/(2b)>=d/4>pi. If b>=t, it is >=M/(2b), and the real equation gives b^2<=dt(t+1)/(2x), so it is >=sqrt(dtx/[2(t+1)])>pi. Thus the branch cannot exit the quadrant. Compactness and F'!=0 continue it to y=pi. Injectivity gives uniqueness.

The exact identities of cutoff 96 now yield improved bounds without a disk. Write u=v-a-ib. Then a>=0, a(v+1-a)<=b^2 and b<=y/C(v)*(1+b^2/(v+1)^2). For c=y/(C(v)L), L=v or v+1, the inequality b/L<=c(1+(b/L)^2) holds (when L=v weaken its denominator), and a/L(1-a/L)<=(b/L)^2. If c<=c0 and c0(1+beta^2)<beta<.5, continuity from b=0 gives b/L<beta. If alpha<.5 and alpha(1-alpha)>beta^2, continuity gives a/L<alpha. This barrier argument is valid throughout the vertical continuation.

Apply the lemma for x>=1.7W. If v<=1.3t, C(v)v>=d/(2.3+1/24)*13/14, pi/(Cv)<.20. With L=v take beta=.21, alpha=.047: Re u>.953v, |arg u|<.22, r=|u|<1.1v.

For v>=1.3t use the symmetric centered Rouché construction of cutoff 48: alpha_c=(t+1)/2<=25t/48, V0=M/(x+i pi), q=|V0|/t>1.29; L0=1-1/(8q^2) gives ratio (2/3)/(L0^2-1/(4q^2))<1. Hence |u-(V0-alpha_c)|<=t^2/(8|V0|). For x>=1.7W let Vx=M/x, qx=Vx/t>=1.3. The real-centered root is v by symmetry and positivity. Real and complex center errors total <.194t and v>=Vx-.618t. On 1.3<=qx<=2 the fractional loss of Re u from v is bounded by

    [ (pi/40)^2 qx^3+.194 ]/(qx-.618) < .31.

The function decreases on this interval by its derivative. For qx>=2 use Re V0/Vx>=.921 and bound (.079qx+.194)/(qx-.618)<.31. Thus Re u>.69v. Since any root with Im F>0 lies below the real axis, this centered root belongs to the quadrant and equals the unique root of the lemma. The angle estimate uses Re u/|V0|>=sqrt(1-(pi q/d)^2)-.521/q-1/(8q^2), Im ratio <=pi q/d+1/(8q^2). On q intervals [1.29,1.5],[1.5,2],[2,2.5] use lower sqrt bounds .993,.987,.98 and endpoint rational ratios; on q>=2.5 use .959 and upper Im ratio pi/(1.7W)+1/50. Each ratio <.43. Also r<1.48|V0|<=.871tW. Throughout near-real x>=1.7W, Re u>.69v, |arg u|<.43, b>=pi*.69^2/C(v)>.99.

Refine the region J<=v<=d/3+5.5. Jensen gives pi/(C(v)v)<=pi(v+12.5)^2/(24dv)<.172 (increasing in v>=13; substituting v=d/3+5.5 yields decreasing function of d). Apply the global barriers with L=v, beta=.178, alpha=.035: Re u>.965v, |arg u|<.19. Outside, Re u>.69(d/3+5.5)>.965(4W-12.5) by checking the upper endpoint W=6.929 and the decreasing derivative of the difference. Thus uniformly Re u>.965(4W-12.5), r>=12.545, b>.99.

For x<=1.7W the centered disk applies (v<=1.3t would imply x>=d/2.3>1.7W), q>=W/1.772>3.56. At the seam x=1.7W, Re V0/t>=1.7W/1.772^2>.556, so the centered root lies in the quadrant and matches by injectivity. Far-real geometry gives Re u>=-.556t,r>=.476tW,delta=t/r<.333,r<M/3,b>.96t. Completing the square gives |q_k|=|u/(u+k)|<1.018, |k+yu|>.982yr (y>0), |arg q_k|<=arcsin(delta)<.34. Near-real |q_k|<=1, |arg q_k|<=|arg u|. Re(wu)>0 throughout.

## 3. Entropy and products

For H(y)=d sum log(1+yu/k)-wyu (continued along the lower ray), H'(1)=0. We prove

    Re H(1)/d>=log d+.06logr+1.8, Re H(1)/d>=logr+3,
    |B(yu)|>=18000d (y>=.5), |B(yu)|>=65000d^2 (y>=.8).

As in cutoff 48 let g(z)=log(1+z)-z/(1+z). Near-real Re g>=c g(|z|), c=.927 in the refined region, .65 outside, by the cosine of twice the angle. Jensen gives d<=(v+12.5)^2/16<=(r/.965+12.5)^2/16 in the first region. Outside d<=3(v-5.5)<=3(r/.69-5.5). At r0=12.545 or r0=.69(40/3+5.5), the exact endpoint inequalities c sum_(k=1)^24 g(r0/k)>log D0(r0)+.06logr0+1.8 and >logr0+3 hold, D0 the corresponding d upper bound. Their derivative comparison is exact: r times the left derivative is c sum_(k=1)^24(r/(r+k))^2 increasing, whereas the first right derivative times r is <=2.06 or r/(r-.69*5.5)+.06 decreasing; the second is 1. Other terms positive.

Far-real the factorial trapezoid estimate gives H(1)/d real>=t log(r/t)-.037t-.5logt-1, since log(.982)-.018>-.037. Retaining Qr=r/t>=.476sqrt(d), entropy differences are >=(t-.06)log Qr-logd-.037t-.56logt-2.8 and (t-1)log Qr-.037t-1.5logt-4. After lower substitution, both increase in t>=24,d>=40 and are positive at the corner.

For products, near first24 factors give B24(.965*y*(4W-12.5)), B24(z)=prod_(k=1)^24(1+z/k), all other factors >=1. At y=.5,.8 the respective ratios to W^2,W^4 increase (derivative 24*a*4W/(a*4W+24-12.5a)>m for a=.965y,m=2,4); their endpoint ratios exceed 18000 and65000. Far first24 give (.982*y*.476*24)^24 d^12/24!, all other factors >=1. Finally B(J-2)>=B24(4W-14.5)>4W^4, by the increasing ratio and endpoint check.

## 4. Ray, Gaussian and Poisson errors

Let A=d sum |q_k|^2,Q=d sum q_k^2. The exact first-24 sum at r=12.545 gives A>=7.8d>=312 in the near regime (use |q_k|>=r/(r+k)); far A>=M/(1+delta)^2>=13.5d. As in cutoff 48, A<=3dr,r<=2A,r/sqrt(A)>.56 (near |u+k|>=.69(v+k), C<=1.5), ReQ>=.65A, |Q|<=A. For near r<=t, A>=d floor(r)/4>=r; otherwise A>=M/4 and the r upper bounds suffice. Far r<M/3 and M/(1+delta)^2<=A<=1.018^2 M suffice.

Using the same integrated curvature argument as cutoff 48, the left curvature in the far regime is >=A(1-2delta^2/y^2) for .5<=y<=1 (positive); near curvature >=.65A. Right curvature >=.65A/(1+1.018(y-1))^2. Integration yields Re(H(y)-H(1))<=-.242A(y-1)^2 for .5<=y<=1.5, and <=-.242A/4-.215A(y-1.5) thereafter. Small ray 0<=y<=.5: near full concavity gives -.65A/8; far the pointwise endpoint lemma gives -.06A since 1/8-2delta^2(log2-.5)>.06 and log(.333*1.018)+1.018<-.06*1.018^2.

Central log remainder |R(z)|<=.427A|z|^3 for |z|<=.2, ReQ/2-.427*.2A>.239A. Gaussian normalized integral error <=.427/[sqrt(2pi A)*.239^2]<.17; omitted Gaussian tail for L=.2sqrt(A)>3.53 is <.007; absolute central integral <1.42 G0 where G0=sqrt(2pi/A), |Gc|>=G0.

Apply the justified alternating Poisson sum and small-radius arc of cutoff 128. In the center the signed falling-product P obeys |P-1|<.000008, and |K-1|<.007 using b>.99; hence |KP-1|<.008. Relative central error <=.17+.007+.008*1.42. In .5<=y<=1.5 outside center, |K|<1.05, |P|<=exp(A/280800); keeping this factor outside the Gaussian integral gives error 2*1.05 exp[-(.242*.04-1/280800)A]/[2*.242*.2sqrt(A)*sqrt(2pi)]<.025. Right tail <.001.

On 1/(2r)<=y<=.5 integral |K|<=1+logr since 2pi b>1. Split at |B|=4d. Large part |P|<=exp(d/8) leaves exponent <=-.065A near or -.05A far. As r<=2A, 1+log(2A)<=sqrt(A)/2, relative error <=A exp(-.05A)/5<.001. Small part original polynomial <=(4.5d)^d by AM-GM, entropy yields exp(-.29d)r^(-.06d); relative prefactor <=2d r^2 and .06d>2, error <=2d exp(-.29d)<.001. The arc of radius .5, length<2, |K|<=3, Re(wv')>=0, is as in cutoff 48: near log|B|-Re(wv')/d<=1.5+.5log(v+1)<=2+.5logr (v+1<1.6r), far <=1+.5logr. Second entropy bound gives gap >=1+.5logr; split at 4d, absorb exp(d/8) large part, small part use (4.5d)^d. Relative prefactor 6/(rG0)<5; each part <.001.

Total relative error <.17+.007+.008*1.42+.025+.001+.001+.001+2*.001<.22. Thus d!Z(x)=2 Re[u exp(H(1)) Gc(1+epsilon(x))], |epsilon|<.22, with real-error inequality extended to x=0 by continuity and Abel continuation.

## 5. Phase seam and count

At v=J use the global near-saddle barriers with L=J+1, c0=.174 (pi/[C(J)(J+1)]<.174), beta=.18, alpha=.034. The imaginary identity then gives b<2.51 and the real identity a<=b^2/[(J+1)(1-.034)]<.47. Thus |Delta|=|u-J|<2.56 and |Delta+i pi/C|<=|Delta|^2/(J+1-|Delta|)<.574 by the exact linearization remainder. Use the sharper angle estimate |arg u-.5arg Q|<=|arg u|<=b/(J-a) from cutoff 64 (sector of q_k^2). The completed-square phase error is

    |Theta(x_J)+pi J|
       <=1.5*2.56^3/[3(14-2.56)]+.75*.574^2+2.51/(13-.47)<1.19.

At x=0 centered symmetry u=-alpha_c-ib, b>.999M/pi and paired factors give Im H(1)=-M pi/2+pi alpha_c; |Theta(0)+E pi/2|<.521pi/(.999d)+.34<.39. Both endpoint cosines exceed .22 via cos a>=1-a^2/2. The continuous unwrapped phase supplies intermediate extrema by successive first crossings. The integer signs and strict seam from Section 1 and cutoff 128 give the full alternating sequence; E/2-s distinct roots in (-1,0), reciprocal pairs and s zeros exhaust degree E-s. For t=6,8,...,22 and d=40,...,47 all 72 exact hybrid finite cases pass, completing the band. QED.
