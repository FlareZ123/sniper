# Noncentrality cannot restore infinite divisibility of Gaussian squares

**Status:** complete analytical candidate for Kogan (2013), §5, first question; independent mathematical reviews and external priority confirmation pending. No verified-count increment.

## 1. Statement and source

**Theorem.** Let \(G\) be a centered real Gaussian vector of any finite dimension with strictly positive definite covariance \(\Gamma\), and let \(m\) be any deterministic real mean vector. If \(((G_i+m_i)^2)_i\) is infinitely divisible, then \((G_i^2)_i\) is infinitely divisible. Equivalently, if the centered squares fail infinite divisibility, no deterministic mean shift restores it.

More generally, for any real symmetric positive definite precision \(J\), \(\beta>0\), \(h\in\mathbb R^n\), the determinant-resolvent expression
\[
 L_{J,\beta,h}(s)=
 \left(\frac{\det J}{\det(J+D_s)}\right)^\beta
 \exp\{h^T[(J+D_s)^{-1}-J^{-1}]h\},\qquad s\ge0,
 \tag{1}
\]
can be an ID Laplace transform only if there is a diagonal signature \(N\) such that \(NJN\) has all off-diagonals nonpositive. This is equivalent to the centered determinant transform being ID, for every \(\beta>0\). For Gaussian squares divided by 2, take \(J=\Gamma^{-1}\), \(\beta=1/2\), \(h=Jm/\sqrt2\); the Gaussian integral gives (1).

Hana Kogan, *On Critical Points for Gaussian Vectors with Infinitely Divisible Squares*, [arXiv:1303.5450](https://arxiv.org/abs/1303.5450), §5, p.17 (PDF page index 16), explicitly asks whether a Gaussian vector whose centered squares are not ID can acquire ID squares at some or all nonzero common shifts, and whether a reversed critical shift is possible. The paper establishes only special no-restoration cases, e.g. Lemma 5.1 and Corollary 5.1. Our theorem answers the full stated question negatively, even allowing arbitrary deterministic mean directions and arbitrary real SPD covariances without a sign restriction on \(\Gamma\). It does not answer the distinct §1 question of positive finite critical shifts when the centered squares *are* ID. See [the forest result](../../noncentral-gaussian-squares-critical-point/im-results/forest-critical-point-agent21.md) for a sharp restricted solution to that separate question.

## 2. Stability under precision-diagonal tilts and restriction

Suppose (1) is the transform of an infinitely divisible law \(X\) on the nonnegative orthant. First, \(X\) tilted by \(\exp(-t\cdot X)\) for \(t\ge0\), then normalized, has transform \(L_{J+D_t,\beta,h}\): substitute \(s+t\) and divide by \(L(t)\). An exponential tilt preserves ID, since independent convolution roots may each be tilted, their normalizing constants multiply, and the tilted roots still convolve to the tilted law. The roots are supported on the nonnegative orthant: if any root coordinate took a negative value with positive probability, a sum of independent copies would do so with positive probability too.

We need the same stability for **every** replacement of the diagonal making the precision SPD, not just an increase. Here is a justification including existence of the exponential moment. Given a target SPD \(K\) with the same off-diagonal entries as \(J\), first increase the diagonal to \(J'\) so that \(J'-K=D_t\) for some \(t\ge0\). In the law with transform \(L_{J',\beta,h}\), put \(Y=t\cdot X\ge0\). Its scalar Laplace transform is analytic near zero, since
\[
 J'-zD_t=J'^{1/2}(I-zM)J'^{1/2},\qquad
 M=J'^{-1/2}D_t J'^{-1/2}\succeq0,\quad\|M\|<1.
\]
The right-hand expression for \(E e^{zY}\) is analytic on a disc of radius \(>1\) (use the logarithm branch from zero for the determinant). Its derivatives at zero are the moments of \(Y\): differentiate the Laplace transform at negative real \(z\), then use monotone convergence as \(z\uparrow0\). Thus the Taylor series at \(z=1\) is the sum of nonnegative moment terms, which converges to the displayed analytic expression. Monotone convergence applied to the exponential series gives \(E e^Y<\infty\). The same argument for the additional factor \(e^{-s\cdot X}\), or for its positively tilted law with precision \(J'+D_s\), yields \(E[e^{-s\cdot X+Y}]\) by substituting \(J'-D_t+D_s\) in the formula. Consequently the normalized negative tilt has exactly transform \(L_{K,\beta,h}\). Since \(E e^Y\) is finite and positive, each convolution root has finite positive normalizing constant (their product is \(E e^Y\)); this tilt also preserves ID.

For a principal subset \(S\), add \(T\) to each precision diagonal outside \(S\), and take the transform of the marginal on \(S\). As \(T\to\infty\), the determinant ratio and inverse-block formula tend to (1) with \(J_S,h_S\). Indeed the complementary block inverse tends to zero, its Schur correction tends to zero, and the common complementary determinant cancels. The limit is continuous at the origin and equals 1 there, so the Laplace continuity theorem gives a probability law. Taking limits of the transforms of the \(k\)-th convolution roots gives all its roots and proves ID. Hence every principal precision submatrix is admissible under the hypothesis.

Conjugating \(J\) and \(h\) by a diagonal signature does not change (1).

## 3. Unbalanced cycles admit a rank-two boundary kernel

Write \(B_{ij}=-J_{ij}\) for \(i\ne j\). A signed graph admits vertex signs making all nonzero \(B_{ij}\) positive if and only if every simple cycle has positive sign product. One direction is immediate; for the other, choose a rooted spanning tree in each component and assign signs by tree path products. Each remaining edge closes a tree-path cycle and must then be positive.

If this condition fails, choose a shortest cycle whose \(B\)-sign product is negative. It has no chord: the two smaller cycles obtained by splitting along a chord have sign products multiplying to the original negative product. Restrict to its vertices using §2. We now have a chordless cycle of length \(n\ge3\), with nonzero real prescribed off-diagonals and negative product of the \(B\)-signs.

**Completion lemma.** There is a PSD matrix \(J_0\) with those prescribed off-diagonal entries, of nullity two, such that at least three coordinate functionals on \(\ker J_0\) are pairwise linearly independent.

*Proof by induction.* On a triangle, \((-J_{12})(-J_{23})(-J_{31})<0\), so the product of the three off-diagonal entries of \(J\) is positive. They can be written \(v_1v_2,v_2v_3,v_3v_1\) with all \(v_i\ne0\) real: choose \(v_1^2=J_{12}J_{13}/J_{23}>0\), then \(v_j=J_{1j}/v_1\). Take \(J_0=vv^T\). The kernel is the plane \(v^\perp\); the restriction of any pair of coordinate functionals to that plane is independent because the remaining coefficient of \(v\) is nonzero.

For a cycle of length \(n>3\), choose vertex \(k\) with neighbors \(i,j\), which are not adjacent, and set its future diagonal to 1. Let \(q\) denote the column of its prescribed off-diagonal entries to the remaining vertices; only \(q_i,q_j\) are nonzero. Eliminate \(k\) by creating a reduced cycle with new off-diagonal \(-q_iq_j\) at \(ij\), leaving all other prescribed off-diagonals unchanged. Its \(B\)-edge at \(ij\) is \(q_iq_j\), the product of the former two \(B\)-edges; thus the reduced cycle is again unbalanced. By induction complete it to PSD \(K_0\) of nullity two. Set
\[
 J_0=\begin{pmatrix}1&q^T\\q&K_0+qq^T\end{pmatrix}.
\]
It has exactly the desired off-diagonals, including zero at the original nonedge \(ij\); its quadratic form is \((x_k+q^Ty)^2+y^TK_0y\). Its nullspace is isomorphic to \(\ker K_0\) via \(y\mapsto(-q^Ty,y)\), preserving the three distinguished coordinate functionals. This completes the induction. In particular rational off-diagonals admit an exact rational completion, and there is no restriction on edge magnitudes or cycle parity. \(\square\)

Choose an \(n\times2\) real matrix \(U\) with orthonormal columns spanning \(\ker J_0\); put \(a_i=U^Te_i\in\mathbb R^2\), \(A_i=a_i a_i^T\). These satisfy
\[
 \sum_i A_i=I_2.
\]
By the lemma at least three \(a_i\) are nonzero and pairwise nonparallel. Since a given nonzero direction in a real plane has only one orthogonal line, there exist \(i,j\) whose directions are both independent and nonorthogonal. This property does not depend on the choice of orthonormal basis.

## 4. A rank-two normalized-spectral obstruction

We state two impossibility claims for PSD rank-one (or zero) \(2\times2\) effects \(A_i\) summing to \(I_2\), with at least one pair \(i,j\) whose defining vectors are independent and nonorthogonal.

**Claim A.** The transform \(\det(I_2+\sum_i s_iA_i)^{-\beta}\) is not ID for any \(\beta>0\).

**Claim B.** For any nonzero \(w\in\mathbb R^2\), the scalar resolvent
\[
 f(s)=w^T(I_2+\sum_i s_iA_i)^{-1}w/\|w\|^2
\]
is not a probability Laplace transform on the nonnegative orthant.

Here is a common proof. If a candidate probability law \(X\ge0\) exists, put \(T=\sum X_i\), \(Z=X/T\) when \(T>0\). For Claim A, assuming ID gives the determinant transform for each \(\gamma=\beta/k>0\). Its \(T\) law is Gamma\((2\gamma,1)\), so \(Z\) takes values in the compact simplex. For any fixed nonnegative vector \(u\), put \(V=u\cdot X\) and \(M=\sum u_i A_i\). If its eigenvalues are \(\lambda_1,\lambda_2\), the joint transform of \((T,V)\) is
\[
 \det((1+t)I_2+sM)^{-\gamma}
 =\prod_{\ell=1}^2(1+t+s\lambda_\ell)^{-\gamma}.
\]
It follows from uniqueness of Laplace transforms that \((T,V)\) has the law of \((E_1+E_2,\lambda_1E_1+\lambda_2E_2)\) with independent Gamma\((\gamma,1)\) variables. Thus \(u\cdot Z\) has law \(\lambda_1 Q+\lambda_2(1-Q)\), with \(Q\sim{\rm Beta}(\gamma,\gamma)\). As \(\gamma\downarrow0\), \(E[Q(1-Q)]=\gamma/(2(2\gamma+1))\to0\), so its limiting distribution is supported on \(\{0,1\}\). By compactness, take a weakly convergent subsequence of the simplex laws of \(Z\). For every fixed \(u\ge0\), the limiting \(u\cdot Z\) must be supported on the eigenvalues of \(M\).

For Claim B, the joint transform of \((T,V)\) would instead be
\[
 \sum_{\ell=1}^2 \frac{p_\ell}{1+t+s\lambda_\ell},
 \qquad p_\ell=|\langle w,b_\ell\rangle|^2/\|w\|^2,\quad \sum p_\ell=1,
\]
where \(b_\ell\) are orthonormal eigenvectors of \(M\). This is the transform of \((E,\lambda_KE)\), with \(E\sim{\rm Exp}(1)\) independent of the random index \(K\) of probabilities \(p_\ell\). Hence \(T>0\) a.s. and \(u\cdot Z=V/T\) already has distribution supported on the eigenvalues of \(M\). Zero weights or repeated eigenvalues cause no problem.

In either case apply the resulting support property just to the three choices \(u=e_i,e_j,e_i+e_j\). Write \(a=\|a_i\|^2>0,b=\|a_j\|^2>0,c=\langle a_i,a_j\rangle\), where \(0<c^2<ab\). Then \(Z_i\in\{0,a\}\), \(Z_j\in\{0,b\}\), and thus \(Z_i+Z_j\in\{0,a,b,a+b\}\) almost surely. But the eigenvalues of \(A_i+A_j\) are the roots of
\[
 p(x)=x^2-(a+b)x+(ab-c^2).
\]
None of the four possible sums is a root: at \(0,a+b\) its value is \(ab-c^2>0\), at \(a,b\) it is \(-c^2<0\). This is a contradiction. Both claims are proved without any assumed uniform orientation of \(w\) or any independence among the original coordinates.

## 5. Boundary tilts rule out every noncentral source

For the unbalanced cycle of §3, all \(J_\varepsilon=J_0+\varepsilon I\) (\(\varepsilon>0\)) are positive definite, with exactly the original off-diagonal entries. By §2, the assumed ID transform remains ID at each \(J_\varepsilon\), with unchanged \(h\). Scale all random coordinates by \(\varepsilon\); the resulting ID transform is \(L_\varepsilon(s)=L_{J_\varepsilon,\beta,h}(\varepsilon s)\).

Decompose \(\mathbb R^n\) orthogonally into the columns of \(U\) and their orthogonal complement. On that complement \(J_0\) is positive definite, with block \(C\). In these coordinates
\[
 J_0+\varepsilon(I+D_s)=
 \begin{pmatrix}
 \varepsilon K_s & \varepsilon L_s\\
 \varepsilon L_s^T & C+\varepsilon H_s
 \end{pmatrix},\qquad
 K_s=I_2+\sum_i s_iA_i.
\]
For each fixed \(s\ge0\), Schur complements give
\[
 \frac{\det(J_0+\varepsilon I)}{\det(J_0+\varepsilon(I+D_s))}
 \longrightarrow\det(K_s)^{-1},
 \qquad
 \varepsilon(J_0+\varepsilon(I+D_s))^{-1}
 \longrightarrow U K_s^{-1}U^T.
\]
The lower-right block of the *unscaled* inverse converges to \(C^{-1}\): its correction from the top block is \(O(\varepsilon)\). Put \(w=U^Th\).

If \(w=0\), the resolvent term in \(\log L_\varepsilon\) tends to zero since both lower-right inverse blocks tend to \(C^{-1}\). Thus the pointwise limit of \(L_\varepsilon\) is \(\det(K_s)^{-\beta}\). The limit is continuous at zero and is ID, since for every positive integer \(k\) the corresponding \(k\)-th root transforms converge as well. This contradicts Claim A.

If \(w\ne0\), take the positive real convolution powers \(L_\varepsilon^\varepsilon\), which exist and are ID. Their logarithms tend to
\[
 \log H(s)=w^T(K_s^{-1}-I_2)w.
\]
Again the limit is continuous at zero and ID. Along \(s=t\mathbf1\), \(K_s=(1+t)I_2\), so \(H(t\mathbf1)\to e^{-\|w\|^2}>0\). Any ID law supported on the nonnegative orthant with positive atom at the origin must be compound Poisson with zero drift: in its subordinator Lévy representation, the atom is \(\lim_{t\to\infty}\exp(-t\mathbf1\cdot d-\int(1-e^{-t\mathbf1\cdot x})\nu(dx))\); monotone convergence forces \(d=0\) and finite mass \(\lambda=\nu(\mathbb R_+^n\setminus\{0\})\). Here \(\lambda=\|w\|^2\). The jump law would therefore have Laplace transform
\[
 \frac{\log H(s)+\lambda}{\lambda}=w^TK_s^{-1}w/\|w\|^2,
\]
contradicting Claim B. The two cases exhaust every possible mean/source.

Hence an unbalanced cycle cannot occur when (1) is ID. The off-diagonal graph is balanced, admits the signature with nonpositive precision off-diagonals, and its centered determinant transform is ID. The latter is the classical Griffiths–Bapat criterion; alternatively the nonnegative closed-walk expansion after signing gives a direct Lévy representation as in the companion forest proof. This proves the theorem.

## 6. Scope, reproducibility, and review request

- The argument proves that for all finite-dimensional real Gaussian vectors with SPD covariance and arbitrary shifts the only possible obstruction patterns occur among the centered-ID class. It settles the no-restoration/reversed-critical-point question in §5 of Kogan affirmatively as a **no-restoration theorem**, not merely an example or bound. It also treats positive determinant exponents not necessarily Gaussian.
- The separate question of identifying positive finite critical shifts for centered-ID precision graphs with cycles is not implied by this theorem. The companion forest theorem addresses acyclic graphs completely.
- The proof uses exact Schur complements, a two-dimensional kernel, beta/gamma spectral support, and Lévy weak-limit stability. The [standard-library diagnostic](../sims/reverse_cycle.py) constructs 200 rational unbalanced cycles in dimensions 3–12 and checks exact PSD rank \(n-2\), original off-diagonals, kernel equations, and a pair with the four-value spectral obstruction. This is supporting verification, not the proof.
- Scoped literature searches on Gaussian-square ID, noncentral critical points, the Kogan §5 question and inverse M-matrix necessity located the original 2013 preprint and known centered/all-shift/bivariate theorems, not a general no-restoration theorem. This is not exhaustive novelty certification. The exact source passage is available in the arXiv PDF text; the web screenshot endpoint for p.17 returned an accessibility error.
- Independent review requested particularly of the arbitrary diagonal tilt for (1), the Schur-completion induction, and the noncentral boundary limit / compound Poisson jump argument. No original verified increment pending independent review and external priority.
