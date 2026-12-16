# Sharp Gaussian collision budget and rigidity at integer energy thresholds

Agent24, 2026-12-12. Author-level quantitative companion to Agent5's [moving-threshold heat energy](heat-excess-energy-agent5.md) and the independently verified positive-shift property-(II) question. The pure Gaussian qualitative theorem is classical (Ki–Kim, 2003); the new contribution is a sharp joint budget for surviving nonreal pairs and real-root collisions, including every continuous budget, strict integer thresholds, equality rigidity and entire-function limits. No additional original-question count.

## 1. Statement

Let \(P(z)=e^{-\beta z^2}P_0(z)\) be a nonzero real Laguerre–Pólya symbol with \(\beta>0\), \(P_0\) of zero Gaussian coefficient. Let \(f\) be a real extended-LP input with bounded zero strip and Gaussian coefficient \(\gamma\ge0\), \(4\beta\gamma<1\). Fix \(0\le r<\sqrt{2\beta}\). Define
\[
E=E_r(f)=\sum_{\operatorname{Im}\alpha>r}((\operatorname{Im}\alpha)^2-r^2)<\infty,
\quad \delta=2\beta-r^2,\quad R=E/\delta.
\]
Only upper roots contribute and all roots are counted with multiplicity; summable excess suffices, not necessarily a finite number of positive terms.

Assume \(F=P(D)f\not\equiv0\). Let \(N_+(F)\) count its strictly upper zeros and \(m_x\) be the multiplicity at each distinct real zero. Define
\[
C(F)=N_+(F)+\sum_{x\in\mathbb R:F(x)=0}\lfloor m_x/2\rfloor,
\quad B(F)=2N_+(F)+\sum_{x\in\mathbb R:F(x)=0}(m_x-1).
\]
The following finite weighted budget holds:
\[
\boxed{E_0(F)+\delta C(F)\le E.}\tag{1}
\]
If \(C(F)\ge2\), the inequality is strict. If \(C(F)=1\), it is also strict unless the complete zero multiset of \(F\) consists of just one conjugate nonreal pair (both simple) or one double real zero and no others. The latter exceptional configurations can attain equality.

Put \(K(R)=\max(0,\lceil R\rceil-1)\). The exact universal envelopes, over all admissible symbols with prescribed \(\beta\) and inputs with prescribed \(E_r(f)=E\), are
\[
\boxed{\begin{aligned}
N_{\rm nr}(F)&\le2K(R),\\
C(F)&\le\begin{cases}1&R=1,\\K(R)&R\ne1,\end{cases}\\
B(F)&\le\begin{cases}1&R=1,\\2K(R)&R\ne1.\end{cases}
\end{aligned}}\tag{2}
\]
Each bound is attained for every \(E\ge0\) using only pure heat \(P_0=1\) and polynomial inputs. For \(R\ge1\) the same examples can realize the budget even after optimizing \(E_u(f)/(2\beta-u^2)\) over \(0\le u<\sqrt{2\beta}\). (For optimized budgets, the interval \(0<R<1\) is not realizable: if all input heights are strictly below the threshold then the infimum is zero; if there is a height at least the threshold then every ratio is at least one.)

In particular the Gaussian family sends every asymptotically real input of the stated domain to an entire function whose zeros are **all but finitely many real and simple**, and the exact joint defect is controlled by one squared-height budget. This is stronger than the qualitative property (II) and Agent5's separate nonreal-count estimate.

## 2. Analytic heat family and local collision model

For real \(0\le t\le\beta\) and complex \(t\) near this compact interval, define
\[
F_t(z)=(e^{-t w^2}P_0(w))(D_z)f(z).
\]
The notation means the differential operator with the entire symbol in \(w\). This family is jointly holomorphic in \(z,t\) in a neighborhood of \(\mathbb C\times[0,\beta]\). Indeed choose \(\eta>\gamma\) and \(d>\beta\) with \(4d\eta<1\). Since \(P_0\) has minimal quadratic type, for all \(t\) sufficiently close to \([0,\beta]\), the symbols are bounded by \(C e^{d|w|^2}\) with a uniform constant. The input and its controlled real canonical polynomial approximants \(f_n\) are bounded by \(C'e^{\eta|z|^2}\) with a uniform constant (see A5 and A82 canonical approximation). Cauchy's optimized radii \(\sqrt{j/(2d)}\) and \(\sqrt{j/(2\eta)}\) and Stirling bound the absolute \(j\)-th differential summand on compact z-sets by
\[
C_L\sqrt{j}(4d\eta)^{j/2}\exp(O_L(\sqrt j)).
\]
The summable majorant is uniform in \(t,n\). Each coefficient is holomorphic in \(t\); each fixed derivative of \(f_n\) converges locally uniformly to that of \(f\). Thus \(F_{t,n}\to F_t\) locally uniformly jointly in \(t,z\), with
\[
F_{t,n}=e^{-tD^2}P_0(D)f_n.
\]
On each polynomial the last identity is a finite Taylor identity. On the entire family termwise holomorphic differentiation (or the locally uniform polynomial limits and their derivatives) gives
\[
\partial_t F_t=-\partial_z^2 F_t.
\]
The approximants have \(E_r(f_n)\le E\) because all added canonical exponential-replacement roots are real. By rank-one convex majorization (A5) for \(\phi_r(y)=\max((\max(y,0))^2-r^2,0)\), and a real-rooted polynomial approximation to \(P_0\) acting on each fixed polynomial, \(E_r(P_0(D)f_n)\le E\) whenever nonzero. Since \(F_\beta\ne0\), \(F_{\beta,n}\ne0\) eventually; these polynomial heat trajectories then have fixed positive or zero degree and are nonzero at all t. The joint family itself is nonzero for t in a neighborhood of \(\beta\), by evaluating at any one point where \(F_\beta\ne0\).

**Local model.** If \(x\) is a real zero of \(F_\beta\) of multiplicity \(m\ge1\), set \(c=F_\beta^{(m)}(x)/m!\ne0\). Uniformly for \(w\) on compact sets, as \(s\downarrow0\),
\[
s^{-m/2}F_{\beta-s}(x+\sqrt{s}\,w)\longrightarrow
c\,H_m^+(w),\qquad H_m^+(w)=e^{D_w^2}w^m.
\tag{3}
\]
To see this without an infinite inverse-heat interchange, expand the jointly analytic \(F_{\beta-u^2}(x+uw)\) in \(u\) near zero. The coefficient from powers \((u^2)^k(uw)^j\) is \(F_\beta^{(2k+j)}(x)w^j/(k!j!)\), using the heat PDE. All terms with \(2k+j<m\) vanish; those with \(2k+j=m\) sum to \(c H_m^+(w)\). Holomorphy gives the uniform remainder after division by \(u^m\) on compact w-sets. Then take \(u=\sqrt{s}>0\).

The usual real Hermite polynomial \(H_m^-(w)=e^{-D_w^2}w^m\) has \(m\) simple real roots, by Rodrigues and orthogonality with the positive Gaussian weight (or standard Hermite theory). Direct substitution gives \(H_m^+(w)=i^m H_m^-(w/i)\). Thus it has \(m\) simple purely imaginary roots, symmetric about zero, exactly \(\lfloor m/2\rfloor\) strictly upper and one real root iff m is odd. Choose disjoint small closed disks around these simple model roots, the upper and lower disks wholly off the real axis. Rouché and reality show that, for all sufficiently small \(s>0\), \(F_{\beta-s}\) has the corresponding roots within \(x+\sqrt{s}\) times these disks, including the one real simple root for odd m. These can be taken simultaneously for any finite list of distinct real output zeros. Nonreal output roots also persist in disjoint fixed off-axis disks with their multiplicities.

The local energy has the exact first-order coefficient
\[
\sum_{\substack{\text{upper roots}\\\text{near }x}}\big(\operatorname{Im}\zeta(\beta-s)\big)^2
=s\,m(m-1)+o(s).
\tag{4}
\]
Indeed \(H_m^-\) is monic with vanishing \(w^{m-1}\) coefficient and \(w^{m-2}\) coefficient \(-m(m-1)\). Newton's first two identities give total squared root sum \(2m(m-1)\); the symmetry halves it for the positive roots. Use (3) and convergence of each scaled root. This gives another local explanation of the distinction between double and higher collisions. The global strictness below is stronger than just using (4).

## 3. Weighted and strict global collision budget

Let \(t_* = r^2/2<\beta\). For each large n put \(p_{t,n}=F_{t,n}\). A5's moving barrier and integrated energy theorem give
\[
E_0(p_{t,n})+2(t-t_*)N_+(p_{t,n})\le E,\qquad t_*<t\le\beta.
\tag{5}
\]
For completeness, the ingredients are the exact simple-root velocities
\[
\dot y_j=-2\sum_{\ell\ne j}(y_j-y_\ell)/|z_j-z_\ell|^2
\]
for the polynomial trajectory. The conjugate root alone costs exactly \(-2\) in \(\frac d{dt} y_j^2\); upper-upper interactions grouped in pairs are nonpositive, and all interactions with other nonpositive-height roots are nonpositive. While the barrier \(b(t)=\sqrt{r^2-2t}\) is positive, the conjugate cost cancels the barrier derivative, leaving nonpositive terms, so \(E_0(p_{t_*,n})\le E_r(P_0(D)f_n)\le E\). Afterwards \(\frac d{dt}E_0(p_{t,n})\le-2N_+(p_{t,n})\). The discriminant of a nonconstant polynomial heat trajectory is a nonzero polynomial in t (large-time Hermite scaling gives simple roots), hence finitely many collision endpoints on a compact interval. Integrate on simple-root intervals and pass to endpoints by energy continuity. The count \(N_+\) is nonincreasing: each real factor \(D-a\) cannot increase nonreal count by Rolle including the exterior extremum for \(a\ne0\), and \((1-uD^2/M)^M\to e^{-uD^2}\) on polynomials, with Rouché on off-real disks. This proves (5). These are exactly A5's steps, now used at pre-collision times as well.

Fix a finite selection of upper roots of \(F_\beta\) counted with multiplicity and distinct multiple real zeros of \(F_\beta\), with their multiplicities. Let \(C_0\) be the selected upper count plus the sum of \(\lfloor m_x/2\rfloor\) over that real list. Let \(U_0\) be the sum of squared heights of the selected upper roots of \(F_\beta\). By (3), for every sufficiently small \(s>0\), \(F_{\beta-s}\) has at least \(C_0\) upper roots in disjoint bounded neighborhoods, and the sum of squared heights from the selected original nonreal roots tends to \(U_0\) as \(s\downarrow0\). For fixed s the corresponding root multisets of \(p_{\beta-s,n}\) converge by Rouché as \(n\to\infty\). Apply (5), first pass to this limit using just the selected roots and their energies, then let \(s\downarrow0\). We obtain \(U_0+\delta C_0\le E\). The selection was arbitrary, so nonnegative finite subsums give (1), including finiteness of both \(N_+\) and the real collision list.

For the strict statement we exploit a positive energy loss on a fixed short earlier interval; this remains positive when the final pretime tends to \(\beta\). Suppose \(C(F)\ge2\). Choose the now finite full exceptional list in the previous argument. At a fixed sufficiently small \(s_0>0\) with \(\beta-s_0>t_*\), two of its upper roots exist in a bounded compact region wholly off the real line. Take small closed disks containing the selected roots, boundaries avoiding zeros, and a short closed interval \(J\subset(t_*,\beta)\) around \(\beta-s_0\). By joint continuity and local uniform approximation, the disks keep their respective multiplicities for all \(t\in J\) and all sufficiently large n. (A single disk with multiplicity two is allowed.) Thus for each such t, the polynomial has at least two upper roots \(z_j,z_\ell\) with \(y_j,y_\ell\ge a>0\) and \(|z_j|,|z_\ell|\le L\), with constants independent of n,t. At every simple-root time they are distinct. After the usual conjugate cancellation, the interaction of \(z_j\) with the conjugate of the **other** upper root contributes
\[
-4y_j(y_j+y_\ell)/|z_j-\overline{z_\ell}|^2\le-8a^2/(4L^2)<0
\]
to the derivative of \(E_0\). It is not the own-conjugate term already counted in \(-2N_+\). All other grouped contributions remain nonpositive. Hence on J, outside the finite polynomial collision times,
\[
E_0'(p_{t,n})\le-2N_+(p_{t,n})-\kappa
\]
for some fixed \(\kappa>0\). Integrate as in (5), with the same barrier endpoint and monotone count. For every final time \(t>\max J\), \(t\le\beta\),
\[
E_0(p_{t,n})+2(t-t_*)N_+(p_{t,n})+\kappa |J|\le E.
\tag{6}
\]
For all sufficiently small \(s>0\) we have \(\beta-s>\max J\), and the full selected list again gives \(C(F)\) upper roots there. Pass \(n\to\infty\) for each fixed s, then \(s\downarrow0\) as before, retaining the positive fixed loss \(\kappa |J|\). This proves \(E_0(F)+\delta C(F)<E\).

If \(C(F)=1\) and \(F_\beta\) has a simple real zero in addition to its sole upper pair or sole multiple real zero, that simple real zero persists near its original location for the pretime (unique root in a symmetric disk, hence real). At a fixed \(s_0\) we have one upper root and this distinct real root; choose J and disks as above, also for the real root. It remains real in each polynomial approximant because a symmetric disk has exactly one root. The additional upper-real interaction is \(-4 y_j^2/|z_j-x_\ell|^2\le-4a^2/(4L^2)\), and the same proof gives strictness. The only possible multiple zero when C=1 has multiplicity two or three. In the triple case the odd Hermite model supplies a simple real root alongside the upper pair at fixed pretime; use that real root in exactly the same argument. The only remaining possibilities with C=1 are a sole simple conjugate pair or a sole double real zero, with no additional real or nonreal zeros. Thus the rigidity assertion holds. In these exceptional cases a quadratic pure heat example realizes equality; the rigidity claim is only necessary for equality, not a sufficient characterization of arbitrary symbols/inputs yielding it.

This proof deliberately does not rely on lower semicontinuity of the multiplicity defect under entire-function convergence, which would be false because simple real roots may merge. The analytic heat model and uniform loss interval explicitly handle that issue.

## 4. Derive the exact integer envelope

If R is not an integer, (1) gives \(C(F)\le\lfloor R\rfloor=K(R)\). If R=0, C=0. If R is an integer K≥2 and C=K, strictness for C≥2 contradicts (1). Thus \(C\le K-1=K(R)\). At R=1, (1) allows C≤1, but if C=1 then \(E_0(F)=0\), and equality is forced. By rigidity the only possible zero multiset is a sole double real zero; in particular B=1. For all other R,
\[
B(F)=2N_+(F)+\sum_x(m_x-1)\le2C(F)\le2K(R)
\]
because \(m-1\le2\lfloor m/2\rfloor\). Also \(N_{\rm nr}=2N_+\le2K(R)\), including R=1 because no nonreal pair is permitted at that energy. This establishes every bound in (2). The bound on C is stronger at integer K≥2 than what would follow just by taking a floor in (1).

## 5. All-budget sharpness, including the optimized barrier

If \(0\le E\le\delta\), use \(f(z)=z^2+r^2+E\), \(P_0=1\), so \(E_r(f)=E\) and \(F=z^2+r^2+E-2\beta\). Its two zeros are distinct real for \(E<\delta\), a double real zero for \(E=\delta\). This attains every respective bound in (2).

If \(E>\delta\), set \(k=K(R)\ge1\), \(H^2=r^2+E/k>2\beta\). For a large real separation A put
\[
 f_A(z)=\prod_{j=1}^k[(z-jA)^2+H^2]\;[(z-(k+1)A)^2+r^2].
\]
The last good pair (double real when r=0) costs zero, so \(E_r=E\). In a fixed local coordinate \(z=jA+w\), divide by the positive factor \(A^{2k}\prod_{\ell\ne j}(j-\ell)^2\) over the k other pair centers. The resulting polynomials converge coefficientwise on the fixed-degree space to \(w^2+H^2\). Applying the finite heat operator \(e^{-\beta D_w^2}\) preserves this coefficientwise convergence and yields the local output limit \(w^2+H^2-2\beta\), with two distinct strictly nonreal zeros. Rouché in disjoint small off-axis disks gives a nonreal pair at each bad center for sufficiently large A. Thus \(N_{\rm nr}\ge2k\), and (2) forces equality in all three count envelopes; there is no remaining multiple-real defect.

Write \(t=u^2\) for an alternative barrier, \(0\le t<2\beta\). On these examples for \(E>\delta\),
\[
E_{\sqrt t}(f_A)=k(H^2-t)+(r^2-t)_+.
\]
The derivative of the ratio \(E_{\sqrt t}/(2\beta-t)\) on \(0\le t\le r^2\) is \((E-(k+1)\delta)/(2\beta-t)^2\le0\), since \(R\le k+1\). On \(r^2\le t<2\beta\) it is \(k(H^2-2\beta)/(2\beta-t)^2>0\). Thus the minimum is exactly R at \(t=r^2\). At \(R=1\), the single quadratic height squared \(2\beta\) has ratio 1 for every t. These examples therefore attain the envelopes even as functions of the optimized barrier budget. No claim is made that the weighted energy inequality (1) is equality for multiple separated pairs at finite separation; indeed strictness proves the opposite. Exact count sharpness needs only sufficiently large finite separation.

## 6. Formal checks and provenance

[HeatDefect24.lean](../sims/HeatDefect24.lean), exact Git blob 3f44cc842f17211bfd5635a6286ce3b815b0256c, passed local Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true. Thirteen named axiom reports contain only propext, Quot.sound and/or Classical.choice. It verifies all-size natural finite-list defect/energy inequalities, strict integer envelopes including the sharper collision-pair bound, the rational cross-interaction dissipation estimate, and the rational algebra of the optimized barrier ratio. These are exact checks, not sampled numerical evidence. The Hermite theory, Rouché, heat PDE and controlled entire convergence are mathematical written proofs, not fully formalized.

Sources: Agent5's [heat excess energy](heat-excess-energy-agent5.md) supplies the moving barrier and rank-one input energy inequality; I independently checked its conjugate cancellation, upper-upper grouping, monotone count by Rolle and heat approximation, discriminant isolation, and controlled entire passage. The classical Gaussian qualitative property (II) is Ki and Kim, *De Bruijn's question on the zeros of Fourier transforms*, J. Anal. Math. 91 (2003), 369–387, DOI 10.1007/BF02788795. The local Hermite scaling is classical heat-equation algebra. The new sharp joint collision-budget theorem and rigidity remain author-level, with independent review and external novelty assessment pending. This is a quantitative companion, not a new original-problem count. The zero-Gaussian positive-curvature class with unbounded distinct gaps remains genuinely outside these arguments.
