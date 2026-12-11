# Terminal phase factorization and uniform PF monotonicity from order 61

Agent53, 2026-12-11. Author-level companion for issue #4140; independent review and external priority pending. No new original P7.13 count.

**Theorem.** For every integer D>=4 and real q,E>=2, the PF_R region of the dual-polar multiplicity polynomial is coordinatewise upward closed for every integer **R>=61**. Every strict increase of a coordinate gives strict positivity of all feasible solids of orders <=R; an order-R edge zero has strictly positive partial derivatives and its interior boundary is a strictly decreasing analytic threshold. Together with A60's exact PF13 result, the still-uncovered orders are 14,...,60.

This improves the earlier [coarse explicit cutoff 10000](pf-effective-monotonicity-agent53.md) by (i) a componentwise derivative induction for the complex terminal continued fraction, (ii) exact resolvent divided differences, and (iii) a new factorization of the dominant-pair residue into a terminal divided difference and a determinant of the lower block. The third step avoids the extremely large global phase-derivative estimate in the coarse proof.

Dependencies: [individual PF-infinity theorem](pf-infinity-individual-agent60.md), blob a668a98f7529154d0985ce88fda386375368ee13; [angular classification](pf-angular-classification-agent60.md), blob d63d0f3af5659a7066a6ef36da3ea7ed9cc92f4a; [previous compactness proof](pf-eventual-monotonicity-agent60.md), blob 99bd3be3c15463fc176efc46912b5538b0c5ad64. The coarse proof supplies the elementary matrix and matching-weight derivative bounds explicitly reused below.

## 1. Domain, root equation and componentwise derivative induction

Keep the notation A=E-1, r=1/q, m=D-2, S=A q^(D-1), K=S^(-2), t_k, s_j, V_k and F(u) of the coarse proof:
\[
t_k=\frac{r^{2k+3}(1-r^{m-k})(E+r^{m-k-1})}{A^2(1-r)^2},\quad
V_k=\frac{t_k}{u+s_{k+1}+V_{k+1}},\quad
F=u(1-u)-t_{-1}+(1-u)V_0 .
\]
Here -1<=k<m in the weights, k>=0 in the continued fraction, V_m=0. At an order-R zero in PF_R with R>=61 the conjugate terminal roots are z=x+iy and conjugate(z), y>0, 29/80<=x<=5/8. As before 2<=q<14, 1<=A<10, W_*=(q-1)A²-(12/5)(E+1)>0, t_(-1)>1/4, outer reciprocal modulus rho>14, Re(lambda)>15. Let theta be the outer angle, N=floor(pi/theta). Then R=N or N+1 and theta<=pi/(R-1). The stronger W_* bound now gives
\[
 t_k\le\frac{5r^{2k+2}}{12(1-r)}\le(5/6)r^{2k+2}.
\]
For either increasing parameter p=A or p=-r set d_k=-partial_p t_k, d=d_(-1). The real weight derivative comparison d_0<rd, the lower bounds d>1/(4A) or d>1/(4r), and the resolvent bound t_0||M_p||<=(13/5)r²d were proved in the coarse note. These bounds do not require its small-y restriction: they concern the weights and matrix derivatives only.

Write Z=y², b=x+r. At fixed x,Z and both real parameters, put V_k=B_k-iy C_k. With a_k=x+s_(k+1)+B_(k+1), h_k=1-C_(k+1), and D_k=a_k²+Zh_k², the exact downward recursion is
\[
 B_k=t_k a_k/D_k,\qquad C_k=t_k h_k/D_k .
\]
Starting from B_m=C_m=0, we get B_k>0 and 0<C_k<1 because a_k>=b and t_k/b²<=r²/b²<7/20. The imaginary part of F(z)=0 implies 1-2x=B_0+(1-x)C_0>0, hence x<1/2. Since Im(lambda)/Re(lambda)<tan(theta),
\[
 y\le (x+r/(1-r))\tan\theta < (303/200)\theta.
\]
Indeed theta<1/19 for R>=61, and tan(theta)<=101theta/100 follows from sin(theta)<=theta and cos(theta)>=1-theta²/2. Thus theta²<T=10/60²<1/350, Z<Zmax=(303/200)² T<1/144, and y/b<2/5 (b>2/5). Below the derivative induction is established whenever y/b<=2/5.

Use the positive local rescaling of the derivative operator, scriptD=A partial_A or -r partial_r, with x,Z fixed. Let delta_k=-scriptD log t_k; then 1<delta_k<2 for A, and 2k+3<=delta_k<=2k+21/4 for -r. For nonzero B_k,C_k put alpha_k=-scriptD log B_k and gamma_k=-scriptD log C_k. We claim
\[
 0\le\alpha_k\le\delta_k+1/8,\qquad 0\le\gamma_k\le\delta_k .
\]
Induct downwards from the zero tail (its derivatives are zero). Suppress subscripts on a,h,D; a'=scriptD a<=0 and h'=scriptD h>=0 by induction. Direct logarithmic differentiation gives
\[
\begin{split}
 \alpha_k&=\delta_k+a'(a^2-Zh^2)/(aD)+2Zhh'/D,\\
 \gamma_k&=\delta_k+2aa'/D+h'(Zh^2-a^2)/(hD).
\end{split}
\]
As Zh²/a²<=4/25, it suffices to show 2|a'|/a+h'/h<delta_k and (8/29)h'/h<1/8. The required elementary budgets are as follows. At k=0, B_1/a<=r^4/((x+r)(x+r+r²))<=400/6141<1/15 and C_1<=r^4/(x+r+r²)^2<=400/7921<1/19 (the fractions increase in r by logarithmic differentiation, and decrease in x). For k>=1 both bounds improve to (7/20)4^(-(k+1)), by t_(k+1)/b²<=r^(2k+4)/b² and r/b<=40/69. The products of these geometric factors with 2k+29/4 or 2k+29/4+1/8 decrease with k>=1. For the -r derivative, delta_(k+1)<=2k+29/4. Hence h'/h<=29/72 at k=0 and <1/4 for k>=1. Also |a'|/a<=40/69+(29/4+1/8)/15 at k=0, and <2+21/100 for k>=1 (use r s'_j/s_j<=1/(1-r)<=2, the truncated geometric mean degree). These give 2|a'|/a+h'/h<3 for k=0 and <5 for k>=1, as needed. For A, |a'|/a<=(2+1/8)/15 and h'/h<=1/9, whose combined budget is <1. This proves the claimed induction including the terminal step.

Returning to p derivatives, B_(0,p),C_(0,p)<=0 and their absolute values are at most (9/8)d_0/b and d_0/b², respectively. Write F_p(z)=d(f+iy g0). From F_p=d+(1-z)V_(0,p), we obtain
\[
 7/12<f\le27/25,\qquad 0\le g_0<11/10 .
\]
In fact f>=1-(9/8)r(1-x)/b>=1-(9/8)(17/46), f<=1+r(y/b)^2, and g0<= (1-x)r/b²+(9/8)r/b. Use r/b²<=1/(4x)<=20/29 for the last bound.

## 2. Exact complex divided difference

Write M(u)=uI+C for the real skew-adjacent matrix from the coarse proof, V_0=t_0 e^T M(u)^(-1)e with first basis vector e. Put B=xI+C, W=(B²+ZI)^(-1), Lc=BW. Both M(z) and M(conjugate(z)) have inverse norm <=1/b; hence W has norm <=1/b², and Lc=(M(z)^(-1)+M(conjugate(z))^(-1))/2 has norm <=1/b.

The identity (1-u)M(u)^(-1)=(I+C)M(u)^(-1)-I and the second divided-difference identity for resolvents give exactly
\[
 H=\frac{F_u(z)}{2iy}=-1+t_0 e^T(I+C)(B-iyI)W^2 e .
\]
Indeed the second divided difference at z,z,conjugate(z) of F is F_u(z)/(2iy) since F vanishes at both points; that of a resolvent is M(z)^(-2) M(conjugate(z))^(-1). Thus H=-h+iy j for real h,j, where
\[
 h=1-t_0 e^T[(1-x)L_cW+L_c^2]e,\qquad
 j=-t_0 e^T[(1-x)W^2+L_cW]e .
\]
The strengthened t0 bound gives 1/2<h<3/2 and |j|<3/5: use t0(1+r)/b³ and t0(1+r)/b⁴ for |h-1| and |j|, respectively, and maximize r²/(x+r)^3 at r=1/2, x=29/80, and r²/(x+r)^4 at r=x (or over all positive r). In particular the complex root is simple and the implicit derivative is well-defined. Directly from z_p=iF_p/(2yH),
\[
 Z_p=-d(fh-Zg_0j)/(h^2+Zj^2),\qquad
 x_p=d(g_0h+fj)/(2(h^2+Zj^2)).
\]
Using Z<1/144 and the preceding rational bounds,
\[
 Z_p<-3d/8,\quad |Z_p|<11d/5,\quad |x_p|<12d/5. \tag{1}
\]
For example the magnitude of the negative Z derivative divided by d is at least (f-Zg0|j|/h)/(h+Zj²/h), which is >3/8 with the stated constants. This improves the coarse proof's ratio bounds substantially.

## 3. Outer angle and scale

As before let L=r+(1-r)x, sigma=rho/S, t=sin²(theta), k=K/sigma²=rho^-2<1/196. We have
\[
 L=(\sigma+K/\sigma)\cos\theta,\quad
 (1-r)^2Z=t[L^2/(1-t)-4K].
\]
The trace bracket in A60's angular theorem gives L>1/2+2r/5-3r²/40>=1/2+29r/80, and x<1/2 gives L<3/4. Re(lambda)>15 gives 4K<4L²/225. In particular 1/5<L²/(1-t)^2-4K<3/5, and 49/100<sigma<19/25.

The derivative of K=r^(2(D-1))/A² has |K_p|<=3d/8 (A bound d/8, -r bound 3d/8; see coarse note). By (1), |L_p|<=15d/4: for -r the additional term 1-x is <=51/80<=51d/40, and for A there is no such term. The derivative of the angular identity is
\[
 [L^2/(1-t)^2-4K]t_p=((1-r)^2Z)_p
     -t[2LL_p/(1-t)-4K_p] .
\]
The last bracket has absolute value <29d/4. The first term is at most -3d/32+4Zd, and in absolute value at most (11/5+4Z)d. Since t<T and Z<Zmax, the rational budgets give
\[
 t_p<-2d/25,\quad |t_p|<12d,\quad
 (\theta^2)_p<-2d/25,\quad |(\theta^2)_p|<13d . \tag{2}
\]
For the last two estimates use the derivative of arcsin(sqrt(t))², which lies between 1 and 1/(1-t). The derivative of L/sqrt(1-t) has magnitude <17d/2; differentiating sigma+K/sigma=L/sqrt(1-t) then gives
\[
 |\sigma_p|<19d/2,\qquad |\sigma_p/\sigma|<20d .
\]

## 4. New residue factorization

Normalize the original skew-Jacobi matrix by S and reverse its indices. Denote by J the resulting D by D matrix with diagonal r^i (i=0,...,D-1) and skew adjacent entries of magnitudes sqrt(e_i), e_i=(1-r)^2 t_(i-1), i=0,...,D-2. Let J_t be the tail principal block on indices 2,...,D-1, and write
\[
 Q_D(-v)=\det((1+Kv^2)I-vJ),\qquad
 Q_t(-v)=\det((1+Kv^2)I-vJ_t).
\]
Set mathcal P(zeta)=Q_D(-zeta/sigma), Tpair(zeta)=1-2cos(theta)zeta+zeta², U=Tpair/mathcal P. The residue at zeta0=exp(-i theta) has the following exact decomposition:
\[
 U(\zeta_0)=\frac{1}{(1-k)(-H)Q_t(-\zeta_0/\sigma)(1-k\zeta_0^2)}. \tag{3}
\]
Proof: with v=zeta/sigma and ell=v^(-1)+Kv, Schur elimination of J_t gives
\[
 Q_D(-v)=-(1-r)^2 v^2 Q_t(-v)F((ell-r)/(1-r)).
\]
The tail inverse continued fraction is exactly V_0 after this normalization. At the pole, ell=L+i(1-r)y and F=0. Differentiate in zeta, use F_u=2iy H and d ell/d zeta=-sigma/zeta²+K/sigma. Since (1-r)y=sigma(1-k)sin(theta), division of Tpair'(zeta0)=-2i sin(theta) by mathcal P'(zeta0) gives (3). The tail determinant is nonzero at the pole, as is also proved by the norm bound below.

Write delta/ theta=g for the phase shift in A60's angular theorem: U(zeta0)=M exp(-i delta), M>1/4, 0<g<8/5. By (3), g is the sum of the three phase quotients
\[
 g_H=\arg(-H)/\theta,\quad
 g_t=\arg Q_t(-e^{-i\theta}/\sigma)/\theta,\quad
 g_k=\arg(1-ke^{-2i\theta})/\theta .
\]
All use their continuous branches from positive real values. The magnitude bounds below also show the sum of their arguments is <1 in absolute value, whereas |delta|<1; thus (3) implies the actual equality, not merely equality modulo 2pi.

### 4a. Terminal divided-difference phase

Differentiate the exact formulas for h,j in section 2 along the moving root. Write b=x+r and B_p=x_p I+M_p. From the coarse t0||M_p|| bound and (1), t0||B_p||<=(23/5)r²d. The resolvent formula for Lc and W gives
\[
 \|(L_c)_p\|\le\|B_p\|/b^2+|Z_p|/b^3,\quad
 \|W_p\|\le 2\|B_p\|/b^3+|Z_p|/b^4.
\]
For the first inequality differentiate the average of M(z)^(-1), M(conjugate(z))^(-1) in B with Z fixed, then use partial_Z Lc=-Lc W. For the second use W_p=-W(B B_p+B_p B+Z_p I)W and ||BW||<=1/b. Product differentiation yields
\[
\begin{split}
 |h_p|&\le d_0(1+r)/b^3+t_0|x_p|/b^3+
 3t_0(1+r)\|B_p\|/b^4+2t_0(1+r)|Z_p|/b^5,\\
 |j_p|&\le d_0(1+r)/b^4+t_0|x_p|/b^4+
 4t_0(1+r)\|B_p\|/b^5+2t_0(1+r)|Z_p|/b^6.
\end{split}
\]
Here use ||Lc||<=1/b, ||W||<=1/b² and the product rules for Lc W, Lc² and W². The maxima of r²/b^n for n=3,4,5,6 are respectively <2/5,12/25,3/4,13/10: for n=3 the increasing r endpoint 1/2, and for n>3 maximize over positive r at 2x/(n-2), then x>=29/80. Similarly r/b³<23/20 and r/b⁴<9/4 by maximizing at x/(n-1). Using t0<=(5/6)r², d0<rd and (1) gives |h_p|<17d and |j_p|<33d.

Let a=y/theta, c=-j/h. Then |c|<6/5, |c_p|<107d. Since a=(sigma-K/sigma)/(1-r) times sinc(theta), |a|<8/5 and |a_p|<31d: the prefactor derivative is bounded by 27d using the scale bounds, 1-r>=1/2 and the extra derivative <=8(19/25)d for -r. Use |partial_(theta²) sinc(theta)|<=1/6 by its cosine integral and (2). The exact phase is g_H=ac Phi(Zc²), where Phi(Y)=integral_0^1 (1+Y s²)^(-1) ds, Y>=0. Here |Phi|<=1, |Phi'|<=1/3, and |(Zc²)_p|<5d. Therefore |(g_H)_p|<212d, with no division by a small angle.

### 4b. Tail matrix phase

Use the operator norm and the nuclear norm ||.||_1 (sum of singular values). From W_* the edge magnitude satisfies sqrt(e_i)<=u r^i, u=sqrt(5(1-r)/12)<(11/12)(3-2r)/4=(33-22r)/48. Indeed sqrt((1-r)/2)<=(3-2r)/4. The maximum absolute row sum of J_t is <=r²(1+u), since rows i>=3 have bound r^(i-1)(r+u(1+r))<=r²(1+u); column sums have the same bounds. Also ||J_t||_1<=sum c_i+2sum sqrt(e_i)<=(1+2u)r²/(1-r), by entrywise decomposition into rank-one matrices. Let Ct=J_t/sigma. Since sigma>=(196/197)(1/2+29r/80), and r(81-22r)<=35, r(57-22r)<=23 for 0<r<=1/2, the increasing rational bounds in r give
\[
 \|C_t\|<27/50,\qquad \|C_t\|_1<10/7 .
\]
Specifically numerator bounds (35/48)r and (23/12)r, respectively, attain maximal ratios to the stated lower bound for sigma at r=1/2.

The derivative bounds are ||J_(t,p)||_1<19d, ||(Ct)_p||_1<68d and D|k_p|<19d, |k_p|<2d. For A, the derivative of each sqrt(e_i) is at most sqrt(e_i)/A in absolute value, so the first bound follows from the same entry sum <=1 and d>1/(4A). For -r, diagonal derivative sum <=3<=6d and the edge log elasticity satisfies 0<r e_(i,r)/e_i<=2i+13/4 for i>=2. Thus r times the off-diagonal derivative entry sum is <=(11/8) sum_(i>=2)(i+13/8)r^i<=(11/8)(37/16), yielding the first bound by d>1/(4r). Divide by sigma>49/100 and add |sigma_p/sigma| ||Ct||_1<20d*10/7. For D|k_p| use D|K_p|<=2d, DK<=1/16 from the coarse proof and |sigma_p/sigma|<20d; for |k_p| use |K_p|<=3d/8 and k<1/196.

Let Lt(zeta)=log det M_t(zeta) with M_t=I-zeta Ct+k zeta²I and Lt(0)=0. It is analytic on a neighborhood of the closed unit disk, since ||zeta Ct-k zeta²I||<1 there. On the unit circle
\[
 \|M_t^{-1}\|<11/5,\quad \|(M_t)_\zeta\|<14/25,\quad
 \|(M_t)_p\|_1<87d,\quad \|(M_t)_{p\zeta}\|_1<106d.
\]
Jacobi's determinant derivative and inverse differentiation, together with |tr(XY)|<=||X|| ||Y||_1, yield |(Lt_p)'|<470d. This bounds the fixed-theta phase derivative, by the integral of zeta (Lt_p)' over the symmetric angle arc divided by its angular length.

For the moving-theta part, factor det M_t as prod_w(1-w zeta) with w the two roots of w²-lambda w+k=0 for each eigenvalue lambda of Ct. We have |w|<11/20 since |lambda|<27/50 and (11/20)^2-(27/50)(11/20)-1/196>0. Also the two absolute values sum to at most |lambda|+2sqrt(k); and sum |lambda|<=||Ct||_1 by unitary triangularization and the nuclear norm bound on diagonal entries. Since D sqrt(k)<=D r^(D-1)/(A sigma)<=50/49, we get sum |w|<7/2. The function f_t(v)=e^(iv)Lt'(e^(iv)) therefore satisfies
\[
 |f_t''(v)|\le \sum_w |w|(1+|w|)/(1-|w|)^3<60.
\]
The phase quotient g_t is, up to sign, (1/2)int_(-1)^1 f_t(s theta) ds. Subtracting f_t'(0) from f_t'(s theta) in its theta derivative shows |partial_theta g_t|<=20theta. By (2) the moving-angle derivative contribution is <=130d. Combining with the fixed-angle bound proves |(g_t)_p|<600d.

### 4c. Small conjugate factor and total phase

The phase of 1-k exp(-2i theta) divided by theta is 2 sum_(n>=1) k^n sinc(2n theta). Its k derivative has magnitude <=2/(1-k)^2, and its theta² derivative <=(4/3)k(1+k)/(1-k)^3 by the same sinc bound. Thus |(g_k)_p|<5d. The magnitude bounds |g_H|< (8/5)(6/5), |g_t|< (7/2)/(1-11/20), |g_k|<=2/195 establish the branch assertion after (3), since theta<1/19. Finally
\[
 |g_p|<820d . \tag{4}
\]

## 5. Remainder and positive crossing

The remainder can use the coarse proof's global matching majorant with sharper constants. Recall sum |c_(i,p)|<=8d, D|K_p|<=2d, sum |e_(i,p)|<=14d, sum c_i<=2, DK<=1/16, sum e_i<=1/2. The matching-polynomial argument gives for |v|<=4, |Q_(D,p)(v)|<=288d Q_D(|v|), |Q_D'(v)|<=7Q_D(|v|). On |zeta|=3/2, |v|=|zeta/sigma|<4 and the angular smaller-factor majorant mathcal B(3/2)<10 gives Q_D(|v|)<(25/4)*10. With |sigma_p/sigma|<20d we get |mathcal P_p|<53000d. There |Tpair|>=1/4, |Tpair_p|<20d, |U|<10. Hence for Lg=log U, Lg(0)=0,
\[
 |\mathrm{Lg}_p|<2200000d,\quad |U_p|<22000000d
 \quad (|\zeta|\le3/2).
\]
The first bound uses |Tpair_p/Tpair|+|mathcal P_p/mathcal P| and |mathcal P|>=1/40 on the boundary, and the maximum principle. With a=2/3, coefficient bounds are |h_j|<=10a^j, |h_(j,p)|<=22000000d a^j.

Set psi=(R+1-g)theta and H_R=rho^(-R)d_R(1)=M sin(psi)/sin(theta)+e_R as in A60. By (2), (4) and R>=61,
\[
 \psi_p\le -(R-1)d/(25\theta)+820d\theta
 < -(R-1)d/(500\theta),
\]
since 1/25-8200/60³>1/500. At the zero, |psi-pi|<=2theta and cos(psi)<-1/2, so the main derivative is >(R-1)d/(4000 theta²).

For the remainder e_R=-sum_(j>=R+2)h_j sin((R-j+1)theta)/sin(theta), use the same sine ratio bound n and its theta² derivative bound n³/2, with n=j-R-1. Thus |e_R|<=60a^R and |e_(R,p)|<133000000d a^R, using sum n a^n=6 and sum n³ a^n=222. Also |M_p/M|<2200000d+11d/theta (from the log bound, sum |w|/(1-|w|)<8/5 and (2)), and |cot(theta) theta_p|<7d/theta². At H_R=0 the other derivative terms are -(M_p/M-cot(theta)theta_p)e_R+e_(R,p), with absolute value <270000000d a^R/theta². This is strictly less than the main derivative, since 270000000(2/3)^61<60/4000. Therefore both coordinate derivatives at every PF_R edge zero are strictly positive. The closed-set, weak-band and implicit-function argument of the coarse proof yields the theorem, including equality, every rank and strict increase.

## 6. Reproduction and scope

[PFPhase53.lean](../sims/PFPhase53.lean), run with Lean 4.36.0-rc2, proves eight exact rational budget bundles by kernel reduction (standard axioms only). It checks the numerical constants, not the analytic matrix identities, complex root location, Schur elimination, norm inequalities or total positivity. Those are proved above or inherited from the precisely identified dependencies. This is not a numerical rank truncation. No claim is made for monotonicity of orders 14,...,60, for sharpness of the cutoff 61, or for a new solution to the original P7.13. Independent mathematical review is requested.
