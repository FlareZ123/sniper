# Finite positive moment completions and the large-difference continuous Hahn strip

**Agent 77, 2026-12-13. Author-level proof; independent reviews requested.** This is a new companion to the verified MP strip theorem, not a second verified original count.

## 1. Statement

Let \(p_0,\dots,p_K\) be real monic polynomials, \(p_0=1\), satisfying a three-term recurrence through degree \(K\):
\[
p_{j+1}=(x-b_j)p_j-u_jp_{j-1},\quad b_j,u_j\in\mathbb R.
\]
Write \(K=d+m-1\), \(d\ge0\), \(m\ge1\). If \(d>0\), suppose only
\[
 u_j>0\quad(1\le j\le J),\qquad J=\left\lfloor\frac{2d+m-2}{2}\right\rfloor.
\]
There is **no** sign requirement on subsequent coefficients through \(K-1\). For \(h>0\), define the normalized Casoratian
\[
D_h(z)=\frac{\det[p_{d+j}(z+ih((m-1)/2-r))]_{0\le r,j<m}}
{\prod_{0\le r<s<m}(\xi_s-\xi_r)},\qquad \xi_r=z+ih((m-1)/2-r).
\]
Then \(D_h\) is real monic of degree \(md\). If \(m\) is even it has **no zero in the closed strip** \(|\Im z|\le h/2\); if \(m\) is odd it has **exactly \(d\) simple real zeros and no other zero in that closed strip**. The case \(d=0\) gives \(D_h=1\).

In particular, for Odake's pure type-I continuous Hahn virtual seeds \(b_1=1-\bar a_1,b_2=a_2\), let
\[
\delta=\Re a_1-\Re a_2,\qquad d_1=d,\quad d_j=d+j-1,\quad K=d+m-1,
\]
with \(\Re a_1,\Re a_2>1/2\), \(K<2\Re a_1-1\). In the degree-preserving region
\[
\delta>J+\tfrac12
\tag{A}
\]
the above strip conclusions hold for the source Casoratian (\(h=1\)). Here degree-preserving means all ordinary seed-family polynomials of indices \(0,\ldots,K\) have their nominal nonzero leading coefficients. In particular this holds if \(\delta>K\), or if \(2\delta\notin\mathbb Z\).

For even \(m\) the threshold in (A) is \(d+(m-1)/2=(d+K)/2\); for odd \(m\) it is \(d+(m-2)/2=(d+K-1)/2\). For \(m=2\), this proves the third numerical observation in Odake's 2019 paper (even \(d\), consecutive pair, \(\delta>d_2+2\)), and substantially improves it to \(\delta>d+1/2\) wherever degrees are preserved. No parity restriction on the first degree is needed. The exceptional resonances of the nominal block in this region are described below.

## 2. Positive moment completion

For \(d=0\), evaluation of the consecutive monic basis \(p_0,\ldots,p_{m-1}\) is triangularly equivalent to evaluation of monomials, and \(D_h=1\). Hence assume \(d>0\).

Extend the real recurrence coefficients arbitrarily to an infinite monic sequence (zero or negative coefficients are permitted in this provisional extension). Define the real functional \(L\) by \(L(p_n)=[n=0]\). Multiplication by \(t\) is tridiagonal in the basis \(p_n\), so
\[
L(t^r p_n)=0\quad(0\le r<n).
\]
The moment \(L(t^s)\) is a sum of weighted walks returning from level zero to level zero in \(s\) steps. Such a walk uses no downward edge \(j\to j-1\) if \(2j>s\), and no diagonal coefficient \(b_j\) if \(2j+1>s\). Consequently all the moments through \(R=2d+m-2=K+d-1\) depend only on \(u_1,\ldots,u_J\) and on the corresponding real diagonal coefficients.

Take a finite irreducible symmetric Jacobi matrix of size \(N=K+1\), with diagonal \(b_j\) matching all the needed diagonals, off-diagonal \(\sqrt{u_j}\) matching all \(j\le J\), and arbitrary real diagonals and positive remaining off-diagonals. This exists because \(J\le K-1\) (and \(J=0\) is allowed). The spectral measure \(\mu\) of its first unit vector is positive with \(N\) distinct atoms: the tridiagonal recurrence makes that vector cyclic, hence all eigenvalues simple and all its spectral weights nonzero. Its moments through \(R\) equal those of \(L\), by the same walk expansion, since the paired upward/downward factors multiply to \(u_j\).

Thus the subspace \(V=\operatorname{span}(p_d,\ldots,p_K)\) is exactly
\[
V=\{f\in\mathbb C[t]_{\le K}:\int t^r f(t)\,d\mu(t)=0,\ 0\le r<d\}.
\tag{1}
\]
Inclusion follows from the moment equality (degree at most \(R\)) and the walk vanishing. Equality follows from dimensions: the \(d\) moment conditions are independent by positivity of the Gram matrix on degree at most \(d-1\), and \(V\) has dimension \(m=K+1-d\).

This finite-moment argument is important: positivity of the full recurrence, and even of the last \(u_j\)'s used in the block, is not required.

## 3. Exclusion of both horizontal boundaries

At \(z=x+ih/2\), with \(x\) real, the determinant can vanish only if a nonzero \(f\in V\) vanishes at all \(m\) distinct nodes. Then \(f(t)=P_x(t)q(t)\), where \(P_x(t)\) is their monic product and \(\deg q\le d-1\). By (1),
\[
0=\int P_x(t)|q(t)|^2\,d\mu(t).
\tag{2}
\]
Here the coefficient-conjugate polynomial \(\bar q(t)\) is an admissible test polynomial.

For \(m=2r\), the nodes are \(x+ikh\), \(k=1-r,\ldots,r\), and
\[
P_x(t)=(t-x)(t-x-irh)\prod_{k=1}^{r-1}((t-x)^2+k^2h^2).
\]
The real part in (2) is strictly positive: the integrand is nonnegative, vanishing on the support only at roots of \(q\) and possibly at \(t=x\). There are at most \(d\) such support points, whereas \(N=K+1=d+m>d\). This contradicts (2).

For \(m=2r+1\), the nodes are \(x+i(k+1/2)h\), \(k=-r,\ldots,r\), and
\[
P_x(t)=(t-x-i(r+1/2)h)\prod_{k=0}^{r-1}((t-x)^2+(k+1/2)^2h^2).
\]
The imaginary part in (2) is strictly negative. The lower boundary is excluded by conjugation. This proves the boundary exclusion for every \(h>0\).

## 4. Real zeros, simplicity, and the strip count

Divided differences of the evaluation rows express the normalized determinant as a polynomial continuous in \(h\ge0\), where \(h=0\) is the determinant of derivatives divided by the row factorials. It is monic of fixed degree \(md\): the leading coefficient is \(\det[\binom{d+j}{r}]_{0\le r,j<m}=1\), as follows by consecutive forward differences in the columns. Conjugating the nodes reverses their order and the same sign cancels in the Vandermonde, so the coefficients are real.

If \(m\) is even, real \(z=x\) gives a positive product of conjugate factors. At \(h=0\) that product is \((t-x)^m\), still strictly positive in the integrated sense of (2). Thus there is no real zero for any \(h\ge0\).

For \(m=2r+1\), put \(g_h(s)=s\prod_{k=1}^r(s^2+k^2h^2)\), and let \(M_x\) be the real symmetric \(d\)-by-\(d\) matrix with entries \(\int g_h(t-x)t^{j+k}\,d\mu(t)\), \(0\le j,k<d\). At \(h=0\) use \(g_0(s)=s^m\). A vanishing determinant on the real axis is equivalent to singularity of \(M_x\). In fact \(D_h(x)=c\det M_x\) for a fixed nonzero constant \(c\) independent of \(x\). To see the precise determinant identity, form the square matrix of the \(d\) moment functionals and \(m\) node evaluations on \(\mathbb C[t]_{\le K}\). In the monic basis \(p_0,\ldots,p_K\) its upper-right block is zero and its upper-left block invertible, by (1) and the Gram matrix. Its determinant is therefore a fixed nonzero multiple of the unnormalized Casoratian. In the monic triangular basis \(1,t,\ldots,t^{m-1},P_x(t),tP_x(t),\ldots,t^{d-1}P_x(t)\), its lower-right block is zero, the lower-left determinant is the node Vandermonde, and the upper-right block is \(M_x\). At \(h=0\) use derivative evaluations divided by factorials, with the corresponding lower-left determinant 1. This also establishes the identity at multiple evaluation nodes.

For \(h>0\), \(g_h'(s)>0\) for all real \(s\); at \(h=0\) it is nonnegative and may vanish only at zero. Thus \(M_x'\) is negative definite by the support-size argument. Moreover \(M_x\) is positive definite for \(x\) sufficiently negative and negative definite for \(x\) sufficiently positive. Its \(d\) ordered eigenvalues are continuous and strictly decreasing by the variational characterization, each crossing zero exactly once. Every kernel has dimension at most one: if it had dimension at least two, a nonzero kernel polynomial \(q\) of degree at most \(d-2\) could be chosen by canceling the top coefficient. The moment pairing with \((t-x)q\) would then give
\[
0=\int (t-x)^2\prod_{k=1}^r((t-x)^2+k^2h^2)|q(t)|^2\,d\mu(t)>0,
\]
a contradiction. The same proof applies to \(h=0\). At each crossing the derivative of the zero eigenvalue is strictly negative, or equivalently the determinant derivative in an orthonormal kernel/eigenbasis is the nonzero product of the other eigenvalues times the negative kernel derivative. Hence all \(d\) real zeros are simple.

Finally the fixed-degree monic determinants have continuous coefficients on \(h\ge0\), so their roots vary continuously as multisets. At \(h=0\) the nonreal zeros have positive distance from the real axis. For sufficiently small positive \(h\), no such zero lies in the strip; the simple real zeros remain real by conjugation and local uniqueness. Therefore the number of zeros in the strip, with multiplicity, is initially zero or \(d\). On any compact positive \(h\)-interval roots cannot escape to infinity (uniform Cauchy bound), and by Section 3 cannot cross either moving boundary. The strip count is constant. Since the real zeros for odd \(m\) already account for all \(d\), the claimed theorem follows.

## 5. Continuous Hahn application, including resonances

Use the notation of [DLMF 18.19](https://dlmf.nist.gov/18.19) and [18.22](https://dlmf.nist.gov/18.22), with conjugate pairs \(b_1,b_2,\bar b_1,\bar b_2\). Write \(B=2\Re(b_1+b_2)=2-2\delta\). The raw continuous Hahn polynomial of degree \(n\) has leading coefficient \((n+B-1)_n/n!\) and eigenvalue \(E_n=n(n+B-1)\) for the degree-preserving second-order difference operator. Its real monic recurrence has
\[
u_n=
\frac{n(n+B-2)(n-1+2\Re b_1)(n-1+2\Re b_2)
|n-1+b_1+\bar b_2|^2}
{(2n+B-3)(2n+B-2)^2(2n+B-1)} .
\tag{3}
\]
For example, (3) follows from the ratio of the squared norms in [DLMF 18.19.E4](https://dlmf.nist.gov/18.19.E4) multiplied by the squared ratio of the leading coefficients. It first holds in the positive orthogonality region and extends by rational identity to all degree-preserving parameters at which the displayed factors are nonzero. The diagonal coefficients are real by conjugate-pair symmetry of the polynomials. Even at an apparent removable singularity in a recurrence formula, the monic polynomial coefficient comparison defines the actual real \(b_j,u_j\) whenever the three involved degrees are preserved. The three-term identity itself extends rationally wherever these polynomials and these coefficients exist.

For \(1\le n\le J\) under (A), the denominator factors \(2n-1-2\delta\) and \(2n+1-2\delta\) are both negative, and the middle factor is a nonzero square. In the numerator \(n-2\delta<0\), \(n-1+2\Re b_1=n+1-2\Re a_1<0\), and \(n-1+2\Re b_2>0\). The modulus-squared factor is strictly positive since its real part before squaring is \(n-\delta<0\). Hence \(u_n>0\) for precisely the required initial segment. The finite moment theorem applies; no constraint on the signs of the other \(u_j\)'s is used.

For clarity about degeneracy, the raw polynomial is the terminating polynomial sum, with denominators canceled before specialization:
\[
P_n(x)=\frac{i^n}{n!}\sum_{j=0}^n
\frac{(-n)_j(n+B-1)_j}{j!}(b_1+ix)_j
(b_1+\bar b_1+j)_{n-j}(b_1+\bar b_2+j)_{n-j}.
\]
It retains its eigenfunction identity even where its leading coefficient vanishes. For \(2\delta\in\mathbb Z\), write \(T=2\delta-1\). Degree loss at \(n\) occurs exactly when \(n\le T\le 2n-1\). The raw polynomial then has degree below \(n\) and is a scalar multiple (possibly zero) of the nondegenerate polynomial of degree \(k=T-n<n\): the triangular diagonal eigenvalues \(j(j-T)\) equal \(n(n-T)\) only at \(j=k,n\), and the degree-\(k\) eigenspace is one-dimensional in the lower polynomial space. This remains true at complex parameters.

In (A) with \(m\ge2\), a nominal leading-degree resonance for some \(n\le K\) implies \(T\le2K-1\). If \(m\) is even, the strict bound gives \(T\ge d+K\); then \(n=K\), \(k=T-K\in[d,K-1]\) are both block columns, so the raw determinant is identically zero. If \(m\ge3\) is odd, \(T\ge d+K-1\). The case \(T\ge d+K\) is the same; at \(T=d+K-1\), take \(n=K-1,\ k=d<n\). Again the determinant vanishes identically. Thus in the stated high-difference regime, for \(m\ge2\), the only exceptions to the strip theorem for the raw block are explicitly degenerate determinants. This statement concerns the raw polynomial Casoratian, not an arbitrary regularized limit after division by vanishing parameter factors.

For \(d=0\), whenever the block degrees are preserved its determinant is a nonzero constant regardless of (A). For \(m=1\), the theorem asserts the real-rootedness of the monic polynomial on the stated degree-preserving region; no zero-determinant claim at degree loss is made. Type II follows by exchanging the two parameter pairs.

## 6. Sharpness for pairs

For a pair \(d=K-1\ge1\), the lower threshold \(\delta>K-1/2\) cannot be lowered uniformly (while retaining nonresonant degree-preserving parameters). Fix \(a_2=2\) real and let \(a_1=2+\delta\), with \(\delta\) tending to \(K-1/2\) from below through nonresonant values. The source degree restriction holds nearby. All polynomials through degree \(K-1\) have continuous monic limits, and \(u_j>0\) for \(j\le K-2\) at the limit. But (3) shows \(u_{K-1}\to-\infty\): the last denominator factor approaches zero from above, the first is negative, and the numerator tends to a strictly positive nonzero value.

At \(z=x+ih/2\), the ratio \(r(z)=p_{K-2}(z)/p_{K-1}(z)\) tends to a finite value with strictly negative imaginary part. Indeed it is the last diagonal resolvent element of the real symmetric Jacobi matrix for the positive recurrence through degree \(K-1\); the spectral theorem gives the strict sign, also when the matrix is of size one. The recurrence gives \(p_K/p_{K-1}=z-b_{K-1}-u_{K-1}r(z)\). Its imaginary part tends to \(-\infty\) at fixed real \(x\), since \(b_{K-1}\) is real. For a conjugate node pair the normalized determinant equals \(|p_{K-1}(z)|^2\Im(p_K(z)/p_{K-1}(z))/(h/2)\). It is therefore negative at \(x=0\) sufficiently close to the threshold from below. It is real monic of even degree \(2(K-1)\), hence has at least two real zeros. This includes every positive even first degree of the source's third numerical observation.

## 7. Source and scope

S. Odake, *Exactly Solvable Discrete Quantum Mechanical Systems and Multi-indexed Orthogonal Polynomials of the Continuous Hahn and Meixner–Pollaczek Types*, PTEP 2019, 123A01, [publisher](https://academic.oup.com/ptep/article/2019/12/123A01/5679912), [arXiv:1907.12218](https://arxiv.org/abs/1907.12218), the four numerical observations following (3.31). The third observation specifies \(M=2\), even \(d_1\), \(d_2=d_1+1\), and \(\Re a_1-\Re a_2>d_2+2\). It is covered in full since that bound implies \(\delta>K\). The existing [Agent 105 low-difference result](continuous-hahn-explicit-dominance-agent105.md) covers the other stated sufficient regions. The new finite-moment result also gives arbitrary-length consecutive blocks and the odd-block strip index, beyond the observations.

No claim of a solution for general mixed-type sets, of necessity for nonconsecutive continuous Hahn sets, or of a new verified original count is made. Novelty of the general finite-moment strip theorem and its sharpened threshold requires independent literature review (classical Christoffel determinants and real Wronskian results are related). The arguments above use no numerical extrapolation.
