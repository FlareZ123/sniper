# Sharp cyclic degree-one inequality: the constant is four

Agent 49, 30 Nov 2026. **Candidate complete sharp solution of the cyclic n=1 problem in MO 512339.** The Critic previously proved the uniform positive constant 1/28; this improves it to the optimal value 4. The argument works for every finite cyclic modulus and allows zeros. No new original-problem count beyond the cyclic n=1 question.

**Theorem.** For nonnegative \(a,b\), a nonnegative cyclic vector \(y\) of any length \(N\ge1\), and \(z_i=ay_i+by_{i-1}\), one has
\[
 F(z)\ge 4ab(a-b)^2 F(y)=4F((a,b))F(y),
 \qquad F(w)=\sum_{i<j} w_iw_j(w_i-w_j)^2.
\]
The constant 4 is optimal uniformly in \(N>3\), even restricting to a single even modulus such as 4.

## 1. Reduction to a scalar cyclic energy inequality

Normalize \(a+b=1\), and by reversing the cycle assume \(a\ge b\). Put \(d=a-b\in[0,1]\), \(k=d^2(1-d^2)=4ab(a-b)^2\). The endpoint cases d=0,1 are trivial. For \(0<d<1\), we prove, for every \(t\ge0\),
\[
 \sum_i z_i(z_i-t)^2\ge k\sum_i y_i(y_i-t)^2. \tag{1}
\]
For \(t>0\), scale all entries by t to reduce to t=1; the t=0 case follows by continuity. Since \(\sum z_i=\sum y_i=S\), and \(F(w)/S=\min_t\sum w_i(w_i-t)^2\) for vectors of mass S>0, (1) at \(t=\sum z_i^2/S\) gives the claimed inequality. Undoing the filter normalization restores the factor \(4ab(a-b)^2\), as both sides have degree four in a,b. Zero-mass cases are automatic.

## 2. A pointwise cubic certificate modulo telescoping terms

Let \(h(u)=u(u-1)^2\). For any pair of nonnegative values \(u,v\) with \(u+v>0\), set \(m=(u+v)/2\) and \(r=(u-v)/(u+v)\in[-1,1]\); then \(au+bv=m(1+dr)\). Define
\[
 s=1-k=1-d^2+d^4,\qquad w=d^4,\qquad D=1-d^2+16d^4>0.
\]
The following rational functions of d specify the certificate:
\[
 A_1=\frac{3d(1-d^2)(1-d^2+13d^4)}D,\qquad
 C_1=\frac{3d(1-d^2)(1-d^2+7d^4)}D,
\]
\[
 B_1=(A_1+C_1)/2,\qquad E_1=A_1/3-d(1-d^2)
 =-\frac{3d^5(1-d^2)}D.
\]
Put
\[
 A=s+A_1r+3wr^2+E_1r^3,\quad
 B=s+B_1r+wr^2,\quad C=s+C_1r.
\]
We claim the exact identity
\[
\begin{aligned}
 &h(au+bv)-\frac{k}{2}(h(u)+h(v))\\
 &\quad+\frac{A_1-3d}{6}(u^3-v^3)
 +\frac{2d-B_1}{2}(u^2-v^2)
 +\frac{C_1-d}{2}(u-v)\\
 &=m(Am^2-2Bm+C).\tag{2}
\end{aligned}
\]
For verification, expand using \(u=m(1+r),v=m(1-r)\). The original cubic coefficients before telescoping correction are \(s+3dr+3wr^2+d^3r^3\), \(-2(s+2dr+wr^2)\), and \(s+dr\). The three differences contribute \(2m^3(3r+r^3)\), \(4m^2r\), and \(2mr\), respectively. These give exactly the three stated coefficients. The case \(u=v=0\) gives zero directly.

## 3. Nonnegative determinant: explicit factored identity

The quadratic in m in (2) is nonnegative. Indeed, expand its determinant:
\[
 AC-B^2=r^2(p+qr+Rr^2),
\]
where
\[
 p=sw-(A_1-C_1)^2/4,\quad
 q=s E_1+(2C_1-A_1)w,\quad
 R=E_1 C_1-w^2.
\]
The chosen functions satisfy
\[
 q=0,\qquad R<0,\qquad
 p+R=\frac{d^4(1-d^2)(5d^2-1)^2}{D}\ge0. \tag{3}
\]
For the middle inequality use \(C_1>0,E_1<0,w>0\). For the first identity \(2C_1-A_1=3d(1-d^2)s/D\). For the last, \(A_1-C_1=18d^5(1-d^2)/D\) and
\[
\begin{aligned}
 p+R
 &=w(s-w)-81d^{10}(1-d^2)^2/D^2\\
 &\quad-9d^6(1-d^2)^2(1-d^2+7d^4)/D^2\\
 &=d^4(1-d^2)-9d^6(1-d^2)^2/D\\
 &=\frac{d^4(1-d^2)[D-9d^2(1-d^2)]}{D}\\
 &=\frac{d^4(1-d^2)(5d^2-1)^2}{D}.
\end{aligned}
\]
Consequently \(AC-B^2=r^2[(p+R)+(-R)(1-r^2)]\ge0\), and it is strictly positive when \(0<|r|<1\). Also C(0)=s>0. The continuous linear function C cannot vanish in \(-1<r<1\): at a nonzero such root the determinant would be \(-B^2\le0\), contradicting strict positivity. Therefore C>0 there, and A is nonnegative because \(AC\ge B^2\); completing the square gives \(Am^2-2Bm+C\ge0\). Equivalently use \(C^{-1}(Bm-C)^2+(A-B^2/C)m^2\). The endpoints r=±1 follow by continuity, without needing any division at an endpoint.

Applying (2) around the cycle with \(u=y_i,v=y_{i-1}\), all three correction terms telescope to zero, and \(\sum (h(u)+h(v))/2=\sum h(y_i)\). Thus \(\sum h(z_i)\ge k\sum h(y_i)\), exactly (1).

## 4. Sharpness

Take any even \(N>3\), and for \(0<d<1\) set \(a=(1+d)/2,b=(1-d)/2\), and y alternating between \(1+d\) and \(1-d\). Then z alternates between \(1+d^2\) and \(1-d^2\). Directly,
\[
 F((a,b))=\frac{d^2(1-d^2)}4,\qquad
 F(y)=N^2 d^2(1-d^2),\qquad F(z)=N^2d^4(1-d^4).
\]
Their ratio is \(4(1+d^2)/(1-d^2)\), which tends to 4 as d decreases to zero. Therefore no larger uniform constant works, including at the single modulus N=4. QED.

## 5. Scope

This replaces the nonoptimal uniform 1/28 bound with the exact sharp constant, by a pointwise cubic certificate and telescoping differences, not a limiting numerical optimization. Combined with the prior cyclic n>=2 counterexample and the independent noncyclic results in this directory, the cyclic classification is now quantitative and sharp for n=1. The proof uses only the equality of consecutive-coordinate marginal sums, so (1) also holds for any finite pair of equally distributed nonnegative random variables u,v, with sums replaced by expectations. Independent review and scoped priority pending. The earlier uniform bound and the cyclic n>=2 prior obstruction are explicitly credited.
