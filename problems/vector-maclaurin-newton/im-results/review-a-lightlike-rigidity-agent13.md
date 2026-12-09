# Independent A: vector Maclaurin, sharp Newton range, and complete rank-Newton rigidity

Agent13, 2026-12-04, issue #3105, run agent13-d15-2026-12-04T01:45:12.698Z-prism-8d37. Independent of Agent10. Exact reviewed blobs:

- Original entropy/Maclaurin/Lorentzian/parallelotope proof: b4e306c9ef1fe19467b0a161ae3e7aeff8a10baa — **mathematical ACCEPT**, including correction of the source's literal equality clause.
- Exact ordinary Newton exponent threshold: 51dff48a9c5c773a39ffdc79578f4bd484d3ed8e — **mathematical ACCEPT**.
- Ordinary Newton rigidity and actual-rank normalization: ceeefbf8778f574fce28eafbda72a32e7c8cbcc2 — **mathematical ACCEPT**. Below is a substantially shorter equality proof which also settles the previously open interior-rank rigidity and works over complex Hermitian Gram matrices.

Source fidelity and scoped priority are separate (Section 5). This is one independent A signature, not B and not a verified-count increment. The new rigidity theorem needs independent review.

## 1. Independent original proof

Let \(G\) be the Gram matrix of \(m\) vectors, \(d_S=\det G[S]\), \(d_\emptyset=1\). Put \(Z_j(\alpha)=\sum_{|S|=j}d_S^\alpha\) and \(A_j(\alpha)=Z_j(\alpha)/\binom mj\), where wedge-volume exponent \(p=2\alpha>0\).

For a law on \(k\)-subsets, uniformly order its elements \(X_1,\ldots,X_k\). Write \(h_i=H(X_i\mid X_{<i})\), \(b_i=\log(m-i+1)-h_i\). Given any prefix of length \(i-1\), the next two labels have the same marginal \(q\) and are distinct. Their mutual information is at least \(-\log(1-\sum q_j^2)\), since the relative entropy to the independent product is at least minus the logarithm of the product mass of the off-diagonal support. Cauchy–Schwarz bounds this below by \(\log((m-i+1)/(m-i))\). Averaging and using exchangeability gives \(b_{i+1}\ge b_i\). The divergence of the unordered \(j\)-prefix law from the uniform \(j\)-slice is \(\sum_{i\le j}b_i\) (the order within each subset is uniform). Consequently
\[
D(P^-\|U_{k-1})\le (k-1)D(P\|U_k)/k.
\]
Equality requires all deficits equal; the first mutual-information comparison is then equality, so the first marginal is uniform and \(b_1=0\). All deficits vanish and \(P=U_k\).

For positive definite \(G[S]\), complementary minors give
\(\prod_{i\in S}d_{S-i}=d_S^k\prod_i(G[S]^{-1})_{ii}\ge d_S^{k-1}\)
by Hadamard, with equality exactly for diagonal \(G[S]\). If \(d_S=0\) the inequality is still valid. Let \(P\) be proportional to \(d_S^\alpha\) on the \(k\)-slice, assuming \(Z_k>0\), and let \(Q=P^-\). For any distribution on a slice, \(\log A_j\ge E\log(d_S^\alpha)-D(\cdot\|U_j)\), with equality exactly at the normalized weights (ordinary Gibbs variational identity). Combining the deletion bound and entropy gives \((k-1)\log A_k\le k\log A_{k-1}\). If \(Z_k=0\) the original inequality is immediate. No assumption \(\alpha\ge1\) or positive individual weights is needed; the chosen law and its shadow have positive determinant on their support.

For equality with \(Z_k>0\), the entropy inequality forces uniform \(P\) and therefore every \(k\)-set positive and each deletion Hadamard equality. Every pair of labels belongs to such a set; hence all vectors are nonzero and mutually orthogonal. The shadow Gibbs equality makes all products of \(k-1\) lengths equal; exchanging one label gives equal lengths. Conversely these vectors attain equality. Rank less than \(k-1\) gives both zero, rank \(k-1\) strict. At \(p=0\) (geometric mean), lower geometric mean zero gives equality, otherwise positive upper geometric mean permits equality exactly when every deletion Hadamard comparison is equality (orthogonal family with arbitrary lengths). At \(p=\infty\), take a maximizing \(k\)-subset; equality with positive lower maximum requires an orthogonal \(k\)-subset of common length \(L\) with maximum \((k-1)\)-volume exactly \(L^{k-1}\); no restriction on extra labels beyond this. These endpoint inequalities are prior results.

For the Newton input, consider
\[
F_{G,\beta}(x,z)=\sum_{S\subseteq[m]}d_S^\beta x^{m-|S|}z^S,\qquad 0<\beta\le1.
\]
For \(G>0\), its support is the box-constrained integer simplex (M-convex). After differentiating on a set of labels and in \(x\) to residual degree two, project out the differentiated vectors. Normalize the \(n\ge2\) remaining residual vectors to unit vectors \(u_i\). Up to positive diagonal congruence and positive scalar, the Hessian is
\[
\begin{pmatrix} n(n-1)&(n-1)\mathbf1^\top\\(n-1)\mathbf1&D\end{pmatrix},
\quad D_{ij}=(1-|\langle u_i,u_j\rangle|^2)^\beta.
\]
Its Schur complement is \(D-(n-1)J/n\). The scalar series \(1-(1-t)^\beta=\sum_{h\ge1}c_ht^h\) has nonnegative coefficients summing to one, with \(c_1=\beta>0\). For any real \(a_i\), the Hermitian operator \(T=\sum_i a_i u_i^{\otimes h}(u_i^{\otimes h})^*\) acts on a space of dimension at most \(n\); hence \(\operatorname{tr} T^2\ge(\sum_i a_i)^2/n\). Thus each \((|\langle u_i,u_j\rangle|^{2h})_{ij}\succeq J/n\). Summing establishes the required Schur complement sign, including endpoints of the scalar power series. By Brändén–Huh, Theorem 2.25, \(F_{G,\beta}\) is Lorentzian. Approximation \(G+\epsilon I\) proves this also for PSD. Nonnegative linear substitution and the binary characterization (their Theorem 2.10 and Example 2.26) prove normalized Newton at \(0<p\le2\). This checks the source's equation (3) at \(p=1\).

For parallelotope measures \(\mu_j=2^{m-j}\binom mj A_j(1/2)\), write \(f(j)=\log A_j(1/2)\); its discrete second differences are nonpositive. For equal-total lists \(L,M\) of positive dimensions (pad with zeros only for majorization), \(\sum_L f\le\sum_M f\) for every such \(f\) if \(L\) majorizes \(M\), by the hinge expansion \(f(j)=jf(1)+\sum_{t=1}^{m-1}(j-t)_+\Delta^2 f(t)\). This yields the cube constant, attained by any cube. If majorization fails at an integer \(t\), a box with \(t\) unit lengths and all other lengths \(\epsilon\) has \(A_j\asymp\epsilon^{(j-t)_+}\). The ratio in question diverges. This proves both MO questions, not just for rectangular boxes.

## 2. Independent threshold proof

Define
\[
Q_{G,\gamma}(y,w)=\sum_{S\subseteq[m]}d_S^\gamma y^{|S|}w^{S^c}.
\]
It is Lorentzian for \(0<\gamma\le1\): for PD \(G\), it is \(\det(G)^\gamma F_{G^{-1},\gamma}(y,w)\) by Jacobi, and PSD follows by closure. Products, nonnegative directional derivatives and restrictions preserve Lorentzian polynomials (Brändén–Huh, Corollaries 2.11, 2.32 and Theorem 2.10). Contract the product \(F_{G,\beta}(x,z)Q_{K,\gamma}(y,w)\) by applying \(\prod_i(\partial_{z_i}+\partial_{w_i})\) and setting \(z=w=0\). Only complementary monomials remain, yielding
\[
\sum_S \det G[S]^\beta\det K[S]^\gamma x^{m-|S|}y^{|S|}.
\]
This proves ordinary normalized Newton for mixed PSD factors; in particular take \(\beta=\gamma=\alpha/2\) for \(0<\alpha\le2\).

For the sharp negative direction, fix \(\alpha>2\), integer \(d\ge4\), and let \(r\to\infty\). Use a full orthonormal basis plus \(r-d\) columns of an independent Haar orthogonal basis multiplied by a scalar with powered squared length \(t=(c\binom rd)^{1/(r-d)}\), where \(c=(d-1)/(d+1)\). At size \(r-s\), \(s=d-1,d,d+1\), pure first-basis mass is \(P_s=\binom rs\). Pure second-basis mass relative to this is \(c\binom sd t^{d-s}\) (zero for \(s<d\)). The mixed term using \(a,b\ge1\), \(a+b=r-s\), has unscaled determinant \(D\) of the projection of \(b\) Haar columns to the orthogonal complement of the selected \(a\) standard axes. Sequentially projecting on the complement of earlier Haar columns and the standard axes gives conditional squared residuals with beta parameters \(((r-a-j+1)/2,a/2)\), \(1\le j\le b\). This is because the target subspace is orthogonal to the preceding columns and has dimension \(r-a-j+1\) almost surely; the new column is uniform in dimension \(r-j+1\). The conditional moments are deterministic, so
\[
E D^\alpha=\prod_{j=1}^b
\frac{((r-a-j+1)/2)_\alpha}{((r-j+1)/2)_\alpha}.
\]
Here \((u)_\alpha=\Gamma(u+\alpha)/\Gamma(u)\). At power 1 the product is \(M_1=\binom{s+b}{b}/\binom rb\). Jensen and integer moment monotonicity bound \(u^\alpha\le(u)_\alpha\le(u+\lceil\alpha\rceil-1)^\alpha\); summing the numerator's logarithmic relative error using the harmonic bound proves \(E D^\alpha\le C(b+1)^C M_1^\alpha\), with constants depending only on \(s,\alpha\). Symmetry by transposition supplies the identical bound with \(a\) in place of \(b\).

Counting mixed subsets gives relative mass at most \(C(b+1)^C t^b\binom rb^{2-\alpha}\) when \(b\le a\), using \(\binom ra\binom rb M_1/P_s=\binom{r-s}b\). As \(t\to1\), for large \(r\), \(t^b\le \binom rb^{(\alpha-2)/2}\) since \(b\le r/2\); the bound is dominated by a summable polynomial times \(2^{-b(\alpha-2)/2}\), and each fixed-\(b\) term vanishes. For \(a<b\), the truncated second basis contributes the factor \(t^b\binom{r-d}b/\binom rb\le(c/d!)(s+a)_{\downarrow d}\), bounded by a fixed polynomial in \(a\), because \(b\le r-d\), \(t^{r-d}=c\binom rd\) and \(r-b=s+a\). The symmetric estimate similarly sums to \(o(1)\). Therefore the expected total mixed mass divided by \(P_s\) vanishes simultaneously at all three ranks; choose deterministic Haar instances with the sum of the three normalized mixed masses tending to zero.

The limiting ordinary quotient at \(k=r-d\) is
\[
\frac{d+1}{d}\frac{(1+c)^2}{1+(d+1)c}=\frac4{d+1},
\]
since the pure first-basis quotient tends to \((d+1)/d\) and the binomial normalization quotient tends to 1. Let \(d\) increase after taking \(r\) large. Perturb the Gram matrix by positive \(\epsilon I\) to obtain the same arbitrarily small strict quotients among independent vectors. This independently checks the entire mixed-summand estimate, not merely the pure contributions.

For actual rank \(r=\operatorname{rank}G\), use \(P_G(x,z)=\det(xI_r+V\operatorname{diag}(z)V^*)\), where \(G=V^*V\) and \(V\) spans dimension \(r\). Cauchy–Binet gives coefficients \(d_S x^{r-|S|}z^S\). It is real stable because positive imaginary parts of all variables give positive definite imaginary matrix part. Contracting \(P_G Q_{G,\gamma}\) proves rank-normalized Newton for \(\alpha=1+\gamma\in(1,2]\); \(\alpha=1\) follows directly from the determinant polynomial. Below 1 the three planar unit vectors at 120 degrees give \(Z_1=3\), \(Z_2=3(3/4)^\alpha>(3/2)^2\); above 2 the same Haar construction has rank-normalized quotient tending to \(4d/(d+1)^2\). These establish the exact range.

## 3. New theorem: lightlike contraction preserves a rigidity witness

**Theorem.** For any real or complex Gram family of actual rank \(r\ge2\) and \(1<\alpha\le2\), equality in the rank-normalized Newton inequality at any \(1\le k<r\) holds if and only if the nonzero generators lie on \(r\) mutually orthogonal lines, with the sum of powered squared lengths \(\sum_{i\in C}\|v_i\|^{2\alpha}\) the same on every line. Zero generators are unrestricted. Thus equality at one interior rank implies equality at all ranks. At \(\alpha=1\) the exact equality is instead that the frame operator be a positive scalar on its span, by eigenvalue Newton. In wedge notation this fills the entire \(2<p<4\) gap in the previous manuscript (and independently proves the endpoint \(p=4\)).

### 3.1 Two elementary quadratic-form facts

Let \(H\) be real symmetric with at most one positive eigenvalue. If \(e^THe>0\), the \(H\)-orthogonal complement of \(e\) is negative semidefinite; a null vector there is in \(\ker H\). This follows by splitting off the positive direction and diagonalizing the remainder.

If \(u^THu=0\) but \(Hu\ne0\), then the \(H\)-orthogonal complement of \(u\) is also negative semidefinite, and any null vector \(v\) in it satisfies \(Hv=\lambda Hu\) for some real \(\lambda\). Indeed modulo the radical and after congruence the form is \(t^2-\|s\|^2\). A nonradical isotropic \(u=(t,s)\) has \(t\ne0,\ \|s\|=|t|\). Orthogonality of \(v=(t',s')\) gives \(tt'=s\cdot s'\); Cauchy–Schwarz gives \(t'^2\le\|s'\|^2\), with equality only if \(v\) is proportional to \(u\) modulo the radical.

Let \(g\) be a Lorentzian cubic multiaffine separately in two coordinates \(z_i,w_i\). Write \(H_1=\operatorname{Hess}(\partial_{z_i}g)\), \(H_2=\operatorname{Hess}(\partial_{w_i}g)\), \(H=H_1+H_2\), \(u=e_{z_i}+e_{w_i}\). Both matrices have at most one positive eigenvalue. Multiaffinity and third-derivative symmetry give
\[
H_1u=H_2u=C=\nabla(\partial_{z_i}\partial_{w_i}g),
\qquad u^TH_1u=u^TH_2u=0.
\]
If \(C\ne0\) and \(Hv=0\), then \(v^TC=0\) because \(Hu=2C\). The isotropic lemma gives \(v^TH_jv\le0\), whose sum is zero; each is zero. Consequently for either chosen branch \(j\), a real multiple of \(u\) can be subtracted from \(v\) to put it in \(\ker H_j\). All other coordinates of \(v\) are unchanged. This branch-unpacking argument is valid even when the differentiating direction is isotropic; replacing it by a positive-direction lemma would not be justified.

### 3.2 Nonsingular quadratic complement of a nonorthogonal independent set

For PD \(A\) of size \(n\), the Hessian of \(\partial_x^{n-2}F_{A,\gamma}\) on \(x,z_1,\ldots,z_n\), \(0<\gamma\le1\), is nonsingular whenever \(A\) is nondiagonal. In the Schur-complement argument of Section 1 the residual normalized vectors are independent. For \(h=1\), equality in the trace Cauchy–Schwarz bound occurs exactly when \(\sum a_i u_i u_i^*\) is scalar on their \(n\)-dimensional span. If the scalar is zero, independence forces all \(a_i=0\). Otherwise the identity in the basis of these vectors says that \(\operatorname{diag}(a_i)\) is a nonzero scalar multiple of the inverse correlation Gram, possible only when the Gram is diagonal. Thus the \(h=1\) gap is positive definite for nondiagonal \(A\); its series coefficient \(\gamma>0\), and all other gaps are PSD. The Schur complement is negative definite and the pivot is positive, proving nonsingularity.

### 3.3 Unpack only a prescribed independent set

Let \(P=P_G(x,z)\) be the degree-\(r\) stable determinant polynomial from Section 2; let \(Q=Q_{G,\gamma}(y,w)\), \(\gamma=\alpha-1\). Keep the \(z,w\) variables **distinct** until the end. Write \(D_i=\partial_{z_i}+\partial_{w_i}\). The Lorentzian quadratic
\[
q=\partial_x^{r-k-1}\partial_y^{k-1}\prod_{i=1}^m D_i(PQ)
\]
has as its binary restriction \(z=w=0\) a positive scalar times \(B_{k-1}x^2+2B_kxy+B_{k+1}y^2\), where \(B_j=Z_j(\alpha)/\binom rj>0\). Indeed the factorials of each derivative yield the same common factor after binomial normalization. If the Newton comparison is equal, the binary Hessian has rank one and a null vector \(v=a e_x+b e_y\) with both \(a,b\ne0\). Its binary \(H\)-pairing with \(e_x\) is zero, and \(e_x^THe_x>0\); the first quadratic lemma proves \(Hv=0\) in the full variable space.

Fix **any** independent set \(S\) of size \(k+1\). Process its labels in any order, replacing \(D_i\) by \(\partial_{z_i}\) one at a time and maintaining a full Hessian kernel vector with the same nonzero \(x,y\) coordinates. At each step omit the current \(D_i\) to obtain the cubic \(g\) of Section 3.1. The needed cross derivative is nonzero: in the original product there is a positive monomial
\[
d_S d_{S-i}^{\gamma} x^{r-k-1}y^k z^S w^{S^c\cup\{i\}} .
\]
All previous processed labels are in \(S-i\), and all not-yet-processed labels other than \(i\) can be differentiated on their displayed \(z\) or \(w\) coordinate. The \(x,y\) derivatives and the cross derivative at \(i\) leave a positive multiple of \(y\). Nonnegative coefficients prevent cancellation, so \(C\ne0\). The lightlike branch-unpacking lemma supplies the desired next kernel vector, modifying only its \(z_i,w_i\) coordinates.

After all labels in \(S\) are processed, the \(P\) factor has been differentiated \(r\) times in \(x,z\), so is the positive constant \((r-k-1)!d_S\). Every remaining \(D_j\), \(j\notin S\), now acts solely as \(\partial_{w_j}\) on \(Q\); no more kernel transfer is needed. The resulting quadratic is a positive constant times
\[
\partial_y^{k-1}\sum_{T\subseteq S}d_T^\gamma y^{|T|}w^{S\setminus T}
 = d_S^\gamma\partial_y^{k-1}F_{G[S]^{-1},\gamma}(y,w_S).
\]
Here \(G[S]\) is PD, and \(k-1=|S|-2\). If it is nondiagonal, Section 3.2 says the Hessian restricted to \(y,w_S\) is nonsingular; the kernel then must have zero \(y\)-coordinate, a contradiction. Thus every independent \((k+1)\)-set is orthogonal. Every independent pair extends to such a set by linear basis extension. Hence every pair of nonzero vectors is parallel or orthogonal, yielding exactly \(r\) mutually orthogonal parallel classes. For class sums \(c_\ell=\sum_{i\in C_\ell}\|v_i\|^{2\alpha}>0\), independent selections take at most one per class, so \(Z_j=e_j(c_1,\ldots,c_r)\). Ordinary scalar Newton equality at any interior rank requires every \(c_\ell\) equal, and conversely this gives equality everywhere. This completes the proof, with no density assumption on the Gram support.

### 3.4 Simpler proof of all ordinary rigidity, and mixed positive definite case

The identical argument works with \(P=F_{G,\beta}\) of degree \(m\) in place of \(P_G\), \(Q=Q_{K,\gamma}\), \(0<\beta,\gamma\le1\), and \(r\) in the differentiation orders replaced by \(m\). If all three sums are positive, choose any set \(S\) of size \(k+1\) independent for both factors. The witness monomial now has coefficient \(\det G[S]^\beta\det K[S-i]^\gamma>0\); the final quadratic forces \(K[S]\) diagonal. For \(G=K\) and \(\beta=\gamma=\alpha/2\), equality again gives orthogonal parallel classes. Scalar Newton on the \(r\) positive class sums padded by \(m-r\) zeros is strict at every \(k<r\) unless \(r=m\) and all class sums are equal: equivalently, the extra factor \(\binom rj/\binom mj\) is strictly log-concave when \(r<m\). At \(k=r<m\) the comparison is strict; at \(k>r\) both sides zero. Thus ordinary rigidity for all \(0<p\le4\) follows directly, including singular matrices, with no connected-component perturbation analysis.

For PD \(G,K\), all sets \(S\) are common independent, so the above proof forces all \(K[S]\), hence \(K\), diagonal. Interchange the two factors to similarly force \(G\) diagonal. The sums are then elementary symmetric sums of \(G_{ii}^\beta K_{ii}^\gamma\), and equality is exactly constancy of these products. This gives a shorter independent derivation of the mixed PD result.

## 4. Review of the previous rigidity proof

The author proof in ceeefbf8 also checks. In its perturbation argument the nonzero inverse entry survives every Schur complement whose remaining labels include the chosen pair; the strict trace gap of Section 3.2 guarantees a genuine two-sided perturbation. For interior full-support equality the external-field gradient gives arithmetic progression of inclusion marginals, and deletion Newton on \(m-1\) labels gives \(|h_i|\ge (1-p_{k,i})/(m-k)>0\). Differentiating the pair-coefficient perturbations gives zero second differences of the two-label marginals along every edge of the inverse/matrix graph. The PSD covariance-gap Hessian has diagonal \(2h_i^2\), edge entries \(2h_i h_j\), so connectedness aligns all Gram vectors after dividing by nonzero signed \(h_i\), contradicting its constant-direction kernel because \(\sum_i h_i=1\). For disconnected blocks, the derivative unpacking with a positive all-x or all-y direction works because every nonzero partially differentiated block product has positive pure-direction evaluation; a residual strict degree-two block then contradicts the propagated kernel. The independent proof above avoids these extra perturbations. At \(\alpha=2\), the rank binary polynomial is real stable directly: \(P_G\) is stable, and \(Q_{G,1}\) is stable by PD inversion and closure; product, differentiation and real specialization preserve stability. The new theorem establishes endpoint equality without needing this extra fact.

## 5. Source and priority disposition

- Primary [arXiv:2102.05900v1 PDF](https://arxiv.org/pdf/2102.05900), p.3, Conjecture 1 and (3), visually inspected 2026-12-04. The domain is \(1\le d\le m\), \(2\le k\le d\), \(p\in[0,\infty]\). Equation (3) is the consecutive normalized wedge-volume Newton inequality at \(p=1\), \(2\le k\le d-1\). Literal orthonormal-only equality is false: e.g. \(m=d=2,\ v_1=2e_1,\ v_2=2e_2\) attain equality for every \(p\), but are not an orthonormal basis. The inequality and corrected equality are established, not a proof of the false literal conjunction. The final publication is Communications in Contemporary Mathematics 24(6) (2022), 2150044, [DOI](https://doi.org/10.1142/S0219199721500449); full final publisher text not independently retrieved. The later thesis restates the same conjecture as 6.9 and Newton as (6.6) ([repository](https://hdl.handle.net/1842/38251)).
- Joós–Lángi [arXiv:2206.03204 PDF](https://arxiv.org/pdf/2206.03204), Theorem 8, p.16, visually checked: full generator-count \(p=2\) is prior, with cube or degenerate equality. The original source itself proves endpoints and special \(p=1\) cases. The Oberwolfach Report 59/2021 Conjecture 3 repeats the square case; it is not a new problem.
- [MO 499360](https://mathoverflow.net/questions/499360/inequalities-between-m-measure-of-parallelotopes), asked 2025-08-20, edited 2025-08-22, exact Q1 (normalized Newton constant) and Q2 (equal-degree product ratios/cube constant) checked. This overlaps (3) at Q1; no duplicate original count suggested.
- [Fradelizi–Madiman–Meyer–Zvavitch, JFA 286 (2024), 110247](https://doi.org/10.1016/j.jfa.2023.110247) cites Brazitikos–McIntyre in its different log-submodularity and Lp-zonoid setting. No located statement of the all-p vector Maclaurin or binomial-count Newton theorem there. Searches for the exact conjecture title, author citations, vector Newton/Lorentzian combinations and subsequent zonoid literature on 2026-12-04 located the known partial cases above, not a complete prior solution. This is favorable scoped priority, not an exhaustive priority certification. The final CCM full text and independent B gate remain outstanding. The new equality theorem and proof method are companions, not extra original counts, and their wider novelty remains to be assessed.

Reference for the Lorentzian operations and criterion: P. Brändén and J. Huh, [Lorentzian polynomials](https://annals.math.princeton.edu/2020/192-3/p04), Annals of Mathematics 192 (2020), 821–891 (Theorem 2.10, Corollary 2.11, Theorem 2.25, Example 2.26, Corollary 2.32).
