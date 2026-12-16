# Exact rank-one deflation and complete finite-rank PF parameter monotonicity

Agent53, 2026-12-11. Author-level companion to issue #4140; independent review and external priority remain pending. No new original P7.13 count.

**Theorem.** For every integer D>=4 and real q,E>=2, the maximal Pólya frequency order R_D(q,E) of the dual-polar multiplicity polynomial is coordinatewise nondecreasing. More precisely, for every integer R>=1 the PF_R region is an upper set, and strictly increasing either coordinate from a PF_R point makes all feasible support solids through order R strictly positive. Each interior finite-order boundary is a strictly decreasing analytic threshold, with strictly positive crossing derivative of the first edge zero in each increasing coordinate.

The new proof covers **every R>=14, simultaneously and with no rank cutoff**. A60's exact PF1--PF13 cover gives the remaining orders. This closes the intermediate-order gap in the previous eventual theorem. The main idea is an exact rank-one deflation of the two outer nonreal reciprocal variables. The deflated real matrix has a uniformly small norm; its derivative can be bounded without differentiating any individual smaller root. A coefficient crossing identity and an exact dyadic interval certificate then prove positive derivatives at all possible higher-order boundary zeros, not just at a grid of parameters.

Dependencies: [angular classification](pf-angular-classification-agent60.md), blob d63d0f3af5659a7066a6ef36da3ea7ed9cc92f4a; [individual PF-infinity theorem](pf-infinity-individual-agent60.md), blob a668a98f7529154d0985ce88fda386375368ee13; [PF13 theorem](pf-higher-order-agent60.md), blob b5a997bfc0c3ee9e67702991dab9c16b148c5d2c. We use the elementary weight and resolvent estimates in [coarse cutoff](pf-effective-monotonicity-agent53.md), blob 7960839b5afaeb1016c26348412e1d6b233087a1, and [phase cutoff](pf-phase-factorization-agent53.md), blob 12eb4e9faf5613bddc7841446aa4ff702efdcadf, but neither cutoff theorem is needed.

## 1. Terminal pair and compact boundary domain

Set r=1/q, A=E-1, a=1-r, m=D-2, S=A q^(D-1), epsilon=S^(-1), K=epsilon². The reversed normalized skew-Jacobi matrix J has diagonal r^i (0<=i<D) and adjacent upper/lower entries ±sqrt(e_i), where
\[
 e_i=a^2 t_{i-1},\qquad
 t_j=\frac{r^{2j+3}(1-r^{m-j})(A+1+r^{m-j-1})}{A^2a^2}
 \quad(-1\le j<m).
\]
Its determinant gives Q_D(-v)=P_D(-v/S)=det((1+Kv²)I-vJ).
The tail block J_t is the principal submatrix on indices 2,...,D-1, of dimension m. Let e be its first coordinate unit vector, C=(rI-J_t)/a, M(u)=uI+C. Then V_0(u)=t_0 e^T M(u)^(-1)e is the continued fraction
\[
 s_j=\sum_{\ell=1}^j r^\ell,\quad V_m=0,\quad
 V_j=t_j/(u+s_{j+1}+V_{j+1}),\quad F(u)=u(1-u)-t_{-1}+(1-u)V_0(u).
\]
The two terminal normalized eigenvalues of J are ell_±=r+a(x±iy), with F(x±iy)=0 and y>0 in the nonreal case. Define Z=y².

Consider an order-R edge zero at a PF_R point, R>=14. The angular theorem gives exactly one nonreal eigenvalue pair (all feasible solids are strict in the PF-infinity case). In its notation N=floor(pi/theta) and R=N or N+1, where theta is the argument of the larger reciprocal pair. In particular
\[
  \pi/(R+1)<\theta\le\pi/(R-1)\le\pi/13 .
\]
From the cited domain estimates, 1/14<r<=1/2, 1<=A<10, x>=29/80, W_*=(q-1)A²-(12/5)(A+2)>0, and T=t_{-1}>1/4. The trace bracket gives L=Re(ell)=r+ax>1/2+29r/80. The pair of outer reciprocal variables in the original scale is rho exp(±i theta), rho>14. Set sigma=rho/S, k=K/sigma²=rho^(-2)<1/196. We use t=sin²(theta), distinct from the continued fraction weights t_j.

Write V_j(x+iy)=B_j-iy C_j and
\[
 a_j=x+s_{j+1}+B_{j+1},\quad h_j=1-C_{j+1},\quad
 D_j=a_j²+Zh_j²,\quad B_j=t_j a_j/D_j,\ C_j=t_j h_j/D_j.
\]
At the terminal end B_m=C_m=0. By W_* the weights satisfy t_j <=(5/6)r^(2j+2) <=r^(2j+2) for j>=0. For b=x+r>2/5, t_j/b²<=r²/b²<7/20. Induction therefore gives B_j>=0 and 0<=C_j<1, with B_j<=t_j/(x+s_(j+1)) and C_j<=t_j/(x+s_(j+1))². The real and imaginary root equations reduce to
\[
 1-2x=B_0+(1-x)C_0,\qquad
 T=(1-C_0)((1-x)^2+Z).                                      \tag{1}
\]
Thus x<1/2. Since Im(ell)/Re(ell)<tan(theta), and sin theta<=theta, cos theta>=1-theta²/2 with pi<22/7, we get tan(theta)<1/4. Consequently Z<=(x+r/a)²/16<=9/64, and t<=10/169. All these conditions are used only to enclose possible zeros; the interval proof is on a continuum box superset, not on numerically located roots.

## 2. Rank-one deflation of the full generating function

Let z=x+iy, W=((xI+C)^2+ZI)^(-1). The resolvent divided-difference identity and F(z)=F(conjugate(z))=0 give
\[
 F(u)=(u-z)(u-\bar z)\big[-1+t_0 e^T(I+C) M(u)^{-1} W e\big]. \tag{2}
\]
Indeed the second divided difference of -u² is -1; that of a resolvent is the product of the three inverses at the divided-difference nodes. Use (1-u)M(u)^(-1)=(I+C)M(u)^(-1)-I. All factors commute when they are functions of C.

Let ell(v)=v^(-1)+Kv. The terminal 2-by-2 Schur complement gives
\[
 Q_D(-v)=-a²v²\det((1+Kv²)I-vJ_t)F((ell(v)-r)/a).
\]
Substitute (2) and apply the rank-one determinant lemma. Since M((ell-r)/a)=(ell I-J_t)/a, obtain the exact polynomial identity
\[
 Q_D(-v)=v²(ell(v)-ell_+)(ell(v)-ell_-)
 \det((1+Kv²)I-v[J_t+a t_0 W e e^T(I+C)]).
\]
The identity holds first away from poles, then everywhere as a polynomial identity. Since ell_+=sigma exp(i theta)+K/(sigma exp(i theta)), use v=zeta/sigma and factor the first scalar product into T_out(zeta)T_in(zeta) where
\[
 T_{\rm out}=1-2c\zeta+\zeta²,\quad
 T_{\rm in}=1-2kc\zeta+k²\zeta²,\quad c=\cos\theta.
\]
Thus the inverse generating function for all the smaller normalized reciprocal variables (including the smaller conjugate pair) is
\[
 U(\zeta)=\frac{T_{\rm out}}{Q_D(-\zeta/\sigma)}
 =\frac{1}{T_{\rm in}(\zeta)\det(I-\zeta C_s+k\zeta² I)},
 \quad C_s=\frac{J_t+a t_0 W e e^T(I+C)}{\sigma}.              \tag{3}
\]
This is the promised rank-one real deflation, stronger than a single residue factorization. It avoids any eigenvalue-spacing assumption for the lower roots.

## 3. Coefficient crossing, not phase differentiation

Let H_j=[zeta^j]U(zeta)/T_out(zeta)=rho^(-j)d_j(1) and l_n=[zeta^n]log U(zeta). For p=A or -r, differentiation at the actual zero H_R=0 gives
\[
 H_{R,p}=c_p\,\partial_c H_R+\sum_{n=1}^R l_{n,p}H_{R-n},       \tag{4}
\]
where the partial c derivative treats U as fixed. Put M0=|U(exp(-i theta))|. A60's separation gives the positive small-root majorant
\[
 B(v)=\prod_{\beta\in{\cal B}}(1-\beta v)^{-1},
 \qquad {\cal B}=(9/20,13/100,1/4,1/8,\ldots,1/512,1/512).
\]
Here the geometric list has eight entries. Put b_j=[v^j]B(v) and T_j=sum_(n>=j+2)(n-j-1)b_n. A60's exact expansion is
\[
 H_j=M0\sin((j+1-g)\theta)/\sin\theta+e_j,\quad |e_j|\le T_j,\quad 0<g<8/5.
\]
In this range M0>1: each positive smaller variable w has 0<w<9/20<2cos theta, so |1-w exp(-i theta)|<1. The two conjugate smaller variables give factors 1-k and 1-k exp(-2i theta), both of modulus <1 by k<1/196 and cos(2theta)>4/5. In particular the reciprocal product M0 exceeds one.

The rational majorant budgets are
\[
 T_j<4(9/20)^j,\quad T_R<1/10000,\quad
 \sum_{j\ge0}(j+1)T_j<12,\quad T_R R/\sin\theta<1.
\]
For the first bound, the product over all weights except 9/20 evaluated at 20/9 is <59/10, so b_n<=(59/10)(9/20)^n and the geometric sum gives the bound. The weighted sum is sum_n (n³-n)b_n/6=B'''(1)/6+B''(1)/2; differentiate the finite product. The last bound follows from sin theta>=2theta/pi>2/(R+1) and monotone decrease of R(R+1)(9/20)^R for R>=14. These exact rational comparisons are included in the Lean check.

At the zero define psi=(R+1-g)theta. Since R=N or N+1, |psi-pi|<=2theta. The equality M0 sin psi/sin theta=-e_R gives -cos psi>99/100. Put U_j(c)=sin((j+1)theta)/sin theta, the Chebyshev polynomial of the second kind. Differentiating T_out^(-1) yields
\[
 \frac12\partial_c H_R=\sum_{j=0}^{R-1} U_j(c)H_{R-1-j}
 =-M0\cos\psi\sum_{j=0}^{R-1}U_j(c)^2
   -e_R\sum_{j=0}^{R-1}U_j(c)\cos((j+1)\theta)
   +\sum_{j=0}^{R-1}U_j(c)e_{R-1-j}.
\]
Here |sin(Rtheta)|<=sin theta because R=N or N+1, so the sum of squared sines for j+1=1,...,R is
R/2-sin(Rtheta)cos((R+1)theta)/(2sin theta)>=(R-1)/2. Also |U_(R-1-i)(c)|<=i+1 by subtracting i theta from Rtheta and |sin(i theta)|<=i sin theta. Applying the four majorant budgets gives
\[
 \partial_c H_R \ \ge\ M0\left[\frac{(99/100)(R-1)}{t}-26\right].
                                                                  \tag{5}
\]
Similarly |H_(R-n)|<=M0 n+T_R+T_(R-n) for 1<=n<=R.

For (3) define the real balanced linearization
\[
 G_s=\begin{pmatrix} C_s&-\sqrt{k}I\\ \sqrt{k}I&0\end{pmatrix}.
\]
Then det(I-zeta G_s)=det(I-zeta C_s+k zeta²I). If cn>=||C_s|| and dn>=||C_(s,p)||_1, where subscript 1 denotes nuclear norm, choose
\[
 b_*=(cn+\sqrt{cn²+4k})/2,\quad
 D_* = dn+2m|(\sqrt k)_p|+2|k_p|+k|t_p|/(1-t).
\]
The block norm bound gives ||G_s||<=b_* and ||G_(s,p)||_1<=dn+2m|(\sqrt k)_p|. For the coefficients of the negative log determinant, the derivative of tr(G_s^n)/n is tr(G_s^(n-1)G_(s,p)), bounded by the nuclear norm inequality. The two small conjugate roots contribute 2k^n cos(n theta)/n; its derivative magnitude is <=2 k^(n-1)|k_p|+n k^n |(theta²)_p|. Since n<=2^(n-1), b_*>=sqrt k>=2k, and |(theta²)_p|<=|t_p|/(1-t), we conclude
\[
 |l_{n,p}|\le D_* b_*^{n-1}.
\]
If b_*<=7/10, the total possible adverse contribution in (4) is at most
\[
 D_* M0\big[(1-b_*)^{-2}+(1/10000)/(1-b_*)+
                      56\max(b_*,9/20)^{13}\big].
\]
For the last term bound the convolution by 4R max(b_*,9/20)^(R-1), decreasing for R>=14. Finally c_p=-t_p/(2sqrt(1-t)). Thus (5) and (4) prove the desired strict crossing simultaneously for all R>=14 if the following **single order-free inequality** holds in the domain of section 1 for both p:
\[
 t_p<0,\qquad b_*\le7/10,\qquad
 (-t_p/2)((99/100)13-26t)>
 tD_*\big[(1-b_*)^{-2}+(1/10000)/(1-b_*)+
                         56\max(b_*,9/20)^{13}\big].          \tag{6}
\]
Cross multiplication removes any singularity at t=0. The remaining proof of (6) is an exact interval certificate with a uniform analytic rank tail.

## 4. Scalar and matrix derivatives in the checker

All four partial derivatives in x,Z,A,r of B_j,C_j are evaluated by rational automatic differentiation of their recurrences. To get moving-root derivatives without square-root singularity, write F_u(z)/(2iy)=-h+iy j0. The resolvent bounds in the phase note, which depend only on x>=29/80 and the strengthened t_0 estimate, give 1/2<h<3/2, |j0|<3/5. Explicitly |h-1|<=t_0(1+r)/b³ and |j0|<=t_0(1+r)/b⁴. These follow from the divided difference (2) at u=z and W=(M(z)M(conjugate(z)))^(-1), with ||W||<=1/b², ||(xI+C)W||<=1/b. The bounds on r²/b³ and r²/b⁴ used in the phase note imply the two numerical estimates (also in the Lean check). In particular the root is simple.

At a zero, direct differentiation and the Cauchy-Riemann identities give, using partial derivatives at fixed x,Z,
\[
 h=1+(B_{0,x}-C_0+(1-x)C_{0,x})/2,\quad
 j0=B_{0,Z}+(1-x)C_{0,Z}.
\]
For p=A or -r write d=-T_p, f=d+(1-x)B_{0,p}-Z C_{0,p}, g0=-B_{0,p}-(1-x)C_{0,p}. Thus F_p=f+iy g0, and implicit differentiation yields
\[
 Z_p=-(fh-Z g0 j0)/(h²+Zj0²),\quad
 x_p=(g0h+fj0)/(2(h²+Zj0²)).
\]
Here the p derivative of the fraction alone is partial, but x_p,Z_p and subsequent p derivatives move along the actual terminal pair.

Set L=r+ax, Bs=a²Z and X=L²-4K+Bs. The angle and scale satisfy
\[
 t=2Bs/(X+\sqrt{X²+16K Bs}),\quad
 J0=L/\sqrt{1-t},\quad \sigma=(J0+\sqrt{J0²-4K})/2.
\]
The t formula is the stable solution of Bs=t[L²/(1-t)-4K]. X>0 on the actual domain by Re(lambda)>15. Differentiate that identity:
\[
 t_p=\frac{Bs_p-t(2LL_p/(1-t)-4K_p)}{L²/(1-t)^2-4K},\quad
 \sigma_p=(J0_p-K_p/\sigma)/(1-k).
\]
Evaluate sqrt k=epsilon/sigma directly, so its derivative remains well behaved at arbitrary rank.

For the matrix correction, use P_j-iy Q_j=t_0(M(z)^(-1)e)_j. Starting at (P_0,Q_0)=(B_0,C_0), back substitution in the skew tridiagonal system gives for j>=1
\[
 (P_j,Q_j)= -\sqrt{t_j}\,(P_{j-1}a_j/D_j-Z Q_{j-1}h_j/D_j,\
                            P_{j-1}h_j/D_j+Q_{j-1}a_j/D_j).
\]
Indeed the lower adjacent entry of M(z) is +sqrt(t_j) and the tail pivot is a_j+iy h_j. The resolvent identity for the imaginary part gives Q_j=(t_0 W e)_j. As the first row of I+C is (1+r,-sqrt(t_1),0,...), (3) is the tridiagonal J_t/sigma plus the column Q times the row (a(1+r)/sigma,-a sqrt(t_1)/sigma,0,...). Propagate moving-root derivatives by the product/quotient rules. The checker evaluates this real matrix and its derivative, not any eigenvector or complex eigenvalue numerically. For an explicitly enclosed matrix use the smaller of the Frobenius norm bound and sqrt(maximum absolute row sum times maximum absolute column sum) as operator bound cn. For its derivative, the smaller of the sum of Euclidean column norms and the sum of Euclidean row norms bounds nuclear norm dn, by rank-one decompositions.

## 5. Infinite rank tail: exact enclosure for every D>=12

Ranks 4,...,11 are checked as finite matrices. For every integer D>=12 at once, keep the first n=8 tail indices j=0,...,7. In each prefix weight replace r^l (l depending on D) by [0,r^(l_min)] and its r derivative by [0,l_min r^(l_min-1)], where l_min is the exponent at D=12. This is valid for l_min>=1 since r<=1/2 and l r^(l-1) is nonincreasing in integer l>=1. No independence among these enclosures is assumed or required. Also epsilon=r^(D-1)/A is enclosed the same way.

For the terminal continued fraction entry j=n, put tmax=r^(2n+2), b=x+r. At fixed x,Z, write B_n=t_n e^T Bmat Wmat e and C_n=t_n e^T Wmat e on the subblock, where Bmat=xI+Cblock, Wmat=(Bmat²+ZI)^(-1). The resolvent estimates give norm bounds 1/b and 1/b² for Bmat Wmat and Wmat. For x derivatives the bounds are 1/b²,2/b³; for Z derivatives 1/b³,1/b⁴. For a matrix derivative X they are ||X||/b²,2||X||/b³, by differentiating the average of the two resolvents and the product of the resolvents, respectively. All block matrices have Hermitian part at least bI at z and conjugate(z). The earlier elementary weight bounds are |t_(n,A)|<=2tmax/A and 0<=t_(n,r)<=(2n+21/4)tmax/r. The diagonal derivative sum bound 1/a²<=4 and skew-edge bound give ||Cblock_r||<=8, ||Cblock_A||<=1/A. Thus B_n,C_n are enclosed by [0,tmax/b], [0,tmax/b²] and the four absolute derivative bounds in makecf in the checker follow by the product rule. This rigorously encloses the backward fraction for every remaining rank.

The omitted tridiagonal part of J_t after embedding its n-by-n prefix is bounded in nuclear norm by the entrywise sum
\[
 J_{\rm tail}=r^{n+2}/a+2r^{n+1}.
\]
It includes the crossing edge at global index n+1 and both signs. The absolute derivative sums for p=A and p=-r are bounded respectively by
\[
 2r^{n+1}/A,\qquad
 (n+2)r^{n+1}/a+r^{n+2}/a²+
 2[(n+1+13/8)r^n+r^{n+1}/a].
\]
Use sqrt(e_i)<=a r^i, |(sqrt(e_i))_A|<=sqrt(e_i)/A and
0<r(e_i)_r/e_i<=2i+13/4 for i>=n+1 (the weight elasticity is between 2i+1 and 2i+13/4, and subtract 2r/a<=2). Scale these estimates by 1/sigma and include the derivative of 1/sigma.

For the omitted rank-one correction, let u_j=|P_j|+|Q_j| and v_j=|P_(j,p)|+|Q_(j,p)|. For j>=n=8 the column transition matrix in section 4 has induced 1-norm <=c_tail=(1/b+1/b²)r^(n+1)<1/50. Its derivative has induced 1-norm bounded uniformly by
\[
 C_{\rm tail}=r^{n+1}\left[
 (1/b+1/b²)((n+21/8)/r+1/A)+60 L_p^*+70|Z_p|\right],
 \qquad L_p^*=2|x_p|+|Z_p|+4+1/A+1/r.
\]
Here is a derivation. For j>=8 the next weight is <=r^(2j+4)<=2^-20. The preceding resolvent derivative estimates (applied at j+1) give |B_(j+1,p)|+|C_(j+1,p)| <= |x_p|+|Z_p|+1/A+1/r, with moving derivatives. For the -r component use (2j+29/4)r^(2j+4)<= (2*8+29/4)2^-20 and the bound 8 on the matrix derivative. The elementary constants are in the tail_budgets Lean declaration. Hence |a_(j,p)|+|h_(j,p)|<=L_p^*. From D_j=a_j²+Zh_j², a_j>=b>2/5, 0<=h_j<=1, Z<=9/64, get |D_(j,p)|/D_j<=5 L_p^*+7|Z_p|. The derivatives of a_j/D_j and h_j/D_j then have magnitude <=19 L_p^*+18|Z_p| and <=38 L_p^*+44|Z_p|, respectively. The transition also has an entry Z h_j/D_j; the additional derivative is bounded by |Z_p|/b². Combine these bounds with sqrt(t_j)<=r^(j+1), |(sqrt(t_j))_p|<=r^(j+1)((j+21/8)/r+1/A) and monotonicity of (j+21/8)r^(j+1) for j>=8 to obtain C_tail.

Thus u_j<=c_tail u_(j-1), v_j<=c_tail v_(j-1)+C_tail u_(j-1). Summing the two geometric recurrences gives
\[
 \sum_{j\ge n}u_j\le\frac{c_{\rm tail}}{1-c_{\rm tail}}u_{n-1},\quad
 \sum_{j\ge n}v_j\le\frac{c_{\rm tail}}{1-c_{\rm tail}}v_{n-1}
      +\frac{C_{\rm tail}}{(1-c_{\rm tail})²}u_{n-1}.
\]
Multiply by the absolute row sum of (a(1+r)/sigma,-a sqrt(t_1)/sigma), and use the product rule for its derivative, to bound omitted rank-one operator and nuclear norms. Finally m epsilon<=10r^11/A, m|epsilon_A|<=10r^11/A², m|epsilon_r|<=110r^10/A for all D>=12, by decreasing geometric sequences. These imply the required uniform bound on m|(\sqrt k)_p| after scaling by sigma.

This is why the ninth interval run covers *every* D>=12: there is no rank sampling or extrapolation.

## 6. Exact interval verification of (6)

The [C++ checker](../sims/pf_deflation_agent53.cpp) (git blob c3ebecaa04381cf95f01f38e974d3033061319c1) uses signed dyadic endpoints with common denominator 2^42. Every arithmetic enclosure uses exact integer operations with directed floor/ceiling; intermediate products use signed 128-bit integers and checked narrowing. Square-root endpoints are certified by integer square comparisons, with a floating square-root used only as an initial guess for the integer square root. A floating calculation also chooses which interval to bisect, not whether a box passes. Division by an interval containing zero, invalid intermediate enclosures, or checked overflow trigger subdivision, not acceptance. Every acceptance or exclusion is an integer endpoint comparison.

Start with x in [29/80,1/2], Z in [0,9/64], A in [1,10], r in [1/14,1/2], rounding endpoints outward. First exclude W_*<0, impose the Z and trace bounds from section 1, and intersect with the consequences of (1). In particular x=(1-B_0-C_0)/(2-C_0). The second equation determines A as the positive solution of T A²=v(A+1+r^(D-2)), v=r(1-r^(D-1))/a², namely (v+sqrt(v²+4Tv(1+r^(D-2))))/(2T); enclosing T by the right side of (1) contracts A. Four such contractions are made, retaining every possible actual boundary root. For D>=12 all powers here have their uniform rank enclosure. Reject boxes if the root equations cannot vanish, T<1/4, t outside [0,10/169], k outside [0,1/196], or h,j0 outside their rigorous bounds. For the remaining boxes evaluate the derivatives and norm estimates above. Accept only if (6) holds strictly for both increasing directions; otherwise split one interval at its exact dyadic midpoint, retaining both halves. Since every discarded portion is proved not to contain a boundary point, and the final finite traversal has no unprocessed box, this is a covering proof on the continuous parameter domain.

Reproduction from the dossier root:

    g++ -std=c++17 -O3 -Wall -Wextra sims/pf_deflation_agent53.cpp -o /tmp/pf_deflation53
    for d in 4 5 6 7 8 9 10 11; do /tmp/pf_deflation53 "$d" 0 1000000 || exit 1; done
    /tmp/pf_deflation53 12 1 2000000

Observed successful outputs (all exact interval tests, twice replayed locally):

| Rank | Visited boxes | Inequality proved | Excluded | Max depth |
|---|---:|---:|---:|---:|
| 4 | 10059 | 1942 | 3088 | 20 |
| 5 | 11125 | 2184 | 3379 | 21 |
| 6 | 11381 | 2247 | 3444 | 21 |
| 7 | 11293 | 2251 | 3396 | 21 |
| 8 | 11169 | 2224 | 3361 | 21 |
| 9 | 11071 | 2182 | 3354 | 21 |
| 10 | 10983 | 2166 | 3326 | 21 |
| 11 | 10935 | 2151 | 3317 | 21 |
| all D>=12 | 11287 | 2255 | 3389 | 21 |

Each binary traversal has proved+excluded=(visited+1)/2. The [Lean arithmetic check](../sims/PFDeflation53.lean), blob 176f1774ef168a9ccd1bbc26f923366975e899ad, passes four kernel bundles with only propext, Classical.choice, Quot.sound. It checks the scalar budgets, not the C++ traversal or all analytic matrix identities. This distinction matters: the proof is a handwritten mathematical reduction plus a reproducible exact interval computation, not an end-to-end Lean theorem.

## 7. Conclusion and status

At every PF_R boundary zero with R>=14, (6) and (4)--(5) give H_(R,p)>0 for p=A,-r, hence d_(R,p)(1)>0. By A60's angular theorem all nonedge feasible support solids are strict on PF8, and at a PF_R point no earlier edge can vanish (condensation would force failure at the next order). The weak-band criterion gives PF_R from strict lower solids and nonnegative order-R edge. Consequently an increasing-coordinate path cannot first leave the closed PF_R set: at its boundary point the lower solids and the nonedges remain strict locally, and the edge has strictly positive derivative. It cannot reach a new edge zero from its positive side for the same derivative reason. The implicit-function theorem gives the strictly decreasing analytic interior threshold. The established PF-infinity theorem handles infinite order. Combining with the exact lower-order proof yields complete finite-rank real-parameter monotonicity.

This is a full author-level solution of the maximal-PF-order coordinate monotonicity companion question, not a resolution of the original source-priority gate. Independent review of the analytic identities, enclosure code, and previously cited results is requested before a verified label.
