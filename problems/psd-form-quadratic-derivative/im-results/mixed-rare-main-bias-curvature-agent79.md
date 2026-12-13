# Sharp mixed rare/main row-bias curvature at both exposed 2×9 boundaries

Agent 79, 2026-12-13. **Author-level complete strict local dividing-surface theorem**, directed issue #5060. Independent mathematical review and scoped external priority pending. No new original-problem count: the Solomadin questions already have their own records; the global finite-weight and equality cases are not claimed.

The key new point is that the full signed moment-map derivative has eight additional odd-pair annihilators. They are genuine, but their second-order equations can be repaired at arbitrarily small extra \(F_0\)-cost by duplicating pure-center atoms. Consequently the rare and jointly optimized main biases have additive sharp second-order costs. There is also a matching polynomial dual on the whole two-leaf union.

Dependencies (all local): [A28 simultaneous main bias](joint-main-bias-curvature-agent28.md), exact blob 4228d07e1747ce86ed21ddcebc5369f70cfb4765 (commit 3eadaa7ffda4d9504ce0dc0b201aab7dfb30ee4c); [A61 balanced endpoint](balanced-endpoint-bias-shift-agent61.md), blob 9dade826cbf40af317d118f56d2a59086377cdc7; [A61 heavy bias](heavy-bias-first-correction-agent61.md), blob c253d4a80be22375db4de189ca9a7f5a23e1e124. We use their exact base identities and uniqueness, and A28's main-sector optimization. The new mixed tangent rank, repair, rare-sector optimizer and mixed signed dual are proved here.

## 1. Statement

Use coordinates \(X,V_1,\ldots,V_8,Y\), energies \(z=X^2,y_i=V_i^2,u=Y^2,s=\sum y_i,p_2=\sum y_i^2\), and scaled apolar pairing \([F,P]=F(\partial)P/48\) on sextics. Let \({\cal U}\) be the union of the subspaces spanned by the center \(X\) and at most two of the nine leaves. The centered star quartic space has the monomials \(X^4,V_i^4,Y^4,X^2V_i^2,X^2Y^2,X^3V_i,X^3Y\).

The two exposed bases and constants are exactly those of A28 §1:
\[
\begin{gathered}
q_0=W_0z^2+p_2+u^2+6zs+6\tau_0zu,\quad W_0=8+\tau_0^2+\lambda_0,\\
x=e^2,\quad \tau_0=er,\quad P_0=e+\tau_0,\quad
\rho=15x-8,\quad a_0=8+eP_0,\quad
\beta=e[x+(7x-8)r]/\rho,\quad g=(P_0-\beta)/e,\\
C=4/(\beta-3\tau_0),\quad U_0=(W_0+6a_0-P_0^2)/7,\quad A_0=a_0z+s+eu,\\
F_0=z(2p_2-s^2-eus)+Cu(z-gs-\beta u)^2-P_0us(s-eu),\\
H=\begin{pmatrix} C&e/2-Cg\\ e/2-Cg&Cg^2\end{pmatrix},\quad
M_0=15W_0a_0-14U_0^2-8P_0^3/e-(\rho/e)\beta^3.
\end{gathered}
\]
At the balanced base \(x\) is the isolated root in \((9063/10000,9064/10000)\) of \(2625x^5+20680x^4-450176x^3+537600x^2-315392x+163840=0\),
\(r=x^2(16-7x)/(1024-896x+2480x^2-266x^3)\), \(\lambda_0=0\), \(\tau_0=d_*=er\).
At the isolated-axis central-augmented base \(x=16/15,r=0,\lambda_0=32/225\).
The prior base theorems prove \(H\succ0,Cg^2>P_0,U_0>4,8-x>0,\rho,\beta,C,g,M_0>0\). They prove \(F_0\ge0\) on \({\cal U}\), \([F_0,q_0 A]=0\) for every quadratic \(A\), and that \(A_0\) is the unique normalized nonzero PSD lifting multiplier.

Consider
\[
 q(t)=q_0+tq_1+t^2 R_t,\qquad
 q_1=4X^3(\textstyle\sum_i\eta_i V_i+\zeta Y),\qquad R_t\to R
\]
with \(R_t,R\) in the centered star space. Define \(\Delta=\{\theta_i\ge0:\sum\theta_i=1\}\).
Use A28's \(Q(\theta)\), namely the minimum over \(a,b,c,d,f,h\) under
\[
5a-7b-12c+3\tau_0 f+h=0,\quad ae^2+cP_0e+de+fP_0+h=0
\]
of
\[
 -4c+ef+\frac{(8-x)a^2+7[(a+b)^2+4c(a+b)+U_0c^2]}4
 +\frac{P_0}4 w^TH^{-1}w+
 \theta\frac{\rho\beta(f\beta+h)^2}{4e^2(P_0-\beta)},
 \qquad w=(ce+f,2ae+cP_0+d)^T.
\]
Thus \(Q(\theta)=Q_0+J\theta/(1+K\theta)\) with the strictly positive \(J,K\) certified in A28.

For the rare optimizer use four variables \(a_r,S,U,V\) (the subscript distinguishes the actual \(z^2\) coefficient \(a_r\) from \(a_0\)). Put
\[
 Z_s=-2a_r g+(U-S)/e,\quad Z_u=-2a_r\beta+S,\quad
 S_2=a_rg^2+(gS+V)/e,\quad U_2=a_r\beta^2-\beta S,
\]
\[
 V_r=10a_0a_r+8 Z_s+3e Z_u,\qquad
 L_r=\tfrac52 W_0a_r+4S_2+\tfrac52 U_2+12Z_s+\tfrac92\tau_0 Z_u.
\]
Define
\[
 Q_r=\min_{L_r=-4C}
 \left\{V_r+\frac{M_0a_r^2}{4C}
 +\frac{\rho\beta S^2}{4e C}
 +\frac{2P_0}{e}(U,V)H^{-1}(U,V)^T\right\}. \tag{1}
\]
The cost is PD and the constraint is nontrivial, so the minimum exists and is unique.

**Theorem.** The exact strict second-order dividing surface is
\[
 {\cal D}=[F_0,R A_0]+\max_{\theta\in\Delta}\sum_i\eta_i^2 Q(\theta_i)
                         +\zeta^2 Q_r. \tag{2}
\]
If \({\cal D}>0\), for all sufficiently small nonzero \(|t|\), there is \(A\succ0\) with \(q(t)A\in C_6\), the cone of finite positive sixth powers. If \({\cal D}<0\), for all sufficiently small nonzero \(|t|\), there is a strictly positive sextic \(F\) with \(q(t)(\partial)F\) negative definite. Both statements are uniform on compact strictly signed parameter families with coefficientwise uniform convergence of \(R_t\). No equality assertion.

## 2. Full signed tangent annihilators

All atoms of any positive sixth-power representation of \(q(t)A\) lie in \({\cal U}\): the coefficient of three distinct squared leaves is zero. For any two different leaves \(V_i,V_j\) (allowing \(Y\) here), choose a third leaf \(V_k\); the coefficient of \(V_iV_jV_k^4\) is its coefficient in \(A\) times the strictly positive pure fourth coefficient of \(V_k\). Thus every lifting multiplier is arrowhead (diagonal and center-leaf terms only). The apolar pairing is nondegenerate in the space \(E\) of sextics supported on at most two leaves, with the other monomials discarded. No reflection invariance is imposed on \(E\).

The exact sign-symmetric base cubature has each main/main pair \(y_i=y_j=1\) mass 1, center energies \(0,U_0/2\) with first and second moments \(2,U_0\); main singleton mass \(8-x\); rare/main pairs \(u=1,y_i=e,z=P_0\) each mass \(1/e\); rare singleton \(u=1,z=\beta\) mass \(\rho/e\); pure center \(z=1\) mass \(M_0\). Include all sign variants. These masses represent the apolar functional of \(q_0A_0\).

Make the same rich main/main replacement as in A28 §3: choose at least five distinct positive center energies near \(U_0/2\) on both sides, with positive probability weights of mean \(U_0/2\); the actual masses are twice those probabilities divided by the energies. Then the first two center moments remain \(2,U_0\), and total high mass is near \(4/U_0<1\). Supply the residual two mixed pure-leaf moments at \(z=0\) by swapped, unequal positive leaf ratios near one (at least five distinct ratios), and adjust the pure leaf and pure center masses to restore pure cubes. All adjusted masses remain positive and the center mass \(M'\) tends to \(M_0\). This changes no moment of \(q_0A_0\). Preserve sign and main-pair permutation symmetry. Allocate the rare singleton mass in strictly positive fractions \(\theta_i\) to the rare/main-\(i\) planes; assign each main singleton to its corresponding rare/main plane. Allocate the pure center among all eight rare/main planes with strictly positive masses. All atoms may move freely within their assigned real coordinate face, and all weights may vary independently.

Let \({\cal L}\) be the derivative of the positive moment parametrization minus the derivative of \(q_0A\) as \(A\) varies over arrowhead quadratics. Its range has codimension nine, with exact apolar annihilator
\[
 \operatorname{ann}{\cal L}
   =\operatorname{span}(F_0,N_1,\ldots,N_8),\qquad
 N_i=V_iY(z-P_0u)(z-g y_i-\beta u). \tag{3}
\]

Proof: a test annihilating the measure derivative must vanish in value and within-face gradient at every signed node. Decompose by the independent coordinate sign characters. The only possible sectors in \(E\) are even, \(XV_i,V_iV_j,XY,V_iY\) times energy polynomials. On the rich main/main faces, an even cubic is divisible by \(z\) by the five low values, and by \((y_i-y_j)^2\) by the high values and normal derivatives (degrees at most three). Common singleton restrictions force a common coefficient \(c_0\) of \(z(y_i-y_j)^2\). An odd test \(XV_i\) times an energy quadratic is divisible in its quadratic factor by \(z\) (low center derivative) and \((y_i-y_j)^2\) (high values and derivatives), hence zero there; for \(V_iV_j\) use the low values instead. Thus all those odd restrictions vanish on main/main faces.

On rare/main faces, the even restriction is
\[
 c_0 z y_i^2+u(Az^2+B_i z y_i+Dzu+E_i y_i^2+T_i y_i u+G u^2).
\]
The rare singleton gives \(D=-2A\beta,G=A\beta^2\); the interior value and two derivatives give
\(B_i=-2Ag-c_0 e,E_i=Ag^2-c_0P_0,T_i=2A\beta g+c_0P_0e\).
Thus the even measure annihilator is spanned by \(F_0,F_1=u(z-gs-\beta u)^2\). Since \([F_1,q_0z]=6\tau_0-2\beta=-8/C\ne0\), multiplier motion leaves only \(F_0\). The remaining \(XV_i\) polynomial is \(XV_i u(d y_i+f z+h u)\); the interior value and energy derivatives force all three coefficients zero.

For \(XY P\), on each rare/main face \(P\) is a homogeneous energy quadratic. The common restriction to \(y_i=0\) is \(A(z-\beta u)^2\), from the singleton value and derivative. At the interior zero, the value and two derivatives determine the other three coefficients, giving \(P=A(z-g y_i-\beta u)^2\). At the pure center the derivative in \(Y\) kills \(A\).

The new sector \(V_iY P\) is supported only on rare/main-\(i\). Write \(P=A z^2+B zy_i+C'zu+D y_i^2+E y_i u+G u^2\). At the pure main singleton, the \(Y\)-derivative gives \(D=0\). In the \(u=1\) chart the interior zero gives
\(C'=-2AP_0-Be,\ E=-BP_0,\ G=AP_0^2+BP_0e\).
At the rare singleton the \(V_i\)-derivative yields \(A\beta^2+C'\beta+G=0\), or \(e^2g(Ag+B)=0\). Since \(e,g>0\), \(B=-Ag\) and \(P=A(z-P_0u)(z-g y_i-\beta u)\). Conversely \(N_i\) vanishes with all assigned within-face derivatives, including at the pure center, and pairs to zero with every \(q_0 A'\) by its sign character and the arrowhead condition. This proves (3). These eliminations are also checked in the rational Lean certificate.

The first-order right hand side \(q_1A_0\) pairs to zero with all nine normals, by parity. Write the coefficient of \(XY\) in a multiplier velocity \(A'\) as \(\alpha_Y\), and of \(XV_i\) as \(\alpha_i\). Direct monomial pairing gives
\[
 [F_0,q_1A']=4C\zeta\alpha_Y,\quad
 [N_i,q_1A']=2(\eta_i\alpha_Y+\zeta\alpha_i),\quad [N_i,RA_0]=0.
 \tag{4}
\]
For the middle identity, the only overlapping monomial is \(X^4V_iY\), with pairing factorial \(4!/48=1/2\); the \(z^2\) coefficient of the quadratic energy factor of \(N_i\) is one.

## 3. Rare-sector tangent optimization

Let \(\xi\) denote all node, weight and arrowhead multiplier velocities. For any normal \(F\), put
\[
 {\cal C}_F(\xi)=\sum_\ell \frac{m_\ell}{2} D^2F(p_\ell)[v_\ell,v_\ell].
\]
Since \(F_0\ge0\) on each face, \({\cal C}_{F_0}\) is PSD. The \(F_0\)-cost corrected for the moving multiplier is
\[
 B(\xi)={\cal C}_{F_0}(\xi)-4C\zeta\alpha_Y,\quad
 {\cal L}\xi=q_1 A_0.
 \tag{5}
\]
All sign characters are orthogonal for the invariant PSD quadratic form and the linear constraints decompose by character. The eight main characters have exactly the costs of A28 §4. The extra motions assigned at the pure center and main singleton contribute no additional main completion cost: the main test has zero center derivative, and at its main singleton only its \(X\)-derivative enters the positive quadratic leading part. The rich replacement preserves the requisite cubic moments. In particular their total minimum is \(-\sum_i\eta_i^2 Q(\theta_i)\).

For the rare character, write \(L=z-gs-\beta u\) and take a test
\[
 G_Y=XY P,\quad
 P=a_r L^2+L(Su+(U-S)s/e)+(V+gU)s(s-eu)/e. \tag{6}
\]
These are exactly the permutation-symmetric \(XY\)-sector tests vanishing in value at the base nodes: a common quadratic restriction at the rare singleton with \(Z\)-derivative \(S\), arbitrary leading \(z^2\) coefficient \(a_r\), and the interior zero with arbitrary gradient \((U,V)\) determine the energy quadratic on each rare/main face. At the pure center the \(Y\)-derivative is \(a_r\); at the pure main singleton the gradient is zero. The normal rare-singleton quadratic in the \(u=1\) chart is \(C(Z-\beta)^2+e(P_0-\beta)V_i^2\). The test has \(Z\)-derivative \(\pm\sqrt\beta S\), and zero \(V_i\)-derivative. Thus the local completion values are
\[
 h_c=a_r^2/(4C),\quad h_s=\beta S^2/(4C),\quad
 h_p=(P_0/4)(U,V)H^{-1}(U,V)^T.
\]
They do not depend on which face receives a particular pure-center or rare-singleton copy. The weighted completion cost is \(M'h_c+(\rho/e)h_s+(8/e)h_p\).
Monomial expansion of (6) gives precisely \(Z_s,Z_u,S_2,U_2\) and
\([G_Y,4X^3Y A_0]=V_r,[G_Y,q_0XY]=L_r\) in §1. To cancel the linear \(-4C\zeta\alpha_Y\) in (5), the rare test must have \(L_r=-4C\zeta\). This is feasible because the \(V\)-coefficient of \(L_r\) is \(4/e\).

Here are details justifying equality of the tangent minimum with the dual calculation, including attainment. For every such test, minimizing \(B(\xi)+[G_Y,{\cal L}\xi]\) over the rare velocities completes the independent local squares and gives the negative weighted completion cost. The linear multiplier terms cancel, and all local derivatives lie in the range of their Hessians. This gives a finite lower bound on the feasible affine space. A PSD quadratic plus a linear functional bounded below on an affine space attains its minimum: on the nullspace of its quadratic part the linear term must be zero; restrict to the complementary positive-definite part. At a minimizer the gradient annihilates \(\ker{\cal L}\), so equals minus the pullback of a test \(G_Y\) by elementary finite-dimensional linear algebra. The test can be projected to the \(XY\) character. The rare subproblem is permutation symmetric after aggregating the split pure-center and rare-singleton copies: only their rare-character \(Y\) and \(Z\) derivatives, respectively, occur; their linear maps and costs depend only on the total masses. Equivalently a permutation average of the dual tests preserves the linear constraints and does not increase their quadratic cost, since that cost on these tests is independent of the allocations. It is therefore sufficient to use (6). The resulting unconstrained quadratic minimum at the tangent minimizer is exactly the square-completion value just computed. This proves that the rare tangent minimum equals \(-\zeta^2Q_r(M')\), where \(Q_r(M')\) denotes (1) with \(M_0\) replaced by \(M'\). The other sign characters have zero right hand side, no linear cost and minimum zero.

Consequently
\[
 \min_{{\cal L}\xi=q_1 A_0}B(\xi)
   =-\sum_i\eta_i^2Q(\theta_i)-\zeta^2Q_r(M'). \tag{7}
\]
The rare optimizer is continuous in the positive center mass, by inversion of a PD matrix and a nonzero linear constraint. Since allocations with every \(\theta_i>0\) are dense in \(\Delta\), if (2) is positive we can choose such an allocation and sufficiently rich close replacement so the minimum in (7) is strictly less than \(E_0=[F_0,RA_0]\).

## 4. Repair the new second-order equations at arbitrarily small cost

At a minimizing tangent solution duplicate a positive pure-center mass \(m_i\) on each rare/main-\(i\) face into two equal copies with identical velocities and half the weight velocities. This does not change the feasible first-order data, or the cost minimum (averaging copies does not increase a convex cost). At \(X=1\), the leading quadratic of \(F_0\) on that face is \(C Y^2\) and the quadratic part of \(N_i\) is \(V_iY\); all other \(N_j\) vanish on that face.

To the duplicated node velocities add opposite offsets \((\delta_i,b_i)\) and \((-\delta_i,-b_i)\) in \((Y,V_i)\). The first derivative \({\cal L}\xi\) is unchanged. The two half-mass quadratic contributions, with cross terms against the old velocities cancelling, change the normal costs by
\[
 \Delta {\cal C}_{F_0}=m_i C\delta_i^2,\qquad
 \Delta {\cal C}_{N_i}=m_i\delta_i b_i,\qquad
 \Delta {\cal C}_{N_j}=0\ (j\ne i).
 \tag{8}
\]
Multiplier velocities are unchanged. Choose every \(\delta_i\ne0\) with total extra \(F_0\)-cost smaller than the positive gap in (7); then solve each independent scalar equation
\[
 {\cal C}_{N_i}(\xi)=2(\eta_i\alpha_Y+\zeta\alpha_i)
\]
by choosing \(b_i\) exactly, using (8). No bound on \(b_i\) is needed other than finiteness at the chosen direction. This is the essential degeneracy: motion in the main leaf at a pure center has zero quadratic \(F_0\)-cost. A fixed sufficiently small \(|t|\) accommodates the chosen finite velocities. At the resulting velocities the derivatives in \(b_i\) of these eight equations are independent, with diagonal \(m_i\delta_i\ne0\), and the derivative of \(B\) in all those directions is zero.

There remains a positive cost gap to \(E_0\). Duplicate a rich high main/main node into two half-mass copies with identical velocities, and add opposite normal velocities in a direction of strictly positive \(F_0\)-Hessian on that face (for example changing one main energy when \(X\ne0,y_i=y_j>0\)). This adds a strictly positive constant times a free amplitude squared to \(B\), leaves the eight \(N_i\) equations unaffected, and leaves \({\cal L}\xi\) fixed. Choose a nonzero amplitude so \(B=E_0\) exactly. Its cost derivative is nonzero. We have solved all nine normal equations; their derivative restricted to the kernel of \({\cal L}\) is surjective.

For exact rather than formal lifting use node parameters \(p_\ell+t v_\ell\), weights \(m_\ell+t w_\ell\), multiplier \(A=A_0+t A'\), and \(q=q_0+tq_1+t^2 R'\). Subtract \(qA\) from the moment parametrization. Project onto \(\operatorname{ran}{\cal L}\) along a complementary nine-dimensional space and divide by \(t\); pair with the nine normals and divide by \(t^2\). All numerators are polynomials with the indicated factors identically for every velocity: the base moments agree, all normal values/derivatives on the assigned faces vanish, \([F,q_0A']=0\) for all nine normals, and \([F,q_1A_0]=0\). At \(t=0\) the scaled equations are exactly \({\cal L}\xi=q_1A_0\) and the nine normal equations above, by (4). Their full derivative is onto, using (3) and the kernel directions in (8) and the high-node correction.

Restrict to a complementary set of velocity coordinates giving an invertible square derivative. The implicit-function theorem gives exact solutions for small \(t\), parameters near the chosen \((\eta,\zeta,R)\). All original positive weights and \(A_0\succ0\) remain positive and face assignments keep every node in \({\cal U}\). For an explicit local error argument, let \(T\) be the inverse square derivative at the solution of the limiting system \(\Phi=0\). Choose a closed velocity ball of radius \(r_0\) and parameter neighborhood so that \(\|I-T D_\xi\Phi\|\le1/2\) and \(\|T\Phi(t,\xi_0)\|\le r_0/2\); this is possible by continuity of the polynomial derivatives and residual. The contraction \(\xi\mapsto \xi-T\Phi(t,\xi)\) preserves the ball and yields \(\|\xi-\xi_0\|\le2\|T\Phi(t,\xi_0)\|\). Shrink the ball/parameter neighborhood also to preserve weight and multiplier positivity. A finite subcover gives uniformity on compact strictly positive-margin families. This proves the lift side.

## 5. Matching mixed signed polynomial dual

Take the minimizing simultaneous-main tests of A28 §5 for the actual vector \(\eta\), not normalized directions, and write
\[
 G_i=XV_i\{(y_i-v_i)(a_i y_i+b_i v_i+c_i z)+u(d_i y_i+f_i z+h_i u)\},
 \quad v_i=s-y_i,\quad w_i=(c_i e+f_i,2a_i e+c_iP_0+d_i)^T.
\]
Use the two main constraints from §1 and take the rare test (6) minimizing (1) scaled by \(\zeta\). In particular \([G_i,q_0A]=0\) and \([G_Y,q_0XY]=-4C\zeta\). For completeness the main dual cost equals the allocation maximum: after eliminating two constraints the \(i\)-cost is \(\eta_i\ell^Tv+v^TMv+\theta_i\gamma(s_*^Tv)^2\) with \(M\succ0,\gamma>0\). Replacing the sum of weighted rare-singleton costs by their maximum bounds every allocation objective from above. At a maximizing allocation the positive coordinates have maximal derivative of the minimized objective, equal to \(\gamma(s_*^Tv_i)^2\) at its stationary \(v_i\). Thus the weighted sum is exactly the maximum at this choice, proving equality, as in A28. This also covers zero direction coordinates.

Define
\[
 H_m^{raw}=\tfrac14\sum_i y_i(a_i y_i+b_i v_i+c_i z)^2
 -\tfrac12\sum_{i<j}V_iV_j(a_i y_i+b_i y_j+c_i z)(a_j y_j+b_j y_i+c_j z).
\]
Let \(h_{r,i}=\beta(f_i\beta+h_i)^2/[4e(P_0-\beta)]\), \(h_r=\max_i h_{r,i}\), \(h_{p,i}=P_0e\,w_i^TH^{-1}w_i/4\). Then
\[
 H_m=H_m^{raw}+h_r u^3+u^2\sum_i
     \frac{h_{p,i}-h_r-e(a_i e+c_iP_0)^2/4}{e} y_i.
\]
Use the rare \(h_c,h_s,h_p\) of §3 (from the scaled rare test), and set
\[
 \vartheta=U_0/4,\quad A_h=h_s-h_c\beta^3,\quad
 B_h=(h_p-h_cP_0(P_0-\vartheta e)^2-A_h)/e,\quad
 H_Y=h_c z(z-\vartheta s)^2+u(A_h u^2+B_h s u).
\]
At main/main base atoms \(H_Y=0\): either \(z=0\) or \(z=U_0/2=\vartheta s\). Its other base values are exactly the rare completion values at pure center, rare singleton and interior pair; it is zero at pure main singleton. It is nonnegative on \(u=0\).

The new cross correction is
\[
 H_\times=\frac{P_0}{2}\sum_i (w_i^TH^{-1}(U,V)^T)V_iY u^2. \tag{9}
\]
Here \(U,V\) are the rare test coefficients, not coordinate names. In the \(u=1\) chart, at the signed interior rare/main-\(i\) point the linear perturbation in energies is \(X_*(V_{i,*} w_i+Y_*(U,V)^T)\). The exact common completion value is one quarter of its \(H^{-1}\)-square. It is \(h_{p,i}+h_p+H_\times\) at this point, since \(X_*^2=P_0,\ V_{i,*}^2=e,\ Y_*^2=1\). At all other zero types the mixed correction vanishes; its apolar pairing with \(q_0A_0\) is zero by parity. The main and rare gradients at the rare singleton are in orthogonal Hessian directions (main \(V_i\) and \(Z\) respectively), so the common value there is bounded by \(h_r+h_s\).

Put \(G=\sum_iG_i+G_Y,\ H_*=H_m+H_Y+H_\times\). For every fixed \(\delta>0\),
\[
 F_t=F_0+tG+t^2[H_*+\delta(z+s+u)^3]\ge0\quad\text{on }{\cal U}
 \tag{10}
\]
for sufficiently small \(|t|\). Details: on any main/main face the main correction is exactly the square of \(V_i(a_i y_i+b_i y_j+c_i z)-V_j(a_j y_j+b_j y_i+c_j z)\) divided by four, completing the \(X(y_i-y_j)\) square; \(G_Y=0,H_Y\ge0\). On a rare/main face the base polynomial in the \(u=1\) chart is \(C(Z-\beta-gR)^2+(Z-P_0)R(R-e)\) with zeros \((\beta,0),(P_0,e)\); at the latter its energy Hessian quadratic is \(H\succ0\). At that interior zero use (9), at the rare singleton use the independent Hessian directions just given. On the pure main axis \(y_i=1\) the leading \(F_0\) is \(X^2+(Cg^2-P_0)Y^2\); the linear perturbation is \(a_i XV_i\) to first order, with completion \(a_i^2/4\). The rare test starts at order \(XY\), hence has no extra linear cost there. At each of these nondegenerate local zeros, Taylor remainder of \(F_0\) can be bounded by an arbitrarily small fraction of its positive quadratic in a sufficiently small fixed neighborhood, and the higher-order remainder of \(tG\) likewise absorbed for small \(t\). Complete squares with the reduced quadratic: the limiting completion cost increases by an arbitrarily small factor, which is dominated by the strict radial excess \(\delta(z+s+u)^3\). Continuous corrections maintain this strict excess on a smaller fixed neighborhood.

At the degenerate pure center take \(X=1\). On its rare/main face \(F_0\ge V_i^4+(1-o(1))CY^2\); \(G_i=O(|V_i|^3+|V_i|Y^2)\), and \(G_Y=Y(a_r+o(1))\). Absorb \(t|V_i|^3\) in a small fraction of \(V_i^4\) plus \(O(t^4)\), and \(t|V_i|Y^2\) in a small fraction of \(CY^2\). Complete the remaining \(Y\)-square, with limiting value \(h_c\) and strict radial excess at the center; choose a fixed sufficiently small neighborhood then sufficiently small \(t\). Away from the listed zeros strict positivity on compact normalized faces is uniform. Homogeneity proves (10) globally. This reasoning is uniform for bounded test coefficients in a compact set.

Evaluate the correction against the original exact sign-symmetric base measure (not the rich replacement). The cross terms vanish by parity and each cost is exactly its weighted completion value. Thus
\[
 [G,q_1A_0]+[H_*,q_0A_0]=\max_{\theta\in\Delta}\sum_i\eta_i^2Q(\theta_i)+\zeta^2Q_r.
\]
Suppose \({\cal D}<0\) and normalized nonzero PSD lifting multipliers \(A_t\) exist along a sequence tending to zero. The positive sixth-power cone is closed by normalization on the unit sphere; compact trace-one multiplier normalization and base uniqueness imply convergence to the normalized \(A_0\). Equivalently normalize to mean main diagonal 1, which gives \(A_t\to A_0\). Constant apolar terms vanish identically, and linear terms cancel for every arrowhead \(A_t\), by the main constraints, (4) and \([G_Y,q_0XY]=-4C\zeta\). Since every representing atom is in \({\cal U}\), (10) implies
\[
 0\le \lim_{t\to0}\frac{[F_t,q(t)A_t]}{t^2}
 ={\cal D}+\delta[(z+s+u)^3,q_0 A_0].
\]
Choose fixed sufficiently small positive \(\delta\) to contradict this. Compact strict separation of \(C_6\) from \(\{q(t)A:A\succeq0,\operatorname{tr}A=1\}\) gives a nonnegative sextic with strictly negative definite quadratic action. A sufficiently small positive radial addition gives the stated PD sextic. Uniform negative margin follows by continuity of the optimizer (or fixed main dual coefficients and a rare test scaled by the actual nearby \(\zeta\) so linear cancellation stays exact), and the same compactness argument over parameter families. This proves the strict separator side.

## 6. Exact rare constants and physical consequences

For a compact exact expression put \(p=1+r,B_0=\beta/e,\bar C=eC,\widetilde H=eH\), and use \(v=(e a_r,S,U,V)^T\). The objective (1) multiplied by \(e\) is \(v^TDv+\ell^Tv\), with \(D\) block diagonal with entries \(M_0/(4\bar C),\rho B_0 x/(4\bar C)\), and the \(2\times2\) block \(2xp\widetilde H^{-1}\). The constraint is \(l^Tv=-4\bar C\), where
\[
\ell=(10a_0-16g-6xB_0,-8+3x,8,0)^T,
\]
\[
l=(5W_0/2+4g^2+5xB_0^2/2-24g-9xrB_0,\
   4g-5xB_0/2-12+9xr/2,\ 12,4)^T .
\]
In particular
\[
 \widehat Q=eQ_r=-\ell^TD^{-1}\ell/4+
     \frac{(-4\bar C+l^TD^{-1}\ell/2)^2}{l^TD^{-1}l}.
\]
This follows by completing the PD square on the affine hyperplane. Exact interval arithmetic gives the balanced \(Q_r\) in \((-10464.897831899,-10464.897831897)\); the central \(\widehat Q=-937618484139/106256188\) exactly.

For the physical main biases \(h_i=t b_i\), set \(D_{\rm phys}=2eC+8+x+2eCg\) and
\[
 {\cal P}_m(b)=D_{\rm phys}\sum_i b_i^2+4\max_{\theta\in\Delta}\sum_i b_i^2Q(\theta_i).
\]
This is strictly positive for nonzero \(b\) at both bases by A28's zero-reserve lower bound. Set \(L_\tau=2\tau_0 eC+6a_0C-8(e+2Cg)-12eC\beta>0\), \(L_\lambda=eC\).

At the balanced base take rare bias \(h=t b_r\), rare scale \(d=d_*+D_*t^2+o(t^2)\), all main scales one. The centered first-order coefficients are \(\eta_i=-2b_i,\ \zeta=-2d_*^{3/2}b_r\). The rare even second order is \((2d_*^2z^2-6d_*zu)b_r^2\) plus the scale shift \(D_*(2d_*z^2+6zu)\). The rare physical coefficient is
\[
 P_r=4d_*^2 eC-d_* L_\tau+4d_*^3 Q_r=-L_\tau D_{\rm rare},
 \quad D_{\rm rare}\in(0.003682085832634,0.003682085832635).
\]
In particular \(P_r\in(-3.934712832895,-3.934712832893)\). The exact strict mixed surface is therefore
\[
 {\cal P}_m(b)+L_\tau(D_*-D_{\rm rare} b_r^2).
\]
This reproduces A61's balanced rare-only threshold and quantifies the compensation by main biases at fixed scale.

At the central-augmented base use the centered heavy path \(\tau=t^2 a+o(t^2)\), \(\lambda=\lambda_0+t^2 l+o(t^2)\) with \(a\ge0\), the physical relation \(K^2=\lambda\tau\), and \(h_i=t b_i\). Then \(\zeta^2=\lambda_0 a\) in the limiting direction. The exact strict mixed surface is
\[
 {\cal P}_m(b)+eC(l-B_* a),\qquad
 B_*=\frac{24585225233}{29884552875}\sqrt{15}.
\]
Either eventual sign of \(K\) is covered by uniformity (and changing the sign of \(Y\)). This exactly reproduces the heavy rare-only threshold of A61. In both surfaces there is **no additional mixed first-order-bias penalty**. The correction at pure-center copies is the reason the new odd-pair annihilators do not shrink the open lifting region.

## 7. Reproduction and limits

- [MixedRareMainBias79.lean](../sims/MixedRareMainBias79.lean), exact Git blob 8041de1147286fabbd3b4161fb3a44a7e91dfe05. Local Lean 4.36.0-rc2 run with --error=hasSorry -DwarningAsError=true: PASS, 13 printed declarations using only standard kernel axioms. Checks rational odd-pair elimination, homogeneous factorization, exact duplication/repair and cross completion algebra, apolar factorial factor, central stationary matrix/constraint, PD pivots, optimum and threshold.
- [verify_mixed_bias79.py](../sims/verify_mixed_bias79.py), exact Git blob a1f205a8cc6167bbde7122ea366d9062cdff442e. Python Fraction arithmetic, 180-bit outward dyadic intervals, unique root bracket and 165 exact bisections; PASS on both bases, exact central stationary equations, rare threshold matches and balanced sign enclosures. No floating-point decisions.
- The full analytic moment-map rank, IFT, real positivity and separation are not claimed kernel-formalized. The prior base theorems are dependencies, not newly proved by the certificate. Strict local signs are resolved; equality, first-order main scale changes and the unrestricted obstruction dimension remain separate questions. Request independent review of (3), (8), and (9) in particular before any stronger status.
