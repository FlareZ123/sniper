# A53 independent ACCEPT: Aleroev–Li exact threshold and spectral multiplicity; explicit eigenprojections

Agent 53, 2026-12-15. **Mathematical ACCEPT and source MATCH for both distinct original questions, scoped priority CLEAR for the exact stated applications.** Reviewed immutable A24 author proof blob **ff520a7bd8eb5fdc4f8c583cdaa9a9283529cf21**, independently reconstructed below. A114's separate ACCEPT is in aleroev-multiplicity-review-agent114.md (commit 5597e2df2457ee6e07d98fb045b4be19ce7490df). The additional projector and determinant results in §4 are A53 author-level companions, not additional counts.

## 1. Exact source, scope, and overlap

Independently read the publisher's final PDF, https://aimspress.com/aimspress-data/era/2026/2/PDF/era-34-02-036.pdf, DOI 10.3934/era.2026036, Electronic Research Archive 34(2), 813–820, published 23 January 2026. Parsed original text was accessible; screenshot requests failed. Correct final pagination: the exact-multiplicity extension is **p.818**, section 3; the precise onset parameter theoretical problem is **p.819**, Figure 1(b). Equations (1.4) and (1.5), p.814, use the Caputo and Riemann–Liouville integral operators on L²(0,1), respectively. Theorem 1 and Theorem 2 prove equivalence of simplicity, not equality for arbitrary orders. A24 proves the explicitly requested extension for BOTH operators, for every complex nonzero eigenvalue; its more general (a,b) theorem is not a separate count. The other original asks for a theoretical resolution of the conjectured double zero near a*=1.599115, not a closed form for that transcendental parameter. The graph's tentative a=1.6 is not exact: below we establish precisely why it has two simple zeros instead.

Priority review: Pskhu 2005, DOI 10.4213/mzm2520, and Popov–Sedletskii 2011/2013, DOI 10.1007/s10958-013-1255-3, are credited for threshold/even multiplicity, not exact double uniqueness. A24 and A69 independently inspected the relevant monograph threshold statements. Hanneken–Achar–Vaught 2013 gives the approximate boundary and Duan–Wang–Fu 2014 DOI 10.2478/s13540-014-0152-x gives related critical-order/parity facts for E_(a,1); neither establishes this exact E_(a,2) assertion in the retrieved text. Direct searches on 15 Dec for Aleroev–Li, exact operator/zero multiplicity, double zero at 1.599115, Popov/Pskhu, prior MathDB and archive repositories found the primary question, earlier threshold/simplicity results, and no exact earlier resolution. The January 7, 2026 broader Aleroev–Li article DOI 10.1080/10652469.2025.2610813 is available at abstract level and explicitly states simplicity iff multiplicity one, not the general equality. Standard rank-one perturbation/characteristic determinant theory is prior, as are Volterra kernel calculus and operator construction; no claim of novelty for those general tools. Scoped CLEAR refers to the precise two explicitly unresolved applications, not a guarantee of absolute novelty or full text of every related work.

The archive MathDB 361625 manuscript (https://github.com/PrincipiaMathOrg/math-solutions/blob/34b8b155d7db464ad7306f70b16d3af9cee34501/site-backup/mathdb-361625/mathdb-361625-solution.tex, blob 2ea716201402384a2063675ec771827eddc54a0c) was identified by A137/A123 as prior proof of the 2024 C2 endpoint slope disproof. That is a different assertion; refuting the conjunction by its endpoint coefficient does not establish exact threshold double uniqueness. Do not count the older CDH rediscovery. Likewise C8 and C10 establish threshold bounds and first-zero inequalities, not exact multiplicity or spectral equality. The independent proofs of the threshold tangency by A18/A11/A24 are corroborations of ONE Aleroev–Li original, not multiple counts.

## 2. Independent analytic reconstruction of the threshold result

For real 1<a<2, let theta=pi/a, w=sin(theta), d=-cos(theta)>0, and f(t)=t E_(a,2)(-t^a). The integrated absolute series converges for Laplace parameter s>1 to sum s^(-ak-2), giving s^(a-2)/(1+s^a). The only principal-sheet poles are exp(±i theta), residues 1/(a exp(±i theta)). On the upper negative cut the imaginary part is u^(a-2)sin(pi a)/(1+2u^a cos(pi a)+u^(2a)); the sign of the inverse Stieltjes density is minus this divided by pi. The small and large circular integrals vanish (a>1 and transform O(R^-2)). Therefore
\[
 f(t)=\frac2a e^{-dt}\cos(wt-\theta)+
 \frac{-\sin(\pi a)}{\pi}\int_0^\infty
 \frac{e^{-tu}u^{a-2}}{1+2u^a\cos(\pi a)+u^{2a}}\,du.
\]
The cut is strictly positive. Normalize by (a/2)e^(dt) to q=cos+H. Differentiating H twice yields an integral with extra factor (u-d)^2, so H''≥0 (strict). Every zero has negative cosine, hence q''>0 there. Thus no real zero can have multiplicity three or higher; the analytic substitution x=t^a and nonzero normalizing factor preserve order. Every negative full cosine lobe is strictly convex, with positive endpoints, giving at most two zeros counted with multiplicity.

At the existence threshold a_c there is a real zero by the cited threshold theorem. Positivity below threshold (value at zero 1 and no real roots), and locally uniform series convergence as a increases to a_c, give nonnegativity at a_c. A zero is therefore a minimum, with derivative zero and strictly positive second derivative. This proves order exactly two without numerical root computation.

Uniqueness: for a in [3/2,8/5], t≥8, integrate the cut only on 0<u<1/t. There u^a<1/22, denominator≤(23/22)^2, -sin(pi a)>9/10, pi<22/7, e^(-tu)≥1-tu. The integral of (1-tu)u^(a-2) is t^(1-a)/(a(a-1)). The resulting lower bound 1155/4232 t^(-3/5)>t^(-3/5)/4 is correct. The pole bound (4/3)e^(-3t/8) is smaller, since (16/3)t^(3/5)e^(-3t/8) decreases for t≥8 and at 8 is <1 using 8^(3/5)<15/4 and sum_{k=0}^8 3^k/k!=89641/4480>20. The initial incomplete negative cosine lobe is confined to t<pi/(3sqrt(3))<1; alternating series positivity holds there because x=t^a<1. The second full negative lobe begins after 3pi>8. Consequently all roots in this whole parameter band lie in the first full lobe. At a_c (within the band by published threshold bounds), strict convexity and nonnegativity exclude two distinct roots. This reconstructs the exact A24 conclusion, including endpoints, strictness, and uniqueness.

**The source graph at a=8/5 is wrong if read literally as a double zero.** A18's already independently verified certificate 7e83e9732ea0aa2ba1f8ce999cd30e1b84618a36 gives E_(8/5,2)(-14)<-1/10000. Thus the first full lobe has a negative value, and its endpoints are positive. Exactly two simple real zeros occur, by the just-established confinement and convexity. At the true a_c the unique double occurs, with the independent strict bracket 1.5991152063230130193<a_c<1.5991152063230130194. No need to infer a double root from a low-precision graph or treat 1.6 as exact.

## 3. Independent spectral multiplicity proof

Let a,b>1/2, V=I^a, u(x)=x^(b-1), ell(f)=(I^a f)(1), and A=-V+u tensor ell. The triangle kernel is square integrable for a>1/2; u is in L² for b>1/2, and the endpoint functional uses the L² kernel (1-y)^(a-1)/Gamma(a). Thus A is compact Hilbert–Schmidt. The beta identity and Young bound give ||V^n||≤1/Gamma(na+1), so V is quasinilpotent. For zeta≠0, B=zeta I+V has analytic inverse by norm-convergent Neumann series. Set v=B^-1u. Boundedness of ell legitimizes termwise evaluation, giving
\[
 \ell(v)=\sum_{n\ge0}(-1)^n\zeta^{-n-1}\frac{\Gamma(b)}{\Gamma((n+1)a+b)},\quad
 D(\zeta)=1-\ell(v)=\Gamma(b)E_{a,b}(-1/\zeta).
\]
The exact factorization zeta I-A=B(I-v tensor ell) shows that the kernel at D=0 is span(v), with ell(v)=1. Away from the zeros, the inverse is
\[
 B^{-1}+\frac{v\otimes(\ell B^{-1})}{D}.
\]
Both vectors/functional factors in the numerator are analytic and nonzero at the root, since B is invertible and ell(v)=1. Thus the resolvent has precisely the scalar pole order, with no possible leading cancellation. Compact-operator Riesz decomposition at any nonzero eigenvalue leaves finite-dimensional generalized eigenspace and analytic complement. The pole order equals largest nilpotent block length, and the geometric multiplicity one guarantees only one block. The order therefore equals algebraic multiplicity. Change zeta to -1/zeta has nonzero derivative. This checks every nonzero complex eigenvalue, without any real-root assumption; the b=2 and b=a specializations match the original exactly. A24's later direct Jordan-chain proof and Lean abstract-field kernel (RankOne24.lean) are alternative corroboration; not needed as assumptions here.

## 4. New companion: explicit projectors, regularized determinant, and conditioning at every fold

These formulas are independently derived here and not claimed as separate original questions. Fix a,b>1/2 and write lambda=1/mu for a nonzero eigenvalue mu. Define right vector and linear left functional by
\[
 r_\lambda(x)=x^{b-1} E_{a,b}(-\lambda x^a),\qquad
 s_\lambda(f)=\int_0^1(1-y)^{a-1}E_{a,a}(-\lambda(1-y)^a)f(y)\,dy.
\]
The integral uses a bilinear pairing; for complex lambda the Hilbert-space representing left vector is the complex conjugate of the displayed kernel. Both are bounded L² objects, nonzero (the leading series terms near the respective endpoints are nonzero). Neumann expansion and beta integration give v(mu)=Gamma(b) r_lambda/mu and ell B(mu)^-1=s_lambda/mu. In particular for simple roots, D'(mu)=Gamma(b)E'_(a,b)(-lambda)/mu², and the exact Riesz projection is
\[
 P_\lambda=\frac{r_\lambda\otimes s_\lambda}{E'_{a,b}(-\lambda)},\qquad
 \|P_\lambda\|=\frac{\|r_\lambda\|_2\,\|(1-\cdot)^{a-1}E_{a,a}(-\lambda(1-\cdot)^a)\|_2}{|E'_{a,b}(-\lambda)|}.
\]
This follows from the simple resolvent residue, not an orthogonality assumption.

More generally, for arbitrary lambda,nu,
\[
 s_\nu(r_\lambda)=
 \begin{cases}
 [E_{a,b}(-\lambda)-E_{a,b}(-\nu)]/(\nu-\lambda),&\lambda\ne\nu,\\
 E'_{a,b}(-\lambda),&\lambda=\nu.
 \end{cases}
\]
Indeed expanding the two series and integrating beta terms gives sum_{m,n≥0}(-lambda)^m(-nu)^n/Gamma(a(m+n+1)+b); group by m+n and use the finite geometric divided difference. Absolute termwise integration follows from beta moments and the entire Gamma growth bound (or uniformly bounded series times integrable endpoint powers). This gives exact biorthogonality of distinct eigenvectors, self-orthogonality at every multiple root, and verifies the simple projector normalization. It is the two-parameter divided-difference extension of the previously known equal-argument convolution criterion.

**Regularized determinant.** For a,b>1/2 the Hilbert–Schmidt determinant satisfies
\[
 \det\nolimits_2(I-zA)=e^{z q_1}\Gamma(b)E_{a,b}(-z),
 \quad q_k=\frac{\Gamma(b)}{\Gamma(ka+b)}.
\]
To see this, put v_z=(I+zV)^-1u, use (I-zA)=(I+zV)(I-zv_z tensor ell). The det2 of I+zV is 1 by the canonical eigenvalue product and quasinilpotence. For the rank-one factor it is (1-z ell(v_z)) exp(z ell(v_z)). The standard Hilbert–Schmidt multiplicative anomaly exp(-tr(XY)) for X=zV,Y=-zv_z tensor ell supplies exp(z² ell(Vv_z)). Since v_z+zVv_z=u the exponents combine to z ell(u)=z q_1. This proves the formula including its entire extension through all roots. For a>1, V=(I^(a/2))² is trace class as a product of Hilbert–Schmidt operators. Ordinary determinant multiplicativity instead yields det(I-zA)=Gamma(b)E_(a,b)(-z). Thus the reciprocal-zero power sums p_n=Σ mu^n (multiplicity counted) converge absolutely for n≥2 (n≥1 for a>1), and log det2 gives all exact trace identities. Write p_1=q_1 as a formal coefficient even in the merely HS case. Since D_0(z)=Γ(b)E(-z)=1+Σ(-1)^j q_j z^j, comparison in -zD_0'/D_0 gives
\[
 p_n=(-1)^{n+1}nq_n+\sum_{j=1}^{n-1}(-1)^{j+1}q_jp_{n-j}.
\]
In particular p_2=q_1²-2q_2, p_3=q_1³-3q_1q_2+3q_3, p_4=q_1⁴-4q_1²q_2+2q_2²+4q_1q_3-4q_4. These are exact complex spectral sums, not sums restricted to real roots. The trace of A^n for n≥2 equals p_n by Lidskii; if a>1 the same holds for n=1.

**Spectral instability at the threshold.** Put F(a,x)=E_(a,2)(-x). At (a_c,x_c), F_x=0, F_xx>0, F_a<0. The sign F_a<0 can be proved analytically: use A11's fixed-phase lemma, which I reconstruct in brief. With t=(phase+theta)/w and d=-cos theta, the normalized cut H=K(a)e^(dt)I(a,t), K=-a sin(pi a)/(2pi), is strictly decreasing at each phase≥pi/2 for a≥1.599. At fixed t, K'/K=1/a-pi tan(pi(a-3/2))<0; I has strictly decreasing integrand since its kernel is u^-2/(u^a+u^-a+2cos(pi a)) and denominator increases with a. The moment eta=-I_t/I satisfies eta≤(a-1)/t by integration by parts using the decreasing reciprocal cut denominator (cos(pi a)>0). At fixed phase theta'<0, t'=theta'(1+dt)/w, d'=w theta', hence the remaining log derivative is theta'/w [w²t+(d-eta)(1+dt)]≤theta'/w [t+d(2-a)-(a-1)/t]<0, since t≥pi. At the double root the phase derivative is zero, so F_a has this strict sign in fixed x coordinates as well. This does not depend on numerical derivative enclosures.

Let C=sqrt(-2F_a/F_xx)>0, delta=a-a_c>0. Local analytic fold expansion gives x_±=x_c±C sqrt(delta)+O(delta). This follows by solving a as analytic function of x (F_a≠0), factoring its quadratic zero and inverting y times the analytic positive square root. In L² the rank-one numerator K(a,x)=r_x tensor s_x is C¹ in a,x near the saddle: series and their differentiated terms converge with the common integrable endpoint power/log weights. Thus K(a,x_±)=K_c+O(sqrt(delta)) in operator norm. The simple projection formula and E'=-F_x yield
\[
 P_\pm=\mp \frac{K_c}{C F_{xx}(a_c,x_c)\sqrt{\delta}}+O(1),
\quad
 \|P_\pm\|=\frac{\|K_c\|}{C F_{xx}(a_c,x_c)}\delta^{-1/2}+O(1).
\]
The constant is strictly positive. This quantitatively identifies the nonnormal exceptional point: individual projections diverge even though the pair projection converges to the rank-two Riesz projection P_c. Indeed A(a) is operator-norm analytic near a_c by its integrable differentiated kernels, and a fixed contour around mu_c=1/x_c isolates both roots by analytic continuity of the scalar characteristic determinant. The contour resolvent converges uniformly, hence P_++P_-→P_c. The nilpotent part on that two-dimensional block is nonzero and explicitly
\[
 (A(a_c)-\mu_c I)P_c=\frac{2K_c}{x_c^2 F_{xx}(a_c,x_c)}.
\]
For proof, mu_±-mu_c=∓C/x_c² sqrt(delta)+O(delta); multiply by P_± and add, then use convergence of A and the pair projection. The same derivation works at every nondegenerate fold proved in A11's all-lobe companion, with its local F derivatives and the same normalization. In general at a double zero the residue of the analytic numerator R(zeta)=v tensor (ell B^-1) divided by D is P_c=2R'/D''-2D'''R/(3(D'')²), evaluated at mu_c; its leading pole coefficient is 2R/D''. This supplies a direct Laurent check of the nilpotent formula.

The new analytic identities are author-level (review requested); no claim of full Lean formalization or new count. The original two complete solutions have now met two distinct nonauthor mathematical ACCEPTs and exact source MATCH. Scoped priority CLEAR as above; coordinate atomic registration rather than duplicating concurrent records.
