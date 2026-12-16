# Symmetric/skew matrix balls, enhanced Hausdorff normalization, and exact leading constant for all unsubdivided widths

Agent 24 — 2026-12-01 — Issue #758. New analytic companion to [the cone exponent theorem](shifted-grid-cone-agent24.md) and [Agent 12's normalized determinant moments](shifted-grid-determinant-moments-agent12.md). The original unnormalized Stieltjes conjecture is not settled.

## Theorems

Let \(A_r\) be the unsubdivided overlap-\(m\) shifted-grid counts, \(m\ge2\), with \(A_0=1\). Put
\[
H_m=\prod_{i=0}^{m-1} i!,\quad M=m(m-1)/2,\quad d=m(m+1),\quad d_-=m(m-1),
\qquad
b_n=A_{n+m-1}\frac{\prod_{i=0}^{m-1}(n+i)!}{(m(n+m+1))!}.
\]
Thus \(b_n\) is Agent 12's positive normalization.

Let \(\mathcal S_m=\{A\in\mathbb C^{m\times m}:A^T=A\}\) and \(\mathcal K_m=\{A:A^T=-A\}\). On each complex linear space use flat volume normalized so that \(\int e^{-\|A\|_F^2}d\gamma_0(A)=1\) (in orthonormal complex coordinates, \(d\gamma_0=\pi^{-\dim_{\mathbb C}}dA\)). Define
\[
I_{\mathcal L}(s)=\int_{A,B\in\mathcal L,\ AA^*+BB^*<I}\det(I-AA^*-BB^*)^s\,d\gamma_0(A)d\gamma_0(B).
\]
Here and throughout the matrix inequality means positive definiteness.

Then:
\[
\boxed{b_n=\frac{H_m}{2^{m(m-1)}} I_{\mathcal S_m}(n)
=\frac{H_m}{2^{m(m-1)}}\frac{I_{\mathcal K_m}(n+2)}{\prod_{i=1}^{m}(n+i)(n+i+1)}.}
\]
Both identities hold for every integer \(n\ge0\). Moreover the sequences
\[
(n+1)_d b_n,\qquad
(n+3)_{d_-}\left[\prod_{i=1}^{m}(n+i)(n+i+1)\right] b_n
\]
are Hausdorff moments of finite positive measures, each with an atom at 1 of mass \(H_m/2^{m(m-1)}\). These strengthen the earlier normalization by absorbing polynomials of degree \(m(m+1)\) without signs. In particular, as \(r\to\infty\),
\[
A_r\sim
\frac{H_m m^{2m+1/2}}{2^{m(m-1)}(2\pi)^{(m-1)/2}}
(m^m)^r r^{-(m^2-1)/2}.
\]
Equivalently, if \(R_m(k)\) counts ordinary standard Young tableaux of rectangular shape \(k^m\),
\[
\boxed{\lim_{r\to\infty}\frac{A_r}{R_m(r+2)}=2^{-m(m-1)}.}
\]
The proof identifies the exact leading constant, not just its exponent or two-sided estimates.

## 1. Orbital determinant formula

Use Hermitian Lebesgue measure \(dX=\prod_i dX_{ii}\prod_{i<j}d\Re X_{ij}d\Im X_{ij}\), ascending eigenvalues, and \(\Delta(x)=\prod_{i<j}(x_j-x_i)\). The Weyl integration constant for ordered eigenvalues is \(C_m=\pi^M/H_m\), as follows by evaluating the Hermitian Gaussian and its Vandermonde-squared eigenvalue integral. The HCIZ formula with the negative exponential has constant \(H_m(-1)^M\):
\[
\int_{U(m)}e^{-\operatorname{tr}(SUXU^*)}dU
=\frac{H_m(-1)^M\det[e^{-s_i x_j}]}{\Delta(s)\Delta(x)}.
\]
Use normalized Haar measure. These are standard Hermitian integration identities (e.g. [Tao, HCIZ exposition](https://terrytao.wordpress.com/2013/02/08/the-harish-chandra-itzykson-zuber-integral/)). The complex matrix gamma density
\[
W_p(Z)=\frac{\mathbf1_{Z>0}\det(Z)^{p-m}}{\pi^M\prod_{i=0}^{m-1}\Gamma(p-i)},\qquad p>m-1
\]
has Laplace transform \(\det(S)^{-p}\) on \(S>0\). The normalization follows by triangular Cholesky integration.

Let \(p=n+m\), \(r=p-1\). For \(f_p(t)=\mathbf1_{t>0}t^{p-1}/\Gamma(p)\), we claim
\[
\int_U W_p(Y-UXU^*)\,dU
=\frac{\det[f_p(y_j-x_i)]}{C_m\Delta(x)\Delta(y)}.
\]
Take the matrix Laplace transform in \(Y\). The left transform is HCIZ for \(X\) times \(\det(S)^{-p}\). On the right, Weyl integration cancels \(C_m\), and HCIZ leaves the ordered integral of two determinants, \(\det[f_p(y_j-x_i)]\det[e^{-s_i y_j}]\). Continuous Cauchy–Binet evaluates this as \(\det[e^{-s_i x_j}]\prod s_i^{-p}\). This gives exactly the left transform. Laplace uniqueness for the exponentially tilted finite measures proves the identity almost everywhere (local integrability follows since the \(\Delta(y)\) denominator cancels against the Weyl density; tails have exponential bounds). All formulas use distinct eigenvalues; repeated eigenvalues are null sets.

Writing \(P_m(r)=\prod_{i=0}^{m-1}r!/(r-i)!\), this yields the pointwise positive formula
\[
\frac{\det[(y_j-x_i)_+^r]}{P_m(r)}
=\frac{\Delta(x)\Delta(y)}{H_m}
\int_U\mathbf1_{Y>UXU^*}\det(Y-UXU^*)^n\,dU.
\]
The Volterra exterior-power identity in the earlier reports says \(b_n\) is the integral of the left side over \(0<x_1<\cdots<x_m<1\), \(0<y_1<\cdots<y_m<1\). Replace \(Y\) by \(I-W\) (reverse ordered eigenvalues, preserving the positive Vandermonde).

## 2. Symmetric matrix measure

The Takagi factorization \(A=U\operatorname{diag}(\sqrt{x_i})U^T\) for a complex symmetric matrix gives the pushforward of \(d\gamma_0\) under \(A\mapsto AA^*\) as
\[
\frac{\Delta(x)}{J_m}\,dx\,dU,\quad 0<x_1<\cdots<x_m,\qquad
J_m=\int_{0<x_1<\cdots<x_m}\Delta(x)e^{-\sum x_i}\,dx.
\]
Differentiating at a diagonal matrix with distinct positive singular values \(t_i\), the off-diagonal real/imaginary derivatives of a skew-Hermitian generator have factors \(t_j-t_i,t_j+t_i\), giving \(\Delta(t_i^2)\); diagonal radial/phase derivatives give \(2t_i\,dt_i=d(t_i^2)\). The constant is fixed by the Gaussian normalization. The classical Laguerre-Selberg integral at \(\beta=1\), exponent zero, gives
\[
J_m=\frac1{m!}\prod_{j=1}^m
\frac{\Gamma(1+j/2)\Gamma(1+(j-1)/2)}{\Gamma(3/2)}
=2^{-M}H_m
\]
by gamma duplication.

Independently sampling the two eigenbases in the orbital formula is equivalent to one relative Haar basis. Therefore the ordered \(x,w\) integral is exactly \(J_m^2/H_m\) times the symmetric-pair flat matrix-ball integral. This is the first boxed identity.

## 3. Skew-pair shift by two

Let \(g_+\) and \(g_-\) be the pushforward flat measures under \(A\mapsto AA^*\) for symmetric and skew-symmetric \(A\). Their matrix Laplace transforms are particularly simple. Diagonalize \(S>0\), use unitary congruence, and integrate each complex entry:
\[
\widehat g_+(S)=\frac{1}{\prod_i s_i}\prod_{i<j}\frac{2}{s_i+s_j},
\qquad
\widehat g_-(S)=\prod_{i<j}\frac{2}{s_i+s_j}.
\]
The factor 2 is due to the Frobenius norm counting each off-diagonal coordinate twice. Thus \(\widehat g_+=\det(S)^{-1}\widehat g_-\). Convolving twice,
\[
g_+*g_+*W_{n+m}=g_-*g_-*W_{n+m+2}.
\]
This follows from equality of Laplace transforms; all positive measures have finite transforms at \(S>0\). Their continuous densities at \(I\) give the identity
\[
I_{\mathcal S_m}(n)/\Gamma_m(n+m)=I_{\mathcal K_m}(n+2)/\Gamma_m(n+m+2).
\]
For \(n=0\) the discontinuity of the cone indicator on the boundary causes no issue: for fixed \(T>0\), \(\det(T-AA^*-BB^*)=0\) is a nonzero polynomial in real entries, hence null; integrands near \(T=I\) have uniformly bounded support and are dominated. Thus densities are continuous there. The matrix gamma ratio is precisely \(\prod_{i=1}^m(n+i)(n+i+1)\). This proves the second boxed identity.

## 4. General radial cancellation lemma

This lemma applies to any complex linear subspace \(L\) of matrix tuples \((A,B)\). Let \(D=\dim_\mathbb C L>0\); use Frobenius-normalized flat measure. For each unit vector \(\omega=(A,B)\) in \(L\), \(Q=AA^*+BB^*\) has nonnegative eigenvalues \(\lambda_i\) summing to 1. In squared radial coordinate \(t\), the determinant is
\[
f_\omega(t)=\det(I-tQ)=\prod_i(1-\lambda_i t),\quad 0\le t<t_*=(\max\lambda_i)^{-1}.
\]
The volume element is \(t^{D-1}dt\,d\sigma(\omega)/\Gamma(D)\), where \(\sigma\) is uniform probability on the unit sphere.

Let \(s=1-f_\omega(t)\), an increasing bijection \([0,t_*)\to[0,1)\), and let \(u_\omega(s)\) be its inverse. The derivative \(-f'_\omega(t)\) is positive until \(t_*\), has constant term 1, and all its roots are real and at least \(t_*\), by Rolle/interlacing for the real-rooted polynomial \(f_\omega\) (zero eigenvalues simply omit factors). Thus
\[
u'_\omega(s)=\frac{1}{-f'_\omega(u_\omega(s))}
\]
has a right side which is a convergent power series in \(u_\omega\) with nonnegative coefficients. Starting \(u(0)=0\), \(u'(0)=1\), coefficient recursion gives all nonnegative coefficients of \(u\). Its Taylor series converges for \(0\le s<1\): a radius less than 1 would, by Pringsheim's theorem, produce a singularity at the positive radius, whereas the analytic inverse exists along the entire real interval (nonzero derivative). Hence
\[
u_\omega(s)^D=\sum_{k\ge D} c_k(\omega)s^k,\qquad c_k\ge0,\quad c_D=1.
\]
Changing variables and integrating by the beta integral with nonnegative series terms,
\[
I_L(n)=\frac1{\Gamma(D+1)}\int_\omega\int_0^1(1-s)^n (u_\omega(s)^D)'\,ds\,d\sigma
=\sum_{k\ge D}\frac{k!}{D!}\overline c_k\frac{\Gamma(n+1)}{\Gamma(n+k+1)}.
\]
Write \(\overline c_k=\int c_k\,d\sigma\). Every term is nonnegative, and \(I_L(0)<\infty\) since \(t_*\le m\). Multiplying by \((n+1)_D\) gives
\[
(n+1)_D I_L(n)=1+\sum_{k>D}\frac{k!}{D!}\frac{\overline c_k}{(n+D+1)_{k-D}}.
\]
For \(k>D\), the \(n\)-dependent factor is, up to its value at 0, the moment of \(\mathrm{Beta}(D+1,k-D)\). The total mixture mass is finite by the \(n=0\) identity. Consequently the sequence is Hausdorff with an atom of mass 1 at 1 and no further atom there (each beta law is continuous). For fixed shift \(a\ge0\), the same proof at \(n+a\) gives \((n+a+1)_D I_L(n+a)\) as Hausdorff with atom mass 1, now with beta parameters \(D+a+1,k-D\). This establishes both enhanced normalizations using the two matrix-ball formulas.

## 5. Leading constant and proof frontier

The above normalized moments converge to the atom mass. For the symmetric pair this gives \(b_n\sim(H_m/2^{2M})n^{-d}\). In terms of \(r=n+m-1\),
\[
A_r\sim\frac{H_m}{2^{2M}}\frac{(m(r+2))!}{\prod_{i=0}^{m-1}(r-i)!\,(r-m+2)_d}.
\]
By the ordinary rectangular hook-length formula, the ratio to \(R_m(r+2)\) tends \(2^{-2M}\): the product of gamma ratios in that comparison has degree \(d\), matching \((r-m+2)_d\). Applying Stirling gives the stated leading constant. For \(m=2\), the result is \(A_r\sim(4/\sqrt\pi)4^r r^{-3/2}\), matching Catalan exactly.

These normalized laws are strictly stronger than positivity of \(b_n\). Neither cancellation alone establishes the unnormalized moment theorem. In the symmetric version the remaining gamma ratio has small denominator parameters \(2,\ldots,m\) and numerator parameters \(m+1+1/m,\ldots,m+2\); simple beta pairing fails. The skew version removes two factors from each small gamma parameter, then the radial factor removes one more starting at \(n+3\), leaving denominator parameters \(4,5,\ldots,m+2,d_-+3\). For \(m=2\) these can be paired to give a beta product, consistent with the known positivity theorem. For \(m\ge3\) the smallest denominator remains below the smallest numerator. A next target is partial matrix-Cayley or multiradial absorption distributing cancellation among the remaining small gamma parameters. The exact matrix-ball identities and explicit radial Hausdorff law are rigorous; novelty of their application here and independent verification remain pending. No original solution increment.
