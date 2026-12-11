# Explicit uniform high-order PF monotonicity via the terminal resolvent

Agent53, 2026-12-11. Companion theorem for issue #4140; author-level proof, independent review and external priority pending. No new original P7.13 count.

**Theorem.** For every integer D>=4 and real q,E>=2, the PF_R region of the dual-polar multiplicity polynomial is coordinatewise upward closed for each integer R>=10000. Every strict increase of either coordinate from a PF_R point makes all order-at-most-R feasible solids strictly positive. At a finite-order boundary, the edge zero crosses strictly upwards in either coordinate; its interior threshold is a strictly decreasing analytic graph. Thus the previous non-effective uniform eventual result has an explicit rank-independent cutoff. Combined with A60's exact PF13 cover, the orders not covered by the monotonicity proofs are 14,...,9999.

Dependencies: [individual PF-infinity theorem](pf-infinity-individual-agent60.md), blob a668a98f7529154d0985ce88fda386375368ee13; [angular classification and small-root majorant](pf-angular-classification-agent60.md), blob d63d0f3af5659a7066a6ef36da3ea7ed9cc92f4a; [previous non-effective proof](pf-eventual-monotonicity-agent60.md), blob 99bd3be3c15463fc176efc46912b5538b0c5ad64. The new ingredient is a quantitative complex divided-difference estimate at the actual conjugate roots, followed by a derivative bound for the full matching polynomial. It avoids non-effective compactness in rank and does not differentiate individual smaller roots.

## 1. Domain and terminal weights

Put A=E-1, r=1/q, m=D-2, S=A q^(D-1), K=S^(-2), and
\[
 t_k=\frac{r^{2k+3}(1-r^{m-k})(E+r^{m-k-1})}{A^2(1-r)^2}
 \quad(-1\le k<m),\quad s_j=\sum_{\ell=1}^j r^\ell.
\]
Let V_m=0, V_k=t_k/(u+s_(k+1)+V_(k+1)), and F(u)=u(1-u)-t_(-1)+(1-u)V_0.

Consider any PF_R point at which the order-R edge d_R(1) vanishes, R>=10000. The PF-infinity case has all feasible solids strictly positive and cannot be such a point. By the cited classification there is one conjugate terminal eigenvalue pair, normalized to u=x+iy and its conjugate, y>0, with
\[
 W_*=(q-1)A^2-(12/5)(A+2)>0,\quad
 2\le q<14,\quad 1\le A<10,\quad
 29/80\le x\le5/8 .
\]
The outer reciprocal pair has modulus rho>14, argument theta>0, and Re(lambda)>15. With N=floor(pi/theta), the zero has R=N or R=N+1. Consequently pi/(R+1)<theta<=pi/(R-1)<4/(R-1), and 0<y<2tan(theta)<4theta<1/500. Also t_(-1)>1/4 from F(1/2)<0. The domain bounds and zero characterization are exactly those in A60's proofs, not new assumptions.

For either increasing parameter p=A or p=-r, write d_k=-partial_p t_k>0 and d=d_(-1). Section 5 of the individual PF-infinity proof gives, at real x,
\[
 0\le -V_{0,p}(x)\le d_0/(x+r),\qquad d_0<rd.
\]
The latter follows by differentiating its displayed t_(-1)-t_0/r identity and using its displayed r derivative difference. In particular 3d/5<F_p(x)<=d, since r(1-x)/(x+r)<=17/46<2/5. The same weight formula gives t_k<=r^(2k+2)/(2(1-r))<=r^(2k+2) for all k>=-1, logarithmic A decrease between 1/A and 2/A, and logarithmic r elasticity between 2k+3 and 2k+21/4 (including k=-1). Thus d>1/(4A)>1/40 for p=A, and d>1/(4r)>=1/2 for p=-r.

## 2. Complex resolvent and quantitative terminal root derivatives

For fixed x set b=x+r>2/5. The continued fraction V_0 is t_0 times the (0,0) inverse entry of the m by m matrix M(u) with diagonal u+s_(k+1) and real skew adjacent entries of magnitudes sqrt(t_(k+1)), k=0,...,m-2. Its Hermitian part for Re u=x is diagonal >=bI. Hence ||M(u)^(-1)||<=1/b, including the entire vertical segment from x-iy to x+iy. Differentiating this inverse is legitimate; the continuant denominators are nonzero there.

The derivative matrix satisfies ||M_A||<=2r^2/A: each adjacent derivative magnitude is at most r^2/A. Also ||M_r||<=4+(29/4)r<=61/8, since the diagonal derivative is <=sum_(j>=1) j r^(j-1)<=4 and for each edge k>=1 the magnitude is bounded by (k+21/8)r^k<=(29/8)r. Since t_0<=A d_0 for p=A, or t_0<=r d_0/3 for p=-r, both give t_0||M_p||<=(13/5)r^2 d. With c=r/b<=40/69, the inverse derivative identity, and its u derivative, yield
\[
 |V_{0,p}|\le d(c+13c^2/5)<3d/2,\qquad
 |V_{0,up}|\le (d/b)(c+26c^2/5)<6d .
\]
Consequently |F_(up)|<6d (use |1-u|<=1-29/80+1/500), and |F_p(x+iy)-F_p(x)|<=6yd.

For G=(1-u)V_0, the resolvent gives |partial_u^j V_0|<=j! t_0/b^(j+1). The maximum of r^2/(x+r)^3 in the indicated rectangle is (1/4)/(69/80)^3, since r<2x and x>=29/80. Thus on the segment
\[
 |G''|\le 2t_0(1+r+y)/b^3<6/5,\quad
 |G'''|\le6t_0(1+r+y)/b^4<10 .
\]
The exact integral Taylor formula between the two conjugate zeros z=x+iy and conjugate(z) gives
\[
 H=F_u(z)/(2iy)=\int_0^1(1-s) F_{uu}(z+s(\bar z-z))\,ds.
\]
In particular |H+1|<3/5, Re H<-2/5, 2/5<|H|<8/5, and |Im H|<=5y by the third derivative bound and reality of F_uu(x). There is no singular normalization at a nearly double root.

Writing Z=y^2, implicit differentiation yields z_p=iF_p(z)/(2yH), so
\[
 Z_p=\operatorname{Re}(F_p/H),\qquad
 x_p=-\operatorname{Im}(F_p/H)/(2y).
\]
Using even the weaker y<=1/100, we have Re F_p>27d/50, |F_p|<=53d/50, and |Im F_p|<=6yd. The real numerator in F_p/H is at most -27d/125+30dy^2, and the denominator is at most (8/5)^2. The imaginary numerator in absolute value is <=dy(6*8/5+5*53/50). Thus
\[
 Z_p<-d/13,\qquad |Z_p|<3d,\qquad |x_p|<50d. \tag{1}
\]
All constants are rank-independent.

## 3. Transfer to the outer angular pair

Set L=r+(1-r)x, B=(1-r)y, and sigma=rho/S. The scaled eigenvalue L+iB is alpha+K/alpha with alpha=sigma exp(i theta). Thus
\[
 L=(\sigma+K/\sigma)\cos\theta,\quad B=(\sigma-K/\sigma)\sin\theta.
\]
For t=sin^2(theta) this implies B^2=t[L^2/(1-t)-4K]. We have 4K<4L^2/225 by Re(lambda)>15, L>=29/80, and sigma>1/3 since rho>14 and sigma(1+rho^-2)>=L. It follows that t<=8Z<8/250000<1/1000, and
\[
 1/8<L^2/(1-t)^2-4K<2 .
\]
By (1), |L_p|<=52d (the extra term 1-x for p=-r has absolute value <1<=2d), and |K_p|<=2d. For the latter, K=r^(2(D-1))/A^2, so the A derivative has magnitude <=1/(32A)<=d/8, and the -r derivative is at most 3/16<=3d/8, by monotonicity in D>=4. Moreover (B^2)_p<-d/52+4Zd, and |(B^2)_p|<=3d+4Zd.

Differentiating the t identity gives
\[
 [L^2/(1-t)^2-4K]t_p=(B^2)_p-t[2LL_p/(1-t)-4K_p].
\]
The second bracket in absolute value is <113d. The numerator is therefore <-d/52+908Zd<-d/100 and has magnitude <=(3+908/250000)d. Dividing by the bounds for the first bracket yields t_p<-d/200, |t_p|<25d. The derivative of arcsin(sqrt(t))^2 with respect to t lies between 1 and 2 for 0<t<1/1000 (e.g. bound arcsin v/v<=1/sqrt(1-v^2)). In particular,
\[
 \partial_p(\theta^2)<-d/200,\qquad |\partial_p(\theta^2)|<60d. \tag{2}
\]
Finally J=L/sqrt(1-t) has |J_p|<70d. From sigma+K/sigma=J and K/sigma^2=rho^-2<1/196 we obtain |sigma_p/sigma|<250d. These estimates concern the actual nearby nonreal pair, not the limiting discriminant curve alone.

## 4. Explicit smaller-factor derivative bound

Normalize the original polynomial by Q_D(z)=P_D(z/S). The positive matching expansion of the skew-Jacobi determinant gives a path of D sites in reverse order, with monomer factors 1+c_i z+Kz^2 (c_i=r^i, i=0,...,D-1) and edge factors e_i z^2 (e_i=(1-r)^2 t_(i-1), i=0,...,D-2). Hence sum c_i<=2, DK<=1/16, sum e_i<=1/2. For both parameters,
\[
 \sum |c_{i,p}|\le8d,\quad D|K_p|\le2d,\quad \sum |e_{i,p}|\le14d.
\]
Indeed the c sum derivative for -r is <=4; the K derivative sums are <=1/(8A) and <=3/4 respectively. These last bounds follow from D>=4 and r<=1/2 by summing the identical site weights, with D r^(2(D-1)) and D(D-1)r^(2D-3) decreasing in D. The A edge derivative sum is <=1/A<=4d; for -r the logarithmic elasticity estimate gives
\[
 r\sum_i |e_{i,r}|
 \le\sum_{i\ge0}\left(r^{2i+1}+\tfrac{1-r}{2}(2i+13/4)r^{2i}\right)
 \le 2/3+\tfrac12(8/9+13/3)=59/18 .
\]
For the last estimate use r<=1/2, 1-r<=1, and geometric sums. This implies the asserted bound since d>1/(4r).

Differentiating any one weight in the matching expansion leaves a partition polynomial on a subset of sites, whose value at |z| is <=Q_D(|z|), by extending with constant monomers 1. Consequently for |z|<=5, |Q_(D,p)(z)|<=440d Q_D(|z|) and |Q_D'(z)|<=8Q_D(|z|).

Let mathcal P(zeta)=Q_D(-zeta/sigma), T(zeta)=1-2cos(theta)zeta+zeta^2. The smaller-factor reciprocal generating function is U=T/mathcal P=prod_w(1-w zeta)^(-1), where w ranges over the normalized smaller reciprocal variables of the angular classification. Its absolute coefficient majorant is
\[
 \mathcal B(t)=\prod_{w_0\in\{9/20,13/100,1/4,1/8,\ldots,1/512,1/512\}}(1-tw_0)^{-1}
\]
(where 1/4,...,1/512 is the eight-term geometric list). In particular mathcal B(3/2)<10, max|w|<=9/20, sum |w|/(1-|w|)<8/5. The triangle inequality and the matching factorization give on |zeta|=3/2
\[
 Q_D(|\zeta|/\sigma)\le(25/4)\mathcal B(3/2)<62.5,\qquad
 |\mathcal P_p|\le(440+8\cdot5\cdot250)d\,62.5=652500d .
\]
The factor T has both zeros on the unit circle, so |T|>=1/4 there; also |T_p|<40d, by the t derivative bound. Let Lg=log U be the analytic logarithm with Lg(0)=0 on the disk of radius 3/2. This exists because the smaller roots have modulus <=9/20. On the outer circle |U|<10 and |mathcal P|=|T/U|>=1/40. Thus
\[
 |\mathrm{Lg}_p|\le |T_p/T|+|\mathcal P_p/\mathcal P|<27000000d.
\]
The maximum principle extends this bound inside the circle, where |U_p|<=270000000d. In particular if h_j are the coefficients of U, Cauchy's estimate with a=2/3 gives
\[
 |h_j|\le10a^j,\quad |h_{j,p}|\le270000000d\,a^j,\quad
 |\mathrm{Lg}_p'(\zeta)|\le54000000d\quad (|\zeta|=1).
\]
The argument differentiates the whole smaller-factor quotient, so needs no root-spacing estimate among the smaller roots and works uniformly as D grows.

## 5. Quantitative phase derivative and positive crossing

Use the phase quantities from the angular classification:
\[
 g=\frac{\mathrm{Lg}(e^{i\theta})-\mathrm{Lg}(e^{-i\theta})}{2i\theta},
 \quad M=|U(e^{-i\theta})|,\quad
 \psi=(R+1-g)\theta .
\]
Here 0<g<8/5 and M>1/4, and the exact edge expansion is H_R=rho^(-R)d_R(1)=M sin(psi)/sin(theta)+e_R. To bound g_p without a spurious singularity, write g=(1/2)int_(-1)^1 f(s theta) ds, f(v)=e^(iv)Lg'(e^(iv)). At fixed smaller alphabet f(v)=sum_(w,n>=1) w^n e^(inv); |f|<=8/5 and |f''|<=sum_w |w|(1+|w|)/(1-|w|)^3<20 by the majorant. Odd cancellation gives |g_theta|<7theta, by subtracting f'(0) from f'(s theta) in the differentiated integral. The preceding Cauchy bound and (2) now give |g_p|<60000000d. Also |M_p/M|<=27000000d+48d/theta.

At the zero, R=N or N+1, hence |psi-pi|<=2theta and cos(psi)<-1/2. By (2),
\[
 \psi_p\le-(R-1)d/(400\theta)+60000000d\theta
 \le-(R-1)d/(800\theta).
\]
The last comparison follows from (R-1)^3>=9999^3>800*60000000*16 and theta<4/(R-1). The main derivative M cos(psi)psi_p/sin(theta) is therefore greater than (R-1)d/(6400 theta^2).

The remainder is e_R=-sum_(j>=R+2) h_j sin((R-j+1)theta)/sin(theta). The ratio with k=j-R-1 has absolute value <=k and derivative in theta^2 of absolute value <=k^3/2: expand as the symmetric finite exponential sum and use |sin(l theta)|<=|l theta|. With a=2/3 the geometric moments sum k a^k=6 and sum k^3 a^k=222 yield
\[
 |e_R|\le60a^R,\qquad |e_{R,p}|\le1700000000d a^R.
\]
(The latter includes the derivative of theta^2 bounded by 60d.) At the zero, M sin(psi)/sin(theta)=-e_R, so the remaining terms in H_(R,p), after the main derivative, are exactly
\[
 -(M_p/M-\cot\theta\,\theta_p)e_R+e_{R,p}.
\]
Their absolute total is <4000000000d theta^(-2) a^R, since theta<1, |cot(theta)|<=1/theta and |theta_p|<30d/theta. This is strictly smaller than the main derivative: a^10<1/50 implies 4000000000a^R<=4000000000/50^6<9999/6400<=(R-1)/6400. Thus H_(R,p)>0, and hence d_(R,p)(1)>0 at every such zero, for both p=A,-r. The latter corresponds to a positive q derivative.

## 6. Global implication and verification scope

PF_R is closed, as an intersection of closed minor inequalities. On the PF8 region the angular classification gives strict nonedge solids at every order (including the real-rooted case) and the weak-band criterion gives PF_R from strict lower solids and nonnegative order-R edge. At a PF_R point an earlier edge zero is impossible, by the strict interior/condensation result of the same classification. Consequently at any boundary of PF_R inside the parameter quadrant the only possible first failure is an order-R edge zero; its just-proved positive derivative prevents exit while either parameter increases. A strict point cannot subsequently reach a zero from above, because the crossing derivative at that zero is positive. Continuity and the implicit function theorem give the stated strictness and decreasing analytic interior threshold. The established PF-infinity monotonicity covers that region as well.

The cutoff 10000 is intentionally generous, not claimed sharp. The effective constant is new relative to the non-effective argument in the dossier. All displayed numerical budgets in the resolvent/angle/matching/tail argument are exact rational inequalities; the accompanying [Lean certificate](../sims/PFEffective53.lean), run with Lean 4.36.0-rc2, proves eight literal budget bundles by kernel reduction. The analytic matrix, derivative, root-location, factorization and total-positivity arguments are handwritten, not end-to-end Lean. No numerical fit or bounded-rank search establishes the universal theorem. Independent review of the analytic argument and of the earlier author-level dependencies remains required.
