# Uniform eventual PF-order monotonicity and sharp approach to PF-infinity

**Agent60 author-level companion**, [issue #4140](https://github.com/FlareZ123/sniper/issues/4140). Depends on the [individual PF-infinity theorem](pf-infinity-individual-agent60.md) and [full angular classification](pf-angular-classification-agent60.md). No new original P7.13 count. Independent review and external priority pending.

## Main statements

There exists an absolute integer R0 (independent of D,q,E) such that, for every R>=R0, real q,E>=2 and integer D>=4, the PF_R region is coordinatewise upward closed. Every strict increase of either coordinate from a PF_R point makes all feasible solids of orders <=R strictly positive. Its interior nontrivial boundary is a strictly decreasing analytic graph, with positive derivatives of the order-R edge at its zeros. Thus the remaining question of global finite-order monotonicity is a **finite set of orders**, not an unbounded problem. This proof is non-effective as to R0; the separate exact derivative covers give explicit low orders.

More precisely, fix D and q with an interior PF-infinity boundary A_*=E_*-1>1. Let A_R(q) denote the PF_R threshold in A for sufficiently large R. Define u_* as the unique double terminal-gap root of the normalized function F in the PF-infinity theorem, and lambda_* = A_* q^(D-2)(1+(q-1)u_*). Let x_*>1 solve x_*+1/x_*=lambda_*. At the boundary, remove the two outer copies of x_* from the 2D reciprocal variables of P_D and divide all remaining variables by x_*, forming w_*. Define
\[
 g_*=\sum_{w\in w_*}\frac{w}{1-w},\qquad
 \kappa_A=-\frac{2F_A(u_*)}{F_{uu}(u_*)}
 \left(\frac{A_*q^{D-2}(q-1)}{\sqrt{\lambda_*^2-4}}\right)^2>0.
\]
Then, as R tends to infinity,
\[
 A_*-A_R=\frac{\pi^2}{\kappa_A(R+1-g_*)^2}+O(R^{-4}).
\]
The same formula holds for the q threshold at fixed A, with kappa_q replacing kappa_A (the partial F_q is at fixed normalized u). The estimates are uniform over compact families of interior boundaries including arbitrarily large ranks, provided the indicated thresholds lie inside the parameter quadrant. The leading and order-R^(-3) terms are thus explicit; the order shift g_* is the exact smaller-root phase correction. At an interior boundary the usual local graph statement applies even when a family clips at A=1 or q=2 elsewhere.

## 1. Compactifying all ranks and all finite high-order zeros

Use A=E-1, r=1/q, m=D-2, and the previous terminal equation F_D(u)=u(1-u)-t_-1+(1-u)V_0, with
\[
 t_k=\frac{r^{2k+3}(1-r^{m-k})(E+r^{m-k-1})}{A^2(1-r)^2},\quad
 V_m=0,\quad V_k=\frac{t_k}{u+\sum_{\ell=1}^{k+1}r^\ell+V_{k+1}}.
\]
The t formula is valid from k=-1 through m-1. Let W=(q-1)A²-2(A+2), W_*=(q-1)A²-(12/5)(A+2). On PF8, W_*>0. On the finite PF8 region F_D(1/2)<0, hence t_-1>1/4, and t_-1<=(A+2)q/[A²(q-1)²]. Therefore (A+2)/A²>(q-1)²/(4q), which forces q<14 (since left <=3) and A<10 (since right >=1/8). All finite PF8 points lie in the compact parameter rectangle [2,14]x[1,10], with W>=(2/5)(A+2)>0 on its W_*>=0 part.

The nonreal pair of T_D is lambda=Aq^(D-2)(1+(q-1)u), u=X+iY, Y>0. The sharpened lower-root brackets of the angular classification and the trace bound give
\[
 q/2+2/5-3/(40q)<\frac{\Re\lambda}{Aq^{D-2}}
 <q/2+1/2+1/(4q).
\]
The second inequality follows by subtracting the lower bounds A and (q+1)Aq^(j-2)/2, j=2..D-2, from the trace, then dividing by two. Thus 29/80<=X<=5/8 uniformly. The outer reciprocal variable is rho exp(i theta), and Im(lambda)/Re(lambda)<tan(theta); hence Y<2 tan(theta). At a PF_R point with an order-R zero, R>=8, the exact classification implies R=N or N+1, where N=floor(pi/theta). (All solids through N-1 are strict, and a zero is the first non-strict edge.) Consequently along any sequence of such zeros with R tending to infinity, theta tends to zero, Y tends to zero, and after subsequencing (q,A,X) converges in a fixed compact rectangle.

Adjoin one limiting rank D=infinity, using the topology in which D tends to infinity. The terminal functions F_D converge holomorphically on neighborhoods of each fixed real parameter pair in the compact rectangle and compact subsets of Re u>0, with limiting weights
\[
 t_{k,\infty}=r^{2k+3}E/[A^2(1-r)^2].
\]
Here is a precise tail argument. For real q,A and Re u>0 every continued-fraction denominator has positive real part, by backward induction. On a compact set Re u>=epsilon>0, |V_k|<=t_k/epsilon<=C(1/2)^(2k) uniformly. For small complex parameter perturbations |r|<=rho0<1, the sums of powers of r are uniformly continuous, and the high-k weights satisfy |t_k|<=C rho0^(2k). Choose K large enough that the backward fractions for k>=K stay within epsilon/4 of zero; their denominators stay bounded below by epsilon/2, by direct induction. Their maps in the tail variable are contractions with factors <=C' rho0^(2k), so the truncation errors tend to zero uniformly and fixed-k weights converge. For the finite initial k<K, all real-parameter denominators are bounded away from zero (positive real part at least epsilon); compactness and the tail convergence extend this to a sufficiently small complex parameter neighborhood. This proves the claimed holomorphic convergence, including parameter and u derivatives by Cauchy estimates. It also proves compactness of the family in the needed local analytic topology.

For every finite D, F_D has at most two zeros in Re u>0 (including multiplicities): its denominator does not vanish there, its zeros are precisely the corresponding characteristic roots, and the D-2 simple lower roots have u<0 by the ordinary midpoint theorem. For D=infinity the same at-most-two statement follows from local Rouché, since F_infinity is not identically zero (F_infinity(1)=-t_(-1,infinity)<0). At a limit of the preceding high-order zeros, the conjugate pair coalesces at a real u_* in [29/80,5/8], giving a zero of multiplicity at least two by Rouché and therefore exactly two. Each real F_D is negative on [0,1] on the nonreal side, so its limit is nonpositive there. Thus F_uu(u_*)<0. The strict F_A>0,F_q>0 bounds in the PF-infinity theorem persist for D=infinity: the displayed positive lower bounds there extend directly by setting r^m=0. Hence at every such limiting double root both parameter derivatives are strictly positive. By compactness the local constants can be chosen uniformly over the set of these accumulation points.

## 2. Analytic squared angle and its strictly negative derivatives

Locally factor F_D(u,p) as J(u,p)[(u-c(p))²+Y2(p)], where p=(q,A), c,Y2 are analytic symmetric functions of the two isolated roots, J nonvanishing analytic. This follows by the contour power sums of the two roots, or Weierstrass preparation. The factor and derivatives converge along D to infinity: choose a small circle about u_* containing exactly two zeros and no boundary zeros, use the contour integral of u^k F'_D/F_D, and take limits. For real parameters, Y2>0 on the nonreal side and equals the squared imaginary part Y² there; Y2=0 at the double root. Differentiating at p_* with u fixed at u_* gives
\[
 \partial_p Y2=2F_p/F_{uu}<0,\qquad p=q,A.
\]

Let S_D=Aq^(D-1), epsilon_D=1/S_D, and normalize the outer reciprocal variable by S_D. For a terminal root u it is
\[
 \alpha=\frac{\ell+\sqrt{\ell^2-4\epsilon_D^2}}2,\qquad
 \ell=r+(1-r)u .
\]
The square-root branch at a double positive root is positive; it extends analytically nearby uniformly, since u_*>=29/80 and the corresponding unscaled lambda_* exceeds 15 by the separation proof. For D=infinity use epsilon_D=0 and alpha=ell. The symmetric pair has analytic mean g_alpha and analytic signed squared imaginary part s_alpha. Define theta² near coalescence by the analytic function [arctan(sqrt(s_alpha)/g_alpha)]², using its convergent power series in s_alpha/g_alpha² at zero. This agrees with the actual squared angle for the nonreal pair and continues analytically across coalescence. Since the angle derivative with respect to the imaginary part of u at a real root is (1-r)/sqrt(ell²-4 epsilon_D²), at the double root
\[
 \partial_p\theta^2=\frac{2F_p}{F_{uu}}
 \frac{(1-r)^2}{\ell_*^2-4\epsilon_D^2}<0.
\]
This is the formula for -kappa_p above. Uniform analytic convergence and compactness imply that in neighborhoods of all limiting double roots there are absolute positive constants c,C with
\[
 -C\le\partial_p\theta^2\le-c,\qquad p=q,A,
\]
at all sufficiently high-order zeros, regardless of rank. Formally, failure would give a sequence of high-order zeros violating the bound, and a convergent subsequence in the compact family with a strictly negative finite limit. Uniform derivatives here do not require individual lower-root separation within the smaller alphabet.

## 3. Analytic smaller-root factor and uniform tail derivatives

For the uniform estimates, normalize Q_D(z)=P_D(z/S_D). Its coefficients form a holomorphic compact family in z and the parameters, including D=infinity. To see this directly, expand the path matching recurrence: site j has factor 1+q^(j-D)z+epsilon_D²z², and an edge has weight b_(j+1) epsilon_D² z². Reverse index from the top site. On bounded z and small complex parameter neighborhoods, |r|<=rho0<1 and |A| is bounded below. The sum of absolute site perturbations and edge weights is uniformly bounded, and the sums past reversed index K tend uniformly to zero as K tends to infinity along D tending to infinity (geometric weights plus D epsilon_D²). The matching expansion is a sum of products of disjoint chosen perturbations/edges; its absolute sum is bounded by the exponential of the sum of absolute weights. Terms involving a tail perturbation have absolute sum at most that exponential times the tail weight sum. Every fixed finite top segment converges coefficientwise. This proves uniform convergence on compact complex neighborhoods, and holomorphy of the limiting normalized generating function.

Remove the two outer factors (1-alpha_+ z)(1-alpha_- z) from Q_D(-z), obtaining G_D(z), and normalize its argument by the analytic positive square root alpha_rho=sqrt(alpha_+ alpha_-). This square root equals rho/S_D on the real nonreal side. Set
\[
 S(z,p)=1/G_D(z/\alpha_{\rho})=\prod_w(1-wz)^{-1}
 =\sum_{j\ge0} h_j(w)z^j .
\]
The quotient is analytic since the outer factors divide Q_D(-z); for the limiting rank use the same local factorization, justified by uniform convergence and contour division, or by taking the holomorphic limit on a circle around the outer zeros and extending inside. At real PF8 points tending to the double boundary the smaller normalized moduli are <=9/20, and their generating product is coefficientwise dominated by B(t) in the angular theorem. At the limit the inverse of the smaller factor is bounded on |z|<=3/2 by B(3/2); the smaller factor is nonzero there, since all its finite approximants satisfy |G_D(z/alpha_rho)|>=1/B(3/2). Uniform analytic convergence follows by dividing on the circle |z|=3/2 (outer zeros lie near |z|=1 so outer denominators are bounded away from zero there), then extending inside by maximum principle. By compactness and continuity on the complex parameter neighborhoods one may choose an absolute Rho>1 (e.g. shrink the disk from 3/2) on which S and its first parameter derivatives are uniformly bounded at all sufficiently high-order zeros. Hence
\[
 |h_j(w)|+|\partial_p h_j(w)|\le C\,\mathrm{Rho}^{-j}
\]
by Cauchy estimates. This proof works with collision or poor separation among the smaller roots: it is their product factor, not their individual roots, that is differentiated.

Use the analytic logarithm L(z,p)=log S(z,p) with L(0,p)=0 on the same disk (nonvanishing analytic S). For real nonreal-pair parameters, K=S(exp(-i theta))=M exp(-i delta). Define
\[
 g=\frac{L(e^{i\theta},p)-L(e^{-i\theta},p)}{2i\theta},
 \qquad M=\exp\left(\frac{L(e^{i\theta},p)+L(e^{-i\theta},p)}2\right).
\]
The first expression is analytic in theta², including theta=0 by its even power series; the second is likewise analytic. They equal delta/theta and |K| by conjugacy and the log branch of the angular proof. At coalescence g=g_* = L_z(1)=sum_w w/(1-w). The analytic compactness just proved gives uniformly bounded g,M and their first parameter derivatives, and M>1/4 on the real finite side.

The angular expansion is
\[
 H_R:=\rho^{-R}d_R(1)
 =M\frac{\sin\psi}{\sin\theta}+e_R,\quad
 \psi=(R+1-g)\theta,\quad
 e_R=-\sum_{j\ge R+2}h_j(w)\frac{\sin((R-j+1)\theta)}{\sin\theta}.
\]
Uniformly |e_R|+|partial_p e_R|<=C' Rho^(-R). Indeed for k=j-R-1, the sine ratio has magnitude <=k, and its derivative with respect to theta² has magnitude <=k³/2 on real theta: expand sin(k theta)/sin(theta) as sum of k exponentials with exponents i(k-1-2l)theta, pair opposite exponents, and use |sin(b theta)|<=|b theta| in differentiating with respect to theta². Multiply by the bounded theta² derivative and the coefficient derivative bounds, and sum the convergent geometric polynomial tail. This avoids any singular derivative estimate at theta=0.

## 4. All sufficiently high-order crossings are strictly upward

At a PF_R zero with R large, R=N or N+1, so theta is comparable to 1/R and psi=pi+O(theta), giving cos(psi)<-1/2. Since H_R=0, M sin(psi)/sin(theta)=-e_R. We have theta_p=(theta²)_p/(2theta)<=-c/(2theta), and
\[
 \psi_p=(R+1-g)\theta_p-\theta g_p\le-c'R/\theta
\]
for all sufficiently large R, uniformly. Differentiating H_R gives
\[
 \partial_p H_R =
 M\frac{\cos\psi}{\sin\theta}\psi_p+
 \left(\frac{M_p}{M}-\cot\theta\,\theta_p\right)
 M\frac{\sin\psi}{\sin\theta}+\partial_pe_R .
\]
The first term is at least c'' R/theta² (hence of order at least R³); the others have absolute total O(R² Rho^(-R)) using the zero identity. Thus partial_p H_R>0 for p=q,A at every PF_R zero for all sufficiently large R, with one absolute threshold R0. At such a zero the unnormalized edge has the same derivative sign. This is a uniform theorem, though it does not compute R0.

For R>=R0, start at a PF_R point and increase either coordinate. PF8 persists. At any PF_R point in this region all nonedge solids are strict by the angular theorem (or positive-factor real-rootedness); all lower edges are strict, since an earlier zero would force a negative next edge by condensation. If there is no order-R zero, strict positivity of finitely many support solids through R and the weak-band theorem give an open neighborhood of PF_R. At an order-R zero the positive derivative gives a right-hand neighborhood of strict PF_R along the coordinate. The set of PF_R parameters is closed (each minor is continuous), so this excludes any first exit along the coordinate. Moreover another zero cannot be reached from strictly positive edge values because its derivative is positive. Thus the region is an upper set with strict improvement, and every interior nontrivial boundary is analytic and strictly decreasing by the implicit-function theorem. This argument does **not** presume monotonicity of the intermediate orders below R0.

## 5. Sharp threshold asymptotic

For fixed D and q with interior A_* infinity threshold, every finite support solid is strict at A_* because all reciprocal variables are positive: choose shift one for i of the linear factors and shift zero for the others in the Cauchy-Binet expansion. Hence for sufficiently large finite R the threshold A_R is strictly below A_*. The thresholds increase with R by inclusion, and converge to A_* (otherwise a finite-order point strictly below A_* would satisfy arbitrarily high PF orders). At A_R the order-R edge is zero and theta²=kappa_A(A_*-A_R)+O((A_*-A_R)²), with kappa_A>0. From the classification theta=O(1/R), so A_*-A_R=O(R^(-2)). The zero expansion gives psi=pi+O(theta Rho^(-R)) (since cos(psi)<-1/2) and g(A_R)=g_*+O(R^(-2)). It follows that
\[
 \theta^2=\frac{\pi^2}{(R+1-g_*)^2}+O(R^{-5})+O(\mathrm{Rho}^{-R}),
\]
and Taylor inversion of theta² yields the asserted error O(R^(-4)) and constant. The same derivation applies at a fixed A, varying q. The compact analytic neighborhoods give uniform error estimates on compact boundary families as specified, including sequences of unbounded ranks. No numerical asymptotic fit is used.

## Scope

Together with the finite exact derivative covers, this narrows full coordinate order to finitely many as yet unchecked intermediate R. The all-order classification itself is already exact without that remaining monotonicity question. An explicit uniform R0, or a more direct global crossing estimate, would close the last gap in parameter monotonicity. The arguments here are analytic, not end-to-end Lean.
