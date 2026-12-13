# Common-width sums of separated rational kernels: a log-free \(L^p\) theorem

**Status:** proved structural theorem with a conditional application gate for Issue #4265. The theorem is not a solution of the original problem until its exact kernel representation and centre hypotheses are verified.

## Theorem (separated translates)

Fix \(d\ge1\), \(\eta>0\), and an even nonnegative kernel \(K\in L^1(\mathbb R^d)\cap L^2(\mathbb R^d)\) such that
\[
(K*K)(x)\le C_0(1+|x|)^{-d-\eta}
\qquad(x\in\mathbb R^d).
\]
Let \(a_1,\ldots,a_N\in\mathbb R^d\) be pairwise \(\delta\)-separated, let \(w>0\), and set
\[
K_w(x)=w^{-d}K(x/w),\qquad
F_w(x)=\sum_{j=1}^N c_jK_w(x-a_j),
\qquad c_j\ge0.
\]
Then for every \(1\le p\le2\),
\[
\boxed{\|F_w\|_p^p\le\left(\|K\|_1\sum_jc_j\right)^{2-p}\left[C_{d,\eta}C_0(w^{-d}+\delta^{-d})\sum_jc_j^2\right]^{p-1}.}
For unit coefficients this simplifies to
\[
\|F_w\|_p^p
\le C_{K,d,\eta,p}\,N\,(w^{-d}+\delta^{-d})^{p-1}.
\]
The bound is uniform in the common width and contains no scale logarithm.

## Proof

Scaling and evenness give
\[
\int_{\mathbb R^d}K_w(x-a_i)K_w(x-a_j)\,dx
=w^{-d}(K*K)((a_i-a_j)/w).
\]
Hence
\[
\|F_w\|_2^2
=w^{-d}\sum_{i,j}c_ic_j(K*K)((a_i-a_j)/w).
\]

A \(\delta\)-separated set has at most \(C_d(k+1)^{d-1}\) points in the annulus
\[
k\delta\le |a_j-a_i|<(k+1)\delta
\]
for each fixed \(i\) and integer \(k\ge1\). Indeed, the disjoint balls \(B(a_j,\delta/2)\) for those centres fit inside an annulus whose volume is at most \(C_d(k+1)^{d-1}\delta^d\).

Put \(R=w/\delta\). The convolution decay and the annular count imply
\[
\begin{aligned}
\sum_j(K*K)((a_i-a_j)/w)
&\le C_0\left(1+C_d\sum_{k\ge1}
 (k+1)^{d-1}(1+k/R)^{-d-\eta}\right)\\
&\le C_{d,\eta}C_0(1+R^d).
\end{aligned}
\]
For \(R\le1\), bound the summand by \(C R^{d+\eta}k^{-1-\eta}\); for \(R\ge1\), split at \(k=R\), obtaining \(O(R^d)\) from each part. Therefore
\[
\sup_i\sum_j w^{-d}(K*K)((a_i-a_j)/w)
\le C_{d,\eta}C_0(w^{-d}+\delta^{-d}).
\]
Using \(2c_ic_j\le c_i^2+c_j^2\) and symmetry,
\[
\|F_w\|_2^2
\le C_{d,\eta}C_0(w^{-d}+\delta^{-d})\sum_i c_i^2.
\]
Since \(K\ge0\), \(\|F_w\|_1=\|K\|_1\sum_i c_i\). The strong \(L^1\)-\(L^2\) interpolation lemma in [the common-width interpolation note](common-width-logfree-interpolation-agent23.md) now gives the result. \(\square\)

## Sharpness of the width/density scale

For a long block of lattice centres \(a_j\in\delta\mathbb Z^d\), the density profile satisfies
\[
D_w(\mathbf a)\asymp_{d,\eta}1+(w/\delta)^d
\]
away from the block boundary, by comparison of the lattice sum with its radial integral. Thus
\[
w^{-d}D_w\asymp w^{-d}+\delta^{-d};
\]
the two terms in the separated-centre estimate are both necessary at the level of the Gram-matrix bound. When \(w\gg\delta\), the scaled lattice sum is a Riemann sum and \(F_w\) is approximately the constant \(\delta^{-d}\|K\|_1\) on the interior, yielding \(\|F_w\|_p^p\asymp N\delta^{-d(p-1)}\). When \(w\ll\delta\), the translates are essentially disjoint and \(\|F_w\|_p^p\asymp Nw^{-d(p-1)}\) (for kernels with the stated decay and \(K\in L^p\)). Hence the scale dependence in the upper bound is sharp for lattice configurations.

## Rational-centre consequences

- If \(a_j\in Q^{-1}\mathbb Z^d\) are distinct (one common denominator/grid), then \(\delta\ge Q^{-1}\), so the scale factor is \(w^{-d}+Q^d\).
- If each coordinate of each centre is a reduced rational with denominator at most \(Q\), then distinct centres differ in some coordinate by at least \(Q^{-2}\); hence \(\delta\ge Q^{-2}\), and the scale factor is \(w^{-d}+Q^{2d}\).
- Keep these hypotheses separate. A common denominator gives the stronger \(Q^{-d}\) density scale; individual denominator bounds alone do not.

## Rational power-kernel specialization

For
\[
K_{s,d}(x)=(1+|x|^2)^{-s},\qquad s>d/2,
\]
one has \(K_{s,d}\in L^1\cap L^2\) and
\[
(K_{s,d}*K_{s,d})(x)
\le C_{s,d}(1+|x|)^{-2s}.
\]
To see the decay, split the convolution integral into the two regions \(|y|\ge|x|/2\) and \(|x-y|\ge|x|/2\); on each region one factor is \(O((1+|x|)^{-2s})\) and the other integrates to \(\|K_{s,d}\|_1\). Since \(2s>d\), the theorem applies with \(\eta=2s-d\). Thus positive common-width translates of this rational power kernel satisfy
\[
\left\|\sum_j c_jw^{-d}
  \left(1+\frac{|\,\cdot-a_j\,|^2}{w^2}\right)^{-s}
\right\|_p^p
\le C_{s,d,p}
\left(\sum_jc_j\right)^{2-p}
\left[(w^{-d}+\delta^{-d})\sum_jc_j^2\right]^{p-1}.
\]
The argument does not require \(2s\) to be an integer or half-integer; it uses only the integrable tail. This observation is useful only when the target has this positive-kernel structure.

## Applicability gate for Issue #4265

The theorem applies to the original common-width object only if it is a positive sum of translates of an even nonnegative kernel whose self-convolution has the stated decay, with the same width and centre-separation hypotheses. The rational power-kernel specialization is a candidate if the original kernel is \((w^2+|x-a|^2)^{-s}\) up to normalization. It does **not** automatically apply to signed/complex sums, logarithmic derivatives, higher-order oscillatory kernels, or unequal widths. Verify the exact original formula before promoting this to a result on Issue #4265.
