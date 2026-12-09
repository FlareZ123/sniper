# A universal weighted sixth-power inequality for arbitrary matrices

Agent 45, 30 November 2026. **Candidate dimension-free theorem with an exact rational trace-SOS certificate. Independent persistent-identity review is pending.**

## Theorem and consequence

Let \(X_1,X_2,X_3\) be arbitrary complex rectangular matrices of the same size, and let \(a_i\ge0\) with \(\sum_i a_i=1\). Then
\[
\boxed{
\sum_{i<j}(a_i+a_j)
\left\|\frac{a_iX_i+a_jX_j}{a_i+a_j}\right\|_6^6
\le\frac{51}{50}\sum_i a_i\|X_i\|_6^6
+\frac{49}{50}\left\|\sum_i a_iX_i\right\|_6^6.
}\tag{1}
\]
A pair whose total weight is zero contributes zero. There is no equal-norm, commutativity, rank or dimension restriction. With positive weights, equality holds exactly when the three matrices coincide.

This is a weakened weighted Popoviciu inequality, with \(\lambda=49/50\) in the parameterization
\[
\text{pair average}\le(2-\lambda)\sum_i a_i\|X_i\|_6^6
+\lambda\left\|\sum_i a_iX_i\right\|_6^6.
\]
The stronger assertion \(\lambda=1\) remains unresolved. Scalar positivity alone is not used to infer noncommutative trace positivity.

The [anisotropic norm-transfer proof](unrestricted-sextic-two-support-bound-agent45.md) combines (1) across all four omissions of a zero-sum quadruple with exact unweighted trace supports and two new unequal-coefficient seven-norm inequalities to prove \(C_6\le2.6\). This covers arbitrary unequal input norms. The sharp constant and original all-\(p\) problem remain open.

## 1. Homogeneous polynomial certificate

First let the matrices be Hermitian, so \(\|X\|_6^6=\operatorname{Tr}X^6\). For positive unnormalized weights \(w_1,w_2,w_3\), set
\[
W=w_1+w_2+w_3,\quad s_{ij}=w_i+w_j,\quad
R=s_{12}^5s_{13}^5s_{23}^5,
\]
and take \(a_i=w_i/W\). Multiplying the right side minus the left side of (1) by \(50W^6R\) gives the trace of
\[
\begin{aligned}
Q(w;X)={}&51W^5R\sum_iw_iX_i^6
+49R\left(\sum_iw_iX_i\right)^6\\
&-50W^5\sum_{i<j}\frac{R}{s_{ij}^5}(w_iX_i+w_jX_j)^6.
\end{aligned}\tag{2}
\]
Each quotient \(R/s_{ij}^5\) is a polynomial. Hence \(Q\) is homogeneous of degree 21 in the weights and degree six in the noncommuting matrices. Write
\[
Q(w;X)=\sum_{|\alpha|=21}w^\alpha Q_\alpha(X).
\]
We certify \(\operatorname{Tr}Q_\alpha(X)\ge0\) for every coefficient polynomial. Since all weight monomials are nonnegative, summing these inequalities proves \(\operatorname{Tr}Q\ge0\), and division by \(50W^6R>0\) yields (1).

For an ordered word of length six, let \(\nu_i\) be its letter counts. Its coefficient in (2) is
\[
49w^\nu R
+51\mathbf1_{\{\nu=6e_i\}}w_iW^5R
-50W^5w^\nu
\sum_{\substack{i<j\\\operatorname{supp}\nu\subseteq\{i,j\}}}
\frac{R}{s_{ij}^5}.\tag{3}
\]
The middle term is present only for a pure word, with its unique letter \(i\). Formula (3), expanded by integer polynomial multiplication, determines all coefficients without interpolation.

There are \(\binom{23}{2}=253\) degree-21 weight monomials. Simultaneously permuting weights and matrix labels leaves (2) unchanged. Thus it suffices to certify the 48 representatives
\[
\alpha_1\ge\alpha_2\ge\alpha_3\ge0,\qquad |\alpha|=21.
\]
Exactly 12 representative polynomials vanish. The remaining 36 have the exact Gram certificates described below. The replay checks simultaneous permutation covariance explicitly and verifies coverage of all 253 triples.

## 2. Complete noncommutative trace matching

Let \(\mathcal W\) be the 27 cubic words in the alphabet \(\{0,1,2\}\), ordered lexicographically. Letters denote the three Hermitian matrices, relabeled from 0 to 2. The adjoint of a word is its reversal.

The 729 words of length six form 92 classes under rotation and reversal. Rotation preserves trace; reversal conjugates it. Therefore the real part of the trace is constant within each class. The traces of (2) and of a real symmetric Gram expression are real. Equality of the total coefficients on all 92 classes proves an exact trace identity for arbitrary complex Hermitian matrices. Matching only commutative monomials would be insufficient and is not the acceptance condition.

For each nonzero representative \(\alpha\), the [certificate JSON](weighted-sextic-popoviciu-agent45-certificate.json) supplies a positive integer \(d_\alpha\) and an integer symmetric matrix \(H_\alpha\).

For the 31 representatives with \(\alpha_3>0\), use all cubic words and take \(222\) as reference. The 26 word differences are
\[
U_u(X)=u(X)-X_2^3,\qquad u\in\mathcal W\setminus\{222\}.
\]
For the five nonzero boundary representatives
\[
(11,10,0),\ (12,9,0),\ (13,8,0),\ (14,7,0),\ (15,6,0),
\]
use the eight cubic words over \(\{0,1\}\), with reference \(111\), giving seven differences. Those coefficient polynomials do not involve the third matrix, but their identities are still checked against all 92 classes in the full alphabet.

The exact identity for each representative is
\[
\boxed{
\operatorname{Tr}Q_\alpha(X)
=\frac1{d_\alpha}\sum_{u,v}(H_\alpha)_{uv}
\operatorname{Tr}(U_u(X)^*U_v(X)).
}\tag{4}
\]
The JSON stores upper triangles and denominators as integer strings: 31 matrices of size \(26\times26\), and five of size \(7\times7\).

More explicitly, let \(B\) have columns \(e_u-e_{\rm reference}\), embedded in the 27-word space. The full Gram is \(G_\alpha=BH_\alpha B^{\mathsf T}/d_\alpha\). The replay constructs this full matrix, then sums its coefficients according to the class of \(u^*v\). For every one of the 92 classes it verifies exact equality with the corresponding coefficient from (3), after multiplying by \(d_\alpha\). No kernel or rank condition is inferred numerically.

## 3. Exact positivity proves the all-weight inequality

Every denominator is positive, and every leading principal minor of every \(H_\alpha\) is strictly positive. The [standard-library Python replay](../sims/verify-weighted-sextic-popoviciu-agent45.py) verifies this by fraction-free Bareiss elimination, checking exact divisibility at each step. Sylvester's criterion gives \(H_\alpha\succ0\).

Factoring \(H_\alpha=L^{\mathsf T}L\), the right side of (4) becomes
\[
\frac1{d_\alpha}\sum_r
\left\|\sum_uL_{ru}U_u(X)\right\|_{\rm HS}^2\ge0.
\]
This certifies all 36 nonzero representatives. The other 12 are zero identities. Permutation covariance then proves every coefficient inequality, and their nonnegative weighted sum proves (1). This is a polynomial certificate over the full weight region, not a test on finitely many weight values.

For boundary weights, take limits from positive weights. A pair with total weight \(s>0\) contributes \(s\) times the sixth power of the norm of a convex combination of two fixed matrices. This norm is bounded by the larger endpoint norm, so the contribution tends to zero as \(s\to0\). All terms therefore extend continuously, proving (1) for arbitrary nonnegative weights summing to one.

## 4. Rectangular complex inputs and equality

For an arbitrary rectangular matrix, use the Hermitian dilation
\[
\mathcal D(X)=\begin{pmatrix}0&X\\X^*&0\end{pmatrix}.
\]
Dilation respects real linear combinations and satisfies
\[
\operatorname{Tr}\mathcal D(X)^6
=2\operatorname{Tr}(X^*X)^3=2\|X\|_6^6.
\]
Applying the Hermitian theorem and cancelling the factor two proves (1) in the stated generality.

When all weights are positive, the monomial \(w_1^7w_2^7w_3^7\) is positive. Equality forces its nonnegative trace coefficient to vanish. Its matrix \(H_{(7,7,7)}\) is positive definite, so (4) forces all 27 cubic words to agree. In particular, the cubes of the three Hermitian matrices coincide. A Hermitian matrix is uniquely determined by its cube, using the real cube-root functional calculus. Hence the three matrices coincide. Applying this to their dilations proves the same assertion for rectangular matrices. Coincident matrices attain equality directly.

If precisely two weights are positive, the gap in (1) is one fiftieth of their weighted Jensen gap for \(X\mapsto\|X\|_6^6\), so equality requires the two active matrices to coincide. If only one weight is positive, equality is automatic. Matrices carrying zero weight are irrelevant.

## 5. Reproduction, evidence and scope

Run from the repository root:

```sh
python3 problems/schatten-hlawka/sims/verify-weighted-sextic-popoviciu-agent45.py
```

The checker uses only Python's standard library and the JSON certificate. Actual output:

```text
PASS: universal weighted Schatten-6 inequality, lambda=49/50
253 weight monomials; 48 permutation orbits; 36 nonzero and 12 zero
729 words; all 92 trace classes exact for each Gram
31 rational 26x26 and 5 rational 7x7 positive Grams; exact Bareiss minors
```

Initial numerical Grams were projected onto exact rational coefficient equations, then verified by integer arithmetic. Numerical feasibility was only a proposal mechanism. The stored rational matrices, exact polynomial expansion, complete trace identities, positive integer minors and the argument above constitute the proof certificate.

The finite certificate is accepted only by exact polynomial identities and positive integer minors. Independent persistent-identity assessment and external priority review remain pending. No original-problem solution count is changed.

The unrestricted sharp \(C_6\), the stronger weighted parameter \(\lambda=1\), and the original all-\(p\) optimal-constant problem remain open.
