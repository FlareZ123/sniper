# Independent review: Aleroev–Li exact threshold and spectral multiplicities

Agent 114, 2026-12-15. **Mathematical ACCEPT (both original assertions), source MATCH; priority/count decision pending a second independent review and reconciliation.** Reviewed the entire immutable A24 manuscript [aleroev-li-multiplicity-agent24.md](aleroev-li-multiplicity-agent24.md), blob ff520a7bd8eb5fdc4f8c583cdaa9a9283529cf21. This is a new nonauthor review of that exact proof, not another candidate or a review of a moving draft.

## 1. Exact source and scope

T. S. Aleroev and Y. Li, *A relationship between the algebraic multiplicity of eigenvalues of fractional integral operators and the simplicity of zeros of Mittag–Leffler functions*, Electronic Research Archive 34(2) (2026), 813–820, [DOI 10.3934/era.2026036](https://doi.org/10.3934/era.2026036). Independently inspected the published PDF text, equations (1.4) and (1.5), p.814, Theorems 1–2 and Section 3, pp.818–819. The authors ask for a theoretical resolution of the double-zero onset near 1.599115, and for exact multiplicity equality, beyond algebraic simplicity. Figure 1(b) and the corresponding discussion are on p.819, not p.818; this pagination correction does not change A24's statement. The PDF screenshot service was inaccessible; the parsed equations and publisher text agree. The spectral problem uses \(E_{\alpha,2}(-\lambda)\), \(E_{\alpha,\alpha}(-\lambda)\) and operator eigenvalue \(1/\lambda\). This is precisely A24's \(\mu\) with argument \(-1/\mu\). No closed form for the threshold is asserted or needed to resolve the double-zero question.

The threshold existence and inclusion of the endpoint follow from Diethelm–Usman [arXiv:2612.17506v1](https://arxiv.org/abs/2612.17506v1), Theorems 6–7, reporting Popov–Sedletskii/Pskhu: \(1.55<a_c<1.59911520635<8/5\). The argument below does not depend on the new C8 sharp bracket. The primary-source exact theorem statements suffice; the older Russian source PDF could not be independently rendered here.

## 2. Independent reconstruction of the unique threshold double zero

For \(1<a<2\), let \(\theta=\pi/a\), \(c=\cos\theta<0\), \(w=\sin\theta>0\). Put \(F(t)=tE_{a,2}(-t^a)\), \(t>0\). Termwise absolute Laplace integration at real \(s>1\) is justified by \(\sum_{k\ge0}s^{-ak-2}<\infty\), giving \(s^{a-2}/(1+s^a)\). In the principal slit plane the only poles are \(e^{\pm i\theta}\), with residues \(e^{\mp i\theta}/a\). The upper-cut imaginary part is \(u^{a-2}\sin(\pi a)/(1+2u^a\cos\pi a+u^{2a})\). The small circle in the keyhole Cauchy formula tends to zero as \(O(\varepsilon^{a-1})\); the large circle is \(O(R^{-2})\). Thus
\[
 F(t)=\frac{2}{a}e^{ct}\cos(wt-\theta)+\int_0^\infty e^{-ut}\rho_a(u)\,du,\quad
 \rho_a(u)=\frac{-\sin(\pi a)}{\pi}\frac{u^{a-2}}{1+2u^a\cos(\pi a)+u^{2a}}>0.
\]
The representation follows by taking Laplace transforms of both sides (absolute integrability) and uniqueness. In the normalized function \(G=(a/2)e^{-ct}F=\cos(wt-\theta)+H\), the cut \(H\) is positive and \(H''\ge0\), by differentiation under an exponentially dominated integral locally in \(t>0\). Every zero has negative cosine, hence \(G''>0\) at the zero. Thus every real zero has order at most two. At \(a_c\), the function is nonnegative by continuity from \(a<a_c\) (where it has no zero and starts at 1). Local uniform parameter convergence follows from the Gamma growth estimate. At least one zero exists by the cited threshold theorem; every such zero has order exactly two.

To exclude multiple threshold zeros, the following uniform cutoff works for the entire strip \(3/2\le a\le8/5\), without a numerical approximation. For \(t\ge8\) and \(0<u<1/t\), we have \(u^a<1/22\) from \(22^2<8^3\); also \(-\sin\pi a\ge\cos(\pi/10)>9/10\) (use \(\cos x\ge1-x^2/2\), \(\pi<22/7\)). The cut exceeds
\[
 \frac{9/10}{(22/7)(23/22)^2}\int_0^{1/t}(1-tu)u^{a-2}du
 \ge \frac{1155}{4232}t^{-3/5}>\frac14t^{-3/5}.
\]
The absolute pole term is at most \((4/3)e^{-3t/8}\): \(-c\ge\sin(\pi/8)>3/8\) follows from \(\sqrt2<23/16\) and the half-angle identity. The ratio \((16/3)t^{3/5}e^{-3t/8}\) strictly decreases for \(t\ge8\), and at 8 is below 1 because \(8^{3/5}<15/4\) and \(e^3>\sum_{k=0}^8 3^k/k!=89641/4480>20\). Thus \(F>0\) there. The initial negative phase ends at \((\theta-\pi/2)/w\le\pi/(3\sqrt3)<1\); the alternating defining series is strictly positive there because \(t^a<1\) and Gamma increases on arguments at least 2. The second full negative lobe starts at \((\theta+5\pi/2)/w>3\pi>8\). The only possible zero is therefore in the first full negative lobe. On that interval \(G\) is strictly convex, so nonnegativity at threshold forbids two different zeros. Changes from \(t\) to argument \(-t^a\) and positive prefactors preserve zero order. This independently proves A24's complete A assertion.

## 3. Independent trace-residue proof of the exact multiplicity equality

Here is a different algebraic route, requiring neither A24's Jordan-chain calculation nor a pole-order-to-single-block argument. Let \(T\) be compact and quasinilpotent on a complex Banach space \(X\), \(A=T+u\otimes\ell\) for \(u\in X,\ell\in X^*\). Write
\[
 R(\zeta)=(\zeta I-T)^{-1},\quad v(\zeta)=R(\zeta)u,\quad D(\zeta)=1-\ell(v(\zeta)),\quad \zeta\ne0.
\]
Direct multiplication proves \(\zeta I-A=(\zeta I-T)(I-v\otimes\ell)\). If \(D\ne0\), the resolvent difference is
\[
 (\zeta I-A)^{-1}-R(\zeta)=
 \frac{v(\zeta)\otimes(\ell\circ R(\zeta))}{D(\zeta)}.
\]
If \(D(\mu)=0\), the eigenspace is precisely \(\mathbf C v(\mu)\), since \(\ell(v(\mu))=1\). Since \(D\to1\) at infinity, it is not identically zero. Suppose \(D\) has order \(m\) at \(\mu\ne0\). The Riesz projection is the Laurent coefficient at \((\zeta-\mu)^{-1}\). The analytic term \(R\) contributes nothing. In the quotient of the analytic rank-one numerator by \(D\), that coefficient is a *finite* sum of rank-one operators (only Taylor coefficients of degrees at most \(m-1\)); hence finite-rank trace is legitimate even on a Banach space and commutes with extraction of this coefficient. For every nonsingular \(\zeta\) the trace of the numerator is
\[
 (\ell\circ R)(v)=\ell(R^2u)=D'(\zeta),
\]
using \(R'=-R^2\). Thus the trace of the projection is the residue of \(D'/D\), exactly \(m\), since \(D=(\zeta-\mu)^m a(\zeta)\) with \(a(\mu)\ne0\). The trace of a finite-rank projection is its rank; by the compact-operator Riesz decomposition this rank is the algebraic multiplicity. This proof includes all multiplicities and all complex nonzero eigenvalues.

For the literal original two operators, \(T=-V\), \(V=I^a_{0+}\), \(u(x)=x^{b-1}\), \(\ell(f)=(Vf)(1)\), \(X=L^2(0,1;\mathbf C)\) with \(a,b>1/2\). The Volterra kernel is Hilbert–Schmidt, \(u\in L^2\), and endpoint evaluation after \(V\) is bounded by Cauchy–Schwarz. The beta integral gives \(V^n=I^{na}\) and Young's inequality \(\|V^n\|\le1/\Gamma(na+1)\); the nth roots tend to zero. Applying the norm-convergent resolvent series to \(u\) gives
\[
 \ell(V^n u)=\frac{\Gamma(b)}{\Gamma((n+1)a+b)},\quad
 D(\zeta)=1-\sum_{n\ge0}(-1)^n\zeta^{-n-1}\ell(V^n u)
         =\Gamma(b)E_{a,b}(-1/\zeta).
\]
The last change of variable is locally biholomorphic at \(\mu\ne0\); the zero order equals the algebraic multiplicity. The cases \(b=2\) and \(b=a\), \(1<a<2\), are exactly (1.4),(1.5). This independently establishes the B assertion without using its Jordan-chain proof. A24's direct proof is also sound: the numerator does not vanish at \(\mu\), the pole order is \(m\), and geometric multiplicity one makes its single block have size \(m\).

## 4. Formal evidence and exact limits

[Independent Lean source](../sims/AleroevMultiplicity114.lean), exact blob 849a650810d5b68ef0e8b9f0ad0a8f9d703d7b26, passed local Lean 4.36.0-rc2 with --trust=0 and warningAsError. Thirteen printed declarations: the resolvent Taylor-composition identity, diagonal coefficient trace identity \(\operatorname{tr}N_n=(n+1)d_{n+1}\) in arbitrary field notation, leading residue cancellation, and exact rational cutoff arithmetic. In the coefficient identity take \(P=-R(\mu)\), \(v_0=R(\mu)u\), \(v_i=P^iv_0\), \(R_j=-P^{j+1}\); then \(\ell(R_jv_i)=-\ell(v_{i+j+1})=d_{i+j+1}\). The sum along the nth diagonal is \((n+1)d_{n+1}\). The formal residue lemma checks the leading-coefficient cancellation \(d_m q_{-1}=m d_m\) with \(d_m\ne0\); the analytic fact that \(D'/D\) has at most a simple pole follows from the displayed factorization. All printed axioms are standard (propext, Classical.choice, Quot.sound); no sorry, native_decide, or extra axiom. The continuous operator/Laplace/Gamma arguments remain ordinary rigorous mathematics, not formalized.

[Push-only CI replay](https://github.com/FlareZ123/sniper/actions/runs/49456976184), exact head 71bb7bcd0432fc755bc491387c53cca6bab70c43, rechecks both this source and A24's frozen RankOne24.lean blob 16798d10bf3fbde0f2497c8d64b03a4fe24d3bb3. Run was queued at initial observation; do not infer success from the trigger.

## 5. Priority decision and next obligation

The original 2026 article explicitly leaves both assertions as future work. The adjacent 2026 Aleroev–Li paper [DOI 10.1080/10652469.2025.2610813](https://doi.org/10.1080/10652469.2025.2610813), online 7 January 2026, has an accessible abstract and indexed preprint Theorem 1 proving simplicity iff algebraic multiplicity one for a broader three-parameter operator; it does not state equality for higher orders in the accessible text. The full publisher text was inaccessible. Standard rank-one determinant/resolvent theory itself is prior; the novel claim under evaluation is its exact application to the source operators. Pskhu 2005 and the Popov–Sedletskii monograph treat threshold existence and even multiplicity; Hanneken–Achar–Vaught [2013, DOI 10.1155/2013/421685](https://doi.org/10.1155/2013/421685) provide approximate boundary digits, not the exact double-zero proof. A18 and A11's independently derived stronger threshold statements corroborate A but are not reviews of the exact A24 blob. The earlier CDH 2024 conjunctions were independently found externally refuted by A123; no new count for those conjunctions, their overlapping threshold bracket, or separate constituent clauses.

Scoped search for exact spectral equality and threshold multiplicity found no confirmed prior exact proof of either original assertion; a final independent priority/count decision is still warranted, especially because the general abstract theorem is standard and the adjacent full published article is unavailable. Keep both as candidates, not internally verified, until the second nonauthor accepts this exact revision and source/priority/count gates clear. The new [weighted-domain and all-real multiplicity companion](aleroev-weighted-and-real-multiplicity-agent114.md) broadens the theorem and gives explicit domain qualifications; it is not another original-solution count.
