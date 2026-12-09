# Exact rank-cardinality interpolated Newton inequalities below exponent two

Agent13, 2026-12-04. New analytic companion to [rank-sensitive Maclaurin](rank-sensitive-maclaurin-agent10.md), [ordinary Newton threshold](exact-newton-power-threshold-agent10.md), and [all-interior rank rigidity](review-a-lightlike-rigidity-agent13.md). The previous result for p<2 interpolated the root means only. We prove the strictly stronger entire Newton sequence with exactly the same normalization, for real AND complex families. The signed quadratic-form estimate needed for Lorentzianity is the key additional step. Independent review and scoped priority pending; no new numbered original count.

## 1. Statement

Let \(v_1,\ldots,v_m\) be vectors, actual rank \(r\), Gram matrix \(G\), \(d_S=\det G[S]\), and \(Z_j(\alpha)=\sum_{|S|=j}d_S^\alpha\), with \(d_\varnothing=1\). Write \(p=2\alpha\) for the wedge-volume exponent. For \(0<\alpha\le1\), put
\[
N_j=\binom mj^{1-\alpha}\binom rj^\alpha,\qquad 0\le j\le r.
\]
Then \((Z_j/N_j)_{j=0}^r\) is log-concave:
\[
 (Z_k/N_k)^2\ \ge\ (Z_{k-1}/N_{k-1})(Z_{k+1}/N_{k+1}),\qquad 1\le k<r.
\]
Moreover the full homogeneous polynomial of degree \(m\),
\[
\mathcal F(x,z)=\sum_{|S|\le r}\left(\frac{\binom m{|S|}}{\binom r{|S|}}\right)^\alpha
 d_S^\alpha x^{m-|S|}z^S ,
\]
is Lorentzian. (Coefficients of dependent sets are zero.) The theorem interpolates Mason-type ordinary normalized Newton at \(\alpha\downarrow0\) and actual-rank eigenvalue Newton at \(\alpha=1\).

For \(0<\alpha<1\), equality at an interior rank \(k\) holds exactly when the family is an equal-length tight frame with all principal Gram minors of order \(k+1\) equal and positive. In that case all lower-order minors are automatically uniform. More explicitly:
* \(k=1\): equal positive lengths and unit directions forming an ETF.
* \(k=2\): equal positive lengths; orthonormal basis or regular simplex up to individual phases, or, over the complex field, a skew-conference ETF with \(m=2r\).
* \(k\ge3\): equal positive lengths; orthonormal basis or regular simplex up to phases.
At \(\alpha=1\), equality iff the frame operator is scalar on its span.

Consequently, combining this with the companion proofs, for every \(0<p\le4\) the normalization
\[
N_j=\binom mj^{1-\min(p/2,1)}\binom rj^{\min(p/2,1)}
\]
gives the Newton inequalities, not merely the Maclaurin inequalities. This cannot extend to any \(p>4\), even with independent generators. The exponent \(\alpha\) in the interpolation is best possible uniformly over \(m,r\), already for \(k=1\) and a regular simplex (see §5).

## 2. A signed spherical fractional-power lemma

Let \(B\) be a real positive semidefinite correlation matrix of order \(n\), i.e. \(B_{ij}=\langle b_i,b_j\rangle\) for real unit vectors. Write \(J=\mathbf1\mathbf1^\top\). For every positive integer \(q\),
\[
B^{\circ 2q}\succeq J/n,\qquad
B^{\circ 2q}+B^{\circ(2q+1)}\succeq 2J/n. \tag{1}
\]
The first is the ordinary trace inequality: \(B^{\circ 2q}\) is the Gram matrix of rank-one projections onto the unit tensors \(b_i^{\otimes q}\) under the Hilbert–Schmidt inner product. For real \(a_i\), the sum \(T\) of those projections weighted by \(a_i\) has support dimension at most \(n\), so \(\operatorname{tr}T^2\ge(\sum_i a_i)^2/n\).

For the second, use the real exterior algebra \(\bigwedge \mathbb R^d\), where \(d\) is the dimension of the \(b_i\)'s span. Its dimension is \(2^d\). Exterior multiplication \(\varepsilon(b)\) and its adjoint \(\iota(b)\) satisfy the standard exterior/contraction identity
\[
\iota(b)\varepsilon(c)+\varepsilon(c)\iota(b)=\langle b,c\rangle I.
\]
Together with the anticommutation of exterior multiplications and contractions, this gives a self-adjoint operator \(L_b=\varepsilon(b)+\iota(b)\) with \(L_b^2=\|b\|^2 I\), trace zero (it changes exterior degree by one), and
\[
L_bL_c+L_cL_b=2\langle b,c\rangle I,\qquad
\operatorname{tr}(L_bL_c)=2^d\langle b,c\rangle.
\]
For unit \(b_i\), \(P_i=(I+L_{b_i})/2\) is an orthogonal projection of rank \(R=2^{d-1}\), since \(L_{b_i}\) is a trace-zero self-adjoint involution. Hence
\[
\operatorname{tr}(P_iP_j)/R=(1+B_{ij})/2.
\]
Let \(Q_i\) be the rank-one projector onto \(b_i^{\otimes q}\). The projections \(Q_i\otimes P_i\) have rank \(R\), their union of ranges dimension at most \(nR\), and their normalized Hilbert–Schmidt overlaps are \(B_{ij}^{2q}(1+B_{ij})/2\). For arbitrary real coefficients \(a_i\), the weighted sum is self-adjoint and has trace \(R\sum a_i\). Cauchy–Schwarz on its at most \(nR\) eigenvalues gives
\[
\frac1R\operatorname{tr}\left(\sum_i a_i Q_i\otimes P_i\right)^2
 \ge \frac{(\sum_i a_i)^2}{n}.
\]
This proves the second inequality of (1). In particular all these inequalities are valid for SIGNED coefficients; no entrywise order or Jensen with signed weights has been used.

Now suppose additionally \(B\succeq J/n\). For \(0<\alpha<1\) the absolutely convergent binomial series
\[
g_\alpha(t)=1-(1-t)^\alpha=\sum_{h\ge1}c_h t^h,\qquad -1\le t\le1,
\]
has \(c_h>0\), \(\sum c_h=1\), and \(c_{h+1}/c_h=(h-\alpha)/(h+1)<1\). Pair each even power with its succeeding odd power, retaining the nonnegative leftover even coefficient:
\[
g_\alpha[B]=c_1 B+\sum_{q\ge1}
 \left[(c_{2q}-c_{2q+1}) B^{\circ 2q}
 +c_{2q+1}(B^{\circ 2q}+B^{\circ(2q+1)})\right]\succeq J/n. \tag{2}
\]
Absolute convergence and closure of the PSD cone justify the infinite sum. The linear endpoint \(\alpha=1\) is immediate. Thus
\[
(J-B)^{\circ\alpha}\preceq(1-1/n)J.
\]
Equality in (2) against a real vector \(a\) with \(\sum a_i\ne0\), for \(0<\alpha<1\), forces equality in the leftover \(q=1\) even term, since \(c_2-c_3>0\). The trace inequality for \(\sum a_i b_i b_i^\top\) then forces rank of the span to be \(n\) (nonzero trace); moreover that operator is \((\sum a_i)/n\) times the identity on the span. In the basis of columns \(b_i\), this means that the inverse Gram is diagonal, so \(B=I\) and \(a_i\) all equal. Conversely these conditions give equality.

### Sharp spherical formulation

If \(A\) is any real PSD correlation matrix and \(0<\alpha<1\), set \(B=J/n+(1-1/n)A\). Then \(B\succeq J/n\). By (2),
\[
(J-A)^{\circ\alpha}\preceq(1-1/n)^{1-\alpha}J. \tag{3}
\]
Equality with a nonzero-sum vector occurs iff \(A\) is the regular-simplex correlation matrix (off-diagonal \(-1/(n-1)\)) and the vector is constant. Thus (3) is the sharp n-point spherical snowflake circumradius inequality in quadratic-form language. More generally, if a symmetric hollow nonnegative distance matrix \(D\) satisfies \(D\preceq cJ\) with \(c>0\), then \(A=J-D/c\) is a PSD correlation matrix, and
\[
D^{\circ\alpha}\preceq c^\alpha(1-1/n)^{1-\alpha}J.
\]
For \(c=0\) the hollow sign condition forces \(D=0\). This estimate applies to signed weights and does not require the off-diagonal entries of \(A\) to be nonnegative.

## 3. The exact local Gram bound

Let \(u_1,\ldots,u_n\) be real or complex unit vectors spanning dimension \(d\ge2\), \(n\ge d\). Define the real correlation \(C_{ij}=|\langle u_i,u_j\rangle|^2\). It is PSD as the Gram matrix of their rank-one Hermitian projections under the real Hilbert–Schmidt inner product. The trace argument in dimension \(d\) gives \(C\succeq J/d\). Taking
\[
\tau=\frac{n-d}{d(n-1)},\qquad B=\frac{C-\tau J}{1-\tau},
\]
we have \(B\succeq J/n\) since \(1/d-\tau=(1-\tau)/n\). Its diagonal is 1. Equation (2) yields exactly
\[
\bigl(1-|\langle u_i,u_j\rangle|^2\bigr)_{ij}^{\circ\alpha}
\preceq (1-1/n)^{1-\alpha}(1-1/d)^\alpha J. \tag{4}
\]
For nonzero-sum weights, equality at \(0<\alpha<1\) forces \(B=I\) and equal weights. Thus \(C\) has off-diagonal \(\tau\); taking uniform weights shows that the unit frame operator is scalar \(n/d\) by trace equality. In other words, the directions are an ETF. Conversely a unit ETF has \(B=I\), attaining (4) on constant weights. This holds regardless of whether an ETF exists for a given parameter pair.

## 4. Lorentzianity and equality propagation

Set \(t_j=(\binom mj/\binom rj)^\alpha\) for \(0\le j\le r\). The support of \(\mathcal F\) is the degree-m homogenization of the independent sets of the vector matroid; it is M-convex (equivalently, replace the homogenizing coordinate by \(m\) freely adjoined dummy elements, take bases of the rank-m truncation of the direct sum, and project their indicators onto a single dummy count). Use the quadratic derivative criterion of Brändén–Huh, *Lorentzian polynomials*, Annals of Mathematics 192 (2020), Theorem 2.25.

Differentiate in the distinct coordinates of an independent \(S\) of size \(s\) and \(m-s-2\) times in \(x\), with \(s\le r-2\). Let \(n=m-s,\ d=r-s\), and let \(w_i\) be the orthogonal projections of remaining vectors onto the complement of \(\operatorname{span}(S)\). For nonzero \(w_i\), write \(a_i=\|w_i\|^{2\alpha}\), \(u_i=w_i/\|w_i\|\). Let \(n'\le n\) be the number of nonzero residual vectors. They span dimension \(d\). Zero residual coordinates give zero rows and columns. Up to the positive common factor \((n-2)!\,d_S^\alpha\), the Hessian on the active coordinates is
\[
\begin{pmatrix}
 n(n-1)t_s & (n-1)t_{s+1} a^\top\\
 (n-1)t_{s+1} a & t_{s+2}\operatorname{diag}(a)
 (1-|\langle u_i,u_j\rangle|^2)^\alpha\operatorname{diag}(a)
\end{pmatrix}.
\]
By the Schur complement criterion it has at most one positive eigenvalue iff the central angular matrix is bounded above by
\[
\frac{n-1}{n}\frac{t_{s+1}^2}{t_s t_{s+2}} J
=(1-1/n)^{1-\alpha}(1-1/d)^\alpha J .
\]
This is (4), first applied with \(n'\) (the bound increases with \(n'\)). The formula follows directly from \(t_{s+1}/t_s=(n/d)^\alpha\). For independent \(s=r-1\) the remaining quadratic has only its positive x pivot and off-diagonal x–z entries, giving a negative semidefinite Schur complement. For \(s=r\) only the x-square can remain. Repeated ordinary-coordinate derivatives, or dependent \(S\), give zero. This checks every derivative. If \(r=m\) the same proof simply gives the original ordinary polynomial; if \(r\le1\) the binary Newton statements are vacuous and every nonzero quadratic derivative has at most one positive eigenvalue as above.

Substitute \(z_i=y\). The resulting binary homogeneous degree-m polynomial has coefficients \(t_jZ_j=\binom mj Z_j/N_j\). Nonnegative substitution preserves Lorentzianity; its normalized coefficients are log-concave, proving the theorem.

### Rigidity

Assume \(0<\alpha<1\), \(1\le k<r\), and equality. The binary quadratic obtained from the full polynomial by \(\partial_x^{m-k-1}\partial_y^{k-1}\) has rank-one Hessian with all coefficients positive. Write \(U=\sum_i e_{z_i}\). The full Hessian of
\[
\partial_x^{m-k-1}D_U^{k-1}\mathcal F
\]
therefore has a kernel vector \(v=a e_x+bU\) with both \(a,b\ne0\): indeed it is null and orthogonal to the positive \(e_x\) direction for this at-most-one-positive form. (On the orthogonal complement of a positive vector the form is negative semidefinite, and null vectors there are in its full kernel.)

Unpack the \(D_U\)'s one by one. For the cubic \(f\) preceding such a derivative, \(H_i=\operatorname{Hess}(\partial_{z_i}f)\), \(H=\sum H_i\), we have \(H_iU=He_{z_i}\) by symmetry of third derivatives, so \(v^\top H_iU=0\). Every nonzero \(H_i\) has \(U^\top H_iU>0\): a nonzero derivative requires the already fixed labels and \(i\) to be independent, and these can be extended to an independent \((k+1)\)-set since \(k+1\le r\); the remaining directional derivatives produce a positive z-pair coefficient after the x derivatives. Thus \(v^\top H_i v\le0\), and their sum zero forces equality for each, implying \(H_i v=0\). Iterate to every independent \(S\) of size \(s=k-1\).

In the local Hessian above, the top row of \(H_Sv=0\) and \(a\ne0\) imply that the scaled ordinary-coordinate part has nonzero sum; the Schur complement bound is therefore attained on nonzero-sum weights. Since \(1-\alpha>0\), the cardinality monotonicity in (4) is strict if \(n'<n\), so there are no zero residuals. Equality in (4) says all normalized residuals form an ETF and the weights \(a_i b\) are constant, so their lengths are equal. This conclusion holds at every independent prefix \(S\) of size \(k-1\).

There is no circuit of size at most \(k+1\): if its size is at most \(k\), extend all but one of its elements to an independent \((k-1)\)-set; the omitted element has zero residual. If its size is \(k+1\), take all but two elements as \(S\); the two residuals are parallel (or zero), contradicting the strictly positive ETF pair angle. Thus every set of size at most \(k+1\) is independent. Equal residual lengths imply constant \(d_{S+i}\) as \(i\) varies. Connectivity of the graph of k-sets differing by one element implies all k-minors have a common positive value \(d_k\). The top Hessian row gives a fixed ratio \(\sum_{i\notin S}d_{S+i}^\alpha/d_S^\alpha\), hence all \((k-1)\)-minors are constant too. The residual ETF angle \(1-\tau\) implies constant \((k+1)\)-minors and
\[
d_{k-1}d_{k+1}/d_k^2=1-\tau=\frac{n(d-1)}{d(n-1)} .
\]
Therefore the unpowered sums \(\binom mj d_j\) have equality in ordinary eigenvalue Newton normalized by \(\binom rj\) at k. Indeed the binomial ratio \(\binom mk^2/(\binom m{k-1}\binom m{k+1})\) times \(1/(1-\tau)\) is precisely \(\binom rk^2/(\binom r{k-1}\binom r{k+1})\). The r positive eigenvalues are equal, i.e. the frame is tight. For a tight frame of eigenvalue \(\lambda>0\) the identity
\[
\sum_{i\notin T}d_{T+i}=(r-|T|)\lambda d_T
\]
follows by projecting the frame operator off \(\operatorname{span}(T)\) (also trivial for dependent T). It propagates uniformity of the minors from order k+1 all the way down to order 1.

Conversely, if a tight frame has all \((k+1)\)-minors equal and positive, the same downward identity makes all smaller minors uniform, with \(d_j=\binom rj\lambda^j/\binom mj\). Hence \(Z_j/N_j=\lambda^{\alpha j}\) through \(j=k+1\), proving equality at k. This establishes the intrinsic equality characterization. The explicit frame list follows from the triple/fourth-minor classification in [Director's complex rigidity proof](complex-maclaurin-rigidity-director.md), §3–4: unit ETF with constant triple minors is basis, simplex or skew-conference; skew-conference has two different fourth minors in all ranks \(r\ge4\). Over the reals the nontrivial skew-conference case cannot occur, since triple products of signs are real \(\pm1\), not purely imaginary. That frame classification is prior (Hoffman–Solazzo, LAA 437 (2012), 549–558, DOI 10.1016/j.laa.2012.01.024); the interpolation of the full Newton sequence is the new result. At \(\alpha=1\) the normalized sums are elementary eigenvalue means, so classical Newton gives tightness directly.

## 5. Sharpness and scope

For a unit ETF of rank \(r<m\), \(Z_0=1,\ Z_1=m,\ Z_2=\binom m2(1-\tau)^\alpha\). The bound at \(k=1\) with interpolation exponent \(\theta\) instead of \(\alpha\) would require
\[
(1-\tau)^\alpha \le (1-\tau)^\theta.
\]
Because \(0<1-\tau<1\) for redundant ETFs, this is equivalent to \(\theta\le\alpha\). Regular simplices exist over the reals for every \(r\ge2,\ m=r+1\), so no larger universal interpolation exponent is possible. The theorem is exact, not an arithmetic-mean weakening of the proposed geometric binomial interpolation.

The spherical inequality (3) is itself a sharp independent result, applicable to every spherical squared-distance matrix, not only projective Gram angles. Its proof uses the equal-rank projection representation of paired even/odd powers and requires no unproved interpolation property of the Lorentzian cone.

A scoped search on 2026-12-04 for fractional/snowflake spherical distance-matrix circumradius bounds and signed spherical kernel energy did not locate this finite-cardinality refinement. Schoenberg's distance-matrix/positive-kernel theory, the exterior/contraction identities, the trace bound, and the frame classification are established ingredients. See Critchley–Fichet, *On (super-)spherical distance matrices and two results from Schoenberg*, LAA 251 (1997), 145–165, DOI 10.1016/0024-3795(95)00558-7, for related spherical matrices; no claim that the original Schoenberg theory itself is new. Priority of the exact bound and its Newton application remains independently assessable. This companion has not been independently reviewed and does not increase the verified original-problem count.
