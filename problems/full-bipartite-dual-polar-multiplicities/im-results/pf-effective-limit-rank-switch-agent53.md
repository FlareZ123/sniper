# Effective global finite-order rank-drift switches for R >= 16

Agent53, 2026-12-11, [issue #4140](https://github.com/FlareZ123/sniper/issues/4140). Author-level companion, independent review and external priority pending; no new original-problem count. The previous [asymptotic rank-switch theorem](pf-rank-switch-agent53.md) proved existence/uniqueness for all sufficiently large finite orders, without an effective lower bound. We now cover **every R >= 16**, with the exact switch and its equality direction, and obtain global adjacent-rank comparisons at each such fixed order for all sufficiently large ranks.

## Statement

Let E_R(q) be the clipped limiting PF_R threshold (q,E>=2), E_R(Q,q) its local analytic extension in rank Q=q^(-(D-1)) on the interior threshold, and a_(j,R) the rank Taylor coefficients. For every integer R>=16 there is exactly one q_(s,R) in (7/2,4) on the interior threshold where a_(1,R)=0. It has E_R(q_(s,R))>q_(s,R), and the zero is transverse: a_(1,R)'(q_(s,R))>0. On the interior boundary the first drift is negative below the switch, positive above it. At the switch the second coefficient a_(2,R)<0. Consequently the eventual finite-rank threshold strictly increases in D at q<=q_(s,R), decreases at q>q_(s,R), whenever E_R(q)>2. At exact limiting equality the eventual order is R on the increasing-threshold side (including the switch), and R-1 on the other side.

For each fixed R>=16 there is a sufficiently large integer D_0(R) such that every adjacent pair of ranks D,D+1 with D>=D_0(R) has exactly one nontrivial crossing q_(R,D) of its clipped PF_R thresholds, globally in q>=2. Below it the threshold strictly increases with that rank step, above it strictly decreases unless both thresholds clip at 2. At the switch the common threshold is interior, the difference of the D and D+1 threshold curves has strictly positive slope, and
\[
 q_{R,D}=q_{s,R}+K_R q_{s,R}^{-(D-1)}
                  +O_R(Dq_{s,R}^{-2(D-1)}),\qquad
 K_R=-\frac{(1+1/q_{s,R})a_{2,R}(q_{s,R})}{a_{1,R}'(q_{s,R})}>0.
\]
These adjacent switches decrease strictly to q_(s,R) for sufficiently large D. The proof does not give a uniform effective D_0, nor claim arbitrary small ranks. The earlier theorem's high-order asymptotic constants and uniform-in-R,D local statements remain unchanged. The PF-infinity case, including every rank D>=4, is now separately covered by the [global staircase](pf-global-rank-staircase-agent53.md).

Inputs: [limiting exact classification](pf-infinite-rank-agent60.md), blob 5ee04df6fc4a22b32cebca12cc962fdf5fad151b; [rank continuation](pf-rank-drift-agent60.md), f540f54de51dc28db5fdcb6133955949b17584b0; [strict limiting boundary crossing](pf-limit-monotonicity-agent53.md), 7520ce87cfd714248b4545ebe706f457b1fc9c6b; [finite deflation identity/edge estimates](pf-deflation-monotonicity-agent53.md), 016be50b1841f7132622ce9dd2c96bc71e49da51. All newly used constant inequalities and two exact order-16 edge tests are in the [Lean certificate](../sims/PFLimitRankSwitch53.lean).

## 1. Positive coefficient lower bound and global switch localization

Put r=1/q, A=E-1, a=1-r. The entire limiting function obeys
\[
 (q^j-1)c_j=Aq c_{j-1}+E q^{3-j}c_{j-2},\qquad
 C(z)=(1+Az)C(rz)+E r z^2 C(r^2z).
\]
Here c_0=1,c_(-1)=0. Write H(z)=1/C(-z), h_j=[z^j]H, B(z)=C(-rz)H(z)^2, b_j=[z^j]B. At an interior first edge zero h_R=0, h_(R-1)>0 and h_(R,E)>0. The exact first-rank correction is
\[
 a_{1,R}=\frac{A h_{R-1}-(E-q)b_{R-2}}{(q-1)h_{R,E}} .
\]
Thus set beta=A h_(R-1)/b_(R-2)>0 and S_R=E_R(q)-q-beta. The sign of a_1 is opposite that of S_R. Positivity of b_(R-2) is in the limiting classification; the following sharper positive coefficient estimate is useful.

At a first edge zero of order R>=16, use the limiting outer pair alpha_+/-=rho exp(+/-i theta), the smaller positive normalized variables w_i=xi_i/rho, and
\[
 T(t)=1-2ct+t^2,\quad c=\cos\theta,\quad
 U(t)=\prod_i(1-w_i t)^{-1},\qquad
 C(-t/\rho)=T(t)/U(t).
\]
The two-edge angular rule gives pi/(R+1)<theta<=pi/(R-1), R=N or N+1 where N=floor(pi/theta). The normalized coefficients H_j=h_j/rho^j obey H_R=0, H_(R-1)>0. If u_j=[t^j]U(t), then the Chebyshev sine formula and H_R=0 give
\[
 H_{R-1}=-\sum_{j=0}^R u_j\cos((R+1-j)\theta)\le U(1).
\]
The normalized b_n (n=R-2) is
\[
 {\cal B}_n=b_n/\rho^n=[t^n]\frac{T(rt)}{T(t)^2}\,\frac{U(t)^2}{U(rt)} .
\]
Write P_m=[t^m]T(rt)/T(t)^2, U_m^c=sin((m+1)theta)/sin(theta), T_m=[t^m]T(t)^(-2). For all m<=n, the exact identity
\[
 P_m=(1+am)U_m^c+
 a^2\sum_{\ell=1}^{\lfloor m/2\rfloor}(m-2\ell+1)U_{m-2\ell}^c
 =a^2 T_m+r(1+a(m+1))U_m^c                         \tag{1}
\]
follows by writing the symmetric weights (1+ak)(1+a(m-k)) of the conjugate-pair convolution as a nonnegative sum of central-interval indicator functions. The coefficient difference at layer ell is a^2(m-2ell+1). All sine ratios here are nonnegative, so P_m>0 (including theta=pi/(m+1) when m>=2, by a strict inner term). For k>=1, sin(k theta)/sin(theta) is nonincreasing on 0<theta<=pi/k; differentiate its logarithm and use that x cot x decreases on (0,pi), with endpoints by continuity. Hence P_m is bounded below by its value at pi/(m+1) for m>=2. From
\[
 T_m=\frac{U_m^c-(m+1)\cos((m+2)\theta)}{2\sin^2\theta}
\]
we get P_m>=a^2(m+1) cos(pi/(m+1))/(2 sin^2(pi/(m+1))). Using pi^2<10, cos t>=1-t^2/2 (and the trivial bound for m=0,1), this gives
\[
 P_m\ge\frac{a^2}{20}\big((m+1)^3-5(m+1)\big).
\]
All coefficients of U(t)^2/U(rt) dominate those of U(t), since each smaller factor contributes w^j(1+aj)>=w^j. With mu=U'(1)/U(1)=sum_i w_i/(1-w_i), use the probability distribution u_j/U(1). The positive-part cube is convex, so Jensen gives
\[
 {\cal B}_n\ge \frac{a^2 U(1)}{20}\big((n+1-\mu)^3-5(n+1)\big)
\]
whenever n+1>=mu. Indeed extend P_m=0 for m<0 and bound the expectation of (n+1-j)_+ above by n+1 and its cube below by (n+1-mu)^3. We conclude
\[
 \boxed{\quad \frac{\beta}{A^2}\le
 \frac{20\sigma}{a^2((R-1-\mu)^3-5(R-1))},\qquad
 \sigma=\rho/A. \quad}                              \tag{2}
\]
The general smaller-variable bounds w_0<=9/20, w_(k+1)<=2^(-k)/4 give mu<3/2. The real part x of the normalized terminal root satisfies x<1/2 by the real/imaginary root equations, and sigma=(r+a x)/cos(theta). Thus sigma<4/5 globally and sigma<7/10 for q>=3, using cos^2(theta)>=1-10/225. The denominator in (2) increases strictly in R>=16 for mu<=3/2.

At E=10,q=2, the limiting terminal crossing weight t_-1=E r/(A^2a^2)<1/4, so F_infinity(1/2)>0 and W>0. At E=5,q=3 and E=4,q=7/2 the same strict test holds. Therefore E_R(q)<10 globally, <5 for q>=3, <4 for q>=7/2. The two exact evaluations h_16(3,4)<0 and h_16(7/2,18/5)<0 (Lean kernel checked directly by the rational coefficient recurrence) imply E_R(3)>4 and E_R(7/2)>18/5 for R>=16 by PF nesting and parameter monotonicity. For q<=3, (E-q)/A^2 >= min_(4<=E<=10)(E-3)/(E-1)^2=7/81, whereas (2) gives beta/A^2<=64/((15-3/2)^3-75)<7/81. For 3<=q<=7/2, the corresponding lower bound is min_(18/5<=E<=5)(E-7/2)/(E-1)^2=5/338, and (2) gives beta/A^2<=(63/2)/((15-3/2)^3-75)<5/338. So S_R>0 for q<=7/2. For q>=4 at an interior threshold E<4<=q, hence S_R<0. Both endpoints 7/2 and 4 are interior: PF8 at E=2,q<=4 is excluded by W_*>=0, W_*=(q-1)A^2-(12/5)(A+2), necessary also at the limiting PF_R points by convergence of the lower edges.

A zero of S_R must therefore lie in
\[
 7/2<q<E<4,\quad 5/2<A<3,\quad 1/4<r<2/7 .
\]
There is at least one such zero. We prove that every zero has strictly negative derivative along the threshold, which will give uniqueness.

## 2. Sharp small-domain deflated operator bounds

All estimates in this section are on possible switch points and locally on the first-zero curve there, for R>=16. They are independent of R. We give constants with rational slack; the analytic identities and matrix norm methods are those in the cited deflation/limiting proofs.

Let z=x+iy (y>0), Z=y^2, be the normalized terminal root of
\[
 F(u)=u(1-u)-T_0+(1-u)V_0(u),\qquad
 T_0=t_{-1}=\frac{Er}{A^2a^2},\quad t_j=r^{2j+2}T_0,\quad
 V_j(u)=\frac{t_j}{u+\sum_{\ell=1}^{j+1} r^\ell+V_{j+1}(u)} .
\]
Use T_0 for the crossing weight to distinguish it from the quadratic T(t). Write V_j(z)=B_j-iy C_j. The cited root identities give x>=29/80, x<1/2, B_0<=t_0/(x+r), C_0<=t_0/(x+r)^2 with B_0,C_0>=0, and
\[
 x=(1-B_0-C_0)/(2-C_0),\qquad
 T_0=(1-C_0)((1-x)^2+Z).
\]
Since Z=(x+r/a)^2 tan^2(theta)<(9/10)^2(10/225)/(1-10/225)<1/25, iterate the lower bound on x twice: from any lower bound x_0, set b_0=x_0+1/4, t_*=(2/7)^2((1-x_0)^2+1/25), B_*=t_*/b_0, C_*=t_*/b_0^2. The fraction (1-B-C)/(2-C) decreases in B,C for the admissible range, so x>=(1-B_*-C_*)/(2-C_*). Starting at 29/80 gives x>11/25, then x>23/50. In particular
\[
 T_0<1/3,\quad t_0<4/147,\quad b=x+r>71/100,\quad
 \sigma=\sqrt{(r+ax)^2+a^2 Z}>119/200 .
\]
Also sigma<2/3 using x<1/2 and cos^2(theta)>=1-10/225.

Let J_t be the skew-Jacobi tail with diagonal r^i, i>=2, and adjacent entries +/-a sqrt(T_0) r^i at positions i,i+1. Put Cmat=(r I-J_t)/a, M(u)=u I+Cmat, W=((x I+Cmat)^2+Z I)^(-1). The symmetric part of M(z) is >=bI, hence ||M(z)^(-1)||<=1/b, ||W||<=1/b^2. The same holds for the conjugate. Infinite-dimensional inverses exist by the same uniform lower bound for operator and adjoint (closed range, trivial orthogonal complement); or pass from finite tails as in the limiting deflation proof. The first fraction is t_0 e^T M(u)^(-1)e. At fixed x,Z, write F_u(z)/(2iy)=-h+iy j0. The divided-difference identity in the deflation proof bounds |h-1|<=t_0(1+r)/b^3 and |j0|<=t_0(1+r)/b^4. Thus h>9/10 and |j0|<7/50, so the pair is simple.

For p=A,q at fixed x,Z the weight derivative bounds are |T_(0,p)|<6/35, |t_(0,A)|<=(18/35)t_0 and |t_(0,q)|<=(38/35)t_0. They follow from 2/A-1/E<=18/35 and r(1+2r/a)<=18/35. The diagonal of Cmat is the partial geometric sum, its offdiagonals are +/-sqrt(t_j), j>=1. Bounding row/column sums of its derivatives gives
\[
 ||Cmat_A||<2/125,\qquad ||Cmat_q||<43/200 .
\]
For A use sqrt(T_0)<29/50 and elasticity (9/35)(r^2+r^3); for q use r^2/a^2 plus (29/50)(r^2(29/35)+r^3(39/35)). The largest two adjacent absolute derivative bounds occur at j=1,2 by geometric decrease (ratio at most (2/7)(39/29)<1). For the diagonal use sum_{l>=1} l r^{l+1}=r^2/a^2. Denote the two operator bounds by cp and the two t_0 elasticity bounds by lp.

By resolvent differentiation at fixed x,Z,
\[
 |B_{0,p}|\le lp\,t_0/b+t_0 cp/b^2,\qquad
 |C_{0,p}|\le lp\,t_0/b^2+2t_0 cp/b^3 .
\]
In F_p=f+iy g0 use f=-T_(0,p)+(1-x)B_(0,p)-Z C_(0,p), g0=-B_(0,p)-(1-x)C_(0,p). The moving root derivatives are
\[
 Z_p=-(fh-Z g_0 j_0)/(h^2+Z j_0^2),\qquad
 x_p=(g_0 h+f j_0)/(2(h^2+Z j_0^2)).
\]
Substitute the bounds on |f|,|g0|, h,j0 above, with 1-x<27/50. The following strict bounds result:
\[
 |x_A|<37/1000,\quad |Z_A|<205/1000,\quad
 |x_q|<75/1000,\quad |Z_q|<228/1000 .
\]
Differentiating sigma^2=(r+ax)^2+a^2Z now gives |sigma_A/sigma|<21/100 and |sigma_q/sigma|<9/25. For the first derivative numerator bound use |L_p|<=a|x_p|+|r_p|(1-x), L=r+ax, and L<=sigma. For the second part use (a^2|Z_p|+2a|r_p|Z)/(2 sigma^2). These rational budgets are included in Lean.

The exact limiting rank-one deflation is
\[
 C_s=(J_t+K)/\sigma,\qquad K=a t_0 W e e^T(I+Cmat).
\]
It is trace class, and its differentiated trace-log identity is
\[
 l_j=[t^j]\log U=\mathrm{tr}(C_s^j)/j,\qquad
 |l_{j,p}|\le ||(C_s)_p||_1\,||C_s||^{j-1}.
\]
This follows by the trace-norm convergence argument in the limiting monotonicity proof. No differentiability or spacing estimates for individual small eigenvalues are needed.

For clarity, the following are the complete norm budgets leading to the new sharper constants. Write sT=29/50 (bound on sqrt(T_0)), Rrow=1+r+sT*r^2 (bound on the row norm of e^T(I+Cmat)). Use
\[
\begin{aligned}
 ||J_t||&\le r^2(1+a sT),&
 ||J_t||_1&\le r^2/a+2sT r^2,\\
 ||J_{t,A}||_1&\le 2sT r^2(9/35),&
 ||J_{t,q}||_1&\le r^2(1/a^2-1)+2a sT r(r/a^2-r+r^2/(2a)),\\
 ||K||_1&\le K_b=a t_0 Rrow/b^2,&
 ||W_p||&\le2(|x_p|+cp)/b^3+|Z_p|/b^4 .
\end{aligned}
\]
The J_t operator bound comes from the first tail row; all later rows are bounded by r^2(r+a sT(1+r))<=r^2(1+a sT). For the trace norm use the entrywise absolute sum (rank-one entries), and differentiate each diagonal and edge. In particular a sqrt(T_0) r^i=sqrt(E/A^2)r^(i+1/2), whose q logarithmic derivative magnitude is (i+1/2)r; sum this geometric moment from i=2. For W differentiate the inverse of (xI+Cmat)^2+ZI, using ||(xI+Cmat)W||<=1/b (average of two resolvents). Hence
\[
 ||K_p||_1\le K_b(lp+|r_p|/a)+a t_0 Rrow||W_p||
                         +a t_0 cp/b^2 .
\]
Divide by sigma and use the scale derivative for C_s. In these positive upper bounds substitute r<=2/7, a in [5/7,3/4], b>=71/100, sigma>=119/200, t_0<=4/147, and the derivative budgets. This yields exactly the following margins, checked by the Lean rational definitions Jnorm,Jtrace,JA,JQ,K,KP,CSP:
\[
 \boxed{||C_s||<29/100,\qquad ||C_{s,A}||_1<1/4,\qquad
             ||C_{s,q}||_1<7/10.}                    \tag{3}
\]

## 3. Transverse crossing via the tangent derivative of the positive ratio

Along the first-zero curve let A'=E_R'(q)<0 and put d=|A'|/4+7/10. By (3), |l'_j|<=d(29/100)^(j-1), where primes now denote total derivatives along that curve. The previous deflation proof at H_R=0 gives (t=sin^2(theta), M0=|U(exp(-i theta))|>1)
\[
 \partial_c H_R\ge M0[(99/100)(R-1)/t-26],\qquad
 |H_{R-j}|\le M0 j+T_R+T_{R-j},\qquad T_i<4(9/20)^i .
\]
These hold in the limit by the cited proof. The partial c derivative treats U as fixed. In the exact coefficient derivative 0=c' partial_c H_R+sum_(j=1)^R l'_j H_(R-j), use the displayed majorant bounds: the latter sum is bounded by (21/10)d M0, since 1/(1-.29)^2+.0001/(1-.29)+64(.45)^15<21/10, and the geometric convolution decreases for R>=16. Since c'=-sin(theta)theta', sin(theta)<(22/7)/(R-1),
\[
 |\theta'|\le \frac{15\,d}{2(R-1)^2}.                 \tag{4}
\]
The constant follows by bounding the denominator below by M0(R-1)^2/(22/7) times 99/100-26(22/7)^2/15^3.

We use tighter small-root mass bounds on this switch domain. The cut inequalities in the limiting classification give w_0<=(8/5)r^2/sigma and w_k<=(41/20)r^(2+k)/sigma for k>=1, since c_l=(q+4)/5<=8/5, c_m=(7q+13)/20<=41/20. Thus put W0=(8/5)(2/7)^2/(119/200), W1=(41/20)(2/7)^3/(119/200), Wsum=W1/(5/7). These imply
\[
 \mu\le W0/(1-W0)+Wsum/(1-W1)<41/100,\quad
 \sum_i w_i/(1-w_i)^2<1/2,\quad
 \sum_i w_i<1/3,\quad \max_i w_i<11/50 .
\]
Equation (2) and sigma<2/3, A<3, a>5/7 yield
\[
 0<\beta\le \frac{9(2/3)20}{(5/7)^2((R-1-41/100)^3-5(R-1))}<2/25.
                                                               \tag{5}
\]
Also H_(R-1)>= (49/50)M0 by the earlier phase error and -cos((R+1-g)theta)>99/100 at H_R=0. The product formula gives log(U(1)/M0)<(1-c)/2<=1/90, so U(1)/M0<90/89 (exp(x)<=1/(1-x) for 0<=x<1). Hence U(1)/H_(R-1)<21/20. Since the u_j are positive, the trace-log derivative bound implies sum |u_j'|<=U(1)d/(1-.29). Differentiate the exact cosine expression for H_(R-1) from Section 1 along H_R=0. Together with (4),
\[
 |(\log H_{R-1})'|\le (21/20)d[1/(1-.29)+(R+1)15/(2(R-1)^2)]<(21/10)d.  \tag{6}
\]

We also need the denominator log derivative. All coefficients in its convolution are nonnegative, and P_m>0 for 0<=m<=n=R-2. At fixed r the derivative of a Chebyshev sine ratio is bounded by (m+1)^2/2 using its sum of m+1 exponentials (sum of absolute frequencies). Equation (1) gives
\[
 |\partial_\theta P_m|\le (m+1)^3/2+a^2(m+1)^4/16 .
\]
For the second term bound the sum of parity-spaced cubes by the integral of x^3 with step two. For m>=2 the earlier endpoint bound gives P_m>=a^2(m+1)^3/40 (cos(pi/(m+1))>=1/2, pi^2<10). Thus |partial_theta log P_m|<=20/a^2+(5/2)(m+1)<5R for R>=16. For m=0,1 this is immediate. At fixed theta, equation (1) in its central-interval form has only nonnegative terms and |partial_r log P_m|<=2/a. These estimates also hold for the respective derivative contributions to log calB_n with the smaller factor held fixed, because the convolution is positive. By (4) the angle contribution is <=(27/10)d.

For the smaller factor log derivative, we can avoid a large loss from dividing by calB_n. The identity T_m-c T_(m-1)=(m+2)U_m^c/2>=0 follows by multiplying the two Chebyshev sums (or the sine-cosine product identity). From (1), a^2 T_m<=P_m<=T_m. Thus for 0<=m<=m+j<=n,
\[
 P_m\le a^{-2} c^{-j}P_{m+j},\qquad
 {\cal B}_{n-j}\le a^{-2}c^{-j}{\cal B}_n .
\]
The second inequality follows termwise by convolution with the nonnegative coefficients of U(t)^2/U(rt). The j-th coefficient of the logarithm of this smaller factor is (2-r^j)l_j, whose total derivative is (2-r^j)l'_j-j r^(j-1)r' l_j. Therefore its contribution to |(log calB_n)'| is bounded by
\[
 \frac{2d}{a^2(c-.29)}+\frac{|r'|}{a^2}\sum_i\frac{w_i}{c-rw_i}.
\]
Here l_j=sum_i w_i^j/j, c>97/100. The first term is <(29/5)d; the second together with the pair's explicit r contribution (2/a)|r'| is <3/10, since |r'|=r^2, sum w_i<1/3, max w_i<11/50. Combining with the angle bound gives |(log calB_n)'|<(17/2)d+3/10.

Finally beta=A rho H_(R-1)/calB_n, rho=A sigma. Equations (3)--(6) and the sigma derivative bounds imply
\[
 |(\log\beta)'|<
  (101/100)|A'|+66/100+(106/10)d
 = (101/100+106/40)|A'|+(66/100+(106/10)(7/10)).
\]
By (5), both coefficients after multiplication by 2/25 are strictly less than 1. Thus |beta'|<1+|A'| on every possible switch. Along the threshold,
\[
 S_R'=A'-1-\beta'<0.
\]
Since S_R is continuous, positive at q=7/2 and negative at q=4, and every zero is a strictly downward simple zero, there is exactly one zero, with the stated signs everywhere on the interior curve. The first drift is minus S_R times b_(R-2)/((q-1)h_(R,E))>0 in magnitude factor, so its switch is transverse with positive derivative.

## 4. Exact second-rank correction at equality

There is a useful identity valid at every fixed order, not an asymptotic estimate. Put s=E-q and d_j=[z^j]C(-rz)^2 H(z)^3. Let h_(R,2) denote the Q^2 coefficient of [z^R]1/C_Q(-z) (not the second derivative). Expand using A60's exact two generating-function corrections D_1,D_2. The Q^2 term in the reciprocal is D_1(-z)^2 H^3-D_2(-z)H^2. Substitution and the functional equation
\[
 E r z^2 C(-r^2z)H^2=H-(1-Az)B
\]
give
\[
\begin{aligned}
 (q+1)(q-1)^2 h_{R,2}={}&
 A(A-q s/E) h_{R-2}+(s-1+q^2/E)b_{R-2}\\
 &+A(q^2 A/E-s(q+2))b_{R-3}
 +(q+1)s^2 d_{R-4}.                                  \tag{7}
\end{aligned}
\]
For example, prior to eliminating C(-r^2 z)H^2, the h coefficient is A^2-q(s-1), the b_(R-2) coefficient is s-1, the b_(R-3) coefficient A(Eq-2s(q+1)), and the remaining extra term is -q[z^(R-4)]C(-r^2z)H^2. The displayed equation then gives (7).

At a switch s=beta<2/25<1/2, q>7/2, A>5/2, E<4. All three scalar coefficients of h_(R-2),b_(R-2),b_(R-3) are strictly positive. For the third, q^2 A/E>=q(q-1) and s(q+2)<(q+2)/2. The first three sequence coefficients are positive by the first-zero property and the positive pair proof. To see d_(R-4)>=0, each linear variable contributes the factor (1-r w t)^2/(1-w t)^3, whose normalized coefficients are
\[
 p_j=1+2aj+\tfrac12a^2j(j-1).
\]
They are positive and log-concave: as a quadratic in j they factor as a positive constant times two positive linear factors j+v,j+w, because the quadratic discriminant a^2((2-a/2)^2-2)>0 and both roots are negative. Therefore the symmetric products p_j p_(m-j) increase weakly towards the center. For the conjugate pair, decompose these weights into nonnegative central-interval indicator weights; the corresponding sums are nonnegative sine ratios when (m+1)theta<=pi. Here m<=R-4<=N-1. The smaller variables are positive, so their convolution preserves nonnegativity (indeed strict positivity). Hence h_(R,2)>0 by (7). Since h_E>0 and a_1=0 at the switch, implicit differentiation gives a_2=-h_(R,2)/h_E<0. This proves the claimed equality-side direction without a large-R limit.

## 5. From limiting drift to global adjacent-rank switches at fixed order

For fixed R, the coefficient polynomial in Q and the strict first-zero derivative give analytic continuation E_R(Q,q) locally along the interior threshold. The same implicit function theorem extends across the unique clip endpoint where E_R(q)=2 and h_R(q,2)=0: strict lower edges and h_E,h_q>0 hold there too. For q just beyond that point the analytic zero has E<2; the actual finite rank threshold is its maximum with 2, by continuity of strict lower edges and the exact edge classification. There is a unique clip endpoint because the limiting PF_R upper set is strict after a parameter increase, E_R(4)>2, and PF-infinity holds at E=2 for q>=14. The last assertion is uniform also for all finite ranks: W>0 and t_-1<=r(2+r^2)/a^2<1/4 when r<=1/14, using m>=2.

Cover the compact interior curve and a small continuation past clipping by finitely many neighborhoods of the implicit function theorem. The analytic continuations agree by local uniqueness, and Taylor expansions in Q with q derivatives have uniform remainders on this fixed compact arc. At each point near clipping the first drift is positive, by Section 1 (E<=q there, and strict lower edges and derivatives still hold locally). Away from this arc on the clipped side, strict limiting PF_R at E=2 and uniform finite coefficient convergence on the compact q range through 14 give finite PF_R for all sufficiently large D, while q>=14 is covered by the uniform PF-infinity test. Thus no extra nontrivial switch arises from clipping.

On the arc let Q=q^(-(D-1)). The normalized difference of consecutive analytic thresholds is
\[
 \frac{E_R(Q,q)-E_R(Q/q,q)}{Q(1-1/q)}
 =a_{1,R}(q)+(1+1/q)a_{2,R}(q)Q+O_R(Q^2).
\]
Away from a small neighborhood of q_(s,R), a_1 has strict sign bounded away from zero (include the small clip continuation). Inside the neighborhood a_1'>0 and the derivative of the remainder along Q(q) is O_R(DQ), so the difference has exactly one zero there for sufficiently large D, with positive derivative. At q_s its value is strictly negative by a_2<0. The mean-value theorem bounds the displacement by O_R(Q_s), Q_s=q_s^(-(D-1)). Substitution of Q(q)=Q_s+O_R(DQ_s^2) gives the displayed formula in the theorem. Subtract consecutive D expansions to see the switches strictly decrease to q_s. Clipping preserves the strict signs whenever the larger analytic threshold is >2; below q_s the thresholds remain interior for large D. This proves all claims, including eventual order on the exact limiting threshold from strict lower edges and the negative next edge.

## Reproduction and limitations

Run Lean 4.36.0-rc2 on sims/PFLimitRankSwitch53.lean. All seven kernel declarations (two exact edge evaluations bundled together plus six scalar budget groups) pass with only propext, Classical.choice, Quot.sound. All inequalities of infinite sums, the trace-class/analytic bridge, Jensen and coefficient comparisons, and the switching proof are handwritten. This is a genuine effective extension of the earlier asymptotic result; no numerical sampling or unchecked root plots are used. Lower orders 3--15 and explicit finite-rank cutoffs remain separate obligations in this note. Original P7.13 count unchanged.
