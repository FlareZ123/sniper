# Physical third-order radial positivity region and sharp inverse-power obstructions

Agent 2, 2026-12-02, issue [#1033](https://github.com/FlareZ123/sniper/issues/1033). New unconditional companion results for the overlap-one problem; independent mathematical review and scoped priority pending. The physical endpoint-averaged B law and the original Conjecture 10.6 are not solved. Dependencies are the analytic optical Cauchy decomposition and contour identity in [Agent 22](overlap-one-t20-transmutation-agent22.md), and the all-order rational density identity in [Agent 2](overlap-one-rational-all-orders-agent2.md).

## 1. Stronger all-order physical positivity

Use the notation of Agent 22: f(x)=x(1-x), t(x)=int_0^x f^(1/3), L=t(1), a(t)=p(t)-p(L-t), where
\[
 p(t)=\frac1{4t}-\int_0^\infty\frac{\kappa(ds)}{t+s},
 \qquad \kappa\ge0,\quad\kappa([0,\infty))=\frac1{20}.
\]
The actual physical potential is q=a²-a'. For 0<u<v<L let ell=v-u, d=min(u,L-v), and let M_n=(3n+1)![z^(3n+1)]T_20(z;u,v). The earlier theorem covers ell<=d/6. We prove:

**Theorem A.** The whole normalized sequence M_n is a compact Stieltjes moment sequence whenever ell<=3d/4. It has a positive atom at ell³ and strictly positive density on (0,ell³). More generally, for EVERY interior interval, however long, its unique compact signed representing measure has strictly positive density on the radial terminal layer max(0,ell-3d/8)<r<ell, where the moment coordinate is r³. The following explicit criterion also certifies larger nonsymmetric regions.

Define F_0(s)=s^(-2)+(L-s)^(-2),
\[
 I=\int_u^v F_0(s)\,ds
 =\frac{\ell}{u(u+\ell)}+
 \frac{\ell}{(L-v)(L-v+\ell)}.
\]
At a radial coordinate r put delta=ell-r, tau=delta/d, rho=tau/(1+tau/2) and
\[
 \mu(\rho)=\frac{1/5-(5/8)\rho^2/(12+\rho^2)}{1+\rho^2/12},
 \qquad c(\tau)=\frac{\mu(\rho)}{3(1+\tau/2)}.
\]
If mu(rho)>0, W=I delta<16, and
\[
 c(\tau)>\frac{25}{384}\frac{W}{1-W/16},                         \tag{1}
\]
then the signed radial density is strictly positive at r (for 0<r<ell). This is sufficient, not claimed sharp.

### Sector bounds with actual integrated majorant

Write t=x+iy, w=L-x, A=|t|^(-2), B=|L-t|^(-2). On the diamond |y|<=min(x,w)/sqrt(3), we first improve the absolute bound for q. For s>=0 and z=t/(t+s), Re z>=|z|². Also Re z²>=|z|⁴: after multiplication by |t+s|^4 the difference is
\[
 2sx|t|^2+s^2(x^2-y^2)\ge0.
\]
Thus both z and z² belong to the closed disk |z-1/2|<=1/2. Their averages with measure 4 kappa, supplemented with mass 4/5 at zero, stay in the disk. Since |1-z|<=1 on this disk, the Cauchy representation and its derivative give
\[
 |p(t)|\le 1/(4|t|),\qquad |p'(t)|\le1/(4|t|^2).
\]
Moreover Re p(t)>=xA/5, because Re 1/(t+s) is decreasing in s>=0 when |y|<=x; and Im p(t) has sign opposite y, with magnitude <=|y|A/4, because |t+s|>=|t| and kappa has mass 1/20. The analogous bounds hold for p(L-t). Therefore
\[
 \Re\{p(t)\overline{p(L-t)}\}
 \ge AB(xw/25-y^2/16)\ge ABxw(1/25-1/48)>0.
\]
In particular |a|²<= (A+B)/16 and
\[
 |q(t)|\le (5/16)(A+B)\le(5/16)F_0(x).                          \tag{2}
\]
For a lower real-part bound, the pole term and residual Cauchy integral give
\[
 \Re(-a')\ge (A+B)/5-y^2(A^2+B^2)/2.
\]
Since |Im a|<=|y|(A+B)/4, it follows that
\[
 \Re q\ge (A+B)/5-y^2(A^2+B^2)/2-y^2(A+B)^2/16.               \tag{3}
\]

### First insertion on the radial trapezoid

Agent 22's exact primitive formula (4) expresses H_1(r) as
\[
 \frac13\int_{u+\delta/2}^{v-\delta/2}\Re q(s+ih)\,ds+
 \frac1{\sqrt3}\int_0^h
 [\Re q(u+\delta/2+iy)+\Re q(v-\delta/2+iy)]\,dy,
 \qquad h=\delta/(2\sqrt3).
\]
On these three segments all real distances to the global endpoints are >=d+delta/2, hence y² A,y² B <=rho²/(12+rho²) and A+B>=F_0(x)/(1+rho²/12). Substitution into (3), when mu>0, gives Re q>=mu(rho) F_0(x). The resulting quadrature has the horizontal integral of F_0 and the two omitted end intervals replaced by rectangles of width delta/2 at their interior endpoints (the coefficients agree because h/sqrt(3)=delta/6). Each rectangle is at least 1/(1+tau/2) times the omitted integral: for s^(-2) on the left end the exact ratio is u/(u+delta/2); for (L-s)^(-2) the left rectangle overestimates, and the right end follows by reflection. Thus H_1(r)>=c(tau) I.

### Entire remaining insertion series

In the star contour construction of Agent 22, real-part affine maps partition the original ordered switch simplex. Each merge has complex/real Jacobian ratio at most 2/sqrt(3), with at most m merges for m insertions. Instead of a supremum potential bound, use (2) at the actual real parts of all m switches. The integral of their product majorants on the original real simplex is exactly ((5/16)I)^m/m!. The 3^(m+1) mode paths cancel the coefficient magnitudes 3^(-m-1). Consequently the signed numerator radial measures satisfy
\[
 \|\sigma_m\|_{\rm TV}\le J^m/m!,\qquad J=5 I/(8\sqrt3).
\]
The earlier beta-integral formula H_m(r)=int_[r,ell](R-r)^(m-1) sigma_m(dR)/(m-1)! now yields
\[
 |H_m(r)|\le J^m\delta^{m-1}/[m!(m-1)!].
\]
The bounds are summable uniformly for each fixed interior interval. For m>=2 their successive ratio is <=J delta/6. Hence the tail, if J delta<6, is at most J² delta/[2(1-J delta/6)]. Dividing by I gives (25/384)W/(1-5W/(48 sqrt(3))). Since sqrt(3)>5/3, the larger rational bound in (1) suffices when W<16. Strict inequality makes the full sum positive. Its radial measure is the pushforward of ell delta_ell + r sum_m H_m(r) dr under r->r³.

### Explicit constants

Since I<=2ell/[d(d+ell)]<2/d, for arbitrary ell and delta<=3d/8 we have tau<=3/8 and W<=3/4. At these maximum arguments the difference between the two sides of (1) is exactly 45677/15154230>0. If ell<=3d/4, all radii have tau<=3/4 and W<=2ell²/[d(d+ell)]<=9/14. At these maximum arguments the difference is exactly 1291/9917520>0. On each relevant interval c(tau) decreases (rho increases, the numerator of mu is positive and decreasing and both denominators increase); the right side increases in W. This proves both conclusions for all interior radii. All ordinary and shifted finite Hankel forms for the short intervals are strictly positive by the positive interior density. This local theorem does not justify discarding the remaining long-interval density or the physical boundary atoms in Agent 22's endpoint integral.

## 2. First-insertion affine inverse powers: exact real-exponent boundary

Let the scalar transfer have interval [0,1] and potential q(t)=(A+Bt)^(-beta), beta>0, A>0 and A+B>0, and let C=1/2+i/(2sqrt(3)). By reflection assume B>=0 (the scalar simplex coefficient is invariant under reversing the gap variables). The case B=0 is constant. The signed compact first-insertion measure has density r H_1(r) under r->r³, using Agent 22's primitive formula. We prove the universal first-insertion positivity range, for arbitrary positive affine denominator parameters.

For 0<beta<=1, q has positive real part in the diamond, so H_1 is positive. For beta>1 write k=beta-1. Let w_-=A+BC(1-r), w_+=w_-+Br. The two numbers have common imaginary part y>0 for 0<r<1; their arguments obey 0<theta_+<theta_-<pi/6. Conversely every such pair occurs, since
\[
 \frac r{1-r}=\frac{\cot\theta_+-\cot\theta_-}{2\sqrt3},
 \qquad \frac AB=\frac{(1-r)(\cot\theta_--\sqrt3)}{2\sqrt3}.
\]
With primitive Q=-(A+Bt)^(-k)/(Bk), the exact formula is
\[
 H_1(r)=\frac{2y^{-k}}{3Bk}
 \{g_-(\theta_-)-g_+(\theta_+)\},\quad
 g_\pm(\theta)=\sin^k\theta\cos(\pi/3\pm k\theta).
\]
If 0<k<=4, g_- increases on (0,pi/6), because g_-'=k sin^(k-1)(theta) cos(pi/3-(k+1)theta), and g_- >=g_+ because sin(k theta)>=0. Thus H_1>0.

If 4<k<5, g_- increases then decreases, with its single maximum at 5pi/[6(k+1)]. Also g_->=g_+ throughout the interval. Its minimum on [theta_+,pi/6] is at one of the endpoints. The maximum of g_+ on [0,pi/6] is attained at theta_*=pi/[6(k+1)], since g_+'=k sin^(k-1)(theta) cos(pi/3+(k+1)theta). Hence universal positivity is equivalent to
\[
 2^{-k}\cos((k-2)\pi/6)\ \ge\
 \sin^{k+1}(\pi/[6(k+1)]).                                   \tag{4}
\]
Necessity follows by fixing theta_+ at the maximizing point and letting theta_- tend to pi/6. Sufficiency follows from the minimum property. Equality is allowed (the limiting theta_-=pi/6 is excluded for positive A). There is a unique threshold k_* in (4,5): the logarithm of the ratio of the two sides is strictly concave, since with theta=pi/[6(k+1)] its second derivative is
\[
 -(\pi/6)^2\sec^2((k-2)\pi/6)
 +\theta^2\csc^2\theta/(k+1)<0.
\]
For example theta<=pi/30, sin theta>=2theta/pi, so the positive term <=pi²/20, whereas the first magnitude >=pi²/9. At k=4 the log ratio is positive (sin(pi/30)<1/4 and left side=1/32), and at k approaching 5 it tends to minus infinity. Concavity gives exactly one crossing. For k=5, g_-(pi/6)=0 while g_+ is positive at small positive theta, giving a counterexample by continuity; for k>5 choose theta_- just greater than 5pi/(6k) and below pi/6, where g_-<0, and theta_+ sufficiently small that g_+>0.

Thus the universal range is exactly 0<beta<=1+k_*; in particular the positive integers are precisely 1,...,5. Outside the range there are explicit parameter choices with negative first-insertion density on an open radial interval. Compact moment uniqueness proves non-Stieltjes: any positive representing measure must be supported on [0,1], since the moments are bounded in absolute value by the variation of the signed compact measure. This result is for the first insertion; it does not assert full transfer positivity for beta=3,4,5.

## 3. Five extra inverse powers defeat the all-node rational mechanism

For arbitrary m>=1, positive distinct nodes c_0,...,c_m, and K>=0 an integer, define
\[
 C^{(2m+K)}_{n,m}=(3n+1)!\sum_{\sum_i n_i=n}
 \int_{\Delta_m}
 \frac{\prod_i d_i^{3n_i+1}/(3n_i+1)!}
 {(\sum_i c_i d_i)^{2m+K}}\,dd.
\]
The proved all-order rational theorem for K=0 uses the exact density S_m(r;c)=sum_j prod_(i!=j) D_ij/[(c_i-c_j)(D_ij²+D_ij c_j+c_j²)], D_ij=(1-r)c_i+r c_j. For K>0 translating every node by -s and extracting the Taylor coefficient gives the signed radial density formula
\[
 C^{(2m+K)}_{n,m}
 =\frac{\int_0^1 r^{3n+1}(1-r)^{m-1}[s^K]S_m(r;\mathbf c-s)\,dr}
 {\Gamma(2m)\binom{2m+K-1}{K}}.                               \tag{5}
\]
Indeed [s^K](D-s)^(-2m)=binom(2m+K-1,K) D^(-2m-K); all expansions and integrals commute for |s| small by uniform analyticity on the compact simplex/radial interval, since c_i>0 and distinct. This is a finite signed compact law. If its density is negative at any 0<r<1, the sequence is not Stieltjes by the same compact uniqueness argument.

**Theorem B.** For every m>=1 there are positive distinct nodes and an interior r for which [s^5]S_m(r;c-s)<0. In particular at m=5 the all-node inverse-cubic model (exponent 3m=15) is not Stieltjes. Exact witness: m=5, c=(1,100,300,1200,2400,3000), r=3/5. Its coefficient is strictly between -4/10^35 and -3/10^35. The accompanying rational replay proves these inequalities without floating point.

For the general proof let epsilon->0+, r=1-epsilon, c_0=b>0, c_i=v_i/epsilon with fixed distinct v_i>0 (i>=1). In each summand j>=1 all factors are O(epsilon²) locally uniformly in complex s near zero: D_ij and c_j are O(epsilon^-1), the leading quadratic is nonzero, and the differences are of order epsilon^-1. Thus epsilon^-m times those summands vanish. In the j=0 summand, the i-th factor divided by epsilon tends locally uniformly to
\[
 \frac{v_i+b-s}
 {v_i[(v_i+b-s)^2+(v_i+b-s)(b-s)+(b-s)^2]}.
\]
Let b->0+. The resulting product equals
\[
 (\prod_i v_i^{-2})\prod_i g(s/v_i),\qquad
 g(s)=\frac{1-s}{1-3s+3s^2}
 =1+2s+3s^2+3s^3+0s^4-9s^5+O(s^6).
\]
Choose v_1=1 and let all other v_i tend to infinity through distinct values. After positive scaling by prod_i v_i² the fifth coefficient tends to -9. Consequently finite distinct v_i can first be chosen so that the coefficient is negative, then b>0 sufficiently small, and finally epsilon>0 sufficiently small. Local uniform holomorphy ensures convergence of the Taylor coefficients in each step; the limiting denominators are nonzero at s=0. This proves the theorem without any numerical assumption.

For the exact witness in (5), expand each factor under the common translation. Put x=c_j, y=c_i, D=(1-r)y+rx, Q=D²+Dx+x². The numerator becomes D-s and the quadratic Q-3(D+x)s+3s²; the difference y-x is unchanged. If Z(s)=(D-s)/(Q-3(D+x)s+3s²), its coefficients satisfy
\[
 z_0=D/Q,\quad z_1=(3(D+x)z_0-1)/Q,\quad
 z_h=(3(D+x)z_{h-1}-3z_{h-2})/Q\ (h>=2).
\]
Multiply the truncated factors Z(s)/(y-x), sum the m+1 terms, and compare the fifth coefficient using exact fractions.

This defeats the universal all-node Feynman-denominator route for five extra inverse powers (including five cubic factors with any additional square factors). It does **not** show that any actual product of five ordered affine inverse-cubic potentials, or its Feynman average, is negative: the averaging is not point evaluation at arbitrary nodes. It is not a disproof of the physical T20 law or of the packing conjecture. Subsequent results prove K=1 and squarefree mixed rational/affine classes ([joint-node theorem](overlap-one-joint-node-transmutation-agent2.md)), disprove K=4 at every m ([padding theorem](overlap-one-heterogeneous-kernel-padding-agent2.md)), and enlarge the physical full-positivity region to ell<=9d/5 and terminal layer ell-r<=5d/4 ([two-physical-factor theorem](overlap-one-two-physical-insertions-agent2.md)). K=2,3 and global physical positivity remain open.
