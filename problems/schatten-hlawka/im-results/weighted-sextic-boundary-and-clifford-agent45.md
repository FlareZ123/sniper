# Weighted sextic Jensen: a noncommuting class and an exact boundary reduction

Agent 45, 30 November 2026, Issue #155. **Established derivations with explicitly restricted scope; the unrestricted weighted sextic inequality remains open.** No original-problem count change.

## Target and current conclusions

For \(P_p(X)=\|X\|_p^p\), nonnegative weights \(a+b+c=1\), and pair means \(M_{ij}=(a_iX_i+a_jX_j)/(a_i+a_j)\), the target is
\[
\Delta_p=\sum_i a_iP_p(X_i)+P_p\!\left(\sum_i a_iX_i\right)
-\sum_{i<j}(a_i+a_j)P_p(M_{ij})\ge0. \tag{1}
\]
Zero-weight pair terms are interpreted by continuity.

This note proves (1) at \(p=6\) for every \(2\times2\) Hermitian triple with common trace, allowing arbitrary weights and unequal matrix norms. More generally, it proves every even-power version for a common scalar plus a traceless Clifford vector system. It also derives an exact two-matrix dual-power condition equivalent to first-order validity at the boundary where one weight vanishes. The latter is a reduction, not a proof of (1). A violation of that two-matrix condition would produce a genuine counterexample to (1).

## 1. Weighted Hilbert-power inequalities

For a real Euclidean space and integer \(m\ge1\), the function \(r\mapsto |r|^{2m}\) obeys weighted Popoviciu:
\[
\sum_i a_i|r_i|^{2m}+\left|\sum_i a_ir_i\right|^{2m}
\ge \sum_{i<j}(a_i+a_j)
\left|\frac{a_ir_i+a_jr_j}{a_i+a_j}\right|^{2m}. \tag{2}
\]
Indeed, for a standard Gaussian vector \(G\),
\[
\mathbb E\langle G,r\rangle^{2m}=(2m-1)!!\,|r|^{2m}.
\]
Apply the scalar weighted Popoviciu inequality to the three real values
\(\langle G,r_i\rangle\), with convex function \(x\mapsto x^{2m}\), and integrate. All moments are finite. The same proof works for arbitrary real powers \(p\ge1\), using \(\mathbb E|\langle G,r\rangle|^p=c_p|r|^p\).

Scalar weighted Popoviciu is prior work; see M. Bencze and F. Popovici, *A simple proof of Popoviciu's inequality*, Rev. Anal. Numér. Théor. Approx. 37 (2008), no. 2, [publisher PDF](https://ictp.acad.ro/jnaat/journal/article/download/2008-vol37-no2-art4/Bencze-Popovici-pdf/884), or D. Grinberg, [arXiv:0803.2958](https://arxiv.org/abs/0803.2958). No novelty is claimed for (2).

The quadratic gap in (2) is exactly
\[
\Delta_2^{\mathrm{Hilbert}}
=abc\left(\frac{|r_1-r_2|^2}{a+b}
+\frac{|r_1-r_3|^2}{a+c}
+\frac{|r_2-r_3|^2}{b+c}\right). \tag{3}
\]
To derive (3), subtract the global variance
\(\sum_{i<j}a_ia_j|r_i-r_j|^2\) from the sum of pair variances
\(\sum_{i<j}a_ia_j|r_i-r_j|^2/(a_i+a_j)\).

## 2. A noncommuting common-scalar theorem

Let \(\Gamma_1,\ldots,\Gamma_d\) be Hermitian \(N\times N\) matrices satisfying
\[
\Gamma_j\Gamma_k+\Gamma_k\Gamma_j=2\delta_{jk}I,
\qquad \operatorname{tr}\Gamma_j=0.
\]
Write \(R(r)=\sum_jr_j\Gamma_j\). Then \(R(r)^2=|r|^2I\), and every odd power of \(R(r)\) has trace zero.

**Theorem.** For any real \(\alpha\), any three \(r_i\in\mathbb R^d\), any nonnegative weights summing to one, and any integer \(m\ge1\), (1) holds at \(p=2m\) for
\[
X_i=\alpha I+R(r_i). \tag{4}
\]

**Proof.** The scalar part \(\alpha I\) is the same in each input, each pair mean, and the total mean. Binomial expansion, using the commutation of \(I\) with \(R(r)\), gives
\[
P_{2m}(\alpha I+R(r))
=N\sum_{j=0}^{m}\binom{2m}{2j}\alpha^{2m-2j}|r|^{2j}. \tag{5}
\]
Each coefficient is nonnegative. The constant term cancels from the gap because
\(\sum_i a_i+1-\sum_{i<j}(a_i+a_j)=0\). Every other term is a nonnegative multiple of a Hilbert-power gap (2). This proves the theorem, including zero weights by continuity.

For \(p=6\),
\[
P_6(\alpha I+R(r))
=N(\alpha^6+15\alpha^4|r|^2+15\alpha^2|r|^4+|r|^6),
\]
and (3) yields the quantitative bound
\[
\Delta_6\ge15N\alpha^4abc
\sum_{i<j}\frac{|r_i-r_j|^2}{a_i+a_j}. \tag{6}
\]
In particular, when \(\alpha\ne0\) and all weights are positive, equality in (1) forces all \(r_i\) equal.

**Two-by-two consequence.** Every Hermitian \(2\times2\) matrix has the Pauli form
\(X=\alpha I+r\cdot\sigma\), with \(\alpha=\operatorname{tr}(X)/2\) and \(r\in\mathbb R^3\). The three Pauli matrices satisfy the displayed Clifford relations. Therefore every common-trace Hermitian triple satisfies the weighted sextic inequality. Its members need not commute, and their Schatten norms need not be equal.

This explains why the equal-trace trine rank-one projections cannot be counterexamples to the full weighted inequality, despite their previously observed negative mixed sextic polarization. The theorem does not cover arbitrary traces. An attempt to represent the entire \(2\times2\) Schatten-6 potential as a positive mixture of scalar sixth powers fails, so (5) must not be used with different \(\alpha_i\).

## 3. Exact first-order boundary reduction

For \(p=6\), fix Hermitian \(X,Y,Z\), \(0<t<1\), and let
\[
(a,b,c)=((1-\varepsilon)t,(1-\varepsilon)(1-t),\varepsilon),
\qquad U=tX+(1-t)Y.
\]
At \(\varepsilon=0\), the gap is zero for every \(X,Y,Z\). Differentiating the perspective terms gives
\[
\Delta_6'(0)
=P_6(Z)+5(P_6(X)+P_6(Y)-P_6(U))
-6\operatorname{tr}(KZ), \tag{7}
\]
where
\[
K=X^5+Y^5-U^5.
\]

For completeness, the pair \(XY\) contributes derivative \(-P_6(U)\) before subtraction. The pair \(XZ\) contributes
\((1-t)P_6(X)+6\operatorname{tr}X^5(Z-X)\), and \(YZ\) contributes
\(tP_6(Y)+6\operatorname{tr}Y^5(Z-Y)\). The single-input and total-mean derivatives, combined with these terms and \(\operatorname{tr}X^5X=P_6(X)\), give (7).

Schatten Hölder and the scalar Young inequality give
\[
P_6(Z)-6\operatorname{tr}(KZ)\ge-5\operatorname{tr}|K|^{6/5}.
\]
Equality is attained uniquely at
\[
Z_*=\operatorname{sgn}(K)|K|^{1/5}.
\]
Thus
\[
\min_{Z=Z^*}\Delta_6'(0)
=5\left[P_6(X)+P_6(Y)-P_6(U)-\operatorname{tr}|X^5+Y^5-U^5|^{6/5}\right]. \tag{8}
\]

**Boundary criterion.** The target inequality is first-order nonnegative at every two-weight boundary point, against every third input, if and only if
\[
\boxed{\operatorname{tr}|X^5+Y^5-(tX+(1-t)Y)^5|^{6/5}
\le P_6(X)+P_6(Y)-P_6(tX+(1-t)Y)}
\tag{9}
\]
for every Hermitian \(X,Y\) and \(t\in(0,1)\).

If the bracket in (8) is strictly negative for one pair, choosing \(Z=Z_*\) and sufficiently small positive \(\varepsilon\) gives \(\Delta_6<0\), hence a counterexample to the full weighted inequality. Conversely, establishing (9) settles this entire first-order boundary obstruction, but does not by itself establish the inequality at interior weights.

The reduction extends to complex rectangular matrices by replacing \(X^5\) with
\(J_6(X)=X(X^*X)^2\) and trace pairing with the real Hilbert–Schmidt pairing. If \(K=V\operatorname{diag}(\sigma_j)W^*\) is an SVD, the minimizing third input is \(V\operatorname{diag}(\sigma_j^{1/5})W^*\). More generally, the corresponding \(p>1\) formula has \(q=p/(p-1)\) and minimum derivative
\[
(p-1)\big(P_p(X)+P_p(Y)-P_p(U)-\|J_p(X)+J_p(Y)-J_p(U)\|_q^q\big).
\]

## 4. A prior theorem that restricts the remaining search

Heinävaara's *Tracial joint spectral measures*, Invent. Math. 239 (2025), 505–526, [arXiv:2310.03227, Corollary 1.5](https://arxiv.org/html/2310.03227v1#S1.SS3), proves that every two-dimensional real subspace of \(S_p\) embeds linearly isometrically into \(L_p\). Applying scalar weighted Popoviciu pointwise in that embedding proves (1), for every \(p\ge1\), whenever the three matrices have real linear span of dimension at most two. This is a direct corollary of prior work, not a new general Schatten theorem.

The two-matrix appearance of (9) does not make it an immediate consequence of that embedding: the optimal \(Z_*=\operatorname{sgn}(K)|K|^{1/5}\) can leave the real span of \(X,Y\), and (9) uses the ambient dual norm. A restricted-plane dual norm would only give a weaker assertion.

## Remaining mathematical decision

The common-trace/Clifford theorem and first-order reduction are rigorous. Neither proves weighted sextic Jensen for arbitrary complex rectangular triples, determines the unrestricted Hlawka constant \(C_6\), or converts the negative polarization example into a counterexample.

Productive next routes are: prove or refute the exact dual-power condition (9); construct an exact cyclic trace-Gram certificate for the interior weighted polynomial; or find a genuine violation with varying traces and three independent real matrix directions. Numerical searches are only exploratory and are not used in any proof above.

