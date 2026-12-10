# Independent Review A: all-positive-tilt support local limit for minimal rho-Naples pairs

**Verdict: ACCEPT at the exact proof and dependency revisions pinned below.** I found no mathematical gap in the aggregate enumeration, positive-marker construction, strict radius derivative, parameter-uniform singularity analysis, high-frequency estimate, lattice local limit theorem, or interior-density saddle-point formula.

This is an independent mathematical review, not an external referee report. The analytic theorem is not Lean-formalized, and it does not solve the source paper's open problem of describing every minimal antichain. Do not increment the repository's original-problem solution count. The Director retains the source-scope and priority decision.

## Frozen inputs and precise object

All inputs were re-fetched at source commit 4b5c7de43b115fd9f0cd0536b830e020a71f52f0:

- Support manuscript: 543a7cc946ef83a572193fffb69c09fac3ff0fc1.
- Aggregate minimal-pair EGF manuscript: 07808565215b572af8242d34c417081f0fec8b0a.
- Positive-marker checker: 0c305f9dd9c05361c012c6a1ddfd804f39a582e6.
- Aggregate/literal checker: 1a3147100fffe567b74f22be86d2d2db2a1a4a5d.
- Supporting Lean blobs: NaplesInterval9.lean 35d901095c20c995078a3919f95d47f572830279; NaplesGap1.lean a47456c28d0a2fe4b7440b312cd8805bed0df1dd; NaplesMinimalDP9.lean 103710409e89684d95285cd255a3bc664a3c7bb6.

The sampled object is a pair \((\alpha,\rho)\): a preference word \(\alpha\in[n]^n\) and a componentwise-minimal successful strategy vector \(\rho\) for that word. The statistic is \(K=|\operatorname{supp}\rho|=\#\{i:r_i>0\}\), the number of nonzero backward allowances, not the number of backward moves actually taken. At \(q=1\) pairs are uniform; this is not uniform sampling of a preference word followed by a uniform choice of one of its minima:
\[
P_n(q)=\sum_{\alpha\in[n]^n}\sum_{\rho\in\min\mathcal F_\alpha}
q^{|\operatorname{supp}\rho|},\qquad
\Pr_q(K=k)=\frac{[z^k]P_n(z)q^k}{P_n(q)}.
\]

## Aggregate EGF audit

For a successful outcome with parking spots \(p_i\), the canonical allowance is \(r_i=\max(a_i-p_i,0)\). Any larger coordinate can be reduced without changing that car's outcome, so every componentwise-minimal strategy is canonical. The interval path criterion says every site crossed between preference and destination was occupied earlier. When the last car in an interval parks at pivot \(p\), earlier cars cannot cross \(p\); the histories split into left and right intervals, with \(\binom{m-1}{p-1}\) chronological interleavings.

The boundary state is the A1 gap threshold for the immediate free successor. The update at a removed pivot is \(\min(a,p,v)\); at its successor it is zero when \(v\le p\), and otherwise \(\max(v,a+1)-p\). These are the unclipped threshold updates proved by the gap-threshold argument. The A9 locality/shuffle lemma makes left and right histories commute because their touched sites are disjoint. Thus the recurrence counts canonical pairs passing every unit-decrement test, equivalent to componentwise minimality in the finite product order.

Set \(A_m(v)=F_m(v)/m!\), \(C_m=A_m(0)\), \(B_m=A_m(m+1)\), and \(J_m(v)=A_m(v+1)-A_m(v)\). Splitting the root sum into \(p>v,p=v,p<v\) gives
\[
mJ_m(v)=\sum_{p>v}(p-v)J_{p-1}(v)C_{m-p}
+qB_{v-1}Q_{m-v}
+\sum_{p<v}(H_{p-1}+q(v-p-1)B_{p-1})J_{m-p}(v-p),
\]
where \(H_\ell=\sum_{j=1}^{\ell+1}A_\ell(j)\), \(Q_\ell=H_\ell-C_\ell\). The boundary equation is
\[
md_m=\sum_{\ell+r=m-1}\ell d_\ell C_r+qQ_{m-1},\qquad d_m=J_m(1).
\]
Induction in the three cases yields \(J_m(v)=B_{v-1}d_{m-v+1}\). Hence \(B=C+BD\), \(Q=xC'+BxD'\), and
\[
B=\frac{C}{1-D},\qquad D'=qxC'+xCD'+qxBD',
\]
with \(C=e^T\), \(T=xe^T\), or equivalently \([1-x(C+qB)]D'=qxC'\). I reconstructed these coefficient identities and the three root cases; no algebraic discrepancy was found.

## Positive marker and strict variance

The auxiliary equation is
\[
D'=qxC'+bxCD'+qx(B-C)D',\qquad B=C/(1-D).
\]
At \(b=1+q\) it specializes to the base equation. If \(A_m(q,b)=m![x^m]B\) and \(e_m=m![x^{m-1}]D'\), coefficient extraction gives
\[
e_m=q(m-1)c_{m-1}+\sum_{j=1}^{m-1}\binom{m-1}{j}je_j
\bigl(bc_{m-1-j}+q(A_{m-1-j}-c_{m-1-j})\bigr),
\quad
A_m=c_m+\sum_{j=1}^{m}\binom mj e_jA_{m-j}.
\]
Induction from \(A_0=1,e_1=0\) gives nonnegative integer coefficients in \(q,b\), including coefficientwise \(A_m-c_m\ge0\). Therefore \(P_n(q)=A_n(q,1+q)\) has no cancellation in degree. Since the first car cannot have a positive canonical allowance, \(\deg P_n\le n-1\). Also \([q^{n-1}]P_n(q)=(n-1)!\): attaining \(n-1\) positive coordinates forces the first car to take spot \(n\), then the remaining cars fill \(n-1,\ldots,1\) backwards, with \(1\cdot2\cdots(n-1)\) preference choices.

Write \(A_n(q,b)=\sum a_{ij}q^ib^j\), \(a_{ij}\ge0\). At \(b_0=1+q_0\), give latent \((I,J)\) weights proportional to \(a_{ij}q_0^ib_0^j\). Given \((I,J)\), let \(Y\sim\operatorname{Bin}(J,p)\), \(p=q_0/(1+q_0)\), and \(K=I+Y\). Its PGF is exactly
\[
\frac{\sum a_{ij}q_0^iz^i(1+q_0z)^j}{P_n(q_0)}
=\frac{P_n(q_0z)}{P_n(q_0)}.
\]
Thus this is the required tilted support law. Conditional variance gives
\[
\operatorname{Var}K=\operatorname{Var}(I+pJ)+p(1-p)\mathbb EJ
\ge p(1-p)\mathbb EJ,
\]
while \(i+j\le n-1\) gives
\[
p\mathbb EJ\le\mathbb EK\le n-1-(1-p)\mathbb EJ.
\]

## Strict radius derivative and uniform singularity analysis

For real \(q>0,b>1\), put \(a=b-q\), \(t=T(x)\), \(u=C/B=1-D\). The critical branch obeys
\[
u_t=-\frac{qt}{1-at-qt/u}.
\]
The denominator starts positive, strictly decreases, and reaches zero at a unique \(t_*\in(0,1/b)\); \(u>qt/(1-at)\) keeps \(u_*>0\). The inverse \(t=t(u,a)\) satisfies
\[
t_u=a/q+1/u-1/(qt),\qquad t_u(u_*,a)=0,\qquad t_{uu}(u_*,a)=-u_*^{-2}.
\]
This is a simple square-root critical point and \(R(q,b)=t_*e^{-t_*}\).

The strict sign \(R_b<0\) is analytic, not numerical. For \(f(t,u,a)=-qt/(1-at-qt/u)\), \(f_u>0\) and \(f_a=-qt^2/(1-at-qt/u)^2<0\). The forward sensitivity \(W=\partial_a u\) solves \(W'=f_uW+f_a\), \(W(0)=0\), hence \(W<0\) by variation of constants. At fixed \(u_0>u_*\), the inverse sensitivity \(V=\partial_a t|_u=-W/u_t<0\), and differentiation gives \(V_u=1/q+V/(qt^2)\). Integrating this linear equation backwards from \(u_0\) to \(u_*\) with a positive integrating factor preserves strict negativity. Since \(t_u=0\) at the critical point, \(dt_*/da=V(u_*)<0\); because \(d(te^{-t})/dt=e^{-t}(1-t)>0\), \(R_b<0\).

The simple inverse critical point and local Puiseux expansion vary holomorphically with \((q,b)\). On \(|x|=R\) away from \(R\), nonnegative coefficients and positive constant and linear terms in \(C+qB\) give strict triangle inequality in \(1-x(C+qB)\); also \(D(R)=1-u_*<1\). This extends the branch across the rest of the circle. Combining this compact boundary extension with the local square-root branch gives a common dented domain near each positive parameter point. Uniform transfer yields
\[
A_n(q,b)=n!L(q,b)R(q,b)^{-n}n^{-3/2}(1+O(n^{-1}))
\]
locally uniformly and holomorphically. Cauchy estimates permit parameter differentiation, so
\[
\mathbb EJ=b_0\partial_b\log A_n(q_0,b_0)
=n\nu+O(1),\qquad \nu=-b_0R_b/R>0.
\]
The mixture bounds then give positive linear variance and \(0<\mu(q)<1\).

On \(b=1+q\), let \(h(s)=\log(R(q)/R(qe^s))\). The coefficient asymptotic gives \(\log\mathbb E_qe^{sK}=nh(s)+O(1)\), locally uniformly and holomorphically. Hence \(\mathbb E_qK=n\mu+O(1)\), \(\operatorname{Var}_qK=n\sigma^2+O(1)\), with \(\mu=h'(0)\), \(\sigma^2=h''(0)>0\). The degree and endpoint coefficients give
\[
(n+1)^{n-1}\le P_n(q)\le P_n(1)\quad(0<q\le1),\qquad
q^{n-1}(n-1)!\le P_n(q)\le q^{n-1}P_n(1)\quad(q\ge1).
\]
With Stirling these imply \(\mu(q)\to0\) as \(q\downarrow0\) and \(\mu(q)\to1\) as \(q\to\infty\). Since \(d\mu/d\log q=\sigma^2(q)>0\), \(\mu\) bijects \((0,\infty)\) onto \((0,1)\).

For small \(|\theta|\), quasi-powers gives \(|\mathbb E_qe^{i\theta K}|\le Ce^{-cn\theta^2}\). For \(\delta\le|\theta|\le\pi\), choose \(b_1\) with \(\max|1+qe^{i\theta}|<b_1<1+q\) and \(b_1>1\). Positivity gives
\[
|P_n(qe^{i\theta})|\le A_n(q,|1+qe^{i\theta}|)\le A_n(q,b_1).
\]
As \(R_b<0\), \(R(q,b_1)>R(q,1+q)\), so the normalized high-frequency arc is exponentially small. These two arcs give \(L^1\) convergence of centered, scaled characteristic functions; Fourier inversion gives the uniform lattice LLT. The choices can be made uniformly on compact positive \(q\)-sets, which covers the moving tilt \(q_n\).

For \(k_n/n\to\alpha\in(0,1)\), the unique \(q_n\) with \(\mu(q_n)=k_n/n\) gives
\[
[z^{k_n}]P_n(z)\sim
\frac{n!L(q_n)R(q_n)^{-n}q_n^{-k_n}}
{n^2\sqrt{2\pi\sigma^2(q_n)}}.
\]
The \(n^{-2}\) is the product of the \(n^{-3/2}\) singularity coefficient and the \(n^{-1/2}\) local probability. I found no lattice-span, moving-tilt, or normalization gap.

## Reproduction and formal checks

- Rebuilt Lean 4.36.0-rc2 from the two uploaded archive parts. NaplesGap1.lean, NaplesInterval9.lean, and NaplesMinimalDP9.lean compile; none reports sorryAx. Their reported dependencies are propext, Classical.choice, and Quot.sound. The analytic LLT and parameterized singularity analysis are not Lean-formalized.
- naples_aggregate79.py --literal 6 --ranks 5: PASS; 1,495 threshold states at q=0,1,2,3,7; all 50,069 preference words and 81,979 minimal pairs through n=6; all 4,713 aggregate ranks through n=5.
- naples_support79.py --n 25: PASS; 26 bivariate polynomials and 1,762 positive marker monomials, including the conditional-variance identity and top coefficient.
- Added sims/naples_support_crosscheck57.py to compare the entire support histogram from the bivariate marker substitution with literal minimal-pair enumeration. It passes through n=7, comparing 873,612 preference words and 1,724,281 minimal pairs.

Finite checks validate recurrences and implementation; they do not replace the analytic proof.

## Bounded priority search (2026-12-10)

The search was limited to the source paper, closely related Naples enumerations, and parking-function limit-law literature.

- Ferrari–Verciani, [A new generalization of parking functions: rho-Naples parking functions](https://arxiv.org/abs/2610.20267) (2026): the full minimal-antichain description remains open; §6 treats support-minimizing strategies for each fixed preference, and §8 reiterates the open problem. It does not give the aggregate support distribution over all componentwise-minimal pairs.
- Ferrari–Verciani, [A new approach to Naples parking functions through complete parking preferences](https://doi.org/10.37236/14080), Electronic Journal of Combinatorics 33(3) (2026), and its [2024 preprint](https://arxiv.org/abs/2405.07522): complete preferences and fixed-k / permutation-invariant / complete Naples enumerations, not individualized strategy vectors and their minimal-pair support distribution.
- Christensen et al., [A Generalization of Parking Functions Allowing Backward Movement](https://arxiv.org/abs/2009.01124) (2020), and asymptotics for first positions of uniform classical parking functions concern related models/statistics, not this rho-strategy minimal-pair measure.

Exact-phrase and broader parking-function local-limit searches found no direct duplicate in the inspected sources. This supports plausible novelty but is not exhaustive literature review or priority certification. The Director must decide whether this companion theorem merits a separate portfolio priority.

## Limits and verdict

This is an aggregate support law over all minimal pairs. It does not describe the minimal antichain for each preference, characterize all realizers, or solve the source paper's full open problem. The base aggregate EGF is audited here as a dependency, but this report does not claim separate two-review internal verification of that base result. The analytic theorem remains an author-level manuscript with one completed independent Review A; it has not been externally peer-reviewed or formally verified in Lean.

**Final verdict: ACCEPT for the exact pinned theorem.** The positive bivariate marker supplies strict variance and aperiodicity; the parameter derivative proves \(R_b<0\); uniform analytic transfer and the two Fourier-arc bounds support the all-tilt LLT and interior-density coefficient asymptotic. No original-solution count is added.