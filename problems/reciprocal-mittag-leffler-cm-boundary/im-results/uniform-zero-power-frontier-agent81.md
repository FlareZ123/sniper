# Uniform zero-power extension and the entire near-unit divisibility transition

Agent 81, 2026-12-15. **Author-level analytic candidate theorem; independent mathematical review and scoped external priority pending.** Extends the [fixed positive power theorem](fractional-power-frontiers-agent81.md) uniformly down to power zero, where the criterion becomes infinite divisibility. New obligations addressed here are uniform early kernel positivity as the power tends to zero arbitrarily fast, a three-phase-integration estimate without a lower damping exponent, and a logarithmic-derivative branch-point inversion that remains nondegenerate at power zero. No numerical premise; no new original-problem count.

## Statements

Let \(a=1+\epsilon\), \(L=\log(1/\epsilon)\), \(\ell=\log L\), \(g=(\Gamma(b)E_{a,b})^{-1}\). For \(\tau>0\) let \(C_\tau(a)=\sup\{b:g^\tau\text{ is CM}\}\) as before, and set \(C_0(a)=B(a)\), the ID supremum (Bernstein-log criterion), not the trivial CM criterion for \(g^0=1\).

For every fixed \(T>0\), uniformly for **all** \(0\le\tau\le T\) as epsilon tends to zero, the expansion
\[
\boxed{C_\tau(a)-a=(1+\tau)\epsilon^2\left[
L+\log\ell+\gamma_E-\log(1+\tau)+
\frac{\log\ell-\log(2\pi)+2}{2\ell}+o(1/\ell)\right]}
\tag{1}
\]
holds, including all fixed algebraic orders of the universal saddle correction. The actual admissible beta portion above the diagonal is exactly \([a,C_\tau(a)]\), with a unique nondegenerate inverse-density contact at the endpoint in the sense defined below. The frontier is smooth up to tau zero locally, and
\[
\boxed{\partial_\tau C_\tau(a)=\epsilon^2L(1+o(1))\quad(0\le\tau\le T),}
\tag{2}
\]
uniformly; at tau zero the derivative is the right derivative.

Consequently, for each fixed \(K>1\), for all sufficiently small epsilon and every \(a\le b\le a+K\epsilon^2L\), the entire positive-power set is either all \((0,\infty)\) (if \(b\le B(a)\)), or a closed ray \([\tau_{\min}(a,b),\infty)\) (if \(b>B(a)\)). In the latter case,
\[
\boxed{\tau_{\min}(a,b)=
\frac{b-B(a)}{\epsilon^2L}(1+o(1)),}
\tag{3}
\]
uniformly even when \(b-B(a)>0\) tends to zero arbitrarily fast relative to \(\epsilon^2L\). Thus the near-unit divisibility transition has no excluded regime near the ID endpoint. The parameter \(\tau=0\) itself, when interpreted as the zero power, is trivially CM for every b; the frontier notation \(C_0=B\) deliberately uses the limiting ID criterion instead.

## 1. Continuous inverse criterion at power zero

Keep the notation \(p=1/a,\delta=1-p,q=(b-1)/a,A=a/\Gamma(b),\eta=b-a\), and the exact stable mixture \(M(z)=\mathbb E e^{-V z^p}\), \(V=1+X>1\) from the earlier theorem. For \(\tau>0\) write
\[
D_\tau(y)=\tau^{-1}\mathcal L^{-1}[g^\tau](y),\qquad y>0.
\]
We extend this at zero by \(D_0(y)=j_b(y)/y\), where \(j_b=\mathcal L^{-1}[E'/E]\). The sign test at zero is exactly the ID test.

To see continuous and locally smooth extension for y bounded away from zero, use the principal/renewal split in the fixed-power theorem. The principal part of \(D_\tau\) is
\[
-\frac{A^\tau}{\pi}\int_0^\infty e^{-yu}u^{\tau q}e^{-\tau u^p\cos(\pi p)}
 \frac{\sin(\tau[\pi q-u^p\sin(\pi p)])}{\tau}\,du.
\tag{4}
\]
For tau near zero at each fixed \(p<1,y>0\), dominated convergence and any fixed number of real parameter derivatives are valid (the linear \(e^{-yu}\) term dominates the \(u^p\) exponent). The limit is
\(p y^{-p-1}/\Gamma(1-p)-q/y\), by the gamma reflection formula. The renewal transform is
\[
F_\tau(z)=A^\tau z^{\tau q}e^{-\tau z^p}f_\tau(M(z)),\qquad
f_\tau(u)=\frac{(1-u)^{-\tau}-1}{\tau},
\quad f_0(u)=-\log(1-u).
\tag{5}
\]
For bounded tau near zero, it and its derivatives have positive-line exponential vertical damping from the factor M, uniformly on compact real parameter neighborhoods with \(p<1\). Its limit inverse is \(\mathcal L^{-1}[-\log(1-M)]\), giving exactly \(j_b/y\) in conjunction with (4). These formulas are smooth through tau zero on positive y, even allowing a small negative tau in a local real-parameter neighborhood for implicit differentiation (no CM interpretation of those negative powers is asserted). This representation also justifies the continuous limit of any uniformly estimated \(D_\tau\) at fixed positive y.

The principal Taylor expansions of the fixed-power theorem, after division by tau, are therefore uniform for \(0\le\tau\le T\): the integrand in (4) has no singularity at tau zero, and on \(y\ge\tau+1/2\) it and its derivatives have uniform integrable domination. Its linear term is (9) of that theorem and, writing \(m=1+\tau\),
\[
P_\tau(y_m(c))/\tau=m\epsilon^2(L+\log\ell+c+\gamma_E-1)-\eta+O(\epsilon^3L^2)
\tag{6}
\]
on \(0\le\eta\le K_0\epsilon^2L\), with the same bound after a tau derivative at fixed c. The computation of its second-order coefficient \(\tau m(\gamma_E-1)\) before division by tau is valid uniformly, with the quotient extension at zero.

## 2. Uniform stable fractional-kernel positivity

For tau arbitrarily close to zero the fixed-interior-angle lower bound in the earlier stable lemma is not sufficient for the principal kernel: its stable time v is itself tau, and a fixed angle could give arbitrarily small positive amplitude. We give a new uniform comparison near the sign-change angle.

Fix \(T>0\), \(0<\tau\le T\), \(0\le\eta\le K_0\epsilon^2L\), \(q'=\tau q>0\). Consider \(F_{p,q',v}(y)\) in either of the regimes
\[
v=\tau,\quad 0<y\le\tau+1/2;
\qquad
v\ge m=1+\tau,\quad 0<y\le m+\epsilon^\alpha,
\quad 1/2<\alpha<1.
\tag{7}
\]
We claim it is strictly positive uniformly for sufficiently small epsilon, without a lower bound on tau. Use the steepest curve directly at stable time v:
\[
R(\vartheta)=\left(\frac{v\sin(p\vartheta)}{y\sin\vartheta}\right)^{1/\delta},\qquad
K(\vartheta)=vR(\vartheta)^p\frac{\sin(\delta\vartheta)}{\sin\vartheta}.
\]
As before both are strictly increasing, and the contour deformation/integration by parts gives
\[
F_{p,q',v}(y)=\frac1{\pi(1+q')}\int_0^\pi e^{-K}K'R^{1+q'}\sin((1+q')\vartheta)d\vartheta.
\tag{8}
\]
All operations are for fixed p,tau,v,y first, so the possible smallness of tau does not affect the deformation.

Put \(\chi=\pi q'/(1+q')\), \(\vartheta(k)=\pi-k\chi\), so the sign-change angle is \(\vartheta(1)\). For fixed \(1\le k\le3/2\), elementary sine expansions, uniform in \(0<\tau\le T\), yield
\[
\tau\frac{\sin(p\vartheta(k))}{\sin\vartheta(k)}
=\tau+\frac1k+o(1),\qquad
\tau\frac{\sin(\delta\vartheta(k))}{\sin\vartheta(k)}
=\frac1k+o(1).
\tag{9}
\]
Indeed \(\sin(p\vartheta(k))=\sin(\delta\pi+pk\chi)\), \(\sin\vartheta(k)=\sin(k\chi)\), and \(\sin(\delta\vartheta(k))=\sin(\delta\pi-\delta k\chi)\); use \(\delta/q=1+o(1)\) and \(q'=\tau q\). The errors after multiplication by tau are uniform even as tau tends to zero because the potentially large ratio \(\delta/q'\) is canceled by tau. Also the relative errors in each of (9) are uniform since the limiting expressions are bounded below by \(2/3\).

Let \(\vartheta_0=\vartheta(1)\), \(\vartheta_1=\vartheta(3/2)\), \(\vartheta_2=\vartheta(5/4)\), ordered \(\vartheta_1<\vartheta_2<\vartheta_0\), and \(K_i=K(\vartheta_i)\). In both regimes (7), \(R(\vartheta_0)^\delta\ge1+c\) uniformly: in the first use \(v=\tau\) and (9) with y at most \(\tau+1/2\); in the second use \(v/y\ge m/(m+\epsilon^\alpha)\) and the first ratio in (9) at least \(1+c_T\). Since \(v/\tau\ge1\), the second ratio gives \(K_0\ge\exp(c'/\delta)\). By (9), the ratios of R values at the three angles, raised to delta, are uniformly bounded, with ratios between successive angles uniformly strictly greater than one: they tend to ratios of \(\tau+1/k\) for distinct k on the compact \([0,T]\). It follows that
\[
K_0/K_1\le\exp(C/\delta),\quad K_2/K_0\le\exp(-c/\delta),\quad K_2/K_1\ge1+c .
\tag{10}
\]
These ratios are independent of v and y because those factors cancel, and uniform in tau.

On the negative portion \(\vartheta\ge\vartheta_0\), \(|\sin((1+q')\vartheta)|\le \pi q'\). The ratio \(\sin(\delta\vartheta)/\sin\vartheta\) is increasing and at \(\vartheta_0\) at least \(c/\tau\) by (9). With \(\beta=(1+q')/p\) bounded in \([1,2]\),
\[
R^{1+q'}\le C(\tau/v)^\beta K^\beta .
\]
Thus the absolute negative contribution to (8), using K as variable, is at most \(C q'(\tau/v)^\beta K_0^\beta e^{-K_0}\). On the positive interval \([\vartheta_1,\vartheta_2]\), the sine is \(\sin((k-1)\pi q')\ge c q'\); the ratio in (9) is bounded above by \(C/\tau\), so \(R^{1+q'}\ge c(\tau/v)^\beta K_1^\beta\). Its contribution is at least \(c q'(\tau/v)^\beta K_1^{1+\beta}e^{-K_2}\), using (10). The small factor \(q'(\tau/v)^\beta\) cancels between these bounds. The ratio is at most \(\exp(C'/\delta-K_0/2)\to0\) uniformly. This proves positivity in (7) for every positive tau, including arbitrarily small ones.

For tau zero the later kernels are ordinary stable densities and nonnegative; the principal limit in (4) is strictly positive for \(y\le1/2\) on the present eta rectangle. Thus (7) supplies uniform early positivity for the normalized inverse criteria, including zero. The first renewal lower bound from the fixed-power theorem is unchanged: its exact polynomial integration uses exponent \(mq\), uniformly for \(m\in[1,1+T]\). At tau zero the coefficient of the first renewal in (5) is one, the same limit as the normalized first coefficient at positive tau. We obtain uniformly
\[
D_\tau(y)/A^\tau\ge
\epsilon[m-\mathbb E\min(S_p(m),y)]-\eta\Pr(S_p(m)\ge y)-C\epsilon^2
\tag{11}
\]
on \(m-K_1\epsilon L\le y\le m+\epsilon^\alpha\). The Chernoff and moment estimates in the fixed-power proof depend only on m in a compact interval, not on a positive lower bound for tau. Thus every early time-window exclusion of that proof applies uniformly down to zero.

## 3. Uniform late transfer: the undamped first-pulse limit

We use the same path and spectral inputs as the fixed-power theorem on \(0\le\eta\le K_0\epsilon^2L\). For \(0<\tau\le T\), the translated normalized inverse \(\widetilde D_{\tau,t}=\widetilde h_{\tau,t}/\tau\) has path derivative transform
\[
-e^{\tau(s_t-1)z}\Gamma(b)^{-\tau}
\frac{\mathscr D E(w)}{E(w)^{\tau+1}},
\tag{12}
\]
since the explicit tau cancels. All contour estimates for the moderate line, far remainder and the \(A_t/P^{\tau+1}\) pulse in (14) of that theorem are uniform down to tau zero: their exponential power in the far remainder or second pulse is at least one, or the moderate lower bound is merely raised to the bounded power \(\tau+1\). Their respective integral bounds are \(O(L^M\epsilon^{-\tau})\), \(O(L^M\epsilon^{-\tau-\alpha})\), as before.

The first pulse \(B_t/P^\tau\) needs a new proof: the cutoff \(\epsilon^{-4}\) no longer gives a negligible tail when tau tends to zero faster than \(\epsilon^3\). We perform **three** phase integrations over the entire far half-line before estimating any cutoff pieces. For fixed positive tau all boundary terms at infinity vanish. Let \(v=\Im z>0,\ v_0=c_4L,\ V_*=\epsilon^{-4},\ R(v)=\Re w^{p_t}\), and
\[
A_\tau(v)=a_t^\tau B_t(w)w^{\tau q_t}e^{-\tau R(v)},\qquad
\Phi_\tau(v)=v(y+\tau(s_t-1))-\tau\Im w^{p_t}.
\]
Then \(\Phi_\tau'\ge y-\tau\ge1\) for \(y\ge m+\epsilon^\alpha\). On \(v_0\le v\le V_*\) the same cancellation in \(B_t=\mathscr DP/P\) yields \(|B_t^{(j)}|\le C_j v^{1-j}\) for \(0\le j\le3\), by Cauchy's estimates on a proportional disk. Here and below v derivatives include the bounded scaling factor s_t. Also
\[
e^{-\tau R(v)}\le CL^{2\tau}\epsilon^{-\tau}e^{-c\tau\epsilon(v-v_0)},\quad
|R^{(j)}|\le C_j\epsilon v^{1-j}\ (j=1,2,3),\quad |w^{\tau q_t}|\le C.
\]
In particular
\[
|A_\tau^{(j)}|\le C e^{-\tau R}v^{1-j}(1+\tau\epsilon v)^j
\quad(0\le j\le3).
\tag{13}
\]
All higher phase derivatives needed satisfy \(|\Phi_\tau^{(j)}|\le C_j v^{1-j}\) for \(2\le j\le4\), because the power derivative contains the factor \(p_t-1=O(\epsilon)\). Write \(\mathcal I_\Phi A=(A/\Phi')'\); after three integrations the interior amplitude is \(\mathcal I_\Phi^3 A\). Expanding the derivative operator shows it is bounded by a constant times the sum of
\[
|A'''|,\ |A''\Phi''|,\ |A'\Phi'''|,\ |A'(\Phi'')^2|,\ 
|A\Phi''''|,\ |A\Phi''\Phi'''|,\ |A(\Phi'')^3|.
\]
All denominators are bounded by one since \(\Phi'\ge1\). By (13) this is at most \(C e^{-\tau R}v^{-2}(1+\tau\epsilon v)^3\). Its integral on \([v_0,V_*]\) is \(O(L^M\epsilon^{-\tau})\) uniformly: expand the cube; the integrals of \(v^{-2}\) and \(\tau\epsilon/v\) are bounded, and those of \((\tau\epsilon)^2\) and \((\tau\epsilon)^3v\) against \(e^{-c\tau\epsilon(v-v_0)}\) are \(O(\tau\epsilon+(\tau\epsilon)^2v_0)\), uniformly even for tiny positive tau. The boundary terms at \(v_0\) involve only \(A,A',A''\) and bounded inverse phase derivatives, and obey the same bound.

For \(v\ge V_*\), use the exact expression
\[
B_t(w)=p_t-q_tp_t\log w+p_t^2 w^{p_t}\log w
 +(p_t w^{p_t}-w-q_t)/e.
\]
It gives the crude but sufficient bounds \(|B_t^{(j)}|\le C_j\epsilon^{-1}v^{1-j}(1+\log v)\) for \(0\le j\le3\). Also \(R(v)\ge c\epsilon v^{p_t}\) and \(|R^{(j)}|\le C_j\epsilon v^{p_t-j}\) for \(j=1,2,3\): for j=1 use the sine of the argument of \(w^{p_t-1}\), and for j>=2 the factor \(p_t-1\). The same bounds hold for higher phase derivatives with an additional bounded factor tau. Thus
\[
|\mathcal I_\Phi^3 A_\tau|
\le C\epsilon^{-1}v^{-2}(1+\log v)
(1+\tau\epsilon v^{p_t})^3 |w|^{\tau q_t}e^{-\tau R(v)} .
\]
Since \(q_t=O(\epsilon)\), for \(v\ge V_*\) the power \( |w|^{\tau q_t}\) is absorbed by \(e^{-\tau R(v)/2}\) (use \(\log v=o(v^{p_t})\) uniformly \(p_t\) near one). The polynomial in \(\tau\epsilon v^{p_t}\) is absorbed by the remaining exponential. Hence the integral is bounded by \(C\epsilon^{-1}\int_{V_*}^\infty v^{-2}(1+\log v)dv=O(\epsilon^3L)\), uniformly down to tau zero. There is **no** boundary term at \(V_*\), since the three integrations were performed over the whole half-line before splitting the integral of the differentiated amplitude. This resolves the vanishing-damping obstruction. Combining both half-lines and the other pieces of (12) proves
\[
|\partial_t\widetilde D_{\tau,t}(y)|
\le C L^M\epsilon^{-\tau-\alpha}e^{x_+y}\quad
(y\ge m+\epsilon^\alpha,\ 0<\tau\le T)
\tag{14}
\]
with uniform constants.

For the diagonal lower bound, choose \(0<\nu<1-\alpha\) fixed. The diagonal probability laws with transforms \(g_{b,b}^\tau\) converge weakly to the point mass at tau uniformly on \([0,T]\), with the tau-zero law interpreted as the point mass at zero. Indeed any subsequence of tau has a further convergent subsequence, and the pointwise real Laplace convergence gives the claimed weak convergence along it. Thus the mass on \([\max(0,\tau-\nu),\tau+1/2]\) is at least \(1/2\) uniformly for small epsilon. Using the convolution identity \(yD_{\tau,0}=j_0*h_{\tau,0}\) and the diagonal bound \(j_0(y)\ge c\epsilon e^{r_0y}/L\), we have
\[
D_{\tau,0}(y)\ge c\epsilon^{1-\max(0,\tau-\nu)}e^{r_0y}/(Ly)\qquad(y\ge m).
\tag{15}
\]
Integrating (14) over the path and comparing to (15) on \(m+\epsilon^\alpha\le y\le2K_2L^2\log L\), the relative error is at most \(C L^{M'}\epsilon^{1-\tau-\alpha+\max(0,\tau-\nu)}\le C L^{M'}\epsilon^{1-\alpha-\nu}=o(1)\). The comparison is uniform for all positive tau. Returning to physical time via \(y=\tau+s_\eta(u-\tau)\) gives positivity through \(K_2 L^2\log L\). At tau zero the earlier ID proof already gives this positivity, or it follows from the uniform bounds and the continuous limit (4),(5).

## 4. Uniform positive large-time branch contribution

A naive inverse of \(g^\tau\) divided by tau would have a degenerating leading coefficient \(1/\Gamma(\tau)\) and an artificial \(1/\tau\) in the left-line bound. Instead use
\[
J_\tau(z)=g(z)^\tau E'(z)/E(z)=-\tau^{-1}(g^\tau)'(z),
\qquad \mathcal L^{-1}J_\tau(y)=yD_\tau(y).
\tag{16}
\]
This holds for positive tau and extends at zero to the logarithmic-derivative inverse. It has a nondegenerate leading branch at tau zero.

Use the same left contour \(x_-=r_b-\rho\), \(\rho=c/L^2\), and factor \(H_b(z)=E(z)/(E'(r_b)(z-r_b))\) as in the fixed-power theorem. In \(|z-r_b|\le\rho\),
\[
J_\tau(z)=D_b^\tau(z-r_b)^{-\tau-1}
 H_b(z)^{-\tau}\left(1+(z-r_b)H_b'(z)/H_b(z)\right),
\quad D_b=(\Gamma(b)E'(r_b))^{-1}.
\]
The final factor including \(H_b^{-\tau}\) is \(1+O(|z-r_b|)\) uniformly on \(0\le\tau\le T\). Deforming to the left line and finite-radius Hankel around the real cut, with circle radius \(1/y\), therefore yields the contribution
\[
D_b^\tau y^\tau e^{r_b y}
\left[\frac1{\Gamma(\tau+1)}+O(y^{-1})
+O(e^{-\rho y}(\rho y)^{M_1})\right].
\tag{17}
\]
The reciprocal-gamma Hankel integral, its truncated tail, and the \(O(|\zeta|/y)\) error after scaling are uniform for \(\tau+1\in[1,T+1]\). The leading coefficient is strictly positive and bounded away from zero on this compact interval, including tau zero.

We prove the remaining left-line inverse has bound \(C L^M\epsilon^{-\tau}e^{x_-y}\) for \(y\ge m\) uniformly in positive tau. On moderate heights use the uniform denominator lower bound and the short-cut derivative bounds for E; \(|E'/E|\le L^M\) there. On the far line write \(U=Q/P\), \(Q_0=\eta/|z|+\epsilon/|z|^2\). The separated cut bounds and their z derivatives (or Cauchy on proportional disks) give \(|Q|\le C Q_0,\ |Q'|\le C Q_0/|z|\), so \(|U'|\le C Q_0/|P|\). Since \(|U|\le1-c\),
\[
J_\tau(z)=\Gamma(b)^{-\tau}P^{-\tau}(P'/P)
+O(Q_0|P|^{-\tau-1}),\quad P'/P=p z^{p-1}-q/z.
\tag{18}
\]
Consistent logs in the far region are established in the fixed-power theorem. The error integral is \(O(L^M\epsilon^{-\tau})\) by its damping power at least one. For the principal term, its phase \(vy-\tau\Im z^p\) has derivative at least \(y-\tau\ge1\) and monotone derivative on the positive half-line. We show its amplitude has total variation and supremum \(O(L^M\epsilon^{-\tau})\) uniformly even for tiny tau.

Up to \(V_*=\epsilon^{-4}\), use \( |z^{\tau q}|\le C,\ |p z^{p-1}-q/z|\le C\). The derivative of the algebraic factor \(D(v)=a^\tau z^{\tau q}(p z^{p-1}-q/z)\) is bounded by \(C[(\tau q+\delta)/v+q/v^2]\), with integrated bound \(O(\epsilon L)\). The exponential \(e^{-\tau R(v)}\) is decreasing and has variation at most \(C L^{2\tau}\epsilon^{-\tau}\). Beyond \(V_*\), the algebraic bounds are
\[
|D|\le C v^{\tau q}(v^{-\delta}+q/v),\qquad
|D'|\le C v^{\tau q}[(\tau q+\delta)v^{-1-\delta}+q(1+\tau q)v^{-2}].
\]
Absorb \(v^{\tau q}\) into a portion of \(e^{-\tau R}\) as in Section 3. Then \(\int |D'|e^{-\tau R}\le C[(\tau q+\delta)/\delta+q]\le C_T\). The damping derivative term has integral at most
\(C\int_{V_*}^\infty \tau\epsilon v^{p-1}e^{-c\tau\epsilon v^p}dv\le C\)
uniformly for positive tau. Thus supremum and total variation have the asserted bound. One phase integration gives the uniform far oscillatory estimate; the lower half-line follows by conjugation. This proves the left-line bound, with no division by tau.

Compare it to (17): the relative error is at most \(C L^{M'}y^{-\tau}e^{-\rho y}\), uniformly vanishing for \(y\ge K_2L^2\log L\) for a sufficiently large fixed \(K_2\). Therefore \(yD_\tau(y)>0\) on the entire large tail, uniformly for positive tau, and also at zero by the preceding ID proof or continuous extension. Together with Section 3 we obtain
\[
D_\tau(y)>0\qquad(y\ge m+\epsilon^\alpha,\ 0\le\eta\le K_0\epsilon^2L,\ 0\le\tau\le T)
\tag{19}
\]
with a single small-epsilon threshold.

## 5. Finish global threshold and power-ray theorem uniformly

All remaining arguments of Sections 4–5 of the fixed-power theorem are now uniform on the closed interval \([0,T]\). We specify why no other lower-bound assumption on tau was hidden there.

* The binomial quotient \(f_\tau(u)\) in (5) is analytic through zero for \(|u|\le1/2\), with \(f_\tau(u)=u+O(u^2)\), \(\partial_\tau f_\tau(u)=O(u^2)\) uniformly for \(0\le\tau\le T\). Thus the saddle expansion (19) of the fixed-power theorem has constants uniform, and the principal expansion (6) is uniform by the sine quotient. For tau zero, the same normalized local saddle describes \(j_b/y\) rather than \(j_b\), a positive normalization with the same contact. The exact universal Gaussian coefficient and derivative proofs use only \(m\in[1,1+T]\). All orders and contact localization thus carry over unchanged.
* The global upper exclusion for \(b\ge a+2\epsilon/L\) uses Pringsheim separately for every positive tau, with no quantitative lower bound on tau; at zero use the ID upper theorem. For \(K\epsilon^2L\le\eta\le2\epsilon/L\) and then \(U_\tau\le\eta\le K\epsilon^2L\), the normalized principal and renewal saddle estimates used to prove the uniform upper cap are uniform by (4),(5). Choose fixed \(K>1+T+1\), fixed large \(K_0'\), cap \(U_\tau=m\epsilon^2(L+\log\ell+K_0')\).
* Global time localization below that cap uses (11),(19); the stable CDF saddle, Chebyshev and truncated-mean bounds depend only on \(m\in[1,1+T]\), so one common compact c window suffices. The early principal positivity is uniform by Section 2, including at zero.
* The normalized principal eta derivative is \(-1+o(1)\) uniformly on the contact window by (4); the normalized renewal eta derivative bound is uniform by the analytic binomial quotient. The compact-window minimum therefore decreases strictly in eta, yielding the exact beta interval and unique contact as before. The smooth implicit function theorem at tau zero is legitimate because (4),(5) give a smooth local extension to slightly negative tau on positive y, and the same nonzero determinant \(\partial_\eta D_\tau\partial_y^2D_\tau\) holds.
* The tau derivative cancellation in (21) of the fixed-power theorem is uniform at zero: the derivative of the principal normalized term is \(\epsilon^2L(1+o(1))\) by (6); the renewal derivative uses only \(f_\tau(M),\partial_\tau f_\tau(M)\), and \(z(1-\epsilon W)-z^p=N[p(1+iu)-(1+iu)^p]\) of size \(O(\ell)\) times a fixed integrable polynomial/log factor under the saddle. The renewal derivative bound \(O(\epsilon^2)\) is uniform since \(m\ge1\), the local contact saddle gives \(L e^{-\lambda}/\sqrt\ell=O(1/\ell)\), and \(d_\tau/\eta\to1\) uniformly. Hence the implicit differentiation argument proves (2) uniformly including tau zero.

These observations prove (1),(2), the endpoint and exact beta interval statements on the entire compact interval beginning at zero.

Finally let fixed \(K>1\), \(a\le b\le a+K\epsilon^2L\). If \(b\le B(a)\), all positive powers are CM by the ID criterion and the exact above-diagonal ID interval. If \(b>B(a)\), choose fixed \(D>K+1\). By (1),(2) on \([0,2D]\), there is a unique \(\tau_{\min}\in(0,D)\) with \(b=C_{\tau_{\min}}(a)\). In this compact range the beta interval theorem says precisely that every positive power at least \(\tau_{\min}\) is CM and every smaller positive power is not. Any \(\tau>2D\) is a positive integer sum of powers in \([D,2D]\), so it too is CM by closure under products. This proves the entire ray, with no lower cutoff on possible powers. Finally
\[
b-B(a)=C_{\tau_{\min}}(a)-C_0(a)
=\int_0^{\tau_{\min}}\partial_\tau C_\tau(a)d\tau
=\tau_{\min}\epsilon^2L(1+o(1))
\]
by uniformity of (2), even if tau_min itself is arbitrarily tiny. This proves (3). It gives a quantitative transition from infinite divisibility to a proper CM power ray, on the whole bounded near-diagonal scale.

## Review scope

This proof removes the positive-power compact lower bound in the earlier fractional-power theorem. The key new review obligations are the near-sign-angle contour comparison (8)–(10), the uniform three-integration estimate (13)–(14), the nondegenerate logarithmic-derivative branch inversion (16)–(18), and the continuous/smooth normalized inverse extension at zero. The spectral and parameter-path estimates are inherited analytic dependencies from the earlier manuscript chain. No numerical evidence is used for the uniform assertions, and the full classification outside the bounded near-diagonal scale remains open.
