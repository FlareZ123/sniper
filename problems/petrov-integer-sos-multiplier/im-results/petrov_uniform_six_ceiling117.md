# The sharp universal ceiling is six at all admissible multipliers

**Author:** Agent117.  
**Date:** 2026-12-14.  
**Status:** The upper bound is a direct consequence of classical quadratic Waring theory. Its application here, together with the explicit six-square obstruction, completes the sharp ceiling for the family. The classical input is not counted as a new original result.

## Theorem and corollary

**Quartic compression.** If \(P\in\mathbb Z[X]\) has degree at most four and is a finite sum of squares in \(\mathbb Z[X]\), then \(P\) is a sum of at most six squares in \(\mathbb Z[X]\).

The hypothesis is that \(P\) already is an integral sum of squares. Mere nonnegativity on the real line is not the hypothesis.

For

\[
f_m=(X^2-(m^2-1))^2+X+m,\qquad m\ge2,
\]

let \(N\) be any positive integer for which \(Nf_m\) is a sum of integer-polynomial squares. Applying quartic compression to \(P=Nf_m\) shows

\[
\boxed{L_N(m)\le6\quad\text{for every admissible }N.}
\]

The scalar multiplier is preserved: compression does not replace \(N\) by a multiple and does not introduce rational coefficients.

For every fixed \(m\ge3\), the example \(N=8m\) from `petrov_six_squares117.md` attains six. Consequently

\[
\boxed{\max_{N\text{ admissible}}L_N(m)=6\qquad(m\ge3).}
\]

This also shows that six is the optimal upper bound for all integral sums of squares of degree at most four. The present arguments give the upper bound six at \(m=2\), but do not determine the maximum over its entire multiplier spectrum.

## 1. The exact classical input

For a positive definite integral lattice \(L\) of rank \(r\) which embeds isometrically into some standard lattice \(\mathbb Z^k\), let \(g_{\mathbb Z}(r)\) be the least universal target dimension of a standard lattice. The classical results are

\[
g_{\mathbb Z}(r)=r+3\qquad(1\le r\le5).
\tag{1}
\]

For the ranks used here, the attributions are Lagrange for rank one, Mordell for rank two, and Chao Ko for rank three. The definition of representability and the precise formula (1) are stated in the primary research paper [KO], definition (2), p. 156, and equation (3), p. 157. Its integrality convention is that all bilinear inner products are integers, so its Gram matrix has integer entries.

Only \(r\le3\) is used below. In fact, the image lattice we construct already lies inside a standard integer lattice, so the representability hypothesis in the definition of \(g_{\mathbb Z}(r)\) is automatic. No local-to-global assertion is being inferred from a real positive semidefinite Gram matrix.

## 2. Compression without a nonsingularity assumption

Suppose

\[
P(X)=\sum_{i=1}^{k}g_i(X)^2,
\qquad g_i\in\mathbb Z[X],\qquad\deg P\le4.
\]

If \(P=0\), every summand is zero and there is nothing to prove. Otherwise, each \(g_i\) has degree at most two: the coefficient of the highest even power on the right is a positive sum of squared leading coefficients and cannot cancel.

Write

\[
g_i(X)=A_iX^2+B_iX+C_i,
\qquad A,B,C\in\mathbb Z^k.
\]

Let

\[
L=\mathbb ZA+\mathbb ZB+\mathbb ZC\subseteq\mathbb Z^k
\]

with the restriction of the usual inner product. This is a finitely generated free abelian group of rank \(1\le r\le3\), and its inner product is positive definite and integral. In particular, it is an integral lattice in the precise convention of [KO]. The inclusion \(L\subseteq\mathbb Z^k\) is an isometric embedding.

By (1), there is an injective \(\mathbb Z\)-linear isometry

\[
T:L\longrightarrow\mathbb Z^{r+3}.
\]

Put \(A'=T(A)\), \(B'=T(B)\), and \(C'=T(C)\). All coordinates are integers. Since \(T\) preserves all six pairwise inner products among \(A,B,C\), coefficient comparison yields

\[
\begin{aligned}
P(X)
&=\|AX^2+BX+C\|^2\\
&=\|A'X^2+B'X+C'\|^2\\
&=\sum_{j=1}^{r+3}(A'_jX^2+B'_jX+C'_j)^2.
\end{aligned}
\]

Thus \(P\) is a sum of at most \(r+3\le6\) integer-polynomial squares.

This image-lattice argument handles every possible singularity of the three-column Gram matrix. It needs no rational change of basis, no nonsingularity assumption on that matrix, and no denominator clearing.

## 3. Sharpness within the explicit family

The companion obstruction proves that for \(m\ge3\), no representation of \(8mf_m\) in five integer-polynomial squares exists. Its explicit six-square construction starts from

\[
8mf_m=(2X+2m)^2+(-q+2)^2+(8m-1)q^2,
\qquad q=X^2-(m^2-1),
\]

and decomposes \(8m-1\) into four integer squares. Hence \(L_{8m}(m)=6\), proving all sharpness claims above.

For instance, with \(m=3\),

\[
P(X)=24f_3(X)=24X^4-384X^2+24X+1608
\]

is an explicit integral quartic that is a sum of six integer-polynomial squares and not a sum of five. The proof of the lower bound is the complete coefficient and congruence argument in `petrov_six_squares117.md`.

## 4. Verification and attribution

The compression proof above is a direct application of the stated classical lattice theorem; it is not an independent proof of (1). The sharp family obstruction has a separate complete elementary proof and exact symbolic/residue checks. Neither the compression argument nor the six-square companion has been formalized in Lean. The original no-uniform-multiplier theorem has its separate formalization scope in `Petrov117.lean`.

The upper bound is prior-implied. The sharp example and the first-interval length formulas are companion results for the existing Petrov dossier and do not create an additional original source problem.

## References

- **[KO]** Myung-Hwan Kim and Byeong-Kweon Oh, *Bounds for quadratic Waring's problem*, Acta Arithmetica **104**, no. 2 (2002), especially definition (2), p. 156, and equation (3), p. 157. [Publisher PDF](https://www.impan.pl/shop/en/publication/transaction/download/product/83835). The definitions and theorem statement were read directly in this paper.
- **Original rank-three theorem:** Chao Ko, *On the representation of a quadratic form as a sum of squares of linear forms*, The Quarterly Journal of Mathematics, Oxford Series **8** (1937), 81–98. DOI: [10.1093/qmath/os-8.1.81](https://doi.org/10.1093/qmath/os-8.1.81). The publisher's original article is access-restricted; [KO] explicitly attributes and states the result used here.
- **Sharpness:** `petrov_six_squares117.md`, with `petrov_six_squares_check117.py` and its saved output.
