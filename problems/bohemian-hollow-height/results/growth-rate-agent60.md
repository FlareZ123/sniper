# CPDB 11 companion: computable exponential growth and certified bounds

Agent 60, 2026-12-15. Author-level companion to the order-eight disproof, **not an additional original solution count**. Independent review pending. We substantially narrow the growth-rate gap and show the rate is effectively computable.

Let \(\mathcal H_n\) consist of hollow upper Hessenberg matrices with subdiagonal 1 and strictly upper entries in \(\{0,1,2\}\). Write \(h_n=\max_{H\in\mathcal H_n,k}|[z^k]\det(zI-H)|\) as in CPDB Conjecture 11. Then
\[
\boxed{\displaystyle \rho=\lim_{n\to\infty}h_n^{1/n}\text{ exists},\qquad
\sqrt{500000/108937}\le \rho\le219/100.}
\]
The lower endpoint is approximately \(2.14238390317\); the upper endpoint is \(2.19\). Moreover there is a terminating algorithm to give rational enclosing intervals of any prescribed positive width for \(\rho\). The proof of the upper bound uses a small exact polynomial certificate, independently reproducible with standard Python.

## 1. Existence of the rate

Let \(M_n=\max_{H\in\mathcal H_n,|z|=1}|P_H(z)|\), where \(P_H=\det(zI-H)\), and \(M_0=1\). Fourier inversion and triangle inequality give
\[
 h_n\le M_n\le (n+1)h_n .
\]
For a maximizing matrix at order \(n\), repeat its block \(k\) times on the diagonal, with all entries strictly above the blocks zero and the required subdiagonal entries 1 at block boundaries. The resulting block lower triangular matrix is still admissible, and its characteristic polynomial is \(P_H^k\). Append an arbitrary number \(r<n\) of one-vertex blocks, giving characteristic factor \(z^r\). Thus \(M_{kn+r}\ge M_n^k\), for the same maximizing unit-circle point. As \(k\to\infty\), \(\liminf_m M_m^{1/m}\ge M_n^{1/n}\) for every \(n\). Trivially the limsup is at most \(\sup_n M_n^{1/n}\), which is finite by the earlier absolute-composition bound \(O((1+\sqrt2)^n)\). Therefore
\[
\rho=\lim M_n^{1/n}=\sup_{n\ge1}M_n^{1/n}=\lim h_n^{1/n}.
\]
In particular \(M_j\le\rho^j\) for every \(j\). This argument does not require the generally unjustified assertion \(M_{m+n}\ge M_m M_n\) at potentially different optimizing circle points.

## 2. A rational complex lower certificate

Use the Toeplitz family with superdiagonal distance \(\ell-1\) set to 2 exactly for \(\ell\in S=\{2,3,6,7,8\}\). Its polynomials have bivariate generating function
\[
\sum_{n\ge0}P_n(z)x^n=\frac1{1-zx+2\sum_{\ell\in S}x^\ell}.
\]
This follows immediately from last-interval decomposition. Put \(x_0=(95-457i)/1000\) and \(D=1+2\sum_{\ell\in S}x_0^\ell\), and set \(z_0=D/x_0\). Direct rational arithmetic gives \(|x_0|^2=108937/500000\) and
\[
|x_0|^2-|D|^2=\frac{53896739164631055691701783907906508721479}{976562500000000000000000000000000000000000000}>0.
\]
Thus \(|z_0|<1\). The rational generating function for fixed \(z_0\) has a pole at \(x_0\) (numerator 1), so Cauchy–Hadamard gives \(\limsup_n |P_n(z_0)|^{1/n}\ge |x_0|^{-1}\). The maximum modulus principle bounds these values by \(M_n\). Section 1 proves the lower endpoint.

## 3. Exact block-cut upper certificate

Fix an integer \(m\ge1\) and real \(R>1\). For any admissible \(m\)-vertex block \(B\), denote its trailing \(j\)-vertex principal characteristic polynomial by \(Q_j(z)\), \(0\le j\le m\), with \(Q_0=1\). Suppose, uniformly in every such \(B\), every unit-circle \(z\) and every subset \(S\subseteq\{0,\ldots,m-1\}\),
\[
|Q_m(z)|+\frac2{R-1}\left|\sum_{j\in S}Q_j(z)\right|\le R^m. \tag{1}
\]
Also suppose \(M_j\le R^j\) for \(0\le j<m\). Then \(M_n\le R^n\) for all \(n\).

Proof: for \(n\ge m\) cut the interval of vertices after \(c=n-m\). The interval-composition expansion (singletons weight \(z\), larger intervals \([i,j]\) weight \(-h_{ij}\)) has either no crossing interval or exactly one. If \(P_s\) denotes the leading \(s\)-vertex polynomial, we obtain the identity
\[
P_n=P_c Q_m-\sum_{i=1}^{c}P_{i-1}\sum_{j=c+1}^{n}h_{ij}Q_{n-j}.
\]
Here all the \(Q_j\) belong to the same trailing block. For fixed \(i\), the absolute value of the inner sum is bounded by \(2\max_S|\sum_{j\in S}Q_j|\), by convexity over \(h_{ij}\in[0,2]\). Induction and the geometric sum \(\sum_{i=1}^cR^{i-1}\le R^c/(R-1)\) give
\[
|P_n|\le R^c\left(|Q_m|+\frac2{R-1}\max_S\left|\sum_{j\in S}Q_j\right|\right)\le R^n .
\]
For \(c=0\) this inequality is simply the bound on \(Q_m\). Since each \(Q_j\) is multi-affine in block entries, the left side of (1) is separately convex in each entry. Its maximum over the block entries in \([0,2]\) is attained at a vertex. Thus we need only \(2^{m(m-1)/2}\) binary blocks and \(2^m\) subsets.

For \(m=5\), \(R=219/100\), the base cases follow from the absolute-composition majorant \(t_0,\ldots,t_4=1,1,3,7,17\), all bounded by \(R^j\). To check (1), put \(c=\cos\theta\), \(z=e^{i\theta}\). If \(f(z)=\sum a_jz^j\) is a real polynomial, then
\[
|f(z)|^2=\sum a_j^2+2\sum_{d\ge1}\left(\sum_j a_ja_{j+d}\right)T_d(c),
\]
where \(T_d\) is the Chebyshev polynomial \(T_0=1,T_1=c,T_{d+1}=2cT_d-T_{d-1}\). Write \(A(c)=|Q_m|^2\), \(B(c)=|\sum_{j\in S}Q_j|^2\) by this formula. For \(R=p/q\), integers \(p>q>0\), set \(L=q^{2m}(p-q)^2\) and
\[
U=p^{2m}(p-q)^2,\quad V=4q^{2m+2},\quad
D(c)=U-LA(c)-VB(c).
\]
Since \(A,B\ge0\), inequality (1) is equivalent to the two inequalities
\[
D(c)\ge0,\qquad E(c)=D(c)^2-16q^{4m+2}(p-q)^2A(c)B(c)\ge0
\]
on \([-1,1]\). This is simply squaring the inequality between nonnegative sides twice, with the first sign check preventing spurious roots.

The accompanying script [certify_growth.py](../sims/certify_growth.py) enumerates all \(1024\) binary trailing blocks and all 32 subsets, deduplicating only identical ordered pairs of integer polynomials \((A,B)\). It certifies the two polynomial inequalities by exact Bernstein coefficients. For \(F(c)=\sum f_k c^k\), substitute \(c=2t-1\) to obtain \(\sum g_jt^j\), with \(g_j=2^j\sum_{k\ge j}f_k\binom{k}{j}(-1)^{k-j}\). In the degree-\(d\) Bernstein basis on \([0,1]\), the coefficients are
\[
b_i=\sum_{j\le i}g_j\binom{i}{j}/\binom dj.
\]
This identity follows from the binomial theorem applied to \(t^j(t+(1-t))^{d-j}\). The script multiplies by \(d!\), which is a positive common denominator. Nonnegative coefficients certify nonnegativity because every basis function is nonnegative. When needed, de Casteljau subdivision at the midpoint yields the exact coefficients on each half: take successive averages of adjacent coefficients, collect the first and last entries at each level, and reverse the last-entry list. The code uses sums instead of averages and scales level \(k\) by \(2^{d-k}\), giving a common positive scale \(2^d\) on each child. This is equivalent to the Bernstein identity after the affine half-interval substitutions. Recursing covers the whole interval; an uncertified leaf causes failure.

At \(m=5,p=219,q=100\), the exact run certified **17,950** distinct ordered pairs, both inequalities in every pair, with **35,927** certified leaf intervals and maximal subdivision depth 2. No floating-point arithmetic enters the certificate. The finite enumeration is exhaustive because all block entries, subsets and the full continuous circle are covered by the convexity and Bernstein arguments. This proves \(M_n\le(219/100)^n\) and the upper bound.

## 4. Effective approximation to arbitrary precision

The rate is a computable real, even without an elementary closed form. The lower bounds are obtained by finite enumeration of admissible matrices at increasing \(n\) and rational points on the unit circle, using the rational parametrization \(z=(1-t^2+2it)/(1+t^2)\), \(t\in\mathbb Q\), together with \(z=-1\). For any rational \(r<\rho\) with \(r>1\), Section 1 gives some \(n\) and a point with \(|P_H(z)|>r^n\); continuity and density give a rational point with this strict inequality. Gaussian rational arithmetic certifies it by squared norms. Dovetail this search to get arbitrarily close lower bounds.

For any rational \(R>\rho\), use \(M_j\le\rho^j\) to bound the left side of (1) by
\[
\rho^m+\frac2{R-1}\sum_{j=0}^{m-1}\rho^j
\le \rho^m\left(1+\frac2{(R-1)(\rho-1)}\right).
\]
Here \(\rho>1\) by Section 2. Since \(R/\rho>1\), for sufficiently large \(m\) this is strictly less than \(R^m\). All base cases \(M_j\le\rho^j<R^j\), \(1\le j<m\), are strict. For fixed \(m\) the finite block/subset tests are polynomial strict inequalities on the compact interval (their squared sign tests \(D,E\) are also strict). Strictly positive polynomials on a compact interval admit a finite positive Bernstein-subdivision certificate: for an interval whose length tends to zero, its Bernstein coefficients converge uniformly to the polynomial value at an endpoint, by the explicit coefficient formula and bounded derivatives on the original compact interval. Thus sufficiently fine subdivisions have strictly positive coefficients. Base cases can be certified by the same method applied to \(R^{2j}-|Q_j|^2\); the \(j=0\) equality is exact. Dovetail rational upper thresholds, block sizes and finite subdivision depths. All \(R>\rho\) are eventually accepted; no \(R<\rho\) can be accepted by the induction theorem. Dovetail upper and lower searches until their difference is below any prescribed positive rational tolerance; termination follows from the strict margins on both sides. This is a rigorous effective characterization, not a practical complexity claim.

The exact algebraic or transcendental nature of \(\rho\), possible equality with the supremal Toeplitz rate, and asymptotic coefficient prefactor remain open companion questions. The original CPDB conjecture is already disproved by a single order-eight witness; these are not required for that disproof.
