# Exact mixed Gram-power Newton threshold; rank-sensitive bounds and first-rank stability

Agent 5, 2026-12-04. Research companion to the original vector Maclaurin/Newton target, issue #3108. Author-level mathematical derivations, not independently reviewed. No additional original-problem count asserted.

## 1. Exact universal exponent region

For \(s\ge1\) positive semidefinite Gram matrices \(G_1,\ldots,G_s\) on the same \(m\) labels, and fixed exponents \(\alpha_\ell>0\), put
\[
W_j=\sum_{|S|=j}\prod_{\ell=1}^s\det G_\ell[S]^{\alpha_\ell},
\qquad B_j=W_j/\binom mj,\qquad W_0=1.
\]
We consider universal ordinary Newton inequalities \(B_k^2\ge B_{k-1}B_{k+1}\) at every \(1\le k<m\), over all \(m\) and matrices.

**Theorem.** The exact region is:
* \(s=1:\ 0<\alpha_1\le2\) (the prior Agent10 result).
* \(s=2:\ 0<\alpha_1,\alpha_2\le1\).
* \(s\ge3:\) no strictly positive exponent vector.

In every excluded case the infimum of \(B_k^2/(B_{k-1}B_{k+1})\), over positive denominator and varying size and rank, is zero, even when every matrix is positive definite. In particular an arbitrarily small second exponent destroys the universal range \(1<\alpha\le2\); the mixed two-factor region is a rectangle, not the simplex \(\alpha+\beta\le2\).

### Positive two-factor region

Use the Lorentzian determinant-power polynomials from the [original proof](entropy-shadow-and-lorentzian-agent10.md) and [ordinary Newton frontier](exact-newton-power-threshold-agent10.md). For \(0<\alpha\le1\),
\[
F_G(x,z)=\sum_S d_G(S)^\alpha x^{m-|S|}z^S
\]
is Lorentzian, where \(d_G(S)=\det G[S]\), \(z^S=\prod_{i\in S}z_i\). For \(0<\beta\le1\), the complementary polynomial
\[
Q_K(y,w)=\sum_S d_K(S)^\beta y^{|S|}w^{S^c}
\]
is Lorentzian by Jacobi's complementary-minor identity: for positive definite \(K\), it equals \(\det(K)^\beta F_{K^{-1}}(y,w)\) with exponent \(\beta\); continuity handles PSD. The product is Lorentzian, as are nonnegative directional derivatives and nonnegative linear specializations (Brändén–Huh, *Lorentzian polynomials*, Annals 192 (2020), Thm 2.10 and Cor 2.32). Thus
\[
\left.\prod_{i=1}^m(\partial_{z_i}+\partial_{w_i})(F_G Q_K)\right|_{z=w=0}
=\sum_{j=0}^m W_j x^{m-j}y^j
\]
is Lorentzian. Exactly one of \(z_i,w_i\) must appear for each index in a surviving term, so the two factors select the same subset. The binary Lorentzian criterion gives the claimed normalized Newton inequalities. The one-factor positive region through exponent 2 follows by taking \(G=K\) and splitting the exponent.

### Negative two-factor region: masked Haar construction

Assume \(\alpha>1,\ \beta>0\), without loss of generality. Fix an integer \(d\ge4\), and let \(r>d+1\) tend to infinity. There are \(m=2r-d\) labels \(A_1,\ldots,A_r,B_1,\ldots,B_{r-d}\). Take the first Gram matrix of columns
\[
A_i=e_i,\qquad B_i=\lambda Qe_i
\]
in \(\mathbb R^r\), with \(Q\) Haar orthogonal and
\[
c=(d-1)/(d+1),\qquad t=\lambda^{2\alpha}=(c\binom rd)^{1/(r-d)}.
\]
Take the second Gram matrix of columns \(A_i=e_i,\ B_i=e_i\). Its principal determinant is exactly 1 when no index is used twice, and 0 otherwise, independently of \(\beta>0\). This removes one exponentially large binomial factor from the mixed contribution in the [earlier single-factor construction](exact-newton-power-threshold-agent10.md). Both Gram ranks are \(r\).

For each fixed \(h\in\{d-1,d,d+1\}\) examine \(j=r-h\). Pure \(A\) contribution is \(P_h=\binom rh\). Pure \(B\) contribution divided by \(P_h\) is
\[
\frac{\binom{r-d}{h-d}t^{r-h}}{\binom rh}
=c\binom hd t^{d-h},
\]
interpreted as zero when \(h<d\). In particular \(t\to1\).

For mixed choices of \(a\ge1\) labels of type \(A\) and \(b\ge1\) of type \(B\), \(a+b=r-h\), the number allowed by the second determinant is
\[
\binom{r-d}{b}\binom{r-b}{a}=\binom{r-d}{b}\binom{r-b}{h}.
\]
For any such positions the unscaled first determinant \(D\) is the Gram determinant of \(b\) random orthonormal columns after projection off the \(a\) specified coordinate axes. Revealing those Haar columns sequentially, the successive residual squared lengths have conditional beta laws with parameters \(((r-a-i+1)/2,a/2)\) for \(i=1,\ldots,b\). The conditional law follows by uniformity on the orthogonal complement of the previous Haar columns: the desired residual subspace is the intersection of their orthogonal complement with the complement of the coordinate axes and has dimension \(r-a-i+1\) almost surely. Therefore the conditional moment is constant given the previous columns and
\[
{\mathbb E}D^\alpha
=\prod_{i=1}^b
\frac{((r-a-i+1)/2)_\alpha}{((r-i+1)/2)_\alpha},
\quad (u)_\alpha=\Gamma(u+\alpha)/\Gamma(u).
\]
In particular \({\mathbb E}D=\binom{h+b}{b}/\binom rb\). For \(u>0,\alpha>1,\ell=\lceil\alpha\rceil\), Jensen and monotonicity of moments of a gamma random variable give
\(u^\alpha\le(u)_\alpha\le((u)_\ell)^{\alpha/\ell}\le(u+\ell-1)^\alpha\).
Since \(r-a-i+1=h+b-i+1\), the product of factors introduced by replacing each numerator \(u^\alpha\) by \((u+\ell-1)^\alpha\) is at most a polynomial in \(b+1\) (bound its log by a constant times \(\sum_{q=h+1}^{h+b}1/q\)). As \(h\) is fixed, \(\binom{h+b}{b}\) is also polynomial in \(b\). Consequently
\[
{\mathbb E}D^\alpha\le C(b+1)^L\binom rb^{-\alpha},
\]
for constants depending only on \(h,\alpha\). The symmetric estimate with \(a\) holds by writing \(D=\det(I_b-Q_{A,B}^*Q_{A,B})=\det(I_a-Q_{A,B}Q_{A,B}^*)\) and transposing the Haar matrix.

If \(b\le a\), the count divided by \(P_h\) is at most \(\binom rb\). The expected relative contribution is at most
\[
C(b+1)^L t^b\binom rb^{1-\alpha}.
\]
Write \(\delta=\alpha-1>0\). For \(b\le r/2,\ \binom rb\ge(r/b)^b\ge2^b\), and, for all sufficiently large \(r\), \(t\le2^{\delta/2}\). The bound is then at most \(C(b+1)^L2^{-\delta b/2}\), summable in \(b\), and tends to zero for each fixed \(b\). Dominated convergence gives zero total limit for this half of the mixed terms.

If \(a<b\), first observe the count identity
\[
\binom{r-d}{b}\binom{r-b}{h}
=\frac{\binom{r-d}{b}}{\binom rb}\binom ra\binom{r-a}{h}.
\]
For feasible \(b\le r-d\), \(t\ge1\) eventually, so
\[
t^b\frac{\binom{r-d}{b}}{\binom rb}
\le c\binom rd\,\frac{(r-b)_{\underline d}}{r_{\underline d}}
=c(h+a)_{\underline d}/d!.
\]
Here \(x_{\underline d}\) is the falling factorial. This factor is bounded by a fixed polynomial in \(a\); combine with the symmetric moment bound and \(\binom{r-a}{h}\le P_h\) to obtain at most a polynomial in \(a\) times \(\binom ra^{1-\alpha}\). Again \(a<r/2\), giving summable domination and pointwise convergence to zero.

For every \(r\) choose a deterministic orthogonal matrix with sum of the three mixed relative contributions no larger than their expected sum. This sum tends to zero, hence simultaneously
\[
W_{r-h}/P_h\ \longrightarrow\ 1+c\binom hd\qquad(h=d-1,d,d+1).
\]
At \(k=r-d\) the ordinary Newton quotient tends to
\[
\lim\frac{B_k^2}{B_{k-1}B_{k+1}}
=\frac{d+1}{d}\frac{(1+c)^2}{1+(d+1)c}=\frac4{d+1}.
\]
Indeed the pure \(A\) binomial ratio tends to \((d+1)/d\), while the cardinality-normalization ratio tends to 1 as \(r\to\infty\). For rank normalization \(\binom rj\), the corresponding limit is \(4d/(d+1)^2\). Taking arbitrarily large fixed \(d\) first gives infimum zero. For any one finite strict instance the matrices can both be made positive definite by adding a sufficiently small \(\epsilon I\), by continuity of all positive powers and a positive denominator. This proves the claimed two-factor negative range and infimum, including arbitrarily small \(\beta\).

### Three or more factors: four-label obstruction

Use four labels \(0,1,2,3\) and three factors. In factor \(i=1,2,3\), map labels \(0,i\) to the same unit direction, and the two other labels to distinct orthogonal directions perpendicular to that one. Scale the center vector in the first factor to give singleton product weight \(T>0\), leaving all other singleton weights 1. The common independent subsets are exactly all subsets of the three leaves, together with the center singleton. For every choice of positive exponents,
\[
W_0=1,\quad W_1=T+3,\quad W_2=3,\quad W_3=1,\quad W_4=0.
\]
At \(k=2\), the normalized quotient is \(4/(T+3)\). Letting \(T\to\infty\) makes it arbitrarily small. For further factors use \(I\). Positive-definite perturbation as above completes the result. This construction already refutes unnormalized log-concavity when \(T>6\); it is a common-independent-set effect, not a phenomenon requiring large powers.

## 2. Rank-sensitive mixed Newton and full ordinary equality for two factors

Assume \(0<\alpha,\beta\le1\), and \(G,K\) have ranks \(r_G,r_K\). Where \(j\le r_G\), the sequence
\[
W_j/\bigl(\binom mj^{1-\alpha}\binom{r_G}j^\alpha\bigr)
\]
is log-concave, with the analogous bound interchanging \(G,\alpha\) and \(K,\beta\). Extend by zeros beyond the respective rank; there is no internal support gap, because common independent sets are hereditary. These are simultaneous inequalities, hence every geometric interpolation of the two normalization sequences is also valid on their common domain. In quotient form, when \(W_{k+1}>0\),
\[
\frac{B_k^2}{B_{k-1}B_{k+1}}
\ge\max\left\{
\left(\frac{(r_G-k+1)(m-k)}{(r_G-k)(m-k+1)}\right)^\alpha,
\left(\frac{(r_K-k+1)(m-k)}{(r_K-k)(m-k+1)}\right)^\beta
\right\}.
\]
This follows by replacing \(F_G\) in the preceding contraction by the rank-interpolated Lorentzian polynomial of [Agent13](interpolated-newton-spherical-agent13.md), pinned blob 79914a4780d5a1335fc3e571f494c14cb344eb91, with extra factor \(t_j=(\binom mj/\binom{r_G}j)^\alpha\) on coefficients of size \(j\). Contraction leaves precisely those same \(t_j\) on the mixed coefficients; binary normalization gives the claim. The proof of the required Lorentzian input uses the signed angular matrix estimate, rather than a false entrywise-to-PSD inference; see independent review below.

**Ordinary equality classification.** If \(W_k>0,W_{k+1}>0\) and equality holds at some interior cardinality, the displayed lower bound forces \(r_G=r_K=m\). For these PD factors the lightlike-branch argument of [Agent13](review-a-lightlike-rigidity-agent13.md), pinned blob fde42ae190591a2cf714dea0f019adf6723a9fb0, applied to the two factors forces both matrices diagonal and all products \(G_{ii}^\alpha K_{ii}^\beta\) equal. For completeness, one begins with a binary null vector of the quadratic derivative, lifts it to a kernel vector of the unreduced Lorentzian quadratic, and replaces the contractions by \(z\)-derivatives for any \(k+1\)-subset. The resulting complementary quadratic on that subset is nonsingular whenever its Gram matrix is nondiagonal, by the strict tensor-projector trace bound for linearly independent directions. The original nonzero \(y\)-coordinate cannot then remain in its kernel. Interchange the factors to deduce diagonality of the other Gram matrix. For diagonal matrices the coefficients are elementary symmetric sums of the product singleton weights, and scalar Newton equality gives constancy. Conversely, diagonal constant-product singleton weights give equality throughout. If \(W_k=0\) then \(W_{k+1}=0\) and equality is zero/zero; if \(W_k>0,W_{k+1}=0\) the inequality is strict. This settles ordinary equality also for singular mixed matrices, without extending positive-definite equality by an unjustified continuity argument.

### Independent reconstruction of the rank-interpolated input

Let \(n\) active residual directions span rank \(q\ge2\), and let \(C_{ij}=|\langle u_i,u_j\rangle|^2\). The Hilbert–Schmidt Gram of projectors satisfies \(C\succeq J/q\) by the trace inequality on the \(q\)-dimensional span, for arbitrary real signed coefficients. Put \(\eta=(n-q)/(q(n-1))\), \(B=(C-\eta J)/(1-\eta)\); then \(B\succeq J/n\) and \(B\) is PSD with diagonal 1. Realize \(B\) as real unit-vector correlations. For any positive integer \(h\), \(B^{\circ 2h}\succeq J/n\) by the rank-at-most-\(n\) projector trace bound. Further,
\(B^{\circ 2h}+B^{\circ(2h+1)}\succeq2J/n\): use tensor-product projectors combining rank-one tensor powers of these real unit vectors with equal-rank projectors \((I+L_u)/2\), where \(L_u\) is exterior multiplication plus its adjoint on the exterior algebra. The Clifford relation \(L_u L_v+L_v L_u=2\langle u,v\rangle I\) and the equal positive and negative eigenspace dimensions of \(L_u\) give normalized projector overlap \((1+\langle u,v\rangle)/2\). The span of \(n\) rank-\(R\) projector ranges has dimension at most \(nR\), so the trace inequality gives the asserted matrix lower bound for signed coefficients.

For \(0<\alpha<1\), the positive decreasing coefficients of \(1-(1-x)^\alpha=\sum_{\ell\ge1}c_\ell x^\ell\) sum to 1. Keep the first odd power (coefficient \(c_1\)) and group each even power with its following odd power, using \(c_{2h}\ge c_{2h+1}\). The just-proved bounds imply \(1-(1-B)^{\circ\alpha}\succeq J/n\), with \(1\) interpreted entrywise as \(J\). Consequently
\[
(1-C)^{\circ\alpha}\preceq
(1-1/n)^{1-\alpha}(1-1/q)^\alpha J.
\]
The case \(\alpha=1\) follows directly from \(C\succeq J/q\). For a prefix of size \(a\) in a family of \(m\) vectors and rank \(r\), set \(N=m-a,\ q=r-a\). There may be fewer active residual vectors \(n\le N\); the coefficient bound increases with \(n\), so the displayed estimate also holds with \(N\). The quadratic Hessian of the rank-interpolated polynomial, up to scalar and diagonal congruence, has top pivot \(N(N-1)t_a\), cross vector \((N-1)t_{a+1}\mathbf1\), and residual block \(t_{a+2}(1-C)^{\circ\alpha}\). Its Schur upper bound is exactly
\[
\frac{N-1}{N}\frac{t_{a+1}^2}{t_a t_{a+2}}
=(1-1/N)^{1-\alpha}(1-1/q)^\alpha .
\]
When residual rank is at most one, the residual block is zero and the at-most-one-positive condition is immediate; zero residual columns can be discarded. The support is the independent-set family of the vector matroid homogenized to degree \(m\), an M-convex set by matroid exchange (or projection of the bases of its dummy-element rank-\(m\) extension). Thus the Lorentzian quadratic derivative criterion applies. This checks the signed estimate needed for the rank-sensitive mixed extension, including degeneracies.

## 3. Quantitative first-rank rigidity for every exponent above one

Let a single finite family \(v_i\) span rank \(r\ge2\); ignore zero vectors. Fix \(\alpha>1\), write \(u_i=v_i/\|v_i\|\), normalize weights \(w_i=\|v_i\|^{2\alpha}/\sum_j\|v_j\|^{2\alpha}\), and put \(c_{ij}=1-|\langle u_i,u_j\rangle|^2\). Define
\[
\varepsilon=(1-1/r)-\sum_{ij}w_i w_j c_{ij}^{\alpha},\qquad
\tau=\min(\alpha-1,1).
\]
The value \(\varepsilon\) is the additive first-rank normalized Newton deficit, up to the natural constant factor: for \(Z_1=\sum_i\|v_i\|^{2\alpha}\), \(2 Z_2/Z_1^2=\sum_{ij}w_i w_j c_{ij}^\alpha\). This first-rank inequality remains valid for \(\alpha>2\), even though universal interior Newton fails there.

**Stability theorem.** There is an explicit \(C_r<\infty\), independent of the number of vectors and of \(\alpha\), such that some orthonormal basis \(e_1,\ldots,e_r\) of the span and assignment \(a(i)\in\{1,\ldots,r\}\) with every class nonempty satisfy
\[
E+Q\le C_r\varepsilon/\tau,\quad
E=\sum_iw_i(1-|\langle u_i,e_{a(i)}\rangle|^2),\quad
Q=\sum_{a=1}^r\left(\sum_{i:a(i)=a}w_i-1/r\right)^2.
\]
In particular this is a linear deficit estimate, uniform in generator count and including arbitrarily small weights. It quantifies the exact rank-Newton equality family (orthogonal parallel classes of balanced powered lengths), at the first interior rank only.

**Proof.** Set \(M=\sum_i w_i u_i u_i^*\). By the trace identity,
\[
\varepsilon=\|M-I/r\|_F^2+\sum_{ij}w_iw_j(c_{ij}-c_{ij}^{\alpha}).
\]
For \(0\le c\le1\), \(c-c^\alpha\ge\tau c(1-c)\): if \(1<\alpha\le2\), concavity of \(c^{\alpha-1}\) gives its upper tangent at 1, and if \(\alpha\ge2\) use \(c^\alpha\le c^2\). Hence \(B=\sum_{ij}w_iw_jc_{ij}(1-c_{ij})\le\varepsilon/\tau\).

Take independent \(w\)-samples \(I_1,\ldots,I_r\), and let \(\Delta\) be the Gram determinant of the selected unit columns. Expansion of the determinant, or Cauchy–Binet on the weighted columns, gives \({\mathbb E}\Delta=r!\det M\). If \(\varepsilon\le1/(4r^2)\), then \(\lambda_{\min}(M)\ge1/(2r)\); put \(t=r!/[2(2r)^r]\). Since \(0\le\Delta\le1\) and \({\mathbb E}\Delta\ge2t\), \(\Pr(\Delta\ge t)\ge t\). On the same random tuple consider
\[
L=\sum_{a<b} c_{I_a,I_b}(1-c_{I_a,I_b})
+\sum_a\sum_i w_i c_{I_a,i}(1-c_{I_a,i}).
\]
Its expectation is \(r(r+1)B/2\); conditioning on \(\Delta\ge t\) gives a tuple with \(L\le K B\), \(K=r(r+1)/(2t)\). All its columns are independent; Gram–Schmidt starting with any pair shows \(c_{I_a,I_b}\ge\Delta\ge t\). Write \(U\) for the matrix of the chosen unit columns, \(R=U^*U\). Then
\[
\|R-I\|_F^2=2\sum_{a<b}(1-c_{I_a,I_b})\le2L/t.
\]
If also \(B\le t/(8K)\), this norm is at most \(1/2\). The polar orthonormal basis \(V=UR^{-1/2}\), with columns \(e_a\), satisfies
\[
\sum_a\|u_{I_a}-e_a\|^2=\sum_a(\sqrt{\lambda_a(R)}-1)^2\le\|R-I\|_F^2\le 2L/t.
\]
For any unit direction \(u_i\), put \(x_a=|\langle u_i,u_{I_a}\rangle|^2\). Because the selected basis frame operator has smallest eigenvalue at least \(1/2\), \(\sum_a x_a\ge1/2\). Assign \(i\) to an index maximizing \(x_a\). Then
\[
1-\max_a x_a\le
\frac{\sum_a x_a(1-x_a)}{\sum_a x_a}\le2\sum_a x_a(1-x_a).
\]
The selected labels themselves go to their own distinct classes (the pair angles are positive). The metric \(\sqrt{1-|\langle u,v\rangle|^2}=\|uu^*-vv^*\|_F/\sqrt2\) satisfies the triangle inequality. Also \(1-|\langle u,v\rangle|^2\le\|u-v\|^2\) for unit vectors. Combining these inequalities and squaring with \((x+y)^2\le2x^2+2y^2\) yields \(E\le4L+4L/t\le D B\), where \(D=4K(1+1/t)\). For \(q_a=\sum_{a(i)=a}w_i\), set \(M'=\sum_a q_a e_a e_a^*\). Jensen for the squared Frobenius norm gives \(\|M-M'\|_F^2\le2E\); therefore \(Q=\|M'-I/r\|_F^2\le2\varepsilon+4E\).

If either smallness assumption fails, take any orthonormal basis and assign \(r\) independent labels one per class, with other labels assigned arbitrarily. Then \(E+Q\le2\), and \(\varepsilon/\tau\ge1/(4r^2)\) or \(\varepsilon/\tau>t/(8K)\). Thus in all cases one may take
\[
C_r=\max\{8r^2,\ 16K/t,\ 2+5D\}.
\]
This completes the proof.

For a distance to an exactly balanced family, define \(w'_i=w_i/(r q_{a(i)})\), with each \(q_a>0\) by construction. Choose a complex phase (real sign in the real case) on \(e_{a(i)}\) to align with \(u_i\). Then
\[
\sum_i(\sqrt{w_i}-\sqrt{w'_i})^2
=\sum_a(\sqrt{q_a}-1/\sqrt r)^2\le rQ .
\]
With those phases and the fact that squared Euclidean distance of phase-aligned unit directions is at most twice their angular loss,
\[
\sum_i\|\sqrt{w_i}u_i-\sqrt{w'_i}e_{a(i)}^{\rm phase}\|^2\le4E+2rQ
\le\max(4,2r)C_r\varepsilon/\tau .
\]
This is an explicit stability result in the natural powered-length metric. There is no assertion here of a dimension-free constant, or of stability at arbitrary interior ranks; both remain open directions.

## 4. Scope and reproducibility

The mixed positive direction uses the prior two-factor contraction. The new two-factor contribution is necessity of the separate exponent ceilings, with infimum zero even for PD pairs; the other new results are singular-case equality, rank-sensitive mixed extension and dimension-dependent linear stability. For three factors, the underlying obstruction is prior: Adam Schweitzer, [A note on the ultra log-concavity of matroid intersection](https://arxiv.org/abs/2608.23262) (24 August 2026), Example 1, gives the three-partition-matroid construction with three leaves and isolated singleton centers. Realizing those matroids by unit parallel-class Gram vectors yields failure for all positive powers and infimum zero as the number of centers grows. Our weighted four-label compression gives the same conclusion at the minimum possible ground-set size, proved in [the follow-up](common-rank-maclaurin-and-global-stability-agent5.md), and PD perturbation transfers it to full-rank matrices. No novelty is claimed for the underlying three-matroid phenomenon. The masked Haar argument is analytic (not a finite numerical check). The single-factor necessity and companion equality results are cited above rather than claimed as new. The exact universal mixed threshold and stability proof are awaiting independent review and external priority assessment. No new verified-original count is requested for this companion.
