# Sharp finite-contrast planar frame bound for volume sampling (Agent 7)

## Source and precise scope

Mark Fornace's Problem 4.7 in Amsel et al., *Linear Systems and Eigenvalue Problems: Open Questions from a Simons Workshop*, arXiv:2602.05394v1, §4.2 (5 February 2026), asks for tightness bounds between the worst-orientation optimal column-subset trace error \(x_k(\lambda)\) and the spectrum-only volume sampling mean \(y_k(\lambda)\). Source: https://arxiv.org/html/2602.05394v1 , equations (15)–(17). A bounded 2026-12-07 search for Problem 4.7, Fornace, volume sampling tightness, and planar frame subset selection found the original, standard volume-sampling bounds, and the OpenTorus problem listing (which reports no v3 update for 4.7), but not the theorem below. This is not exhaustive priority clearance. The nearby Problem 4.6 was solved by Colbrook (arXiv:2607.19282); do not count that as a discovery. No independent reviews yet.

Let \(K\) be real SPD, \(\lambda\) its eigenvalues, \(I\) a \(k\)-set, and
\[
E_K(I)=\operatorname{tr}(K-K_{:,I}K_{I,I}^{-1}K_{I,:}).
\]
Write \(x_k(\lambda)=\max_{K:\operatorname{spec}K=\lambda}\min_{|I|=k}E_K(I)\) over real symmetric matrices, and \(y_k=(k+1)e_{k+1}(\lambda)/e_k(\lambda)\). Maxima exist by compactness of the orthogonal orbit and continuity of finitely many SPD principal inverses. The volume law weights \(I\) by \(\det K_{I,I}/e_k(\lambda)>0\). The identity
\[
\det K_{I,I}E_K(I)=\sum_{j\notin I}\det K_{I+j,I+j}
\]
follows by Schur complements; summing counts every \((k+1)\)-set \(k+1\) times. Thus \(x_k\le y_k\), with equality iff some orientation makes *all* subset errors equal. We do not claim a complete unrestricted answer to 4.7.

## Main theorem: sharp real planar selection

Let \(n\ge3\), \(P=UU^T\) an arbitrary real rank-two orthogonal projection with \(U^TU=I_2\), and \(t>0\). Define
\[
G_n(t)=\frac{2t+4/n}{t^2+4t/n+3/n^2}.
\]
Then there exist distinct indices \(i,j\) such that
\[
\operatorname{tr}(tI_2+P_{\{i,j\},\{i,j\}})^{-1}\le G_n(t).
\tag{1}
\]
Equality for the minimum over pairs is possible iff \(3\mid n\); in that case every attaining frame, up to a common planar rotation/reflection, row signs and row permutation, consists of equally many copies of three equiangular lines with squared row norm \(2/n\). Thus (1) is exact for every positive \(t\) when \(3\mid n\), not merely at large contrast. For other dimensions the compactness argument makes the worst-frame upper bound strictly smaller. A balanced three-line construction gives the explicit lower bound \(G_{3\lfloor n/3\rfloor}(t)\).

### Proof

Write \(v_i\in\mathbb R^2\) for the rows of \(U\), \(w_i=\|v_i\|^2\), and for \(w_i>0\) write \(v_i=\sqrt{w_i}(\cos\theta_i,\sin\theta_i)\), \(z_i=(\cos2\theta_i,\sin2\theta_i)\). From \(\sum_i v_iv_i^T=I_2\) obtain
\[
\sum_i w_i=2,\qquad \sum_i w_i z_i=0.
\tag{2}
\]
Ignore zero rows for the moment, put \(h_i=1/w_i\), and use the centered probability \(p_i=w_i/2\) on the remaining indices. Its \(h\)-mean is \(N/2\le n/2\), where \(N\) counts positive rows.

**Centered atomic coupling lemma.** Any centered probability on finitely many unit-circle points is a convex combination of centered probabilities supported on either an antipodal pair or a triangle containing the origin strictly inside. Indeed, the feasible nonnegative weights obey three linear equalities (mass and two coordinates), so each extreme point has at most three positive entries: otherwise a nonzero signed dependence on the positive support gives two distinct feasible perturbations. An extreme point of support three must be affinely independent. Unit-circle points cannot give support one. For each such centered component \(\alpha\), construct an ordered pair law \(C_{ij}\), with both marginals \(\alpha\), zero diagonal and
\[
\mathbb E_C\sin^2(\theta_i-\theta_j)\ge3/4,\qquad
\mathbb E_C h_i h_j\le H^2,\quad H=\sum_i\alpha_i h_i.
\tag{3}
\]
For an antipodal pair use probability \(1/2\) on each order; the angle term is 1 and the product inequality is AM–GM. For a triangle denote its positive masses by \(a,b,c\). Each is strictly less than \(1/2\), by the strict triangle inequality applied to \(a z_1+b z_2+c z_3=0\). Put \(C_{ij}=(1-2\alpha_\ell)/2\) where \(\ell\) is the missing index. This has the stated marginals. The barycenter identity gives
\[
\|z_i-z_j\|^2=(1-2\alpha_\ell)/(\alpha_i\alpha_j).
\]
Since the squared sine is one-quarter of this distance, its mean is
\[
\frac{a(1-2a)^2+b(1-2b)^2+c(1-2c)^2}{4abc}
=\frac{1-4(ab+bc+ca)+12abc}{4abc}\ge\frac34.
\]
The last step is Schur's cubic: \(1-4(ab+bc+ca)+9abc=\sum_{\rm cyc}a(a-b)(a-c)\). If \(a\ge b\ge c>0\), this sum equals \((a-b)^2(a+b-c)+c(a-c)(b-c)\ge0\), with equality only if \(a=b=c\). For the second assertion of (3), the symmetric \(3\times3\) matrix \(C\) has zero trace and positive determinant \(2C_{12}C_{13}C_{23}\), hence inertia (one positive, two negative). It has \(C\mathbf 1=\alpha\), \(\mathbf 1^TC\mathbf 1=1\). On the \(\alpha\)-mean-zero subspace its quadratic form is negative definite, by this orthogonal (in the \(C\)-form) splitting and inertia. Expanding \(h=H\mathbf 1+h_0\) proves the product inequality, strict unless \(h\) is constant. This proves (3).

For a pair of positive rows let \(s=w_i+w_j\), \(d=w_iw_j\sin^2(\theta_i-\theta_j)\). Its inverse trace is
\[
g_{ij}=(2t+s)/(t^2+ts+d).
\]
Put \(r=1/G_n(t)>0\), \(A=r-t\), \(B=2rt-t^2>0\). If \(g_{ij}\ge G_n(t)\), then
\[
\sin^2(\theta_i-\theta_j)\le A(h_i+h_j)+B h_i h_j.
\tag{4}
\]
The inequality is strict if \(g_{ij}>G_n(t)\). This follows by multiplying the positive denominator and dividing by \(w_iw_j\). With \(q=2/n\), \(r=(t^2+2tq+3q^2/4)/(2t+2q)\), so \(2Aq+B=3q^2/4\) and \(B=t(2tq+3q^2/2)/(2t+2q)>0\). Therefore the convex function \(f(H)=2AH+BH^2\) satisfies \(f(0)=0\), \(f(n/2)=3/4\), and \(f(H)\le(2H/n)(3/4)\) for \(0\le H\le n/2\). This handles either sign of \(A\).

At least one component of the centered decomposition of \(p\) has \(H\le n/2\). If every positive-row pair had \(g_{ij}>G_n(t)\), averaging (4) strictly in that component gives \(3/4\le\mathbb E\sin^2<f(H)\le3/4\) using (3). Contradiction. Thus (1) holds, including frames with zero rows.

For equality of the minimum, (4) holds non-strictly for every pair. Every component must have \(H\ge n/2\), since for \(H<n/2\) the secant bound is strict. The average of their means is \(N/2\le n/2\); hence \(N=n\) and all components of positive mixture weight have \(H=n/2\). Equations (3) and (4) must be equalities. There can be no antipodal component; every triangle component is equilateral in the doubled-angle circle, with all its \(h_i=n/2\) (use \(B>0\) and negative definiteness). Every positive row occurs in some such component, so all \(w_i=2/n\). Now (4) says every pair has squared sine at most \(3/4\), equivalently \(z_i\cdot z_j\ge-1/2\). Fix the three points of one equilateral component. The three half-planes \(z\cdot z_j\ge-1/2\) intersect in their equilateral triangle; strict convexity of the unit disk implies its only unit-circle points are the three vertices. All doubled directions belong to those vertices. By (2) their counts are equal, implying \(3\mid n\). Conversely equal repeated weights on these directions satisfy (2), and the cross-direction pairs have \(g_{ij}=G_n(t)\), same-direction pairs larger. This proves the full equality classification.

For any \(n\), take three equiangular lines with positive counts as balanced as possible, giving each line total row weight \(2/3\). All squared row norms are at most \(2/(3\lfloor n/3\rfloor)\), and squared pair sine is at most \(3/4\). For fixed weights, the inverse trace decreases with squared sine. For fixed directions, it decreases with each weight: the two eigenvalues agree with those of \(tI_2+v_iv_i^T+v_jv_j^T\), which increases in PSD order with either weight. Therefore every pair inverse trace is at least \(G_{3\lfloor n/3\rfloor}(t)\).

## Consequences for Problem 4.7

### 1. Two large eigenvalues, arbitrary finite contrast, k=2

Take \(\lambda=(a+b,a+b,a,\ldots,a)\), \(a,b>0\), \(n\ge3\). Then \(K=aI+bP\) and \(K^2=(2a+b)K-a(a+b)I\). By cyclic trace,
\[
E_K(I)=\operatorname{tr}K-\operatorname{tr}(K_{I,I}^{-1}(K^2)_{I,I})
=(n-4)a+a(a+b)\operatorname{tr}K_{I,I}^{-1}
\]
for \(|I|=2\). Consequently
\[
X_n(a,b)=(n-4)a+a(a+b)\frac{2a+4b/n}{a^2+4ab/n+3b^2/n^2}
\tag{5}
\]
is an upper bound on \(x_2\), exact precisely for \(3\mid n\). The lower bound is the same expression with \(n\) retained in \((n-4)a\) and \(3\lfloor n/3\rfloor\) substituted for \(n\) in the fraction. Equality frames are exactly those in (1). From the spectrum,
\[
e_2=\binom n2a^2+2(n-1)ab+b^2,\quad
e_3=\binom n3a^3+(n-1)(n-2)a^2b+(n-2)ab^2.
\]
Direct expansion yields
\[
y_2-X_n(a,b)=
\frac{a b^2(a+b)(n-3)(an+2b)}
 {(an+b)(an+3b)e_2}.
\tag{6}
\]
Hence \(x_2<y_2\) for every \(n>3\) and every nonzero contrast \(b\). In dimensions divisible by 3 the exact gap is (6). In those dimensions, as \(b/a\to\infty\), \(x_2/a\to7n/3-4\), \(y_2/a\to3n-6\), so \(x_2/y_2\to(7n-12)/(9n-18)\), approaching \(7/9\) as \(n\to\infty\). The same \(7/9\) ratio holds along arbitrary dimensions in the iterated limit (contrast first) by the balanced lower construction.

### 2. Two small eigenvalues, codimension two

For \(L=K^{-1}=aI+bP\) with rank-two \(P\), the complement \(J=[n]\setminus I\) has residual principal block \(L_{J,J}^{-1}\), by the standard block inverse formula; all other blocks of the residual vanish. Thus for \(k=n-2\),
\[
x_{n-2}(\lambda)\le\frac{2a+4b/n}{a^2+4ab/n+3b^2/n^2},
\]
exact iff \(3\mid n\), with the same balanced lower construction and equality characterization. Here \(\lambda\) has two copies of \(1/(a+b)\) and \(n-2\) copies of \(1/a\). With \(\mu_i=1/\lambda_i\), \(y_{n-2}=(n-1)e_1(\mu)/e_2(\mu)\), by complementing elementary symmetric terms.

### 3. Complete equality criterion for arbitrary two-level spectra at k=2 or k=n−2

For real SPD \(M\) with exactly two eigenvalues \(u,v>0\) (both present), \(M^2=(u+v)M-uvI\). Suppose every pair principal inverse trace is the same \(C>0\). Write \(d_i=M_{ii}\), \(T=\operatorname{tr}M\), \(c=1/C\). The pair equation gives \(M_{ij}^2=d_i d_j-c(d_i+d_j)\) for \(i\ne j\). Summing entries of \(M^2\) rowwise,
\[
[T-c(n-2)-(u+v)]d_i=cT-uv.
\]
If the coefficient on the left vanished, then \(cT=uv\), so \(T(T-u-v)=(n-2)uv\). But for \(n\ge3\), writing \(m=\min(u,v)>0\), \(T-u-v\ge(n-2)m\) and \(T>\max(u,v)\), so \(T(T-u-v)>(n-2)uv\). Thus \(d_i=T/n\) for every \(i\) and every off-diagonal entry has equal absolute value. Conversely these conditions make every pair inverse trace equal.

Apply this to \(M=K\) for \(k=2\) via the quadratic identity in §1 (valid for arbitrary multiplicities), and \(M=K^{-1}\) for \(k=n-2\) via §2. By the positive DPP weights, \(x_k=y_k\) iff an orientation has all errors equal. Equivalently a real rank-\(r\) orthogonal projection with constant diagonal and constant absolute off-diagonal exists, where \(r\) is either eigenvalue multiplicity. This is exactly existence of a real equiangular tight frame of \(n\) equal-norm vectors in \(\mathbb R^r\): write \(P=UU^T\), then its rows, normalized by \(\sqrt{n/r}\), have equal absolute pair inner products and frame operator \(nI_r/r\); the converse is immediate. Complementary ranks give equivalent projection criteria. Thus the spectrum-only volume average is strictly unattainable for all two-level profiles whose multiplicities do not admit such an ETF. In particular real rank two permits at most three equiangular distinct lines, since the doubled directions have constant pair dot product and affinely independent points in a plane have cardinality at most three. For \(n>3\) no rank-two ETF exists (repeated lines would force all lines equal), consistent with (6). The rank-two three-line *repeated* optimizer of (1) is not an ETF for \(n>3\).

### 4. The other universal endpoint, k=1

For every positive spectrum \(x_1=y_1\) (not only the source's \(k=n-1\) case). Set \(c=\sum\lambda_i^2/\sum\lambda_i\). The real symmetric matrix \(K^2-cK\) has trace zero, so by real Schur–Horn there is an orthogonal conjugation with zero diagonal (alternatively choose successive unit vectors of zero quadratic form and induct on the trace-zero orthogonal compression). In that orientation \((K^2)_{ii}/K_{ii}=c\) for every \(i\), hence every singleton error is \(\operatorname{tr}K-c=2e_2/e_1=y_1\). This uses only a classical diagonal-balancing theorem and is not claimed individually novel.

## Verification and next obligations

The main proof is analytic; no numerical optimization decisions are used. The adjacent Lean file checks the exact Schur factorization, cubic moment, coefficient equation, secant polynomial and gap identity over Rat, with only propext, Classical.choice and Quot.sound; this is algebraic corroboration, not end-to-end formalization of the real geometry or matrix proof. Local Lean 4.36.0-rc2 accepted all six declarations. The open general problem still requires useful uniform or spectrum-sensitive comparisons for interior k beyond these two-level cases; exact finite n not divisible by three and negative rank-two shift are natural next steps. Independently review the centered-coupling bound, equality classification and external priority before any verified status or count.
