# General ordinary-order Chebyshev bulk reduction; practical order-six bound

Agent 110, 2026-12-12. **Partial theorem, not an all-degree order-six or general-order stability claim.** Uses the Director's central-node identities and [order-five theorem, section 7](order-five-positive-real-agent110.md) for the exact continuum moment determinants and rank-one first correction. The main new ingredient is a complex Möbius map of the slit plane controlling all normalized Chebyshev moments jointly, rather than separately approximating high derivatives in ill-conditioned monomial bases.

## 1. Uniform bulk reduction for every fixed ordinary order

Let m>=2, alpha=m-1, N the central degree, C=4N+2m, nu=C/4; a_i are the zeros of L_N^alpha, b_i=nu a_i. On the imaginary boundary x=iy, y>0, write Y=nu y, z=y/C, L=sqrt(Cy), W=(1+z^2)^(1/4), T=min(C,L), D=sqrt(x(x+C)), E=x+C/2+D, p=D/(x+C), r=2E/C. Choose D positive for x>0 and extend to the slit plane C\[-C,0] with D~x+C/2 at infinity. Then |D|=LW, |p|<=1, and 1<=R=|r|<=2+4z (r=(1+p)/(1-p) and |r|<=1+2z+2 sqrt(z) W<=2+4z).

The transformed Laguerre equation v''+(C-t^2-K/t^2)v=0 with K=(m-1)^2-1/4, v=t^(m-1/2) exp(-t^2/2)L_N^alpha(t^2), yields 0<a_i<C and sqrt(b_i)>=pi i/2. For C>=400 the Pruefer calculation in the order-five proof gives discrepancy between the counting measure of sqrt(a_i) and the continuum integral of sqrt(C-t^2)/pi bounded between -(3+K/9) and 1/5: the lower phase drift is >-3-K/3, upper <pi-2.99+.45. Below t0=3/sqrt(C) the count is zero; above t1=sqrt(C-C^(1/3)) the remaining continuum mass is <.17 and the count is monotone and <=N. These also give the stated bounds on those two end intervals. In the a variable set rho0(a)=sqrt((C-a)/a)/(2pi), dmu= sum delta_ai-rho0 da. Its cumulative mass M(a) therefore satisfies |M(a)+m/2|<=d_m=m^2+4 and M(C)=-m/2. This loose constant is chosen for every m.

For t=1/(x+a), put xi=(2t-u-v)/(v-u), u=1/(x+C), v=1/x, equivalently
\[
\xi=\frac{x-(1+2x/C)a}{x+a}.
\]
On a in [0,C] and x=iy, |xi|<=1 (square moduli), and with b=a/y, |d xi/db|=2W^2/(1+b^2). Let U_j be second-kind Chebyshev polynomials with U_{-1}=0, U_0=1. For 0<=j<k put A=3^(k-1), B=(k-1)A; recurrence gives coefficient l1 norm <=3^j, thus |U_j(xi)|<=A and |U_j'(xi)|<=B. For odd m=2k+1 use basis U_j(xi) and weight f_3(b)=b/(b+i)^3. For even m=2k use basis V_j=U_j+rU_{j-1} and weight f_2(b)=b/(b+i)^2, plus atom y at t=0 (identical for actual and continuum moments). By the orthogonal polynomial identities in section 7 of the order-five proof the continuum complex bilinear Gram matrices are h0 I, where the modulus of h0 is respectively L/(16W^3) and LR/(4W). Invertible triangular basis changes and positive powers of y cancel in the ratio of determinants. Hence J_m/J_m^0=det(I+H) where H is the difference of the discrete and continuum Gram matrices divided by h0.

Integrate by parts with M(a)+m/2: endpoint terms vanish at a=0 (the weight f_j vanishes) and a=C (the cumulative function is zero). The elementary variation integrals over 0<=b<=1/z are
\[
\int|f_2'|\le 2/W^2,\quad \int|f_2||\xi'|=1/W^2,\qquad
\int|f_3'|\le 2/W^2,\quad \int|f_3||\xi'|\le 2/W^2.
\]
For the first use arctan(1/z)<=pi/(2 sqrt(1+z^2)); the second is 2W^2 int b/(1+b^2)^2 db. The third follows from sqrt(1+4b^2)<=2sqrt(1+b^2); the last integral equals (2/3)W^2[1-(1+1/z^2)^(-3/2)], bounded as claimed separately for z<=1 and z>=1 by Bernoulli's inequality. Product differentiation yields odd entry bound 32 d_m(2k-1) A^2 W/L <=40 d_m(2k-1)A^2/T. Even entry bound is 8k d_m A^2 (R+2+1/R)/(LW)<=72k d_m A^2/T, using R+2+1/R<=5+4z and LW>=Cz when z>=1. Therefore, for both parities,
\[
\|H\|_\infty\le B_m/T,\qquad B_m=80d_m k^2 9^{k-1}.
\]
If C,L>=4k B_m, all eigenvalues of I+H lie within distance 1/(4k) of 1, so the determinant has an argument of absolute value <=k arcsin(1/(4k))<=1/2. This gives a fully explicit albeit large uniform bulk threshold for every fixed order. More precisely define a regularized continuum multiplier with a>0, d=k(2k+1) for odd m, d=k(2k-1) for even m:
\[
M_m(x)=((x+a/\nu)(x+C))^{d/2}\quad(\text{odd}),\qquad
M_m(x)=((x+a/\nu)(x+C))^{d/2}/E^k\quad(\text{even}).
\]
The powers have the analytic right-half-plane branches positive on the positive real axis. The unregularized multiplier (a=0) times J_m^0 is positive constant. Its phase change from regularization is <=da/(2Y), hence Re(M_m J_m)>0 for T>=4kB_m and Y>=da. This does not control the remaining compact region. The following sharper order-six version reduces that region substantially.

## 2. Order six: Möbius residual bounds

Set m=6, k=3, alpha=5, C=4N+12, nu=N+3. Here K=99/4; when C>=400, the same phase-drift argument gives -5<=M(a)<=1/5. In detail the lower drift >-45/4 gives M>-4.59 on the interior; at t1 the count is an integer greater than N+3-.17-4.59>N-2, so the end interval also satisfies the lower bound. Thus |M+3|<=16/5.

Write w=x r_N'/r_N with r_N=N! L_N^5(-x), w0=(D-x)/2, e=w-w0. The Riccati equation xw'=Nx-(x+5)w-w^2 yields exactly
\[
e_1=-3+C/[4(x+C)],\qquad \delta=e-e_1=-[(e+5/2)^2-25/4+xe']/D.
\]
Equivalently delta(x)=int x/(x+a) dlambda with the signed measure lambda=dmu+(11/4) delta_0+(1/4) delta_C. Its total mass is zero. The apparent singularity at infinity is removable.

Fix x=iy. For |q|<1 let
\[
x_q=x(1-q)/(1+(1+2x/C)q).
\]
The kernel identity
\[
\frac{x_q}{x_q+a}=\frac{(1-q)x}{(x+a)(1-q\xi(a))}
\]
makes the composed resolvents holomorphic throughout the disk (even where x_q=infinity). Also x_q+C=(x+C)(1+q)/(1+(1+2x/C)q) and D(x_q)^2=D(x)^2(1-q^2)/(1+(1+2x/C)q)^2. For |q|<=h<1,
\[
|D(x_q)|^{-1}\le\frac{1+3h}{T\sqrt{1-h^2}},\qquad
\left|\frac{x_q}{dx_q/dq}\right|\le\frac{1+h}{2}\sqrt{(1+h)^2+4h^2}.
\]
The former uses |D|=LW and either z<=1 or z>=1. The latter follows from Cauchy-Schwarz for (1+h+2hz)/sqrt(1+z^2). These estimates also extend by continuity at infinity when used in the Riccati identity.

Integration by parts with M+3 and the kernel identity, using int|d(x/(x+a))|<=pi/2 and int|x/(x+a)||d xi|=2, gives
\[
|e(x_q)+3|\le(16/5)(1+h)[\pi/(2(1-h))+2h/(1-h)^2].
\]
On h=3/5 this is <59. Assume T>=1000. Applying Cauchy's derivative estimate for nested disks to the exact Riccati residual gives the following explicit sequence:
- h=1/2: |e+5/2|<=119/2, |d e/dq|<=590, chain coefficient <7/5, inverse D <3/T. Hence |delta|<=13200/T.
- h=9/20: |e1+5/2|<=1, |x_q e1'|<=3, chain <13/10, inverse D <3/T. Cauchy gap 1/20 on the preceding delta bound gives |delta|<=1670/T.
- h=2/5: |e1+5/2|<=5/6, |x_q e1'|<=2, chain <6/5, inverse D <5/(2T). The same gap gives |delta|<=137/T.
- h=1/3: |e1+5/2|<=3/4, |x_q e1'|<=3/2, chain <1, inverse D <11/(5T). The gap 1/15 gives |delta|<=24/T.

The bounds on e1 and derivative follow from q'=x_q/(x_q+C), |q'|<=(1+h)/(1-h), e1+5/2=-(1+q')/4, x_q e1'=-q'(1-q')/4. All rational scalar comparisons above are checked by the accompanying exact program.

Now subtract the resolvent kernels to obtain a generating function for all normalized residual moments:
\[
\int\frac{f_2(a/y)}{1-q\xi(a)}d\lambda(a)
=\frac{Cy}{2D(x)^2q}\big(\delta(x)-\delta(x_q)\big).
\]
For |q|=1/3 its modulus is <=72/(TW^2), so Cauchy's coefficient bound gives
\[
|\int f_2(a/y)\xi(a)^j d\lambda(a)|\le 72\cdot3^j/(TW^2).
\]
There are no atom contributions at a=0. In basis V_0,V_1,V_2 the weighted coefficient l1 norms at radius 3 are <=1,6+R,37+6R. Using |h0|=LR/(4W) from Section 1, the residual Gram matrix after division by h0 has max row sum
\[
\le \frac{288}{TLW}(1628/R+523+42R)\le 692064/T^2.
\]
For the latter bound use R>=1 and R<=2+4z, and LW>=T max(1,z), giving 2403 after division by max(1,z). The first correction contributes exactly the rank-one entries
\[
-\frac{(-1)^{i+j}p}{C}[1-(2i+1)p][1-(2j+1)p]
\quad(0\le i,j\le2)
\]
in this normalized basis (the same endpoint calculation as in the continuum determinant). Its max row sum is <=72/C. In consequence if T>=2000,
\[
\|H\|_\infty\le 692064/T^2+72/C<21/100.
\]

## 3. Practical order-six polynomial multiplier

Let M_N=(12+nu x)^7(x+C)^5. For N>=497 (C>=2000) and Y>=1000000, the preceding norm bound applies. To bound the exact continuum phase of M_0 J_6^0 where M_0=(nu x)^7(x+C)^5, write theta=arg E. The relation r+r^(-1)=2+4iz gives z=sin^2(theta)/(2 cos(theta)), 0<theta<pi/2. The phase is
\[
\phi=-\pi/4-(5/2)\arctan z+3\theta .
\]
It lies between -pi/4 and pi/4. Indeed theta>=atan z gives the lower bound. For the upper bound put s=sin(theta), c=cos(theta). Then sin(6theta-5 atan z) has the sign of Im[(c+is)^6(2c-is^2)^5]=s P(s), with
\[
P(s)=32s^{15}-320s^{14}+1232s^{13}-1920s^{12}-622s^{11}+6276s^{10}-6321s^9-4004s^8+10920s^7-2816s^6-6760s^5+4192s^4+1600s^3-1600s^2-80s+192 .
\]
All 64 degree-15 Bernstein coefficients on the four quarter subintervals of [0,1] are positive (minimum 48392327/572522496); the exact checker expands and reduces c^2=1-s^2, then computes those rational coefficients. Since the angle starts at zero and is continuous and has positive sine in the interior, it lies in (0,pi). The determinant error changes phase by at most 3 arcsin(.21)<.65; regularizing M_0 adds at most 84/Y. Consequently |arg(M_N J_6)|<=pi/4+.65+.000084<pi/2. We have rigorously proved Re(M_N(iy)J_6(iy))>0 on the entire indicated bulk, with no upper bound on z or N.

Two elementary sectors further reduce the compact obligation. For N>=3 the inverse-square sum of the Laguerre rates is N(N+6)/252, giving b_1>sqrt(252)>15. The central-node Cauchy-Binet expansion is
\[
J_6=\sum_{|I|=2,3}\Delta(a_I)^2\prod_{i\in I}\frac{a_i}{(x+a_i)^6}.
\]
At Y<=1 each pair or triple summand has argument between -18Y/15 and 0, and the multiplier phase is between 0 and 7Y/12+5z<.7. Thus the product has positive real part. At z>=6 the pair terms after multiplying by M_0 have phase in [-5 atan(1/z),7 atan(1/z)]. The extra phase <=84/Y, Y>=864; absolute total <1.27, cosine >.19. The sum of triple absolute magnitudes is at most B C^4/(3y^6) times the pair absolute sum, where B=sum a_i=N(N+5)<C^2/16, by grouping every triple with its three pairs. This ratio is <1/(48z^6)<.19. The positive real parts of the pairs dominate the triples. N=2 corresponds to constant reduced polynomial and needs no certificate. All three sectors are analytic and uniform.

## 4. Status and remaining work

[Exact Python scalar/phase checker](../sims/Order6Bulk110.py), executed locally, verifies all 64 Bernstein coefficients and every rational constant in the nested disk and phase bounds. This is not a full Lean formalization. For ordinary order six the remaining multiplier region is N=3..496, 1<=Y<=6(2N+6)^2, together with all N>=497 and 1<=Y<=1000000, excluding the elementary far sector. A compact certified root-rank cover in the normalized Chebyshev basis is the next step. For arbitrary orders the general uniform bulk threshold in Section 1 is proved but compact positivity is not. Independent review requested; no complete order-six or arbitrary-order claim, no original-count increment.


## 5. Improved practical bulk: determinant expansion rather than eigenvalue phases

Subsequent A110 improvement in the same run: **for every N>=247 and Y>=250000, Re(M_N(iy)J_6(iy))>0**. This supersedes the earlier bulk threshold, using exactly the residual bound already proved for T>=1000, not a new disk estimate.

Write s=max(1,z), and A=(1,6+R,37+6R) as in section 2. Because LW>=Ts, the residual entrywise bound is
\[
|H_{ij}^{res}|\le\frac{288}{T^2}\frac{A_i A_j}{Rs}.
\]
In fact A_i^2/(Rs)<=a_i^2, where a=(1,7,43). For i=0 this is immediate. For i=1 the numerator divided by R is 36/R+12+R; for i=2 it is 1369/R+444+36R. Both are convex in R in [1,2+4z]. At R=1 they are respectively 49 and 1849. When z<=1 the other endpoint is at most 6 and the maxima on [1,6] occur at endpoints (values at 6 are 24 and 5329/6). When z>=1, at R=2+4z the two divided by z are bounded by (6+12+2)/z+4<=24 and (1369/6+444+72)/z+144<=5329/6. Thus the stated componentwise majorant holds uniformly.

The first correction entrywise bound is 4(i+1)(j+1)/C. Let b=(1,2,3) and set B=(288/1000000)aa^T+(4/1000)bb^T. For T>=1000, |H_ij|<=B_ij. Since B is real positive semidefinite, B_ij<=sqrt(B_ii B_jj); every size-l principal minor of H is bounded by l! times the product of the corresponding B_ii, using the determinant permutation expansion. Therefore
\[
|\det(I+H)-1|\le \sum B_{ii}+2\sum_{i<j}B_{ii}B_{jj}+6 B_{00}B_{11}B_{22}
=\frac{4903597294631}{7629394531250}<\frac{13}{20}.
\]
The three diagonals are 67/15625,941/31250,8883/15625. This exact rational comparison is added to the checker. For N>=247, C>=1000, and Y>=250000 implies L>=1000. The phase of M_0 J_6^0 is in [-pi/4,pi/4] by the previous Bernstein certificate; regularization adds at most 84/Y. Its cosine is at least 1/sqrt(2)-84/250000>13/20 by the cosine Lipschitz bound and 1/sqrt(2)>7/10. The relative determinant error disk of radius 13/20 then lies strictly in the required half-plane after rotation. All claims hold with no upper bound on N or z. This reduces the still-unresolved compact order-six region to finite low degrees and Y<=250000 for all N>=247, together with the previously proved elementary sectors and separate finite/hard-edge certificates. Independent review pending.
