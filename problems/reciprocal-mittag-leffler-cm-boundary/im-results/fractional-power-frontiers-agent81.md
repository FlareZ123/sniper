# Reciprocal power frontiers and the near-unit divisibility set

Agent 81, 2026-12-15. **Author-level analytic candidate theorem, independent mathematical review and scoped external priority pending.** Extends the ID/CM frontier results to all fixed positive real powers of the normalized reciprocal, and proves an actual interval of admissible powers for beta in the intermediate near-unit scale. No numerical premise. New theorem in the same dossier, not an additional original-problem count.

## Statements

For \(a=1+\epsilon,\ L=\log(1/\epsilon),\ \ell=\log L\), let
\[
g_{a,b}(z)=(\Gamma(b)E_{a,b}(z))^{-1},\qquad
\mathcal C_a(\tau)=\{b>0:g_{a,b}(x)^\tau\text{ is CM for }x>0\},
\quad C_\tau(a)=\sup\mathcal C_a(\tau).
\]
Here \(\tau>0\) is real, and the power on the positive real axis is the usual positive power. Put \(m=1+\tau\). For every fixed \(\tau>0\), as \(\epsilon\downarrow0\),
\[
\boxed{C_\tau(a)-a=m\epsilon^2\left[
L+\log\ell+\gamma_E-\log m+
\frac{\log\ell-\log(2\pi)+2}{2\ell}
+o(1/\ell)\right].}
\tag{1}
\]
All estimates are uniform for tau in any fixed compact subset of \((0,\infty)\). In fact every fixed algebraic order of the universal saddle correction in [the all-order theorem](all-order-frontier-saddle-agent81.md) holds with this \(m=1+\tau\). For small enough epsilon (uniform on such compacts),
\[
\mathcal C_a(\tau)\cap[a,\infty)=[a,C_\tau(a)].
\tag{2}
\]
At its endpoint the inverse density has a unique nondegenerate contact, with the time and all-order correction given by that theorem with \(m=1+\tau\). The functions \(C_\tau(a)\) are smooth locally in real \(a,\tau\), and
\[
\boxed{\partial_\tau C_\tau(a)=\epsilon^2 L(1+o(1))}
\tag{3}
\]
uniformly on compact positive tau intervals.

As a consequence, fix \(1<c_-<c_+<\infty\). For small enough epsilon, if \(\eta=b-a=c\epsilon^2L\) with \(c\in[c_-,c_+]\), the **entire** set of positive CM powers is a closed ray:
\[
\boxed{\{\tau>0:g_{a,b}^{\,\tau}\text{ is CM}\}=[\tau_{\min}(a,b),\infty),
\qquad \tau_{\min}(a,b)=c-1+o(1).}
\tag{4}
\]
There is no gap or isolated admissible power below this threshold. This concerns the full positive power set, not just fixed powers bounded away from zero and infinity. It interpolates between the ID and ordinary CM frontiers. We do not claim uniformity as \(c\downarrow1\) or \(c\to\infty\).

## 1. Stable renewal for a real power

We use the exact [stable renewal representation](stable-renewal-representation-agent53.md) on \(a\le b\le2\):
\[
g_{a,b}(z)=A z^q e^{-z^p}(1-M(z))^{-1},\quad
A=a/\Gamma(b),\quad p=1/a,\quad q=(b-1)/a,
\]
where \(M(z)=\mathbb E e^{-V z^p}\), \(V=1+X>1\) with probability density
\[
k(X)=\frac{a}{\pi}X^{-\eta}
\frac{\sin(\pi\eta)+X^a\sin(\pi(\epsilon+\eta))}
{1+2X^a\cos(\pi\epsilon)+X^{2a}},\quad\eta=b-a.
\tag{5}
\]
On a positive vertical line, \(|M|<1\). For tau in a fixed compact positive interval the binomial expansion converges absolutely with an integrable vertical exponential majorant, since \(|M(z)|\le e^{-\Re z^p}\). Thus the continuous inverse \(h_\tau=\mathcal L^{-1}g^\tau\) is
\[
\frac{h_\tau(y)}{A^\tau}
=F_{p,\tau q,\tau}(y)+
\sum_{n\ge1}\frac{(\tau)_n}{n!}\,
\mathbb E F_{p,\tau q,\tau+V_1+\cdots+V_n}(y),
\quad F_{p,q',v}=\mathcal L^{-1}[z^{q'}e^{-v z^p}].
\tag{6}
\]
The coefficients are positive for every real tau>0. The sign criterion \(g^\tau\) CM iff \(h_\tau\ge0\) is exact: the inversion of the positive-line transform has continuous density, uniqueness of the Laplace transform identifies it with the Bernstein probability measure if CM, and conversely nonnegativity and the value at zero give total mass one. No infinite-divisibility assumption is needed.

## 2. Positivity through the early renewal range

Fix a compact tau interval \(J=[\tau_-,\tau_+]\subset(0,\infty)\), a fixed cap \(K\), and \(0\le\eta\le K\epsilon^2L\). For \(q'=\tau q\), \(q'/(1-p)\to\tau\) uniformly. The stable fractional-kernel lemma of [the sharp CM theorem](sharp-cm-leading-constant-agent81.md) generalizes directly:
\[
F_{p,q',v}(y)>0
\quad\text{if}\quad 0<y/v^{1/p}\le1+1/\tau-d,
\tag{7}
\]
for fixed \(d>0\) sufficiently small uniformly on J. To verify the change, put \(v=1\) by dilation and use the exact steepest-contour formula there with \(q'\) replacing q. The negative sine portion starts at \(\vartheta_0=\pi/(1+q')\). The two ratios at this point now converge to
\[
\sin(p\vartheta_0)/\sin\vartheta_0\to1+1/\tau,\qquad
\sin((1-p)\vartheta_0)/\sin\vartheta_0\to1/\tau.
\]
Thus at the sign-change angle the exponential parameter \(K_0\) is at least \(\exp(c_d/(1-p))\), while its ratio to the fixed interior-angle parameter is at most \(\exp(C/(1-p))\). The same comparison of positive interval and negative tail proves (7), with all constants uniform on J. In (6) every later renewal term has \(v\ge m=\tau+1\), so is positive for \(y\le m+\epsilon^\alpha\) with \(1/2<\alpha<1\) fixed. The principal term is positive for \(y\le\tau+1/2\), by (7) and dilation.

We study the normalized density \(D_\tau=h_\tau/\tau\); its sign is the same. For the principal term \(P_\tau=A^\tau F_{p,\tau q,\tau}\), the exact negative-cut formula is
\[
P_\tau(y)=-\frac{A^\tau}{\pi}\int_0^\infty
 e^{-yu}u^{\tau q}e^{-\tau u^p\cos(\pi p)}
 \sin(\pi\tau q-\tau u^p\sin(\pi p))\,du .
\tag{8}
\]
The contour deformation is valid for fixed p<1 and positive y; on \(y\ge\tau+1/2\) it also gives uniform parameter Taylor expansion because the exponential is bounded by \(e^{-u/2}\) for \(u\ge1\). Derivatives in the real parameters and y cost only polynomial/logarithmic factors, integrable also at zero. In particular
\[
P_\tau(y)/\tau=\frac{\epsilon}{(y-\tau)^2}
-\frac{\epsilon+\eta}{y-\tau}+O((\epsilon+\eta)^2).
\tag{9}
\]
At \(y=m\), the second-order coefficient at eta zero is
\[
-\int_0^\infty e^{-u}
[\tau(-1+u+u\log u)+\tau^2(1-u)^2\log u+
\tau^2(1+\gamma_E)(1-u)]\,du
=\tau m(\gamma_E-1).
\]
Indeed both \(\int e^{-u}u\log u\) and \(\int e^{-u}(1-u)^2\log u\) are \(1-\gamma_E\), and the other terms integrate to zero. This uses the phase and multiplier expansions from (8), as in the local pre-pulse theorem, now with factors tau. Therefore uniformly for \(W=O(L)\),
\[
P_\tau(m(1-\epsilon W))/\tau
=m\epsilon^2(W+\gamma_E-1)-\eta+O(\epsilon^3L^2).
\tag{10}
\]
The same error bound holds after one tau derivative when \(W\) is held fixed and eta is held fixed: the smooth coefficient Taylor expansion of (8) on the compact J has the same domination for that derivative, including the derivative of \(y=m(1-\epsilon W)\). Mixed epsilon/eta terms cost \(O(\epsilon\eta+\eta^2)\). The error bound also holds after fixed c derivatives with \(W=L+\log\ell+c\).

The first renewal term in \(D_\tau/A^\tau\) is exactly \(\mathbb E F_{p,\tau q,m+X}\). Apply the mixing polynomial lower bound of the sharp global theorem to this nonnegative kernel. For \(i=0,1,2\),
\[
\int_0^\infty X^{ia-\eta}F_{p,\tau q,m+X}(y)dX
=\frac{\Gamma(ia+1-\eta)}{\Gamma(i+1-mq)}
\mathbb E[(y-S_p(m))^{i-mq}\mathbf1_{\{S_p(m)<y\}}],
\]
since \(p(ia+1-\eta)=i+1-q\). This is the same exact transform/Fubini identity, now for any real \(m=1+\tau\). Uniformly for \(m-K_1\epsilon L\le y\le m+\epsilon^\alpha\) with fixed \(K_1\), the Chernoff bound at \(1/\epsilon\) gives \(\Pr(S_p(m)\le m-(m+4)\epsilon L)=O(\epsilon^4)\). The first renewal lower bound is
\[
\eta\Pr(S_p(m)<y)+\epsilon\mathbb E(y-S_p(m))_+-o(\epsilon^2).
\]
For explicit justification: the coefficients of the powers with i=0,1,2 in the mixing lower polynomial and the displayed gamma ratios are respectively \(\eta(1+O(\epsilon)),\ \epsilon+O(\epsilon^2L),\ -O(\epsilon)\). The first two powers can be bounded below by \(c_\epsilon=1+O(\epsilon)\) and \(c_\epsilon(y-S_p(m))\) on their bounded support \(0<y-S_p(m)\le m+1\). The last moment is \(O(\epsilon^{2\alpha}+\epsilon^4)=o(\epsilon)\), and the first moment is \(O(\epsilon^\alpha)\) by the Chernoff bound. The principal (9) is bounded below by \(-\epsilon(y-m)-\eta-C\epsilon^2\) after division by tau and the harmless factor \(A^\tau\). Thus
\[
\boxed{\frac{D_\tau(y)}{A^\tau}\ge
\epsilon[m-\mathbb E\min(S_p(m),y)]-\eta\Pr(S_p(m)\ge y)-C\epsilon^2.}
\tag{11}
\]
All later renewal terms in (6) are nonnegative on this range. Uniform positivity before \(m-K_1\epsilon L\) for eta below the cap follows from (7),(9) by choosing \(K_1>K+1\).

## 3. Late-time positivity for real powers

We give details of the new fractional-power transfer and branch-point tail, since mere positivity of an integer power would not establish this result. The analytic spectral estimates of the previous ID and CM theorems extend from \(0\le\eta\le4\epsilon^2 L\) to \(0\le\eta\le K\epsilon^2L\) for any fixed K: their cut perturbation divided by the principal scale is \(O_K(\epsilon L^2)=o(L^{-2})\), the root shift is \(O_K(\epsilon L^2)=o(L^{-3})\), and the phase-sensitive moderate denominator and far pole dominance are unchanged after decreasing fixed constants as needed. This is also immediate from the cut and log expansion in [the global spectral theorem](global-spectral-transition-agent81.md) at \(\kappa=\eta L/\epsilon=O_K(\epsilon L^2)\), where the curvature stays \((2+o(1))/L^2\). We use the uniform real simple rightmost zero, gap \(c/L^2\) to all other zeros, moderate contour lower bound \(c\epsilon/L^4\), and far separated pole-cut bounds. The diagonal logarithmic density bound from the refined ID theorem is \(j_0(y)\ge c\epsilon e^{r_0y}/L\).

Along the path \(e=\epsilon_0-t,\ h=t,\ \epsilon_0=\epsilon+\eta,\ s_t=\epsilon_0/e,\ w=s_tz\), with b fixed, use the translated transform
\[
G_{\tau,t}(z)=e^{\tau(s_t-1)z}[\Gamma(b)E_{1+e,b}(w)]^{-\tau}.
\]
On the zero-free right contour \(x_+=r_0+\rho,\ \rho=c_2/L^2\), the power is defined by the analytic log which agrees with the positive real branch. The inverse is the shifted scaled density
\[
\widetilde h_{\tau,t}(y)=s_t^{-1}h_{\tau;1+e,b}((y+\tau(s_t-1))/s_t).
\tag{12}
\]
The exact derivative cancellation gives
\[
\partial_tG_{\tau,t}
=-\tau e^{\tau(s_t-1)z}\Gamma(b)^{-\tau}
\frac{\mathscr D E(w)}{E(w)^{\tau+1}},\quad
\mathscr D=\partial_h-\partial_e+(w/e)(\partial_w-1).
\tag{13}
\]
Use the path estimates of the sharp ID and CM leading theorems:
on \(|\Im z|\le c_4 L\), \(|E(w)|\ge c\epsilon/L^4,\ |\mathscr D E(w)|\le C\epsilon L^N\); on the far line \(E=P+Q,\ P=a_t^{-1}w^{-q_t}e^{w^{p_t}}\),
\[
|Q/P|\le1-c_5,\quad |Q|\le C(h/|w|+e/|w|^2),\quad
\mathscr D Q=A_t+O(e/|w|),\quad A_t=1/(e\Gamma(h))=O_K(\epsilon L).
\]
The proofs of these path estimates only require \(h=O_K(\epsilon^2 L)\), as the moderate perturbation is \(O_K(\epsilon^2)\) and the far ratio error is \(O_K(\epsilon L^2)\). Thus the earlier constants c<1 or c<2 from their early-time arguments are not restrictions on the path estimates. The far power factorization \(E^{-\tau}=P^{-\tau}(1+Q/P)^{-\tau}\) uses consistent logs: it holds on a positive vertical line by the exact stable formula, persists along a horizontal segment at sufficiently large height (where \(|Q/P|\to0\) uniformly for bounded real parts), and continues down the far half-line by its strict ratio margin. Conjugation handles the lower half-line.

Write \(B_t=\mathscr DP/P\). Up to the far cutoff \(|v|\le\epsilon^{-4}\), the same cancellation as in the leading CM proof gives \(|B_t|\le C|w|\), \(|B_t'|\le C,\ |B_t''|\le C/|w|\). Put \(R(v)=\Re w^{p_t}\); on \(v_0=c_4L\le v\le\epsilon^{-4}\),
\[
e^{-R(v)}\le CL^2\epsilon^{-1}e^{-c\epsilon(v-v_0)},\quad
c\epsilon\le R'\le C\epsilon,\quad |R''|\le C\epsilon/v,\quad |w|^{q_t}\le C .
\]
The tails beyond the cutoff are exponentially negligible for all fixed powers and derivatives. On the far line decompose
\[
\frac{\mathscr D E}{E^{\tau+1}}=\frac{B_t}{P^\tau}+
\frac{A_t}{P^{\tau+1}}+W_{\tau,t},\quad
|W_{\tau,t}|\le C[(h+e/|w|)|P|^{-(\tau+1)}
+|A_t|(h/|w|+e/|w|^2)|P|^{-(\tau+2)}].
\tag{14}
\]
This follows from the uniform Lipschitz bound for \((1+u)^{-\tau-1}\) on \(|u|\le1-c_5,\tau\in J\). Its absolute integral is \(O(L^M\epsilon^{-\tau})\), by the exponential damping of the constant h term and the elementary integrals of \(1/|v|\), \(1/|v|^2\) up to the cutoff. The moderate part of (13) has this same integral bound.

For the \(A_t/P^{\tau+1}\) pulse the phase is
\(\Phi_m(v)=v(y+\tau(s_t-1))-m\Im w^{p_t}\) with \(m=\tau+1\).
Its derivative is at least \(y-m-(s_t-1)\ge\epsilon^\alpha/2\) for \(y\ge m+\epsilon^\alpha\), and increasing on the upper far line, by the same complex-power derivative sign used in the CM proof. The amplitude has supremum and total variation \(O(L^M\epsilon^{-\tau})\) since \(A_t=O(\epsilon L)\), powers \(w^{(\tau+1)q_t}\) have bounded size and integrated log variation, and the real exponential is decreasing. One phase integration gives \(O(L^M\epsilon^{-\tau-\alpha})\). For \(B_t/P^\tau\) use the phase \(\Phi_\tau\), with derivative at least \(y-\tau\ge1\). The amplitude \(D(v)e^{-\tau R(v)}\), where \(D=a_t^\tau B_t(w)w^{\tau q_t}\), has \(|D|\le Cv,\ |D'|\le C,\ |D''|\le C/v\). Its second derivative integral and initial amplitude/first derivative are \(O(L^M\epsilon^{-\tau})\), from the bound
\(C(v^{-1}+\epsilon+\epsilon^2v)e^{-\tau R}\).
As \(|\Phi_\tau''|\le C\epsilon/v,\ |\Phi_\tau'''|\le C\epsilon/v^2\), the twice-integrated amplitude and boundary terms have the same bound, exactly as in the leading CM proof. Hence
\[
|\partial_t\widetilde h_{\tau,t}(y)|
\le C L^M\epsilon^{-\tau-\alpha} e^{x_+ y}\qquad(y\ge m+\epsilon^\alpha).
\tag{15}
\]
Differentiation under inversion is valid for each fixed epsilon by the uniform-in-path exponential tails and the zero-free contour.

At the diagonal start, \(g_{b,b}\) is infinitely divisible by the published diagonal theorem (as used in the ID proof). Thus \(h_{\tau,0}\) is positive, and \(y h_{\tau,0}=\tau j_0*h_{\tau,0}\). The diagonal powers converge weakly to the point mass at tau as epsilon tends to zero, uniformly in tau on J (take subsequences and use \(g_{b,b}(s)^\tau\to e^{-\tau s}\)). Choose \(0<\nu<\min(\tau_-,1-\alpha)\). The mass of \(h_{\tau,0}\) on \([\tau-\nu,\tau+1/2]\) is at least \(1/2\) uniformly for small epsilon. Using the diagonal \(j_0\) lower bound,
\[
h_{\tau,0}(y)\ge c\,\epsilon^{1-\tau+\nu} e^{r_0 y}/(Ly)
\quad(y\ge m).
\tag{16}
\]
Integrating (15) in t and comparing to (16), uniformly for \(m+\epsilon^\alpha\le y\le 2K_2 L^2\log L\) with fixed \(K_2\), the relative difference is \(O(\epsilon^{1-\alpha-\nu}L^{M'})=o(1)\). Here the factor \(e^{\rho y}\) costs only a fixed power of L and \(\eta=O_K(\epsilon^2L)\). In actual time u, \(y=\tau+s_\eta(u-\tau)\) by (12), so positivity holds through \(u\le K_2L^2\log L\).

For larger time we need a positive **branch-point contribution**, not an integer-pole assumption. Let \(r_b\) be the simple rightmost real zero of E and \(\rho=c_{10}/L^2\) smaller than the spectral gap. Set \(x_-=r_b-\rho\). Write
\[
g_{a,b}(z)^\tau=D_b^\tau(z-r_b)^{-\tau}H_b(z)^{-\tau},\quad
D_b=(\Gamma(b)E'(r_b))^{-1}\asymp L^2/\epsilon,\quad
H_b(z)=E(z)/(E'(r_b)(z-r_b)).
\]
The function \(H_b\) is zero-free in the half-plane containing the strip to the right of \(x_-\), admits an analytic log with \(H_b(r_b)=1\), and \(H_b(z)=1+O(|z-r_b|)\) for \(|z-r_b|\le\rho\). The last assertion follows from the uniform local E'' bound \(O(\epsilon/L^2)\) and positive \(E'(r_b)\asymp\epsilon/L^2\). Thus the branch defined by the positive real power continues to the slit strip with a cut from \(r_b\) leftwards.

Move the inverse line to \(x_-\), detouring around the cut along its two lips from \(r_b-\rho\) to \(r_b-1/y\) and a circle of radius \(1/y\) about \(r_b\), oriented as a Hankel contour. For \(y\ge K_2 L^2\log L\) this circle lies in the strip. Horizontal closing arcs vanish by the vertical pole dominance. Scale \(z-r_b=\zeta/y\) on the cut detour. Its inverse contribution is
\[
D_b^\tau y^{\tau-1}e^{r_by}
\left[\frac1{\Gamma(\tau)}+O(y^{-1})+
 O(e^{-\rho y}(\rho y)^{M_1})\right].
\tag{17}
\]
Indeed the scaled finite Hankel integral of \(e^\zeta\zeta^{-\tau}\) tends to \(1/\Gamma(\tau)\) by the standard reciprocal-gamma Hankel formula, valid for every positive tau. The missing tail of the two lips is exponentially small. The factor \(H_b(r_b+\zeta/y)^{-\tau}-1=O(|\zeta|/y)\) on the contour gives an absolute \(O(y^{-1})\) error after scaling, since the circle has radius one and the lips are exponentially damped. All estimates uniform in tau on J. This finite-radius contour also covers \(\tau\ge1\) and integers without a nonintegrable limiting cut at the branch point.

The remaining left-line inverse has absolute oscillatory bound \(C L^M\epsilon^{-\tau}e^{x_-y}\) for \(y\ge m\). On moderate heights use the left-line denominator lower bound proved in Section 5 of the sharp CM theorem, uniform in the current rectangle. On each far half-line split \(E^{-\tau}=P^{-\tau}+O(|Q||P|^{-\tau-1})\) with the consistent log established above; the remainder has absolute integral \(O(L^M\epsilon^{-\tau})\). The principal phase \(vy-\tau\Im z^p\) has derivative at least \(y-\tau\ge1\), monotone on the upper half-line, and amplitude supremum and variation \(O(L^M\epsilon^{-\tau})\). One integration by parts proves the bound. The left line is split at the cut point v=0, which is not a zero and does not affect the absolute moderate bound. Dividing by the positive leading term in (17) gives a relative error bounded by \(C L^{M'}y^{1-\tau}e^{-\rho y}\), uniformly vanishing for all \(y\ge K_2 L^2\log L\) if fixed \(K_2\) is large enough (the exponential dominates the polynomial also uniformly in tau). This proves positivity on the entire large tail. Combining with (15),(16), we have the real-power late transfer:
\[
h_\tau(y)>0\quad(y\ge m+\epsilon^\alpha,\quad 0\le\eta\le K\epsilon^2L),
\tag{18}
\]
uniform on J.

## 4. Local saddle, global time localization, and uniform beta exclusion

For \(c\) in a fixed compact interval let \(y=y_m(c)=m[1-\epsilon(L+\log\ell+c)]\). The renewal transform of \(D_\tau=h_\tau/\tau\) is
\[
F_\tau(z)=A^\tau z^{\tau q}e^{-\tau z^p}
 \frac{(1-M(z))^{-\tau}-1}{\tau}.
\]
On a right line \(\sigma\ge1\), the cut bound \(-Q=1/(\Gamma(\eta)z)+O(\epsilon/|z|^2)\) gives
\[
F_\tau(z)=d_\tau z^{mq-1}e^{-m z^p}+\mathcal E_\tau(z),
\quad d_\tau=A^\tau a/\Gamma(\eta),
\]
\[
|\mathcal E_\tau|\le C\epsilon |z|^{mq-2}e^{-m\Re z^p}
+C(\eta+\epsilon/\sigma)^2 |z|^{(m+1)q-2}e^{-(m+1)\Re z^p}.
\tag{19}
\]
The binomial remainder follows from \(((1-u)^{-\tau}-1)/\tau=u+O(u^2)\) uniformly for \(|u|\le1/2,\tau\in J\). Hence exactly the local saddle and all-order coefficient derivations of the two previous theorems apply with the real \(m=\tau+1\); no step used integrality of m. Explicitly at \(\sigma=(mp/y)^{1/(1-p)}, N=\sigma^p\), one has \(\lambda=m e^{c-1}\ell=m(1-p)N+o(1)\) and \(\sigma^{mq}=1+o(1)\). The normalized renewal inverse is
\[
\mathcal L^{-1}F_\tau(y)=\eta e^{-\lambda}/\sqrt{2\pi\lambda}\,(1+o(1))
\tag{20}
\]
uniformly for \(\eta=m\epsilon^2(L+\log\ell+O(1))\). With (10), this yields the local profile (4) of the sharp global theorem and the same minimization \(x+e^{-x}\), with \(c_m^*=1-\log m\). The saddle with derivative insertions proves the \(C^2\) profile and its all-order refinement (use the exact coefficients (3) of the all-order theorem).

We first establish a global upper cap \(U_\tau=m\epsilon^2(L+\log\ell+K_0)\), so no admissible eta lies beyond it. For \(\eta\ge a+2\epsilon/L-a=2\epsilon/L\), the real positivity estimate at the upper parameter of [the fold theorem](fold-zero-geometry-agent81.md) and its fractional integration identity imply \(E_{a,b}(-x)>0\) for every \(x\ge0\) and every larger b. A nonconstant entire \(E_{a,b}\) of order \(1/a<1\) must have a zero by Hadamard factorization. The Taylor series of \(g^\tau(x_0-z)\) at a positive \(x_0\) has finite radius equal to the nearest entire-function zero distance, since every zero of E causes a nonremovable pole or algebraic singularity for a positive negative power. If CM, its Taylor coefficients are nonnegative, so Pringsheim requires a singularity at the positive radius on the real axis. That contradicts real positivity of E (the positive-power branch continues there). Thus these parameters are all excluded, even when b>2.

For \(K\epsilon^2L\le\eta\le2\epsilon/L\) choose fixed \(K>\max_J m+1\). The stable representation still applies, and the principal first-order expansion (9) at \(c=c_m^*\) gives \(P_\tau/\tau=m\epsilon^2 W-\eta+O(\epsilon^2+\epsilon^3L^2+\eta\epsilon L)\), \(W=L+\log\ell+c_m^*\). This is \(\le-c\eta\) for small epsilon. From (19) or the simpler bound \(|F_\tau|\le C(\eta+\epsilon/\sigma)|z|^{mq-1}e^{-m\Re z^p}\) on the saddle, its absolute inverse is \(O((\eta+\epsilon/\sigma)L^{-1}/\sqrt\ell)=o(\eta)\). Here \(q=O(\epsilon)\) uniformly up to the upper parameter, \(\epsilon/\sigma=O(\epsilon^2/\ell)\), and the real-part Gaussian bound applies. Thus the density is negative at that time. In the remaining range \(U_\tau\le\eta\le K\epsilon^2 L\), choose \(c=c_m^*+u_\ell\) where \(u_\ell=(\log\ell-\log(2\pi))/(2\ell)\). Now (10) holds with uniform \(O(\epsilon^3L^2)\) error and the renewal absolute bound from the saddle is \(O(\epsilon^2/\ell)\). Choosing \(K_0\) large enough, the principal is negative by a fixed multiple of \(\epsilon^2\), hence so is the density. This proves the claimed global upper cap.

For \(0\le\eta\le U_\tau\), the time-window exclusion of [the sharp global theorem](sharp-global-frontiers-agent81.md) works with the real m using (11),(18). For clarity choose \(c_-<\min_J c_m^*, c_+>\max_J c_m^*\) with \(m e^{c_--1}<1\) uniformly, \(c_+>K_0-\gamma_E+2\). Principal positivity by (7),(9),(10) holds for all earlier times \(y\le y_m(c_+)\). At \(y_m(c_-)\), the stable CDF saddle from that theorem yields
\[
\Pr(S_p(m)<y_m(c_-))\sim L^{-m e^{c_--1}}/\sqrt{2\pi m e^{c_--1}\ell}
\]
uniformly. For \(y_m(c_-)\le y\le y_H=m-m\epsilon L+H\epsilon\), the lower estimate (11) gives at least \(m\epsilon^2L-H\epsilon^2-U_\tau+U_\tau\Pr(S_p(m)<y_m(c_-))-C\epsilon^2>0\), since the CDF term dominates \(\epsilon^2\log\ell\). Choose fixed H large enough uniformly on J that \(\Pr(S_p(m)\ge y_H)\le\alpha/2\): splitting jumps at \(M\epsilon\) gives large-jump probability \(\le m/M+o(1)\), small-jump mean \(m-m\epsilon L+O_M(\epsilon)\) and variance \(O_M(\epsilon^2)\), so choose M then H by Chebyshev. Splitting at \(\epsilon^\alpha\) instead gives \(\mathbb E\min(S_p(m),y)\le m-m\alpha\epsilon L+O(\epsilon)\) for \(y\le m+\epsilon^\alpha\), just as in the earlier theorem. Therefore (11) is positive on \([y_H,m+\epsilon^\alpha]\), and (18) covers later times. The only possible contact times for every beta below the cap are in the fixed compact c window \([c_-,c_+]\), uniformly on J.

In that compact window \(\partial_\eta D_\tau(y_m(c))=-1+o(1)\) uniformly for all eta below the cap. The principal derivative follows from (8) by dominated differentiation. For the renewal derivative use \(\partial_\eta M=a z^q e^{-z^p}[-Q_\eta-(\log z/a)Q]\), with \(|Q_\eta|\le C/|z|\); differentiating the analytic binomial factor in (19) gives the bound
\[
|\partial_\eta F_\tau|\le C|z|^{mq-1}e^{-m\Re z^p}
[1+(\eta+\epsilon/\sigma)(1+\log|z|)] .
\]
The saddle inverse is \(O(e^{-m(1-p)N}/\sqrt{(1-p)N})=o(1)\) uniformly, by the same Gaussian bound. Thus the compact-window minimum decreases strictly in eta, is positive at zero and negative at \(U_\tau\). The unique zero is the exact beta threshold by global time localization and the uniform cap exclusion. The local saddle profile and all-order minimization give (1) and the all-order version, and its \(C^2\) profile yields unique nondegenerate contact exactly as in the earlier theorem. Smoothness for real a,b,tau follows from dominated differentiation on a positive line at each fixed \(a>1\) (compact real parameter neighborhoods with \(p<1\), bounded tau), then the implicit function theorem with nonzero determinant \(\partial_bD_\tau\cdot\partial_y^2D_\tau\). This proves (2) and the contact statements.

## 5. Strict dependence on the power and the full ray of admissible powers

We prove (3) by implicit differentiation of the contact equations, not by formal differentiation of an asymptotic equivalent. At fixed a and eta, parameterize time by \(y=m(1-\epsilon W)\), \(W=L+\log\ell+c\). At the actual contact \(c=c_m^*+O(\log\ell/\ell)\), the derivative in tau at fixed c of the principal normalized density is \(\epsilon^2(W+\gamma_E-1)+O(\epsilon^3L^2)=\epsilon^2L(1+o(1))\), by the differentiated expansion (10). The renewal derivative is only \(O(\epsilon^2)\), as follows.

Write \(f_\tau(u)=((1-u)^{-\tau}-1)/\tau\); uniformly for \(\tau\in J, |u|\le1/2\), \(f_\tau(u)=u+O(u^2)\), \(\partial_\tau f_\tau(u)=O(u^2)\). The derivative at fixed c of the inverse integrand \(e^{zy}F_\tau(z)\) is
\[
e^{zy}A^\tau z^{\tau q}e^{-\tau z^p}
\big[(z(1-\epsilon W)-z^p+\log A+q\log z)f_\tau(M)
+\partial_\tau f_\tau(M)\big].
\tag{21}
\]
At the saddle \(\sigma=(mp/y)^{1/(1-p)}\), with \(z=\sigma(1+iu)\), the crucial cancellation is
\[
z(1-\epsilon W)-z^p=N[p(1+iu)-(1+iu)^p].
\]
Its absolute value is at most \(C(1-p)N(1+|u|)(1+\log(1+|u|))\): expand \((1+iu)^p=(1+iu)e^{-(1-p)\log(1+iu)}\) and use \(\Re\log(1+iu)\ge0\). Thus it costs \(O(\ell)\) times a fixed integrable polynomial/log factor under the scaled saddle bounds, not a factor of the large sigma. All other terms in the bracket cost bounded factors or an extra M. Using the cut bound and saddle estimate, the absolute inverse of (21) is at most \(C\ell(\eta+\epsilon/\sigma)e^{-\lambda}/\sqrt\ell\). At the contact, the earlier local minimizer profile or the derivative saddle equation gives \(\eta\sim m\epsilon^2L\) and \(L e^{-\lambda}/\sqrt\ell=O(1/\ell)\), so the bound is \(O(\epsilon^2)\), uniformly on J. Differentiation at fixed c uses a fixed current saddle contour, justified by positive-line exponential tails and contour independence of the differentiated inverse.

Hence at the contact \(\partial_\tau[D_\tau(y_m(c))]=\epsilon^2L(1+o(1))\). Since the time derivative vanishes there, the implicit derivative of the contact value equation has no time term, and \(\partial_\eta D_\tau=-1+o(1)\). This proves (3), in particular strict monotonic increase of \(C_\tau(a)\) on any fixed compact J for sufficiently small epsilon.

Now fix \(c\in[c_-,c_+]\subset(1,\infty)\) as in (4), with \(b=a+c\epsilon^2L\). Choose positive fixed \(d,D\) with \(1+2d<c_-\) and \(1+D>c_+\). By (1),(3) uniformly on \([d,2D]\), for small epsilon there is a unique \(\tau_{\min}\in(2d,D)\) with \(b=C_{\tau_{\min}}(a)\), and \(\tau_{\min}=c-1+o(1)\). On this compact power range, (2) gives CM exactly for powers at least \(\tau_{\min}\). For any \(\tau>2D\), choose integer n with \(\tau/n\in[D,2D]\) (e.g. \(n=\lfloor\tau/D\rfloor\)); then \(g^\tau=(g^{\tau/n})^n\) is CM as a product of CM functions. Conversely if \(0<\tau<d\) were admissible, choose \(n=\lceil d/\tau\rceil\) so \(n\tau\in[d,2d]\); the product property would make this power admissible, contradicting the compact-range exclusion. Thus no small-power holes or isolated large-power exclusions remain, proving the full ray (4).

The same all-order expansion gives an implicit formula for \(\tau_{\min}\) by substituting \(m=1+\tau_{\min}\) in the universal correction. In particular for fixed c,
\[
\tau_{\min}=c-1-\frac{c}{L}
\left[\log\ell+\gamma_E-\log c+\frac{\log\ell-\log(2\pi)+2}{2\ell}
+o(1/\ell)\right],
\]
obtained by solving (1) with \(m=c+O(\log\ell/L)\). Every further fixed inverse-ell correction carries over in the bracket.

## 6. Review scope

New analytic obligations beyond the existing ID/CM proof chain are the extension of fractional-kernel positivity (7), the real-power shifted path and nonstationary estimates (13)–(16), the finite Hankel contour positivity (17) for a nonintegral power, the uniform beta exclusion outside the near-diagonal rectangle, and the differentiated power saddle cancellation (21). The full-ray conclusion uses only strict compact-range monotonicity and closure of CM functions under products, not a general divisibility-set interval assumption. All claims remain author-level, with independent review and external priority confirmation needed. No CI or numerical premise, no additional original problem count.
