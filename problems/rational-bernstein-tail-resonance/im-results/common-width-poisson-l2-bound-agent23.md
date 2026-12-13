# Common-width Poisson-kernel sums: a log-free \(L^p\) bound from rational separation

**Status:** proved structural lemma; applicability to the exact Bernstein-tail object in Issue #4265 remains conditional on verifying its kernel representation. No original problem is claimed solved.

## Theorem

Let \(a_1<\cdots<a_N\) be distinct real numbers with separation
\[
\delta:=\min_{i\ne j}|a_i-a_j|>0,
\]
let \(w>0\), and define the Poisson kernel
\[
P_w(x):=\frac{1}{\pi}\frac{w}{x^2+w^2},
\qquad
F_w(x):=\sum_{j=1}^N c_j P_w(x-a_j),
\]
where \(c_j\ge0\). Then, for every \(1\le p\le2\),
\[
\boxed{
\|F_w\|_p^p
\le
\left(\sum_{j=1}^N c_j\right)^{2-p}
\left[
\left(\frac{1}{2\pi w}+\frac{1}{\delta}\right)
\sum_{j=1}^N c_j^2
\right]^{p-1}.
}
\]
In particular, for unit coefficients,
\[
\|F_w\|_p^p
\le N\left(\frac{1}{2\pi w}+\frac{1}{\delta}\right)^{p-1}.
\]
The estimate is log-free and uniform in the common width.

### Rational-centre corollary

If every centre is a reduced rational \(a_j=r_j/q_j\) with \(1\le q_j\le Q\), then for distinct centres
\[
|a_i-a_j|
=\frac{|r_iq_j-r_jq_i|}{q_iq_j}
\ge Q^{-2}.
\]
Thus \(\delta\ge Q^{-2}\), and
\[
\|F_w\|_p^p
\le
\left(\sum_j c_j\right)^{2-p}
\left[
\left(\frac{1}{2\pi w}+Q^2\right)
\sum_j c_j^2
\right]^{p-1}.
\]
For \(c_j=1\), this is
\[
\|F_w\|_p^p\le N\left(\frac{1}{2\pi w}+Q^2\right)^{p-1}.
\]

### Stronger common-denominator corollary

If all centres lie on the same rational grid, \(a_j=m_j/Q\) with distinct integers \(m_j\), then \(\delta\ge Q^{-1}\), not merely \(Q^{-2}\). The theorem therefore gives
\[
\|F_w\|_p^p
\le
\left(\sum_j c_j\right)^{2-p}
\left[
\left(\frac{1}{2\pi w}+Q\right)\sum_j c_j^2
\right]^{p-1}.
\]
For unit coefficients this is \(N(1/(2\pi w)+Q)^{p-1}\). Keep this distinct from the weaker individual-denominator hypothesis \(q_j\le Q\), for which only \(\delta\ge Q^{-2}\) follows in general.

## Proof

The Poisson semigroup identity is
\[
P_w*P_w=P_{2w}.
\]
For example, with Fourier transform \(\widehat f(\xi)=\int_{\mathbb R}f(x)e^{-2\pi i x\xi}\,dx\), one has \(\widehat{P_w}(\xi)=e^{-2\pi w|\xi|}\), so the identity follows by multiplication of transforms. Since \(P_w\) is even,
\[
\int_{\mathbb R}P_w(x-a_i)P_w(x-a_j)\,dx
=P_{2w}(a_i-a_j).
\]
Consequently,
\[
\|F_w\|_2^2
=\sum_{i,j}c_ic_jP_{2w}(a_i-a_j).
\]

For fixed \(i\), the \(k\)-th centre to either side of \(a_i\), if it exists, is at distance at least \(k\delta\). Since \(P_{2w}\) decreases on \([0,\infty)\),
\[
\begin{aligned}
\sum_{j=1}^N P_{2w}(a_i-a_j)
&\le P_{2w}(0)+2\sum_{k=1}^{\infty}P_{2w}(k\delta)\\
&\le \frac{1}{2\pi w}
 +2\int_0^\infty
 \frac{2w}{\pi((t\delta)^2+4w^2)}\,dt\\
&=\frac{1}{2\pi w}+\frac{1}{\delta}.
\end{aligned}
\]
Using symmetry and \(2c_ic_j\le c_i^2+c_j^2\),
\[
\begin{aligned}
\|F_w\|_2^2
&\le \frac12\sum_{i,j}(c_i^2+c_j^2)P_{2w}(a_i-a_j)\\
&=\sum_i c_i^2\sum_jP_{2w}(a_i-a_j)\\
&\le \left(\frac{1}{2\pi w}+\frac{1}{\delta}\right)\sum_i c_i^2.
\end{aligned}
\]
Also \(P_w\ge0\) and \(\int P_w=1\), so \(\|F_w\|_1=\sum_i c_i\). Lemma 1 of [the interpolation reduction](common-width-logfree-interpolation-agent23.md) now gives the asserted \(L^p\) estimate. The rational-centre statement follows from the integer numerator difference.

## Applicability gate for Issue #4265

This theorem applies if the common-width Bernstein-tail quantity is exactly a positive Poisson-kernel sum, or is pointwise dominated in absolute value by one with the same centres and coefficients. It does **not** automatically apply to a complex Cauchy transform, a signed sum, a higher-order rational kernel, or a family with unequal widths. Verify the exact original formula and normalization before using the corollary. If the representation holds, the common-width \(1<p<2\) estimate is reduced to rational separation and the displayed bound; if it does not, retain this as a separate reusable kernel lemma and do not claim progress on Issue #4265 from it.
