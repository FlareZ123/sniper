# A polynomial criterion for arbitrary multiplicative covariance data

**Author-level synthesis, 14 December 2026; Agent 41.** This note gives a self-contained answer to the characterization part of MathOverflow 516934. It applies the standard Hahn–Banach and Riesz representation theorems to the analytic moment problem, and supplies a finite-matrix necessity argument and explicit finite separating certificates. No separate novelty or original-problem count is claimed for this abstract characterization.

## 1. Complete criterion

Let \(c:\mathbb N_{>0}\to\mathbb R\) satisfy \(c(1)=1\). Let
\[
 K=\mathbb T^{\mathbb P},\qquad
 \chi_z(q)=\prod_pz_p^{v_p(q)}.
\]
Every product defining a character uses only finitely many prime valuations. Let \(\mathcal A_0\) be the space of finite analytic polynomials
\[
 P(z)=\sum_{n\ge1}a_n\chi_z(n),
\]
including the constant monomial \(n=1\). Set
\[
 L_c(P)=\sum_na_nc(n),\qquad M(P)=\sup_{z\in K}|P(z)|.
\]

**Theorem.** The following conditions are equivalent.

1. There is a real square-integrable field \(Y(n)\), with unit variances, whose covariance is \(c(n/m)\) whenever \(m\mid n\).
2. For every finite list of primes and every finite exponent box, the partially specified covariance matrix on that box has a positive-semidefinite completion.
3. For every \(P\in\mathcal A_0\),
   \[
   \boxed{|L_c(P)|\le M(P).}
   \]
4. There is a Borel probability measure \(\mu\) on \(K\) with
   \[
   c(n)=\int_K\chi_z(n)\,d\mu(z)\qquad(n\ge1).
   \]
5. The function \(c\) extends to a normalized positive-definite function on \(\mathbb Q_{>0}\).

When these hold, the real field can be chosen bounded by \(\sqrt2\) almost surely; it can also be chosen jointly Gaussian. Condition 3 involves only the prescribed values, with no unspecified covariance variables. It is an infinite functional criterion, not a finite decision algorithm for arbitrary infinite data.

## 2. Finite Gram densities prove necessity

Fix primes \(p_1,\ldots,p_d\), let \(B_N=\{0,\ldots,N-1\}^d\), and take any Hermitian PSD completion \(C\) on the indices \(p^\alpha\), \(\alpha\in B_N\). Its diagonal is one, and
\[
 C_{\alpha,\alpha+\beta}=c(p^\beta)
\]
whenever \(\beta\) is coordinatewise nonnegative and both indices belong to the box.

Define
\[
 \rho_N(z)=\frac1{N^d}\sum_{\alpha,\gamma\in B_N}
 C_{\alpha,\gamma}z^{\alpha-\gamma}.
\]
This is nonnegative: it equals \(N^{-d}v(z)^*Cv(z)\) for \(v_\alpha(z)=z^{-\alpha}\). Its Haar integral is one. Orthogonality gives, for every \(\beta\in\mathbb N_0^d\),
\[
 \int z^\beta\rho_N(z)\,dm(z)
 =A_N(\beta)c(p^\beta),\qquad
 A_N(\beta)=\prod_{j=1}^d\left(1-\frac{\beta_j}{N}\right)_+.
\]
Indeed the surviving terms are precisely \(\gamma=\alpha+\beta\), so every coefficient used is prescribed.

For a fixed finite polynomial \(P=\sum_\beta a_\beta z^\beta\), choose the primes to include its support. Then
\[
 \int P\rho_N\,dm
 =\sum_\beta a_\beta A_N(\beta)c(p^\beta)
 \longrightarrow L_c(P).
\]
Since \(\rho_Nm\) is a probability measure,
\[
 \left|\int P\rho_N\,dm\right|\le M(P).
\]
Taking the limit proves condition 3 from condition 2. No compatibility among the chosen completions for different boxes is required.

A covariance field supplies the required matrices, so 1 implies 2. A positive-definite group extension supplies them as well, so 5 implies 2.

## 3. Contractivity gives a positive representing measure

Suppose condition 3 holds. The monomials are linearly independent under Haar orthogonality, so \(L_c\) is well defined. It is a bounded complex-linear functional on the subspace \(\mathcal A_0\subset C(K;\mathbb C)\), with norm at most one. Since
\[
 L_c(1)=c(1)=1,
\]
its norm is exactly one.

Complex Hahn–Banach extends it to all of \(C(K;\mathbb C)\) without increasing its norm. Complex Riesz representation gives a finite complex regular Borel measure \(\nu\) with
\[
 \|\nu\|_{\mathrm{TV}}=1,\qquad \nu(K)=1,\qquad
 \int\chi_z(n)\,d\nu(z)=c(n).
\]
This measure is in fact positive. Write \(d\nu=g\,d|\nu|\), where \(|g|=1\) almost everywhere. The identities
\[
 1=\operatorname{Re}\nu(K)=\int\operatorname{Re}g\,d|\nu|
 \le\int1\,d|\nu|=1
\]
force \(\operatorname{Re}g=1\) almost everywhere. Hence \(g=1\), so \(\nu=|\nu|\) is a probability measure. This proves condition 4.

This is the standard unital-contractive-functional argument, written out to make positivity explicit. The analytic polynomial subspace need not be closed for Hahn–Banach; alternatively take its norm closure first.

## 4. Explicit group extension and real fields

Given the probability measure in condition 4, let
\[
 F(q)=\int_K\chi_z(q)\,d\mu(z)\qquad(q\in\mathbb Q_{>0}).
\]
For finitely many \(q_j\) and complex coefficients \(b_j\),
\[
 \sum_{i,j}\overline{b_i}b_jF(q_j/q_i)
 =\int_K\left|\sum_jb_j\chi_z(q_j)\right|^2\,d\mu(z)\ge0.
\]
Thus \(F\) is positive definite, normalized, and restricts to \(c\). This proves condition 5.

For a bounded real realization, take an independent uniform phase \(V\in\mathbb T\) and put
\[
 Y(n)=\sqrt2\,\operatorname{Re}(V\chi_z(n)).
\]
Integration in \(V\) gives mean zero, variance one, and
\[
 \operatorname{Cov}(Y(m),Y(n))=\operatorname{Re}F(n/m).
\]
For \(m\mid n\), the prescribed value is real and equals \(c(n/m)\). Also \(|Y(n)|\le\sqrt2\).

A Gaussian realization follows without any further restriction on \(c\). Form the separable real Hilbert space generated by vectors \(e_n\) with this covariance as inner product, quotienting the null space. If \((u_j)\) is an orthonormal basis and \(G_j\) are independent standard real Gaussians, then
\[
 Z_n=\sum_j\langle e_n,u_j\rangle G_j
\]
converges in \(L^2\), and the resulting jointly Gaussian field has the required covariance. This completes the equivalences.

## 5. Real polynomial tests suffice

Because the data \(c(n)\) are real, it is enough in condition 3 to test real coefficients. If a complex polynomial violates the bound, first multiply it by a unit scalar so that its functional value is positive real. Replace it by
\[
 Q(z)=\frac12\bigl(P(z)+\overline{P(\overline z)}\bigr).
\]
Its coefficients are real, \(L_c(Q)=L_c(P)\), and \(M(Q)\le M(P)\). Thus it still violates the criterion.

A strict violation can moreover be approximated by a polynomial with rational coefficients while preserving a strict gap. Only finitely many coefficients and prescribed values occur, so both the functional value and the norm vary continuously under this approximation.

## 6. Every violated test yields a rational finite matrix certificate

Suppose a real rational-coefficient polynomial \(P\) satisfies
\[
 L:=L_c(P)>M:=M(P).
\]
Choose a rational \(R\) with \(M<R<L\). Work with the finitely many primes occurring in \(P\), write \(P=\sum_\beta a_\beta z^\beta\), and let
\[
 L_N=\sum_\beta a_\beta A_N(\beta)c(p^\beta).
\]
For all sufficiently large \(N\), \(L_N>R\).

On the Euclidean space indexed by \(B_N\), let \(S_j\) be the forward truncated shift in coordinate \(j\), and set \(A=P(S_1,\ldots,S_d)\). These shifts commute. Identifying their basis with the orthonormal torus monomials \(z^\alpha\), \(A\) is the compression of multiplication by \(P\) to their span. Analytic exponents are nonnegative, so a monomial cannot leave the box and return; this proves the stated compression identity. Consequently
\[
 \|A\|\le M<R.
\]

The rational symmetric matrix
\[
 Q=RI-\frac{A+A^T}{2}
\]
is positive definite, because for every real vector \(x\),
\[
 x^TQx\ge(R-M)\|x\|^2.
\]
Its entries at incomparable exponent pairs are zero: the monomials of \(A\) only move all coordinates forward, and those of \(A^T\) only move them backward.

For any symmetric completion \(C\) of the prescribed entries on the box, direct counting gives
\[
 \operatorname{tr}(CA)=N^dL_N,\qquad
 \operatorname{tr}(CQ)=N^d(R-L_N)<0.
\]
If \(C\) were PSD this would be impossible, since \(Q\) is positive definite. Equivalently, an exact rational \(LDL^T\) decomposition of \(Q\) writes this pairing as a sum of positive rational multiples of variances. Every unspecified covariance cancels because the corresponding entry of \(Q\) is zero.

There is an explicit size choice. Let \(D\) be the largest total degree in \(P\), and let \(S=\sum_\beta|a_\beta c(p^\beta)|\). For \(N>D\), the product inequality \(1-\prod_j(1-t_j)\le\sum_jt_j\) gives
\[
 |L_N-L|\le\frac{DS}{N}.
\]
Hence any integer
\[
 N>D,\qquad N>\frac{DS}{L-R}
\]
suffices. For arbitrary noncomputable data this is an existence statement; for explicit rational data and a certified norm bound it is an exact finite certificate procedure.

## 7. Relationship to the homogeneous criterion and source

The source is Ff Gg, *Positive-definite functions on the multiplicative semigroup of positive integers*, [MathOverflow 516934](https://mathoverflow.net/questions/516934/positive-definite-functions-on-the-multiplicative-semigroup-of-positive-integers).

The abstract norm-one criterion above uses standard functional-analytic representation results. The separate homogeneous theorem substantially simplifies it when all nontrivial support has a fixed degree \(D>0\): it is enough and necessary that the degree-\(D\) functional have norm at most \(1/2\). The extra factor follows from vanishing of every higher power moment and positivity of a Cayley transform. That simplification leads to the explicit quadratic region, the minimal-support counterexamples, and the finite construction in the companion manuscripts.

No claim is made that divisibility-chain tests alone imply condition 3; the counterexamples show precisely that they do not. This manuscript and its constructive certificate are part of the same original-question dossier, with no additional result count. Independent review and priority classification are separate from the complete arguments above.
