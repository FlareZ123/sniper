# Unweighted higher powers: parity-sensitive reduction of the last comparisons

Author-level, independent review and literature priority pending. Companion to [localization](localization-agent69.md), [middle uniqueness regimes](uniqueness-regimes-agent69.md), and [unweighted cubes](cubic-unweighted-agent69.md).

For the unweighted case \(a=1\), write \(S_r=\sum_{i=0}^r\binom mi^\ell\), \(D_r=\sum_{i=0}^r\binom ri^\ell\), \(F_r=S_r/D_r\). For all integers \(\ell\ge4\), \(m\ge r+1\), \(r\ge1\), we prove:

* \(F_{r+1}<F_r\) if \(m\le3r\).
* \(F_{r+1}>F_r\) if \(m\ge3r+2\).
* At \(m=3r+1\), \(F_{r+1}<F_r\) for every odd \(r\).
* At \(m=3r+1\), for even \(r\), the sign is strictly negative when \(s=r+1\ge4\ell^2\), and strictly positive when \(\ell\ge2s\). For \(r=2\), the sign is negative at \(\ell=4,5\) and positive for \(\ell\ge6\).

Thus the remaining unweighted adjacent ties can only occur at even \(r\ge4\), \(m=3r+1\), with \(\sqrt{s}/2<\ell<2s\), \(\ell\ge4\). No claim that these remaining ties exist, or that uniqueness is completely settled.

## 1. Numerator bound and outer signs

For \(B=(m-r)/(r+1)>1\), \(s=r+1\), \(t=1/B\), let
$$
 C=\frac{m+1}{m-r+1}\frac{t^\ell}{(1-t^\ell)^2}.
$$
The prefix comparison in the localization proof gives
$$
 B^\ell<\frac{S_{r+1}}{S_r}\le B^\ell(1+\ell C/s).
$$
For clarity, let \(U_j=S_j/\binom mj^\ell\). The consecutive backward factors defining \(U_r,U_{r+1}\) are at most \(t\), and their differences are at most \(t(m+1)/(s(m-r+1))\). Telescoping products yields \(U_{r+1}-U_r\le(\ell/s)C\) after summing \(\sum_{k\ge1} k t^{k\ell}\); divide by \(U_r\ge1\). Strict lower follows by comparing each term in \(S_{r+1}\) to the corresponding shifted term in \(S_r\), since binomial successive ratios decrease, and \(S_{r+1}\) contains an extra positive term. The ratio \(S_{r+1}/S_r\) is strictly increasing with integer \(m\ge r+1\) (divide by the last coefficient and compare the backward factors).

For \(m=3r\) and \(r\ge15\), \(B=2(1-1/s)\), \(t\le8/15\), \((m+1)/(m-r+1)<3/2\). The Jensen denominator lower bound from the localization proof gives
$$
 D_{r+1}/D_r\ge2^\ell(s/(s+1))^{\ell-1}.
$$
Taking logarithms, the numerator normalized by \(2^\ell\) has log at most \(-\ell/s+\ell C/s\), while the denominator's log is at least \(-(\ell-1)/s\). Since \(\ell C\le6(8/15)^4/(1-(8/15)^4)^2<1\) for all \(\ell\ge4\), the inequality is strict. Here \(L t^L/(1-t^L)^2\) decreases with integer \(L\ge4\) for \(t\le8/15\), because the ratio for consecutive \(L\)'s is at most \((L+1)t/L<1\). The finite \(r\le14\) cases at \(m=3r\) are covered by the exact certificate in Section 5. Monotonicity then gives strict decrease at every smaller \(m\).

If \(m\ge3r+2\), \(B\ge2\) and the strict numerator lower bound and Minkowski's denominator upper bound \(D_{r+1}/D_r\le2^\ell\) give the claimed rise.

## 2. A stronger denominator lower bound for odd \(r\)

For \(s=r+1\) even, we prove
$$
 \frac{D_s}{D_{s-1}}\ge2^\ell(1-1/s)^{(\ell-1)/2}. \tag{16}
$$
This uses a central Fourier convolution argument and is not a normal approximation.

Let \(f_n(x)=\cos^n x\) for \(|x|\le\pi/2\), zero elsewhere. For positive integral \(n\), the constant-term formula for \(D_n\) gives
$$
 2^{-n\ell}D_n=\pi^{-(\ell-1)}
       \sum_{j\in\mathbb Z}(-1)^{jn}f_n^{*\ell}(j\pi).
$$
Indeed, the constant term of \(\prod_{i=1}^{\ell-1}(1+z_i)^n (1+(z_1\cdots z_{\ell-1})^{-1})^n\) selects the equal binomial indices. Integrate \(z_i=e^{2ix_i}\), \(|x_i|\le\pi/2\): the phases cancel, leaving \(\prod \cos^n x_i\,\cos^n(\sum x_i)\). Partition according to \(j\pi-\sum x_i\in[-\pi/2,\pi/2]\); the sign of the last factor is \((-1)^{jn}\), yielding the displayed convolution. Boundary sets have measure zero.

Each \(f_n\) is nonnegative, even, and nonincreasing on \([0,\infty)\). Convolution preserves these three properties: write each even decreasing function as a positive layer-cake mixture of symmetric interval indicators; the convolution of two such indicators is the intersection length of intervals as a function of their displacement, which is even and decreasing in the absolute displacement. Iteration proves the assertion. Consequently \(f_n^{*\ell}(j\pi)\) decreases with nonnegative \(j\). The alternating sum for odd \(n\) is at most its central term, by pairing the negative \(j=1\) term with positive \(j=2\), and so on. The sum for even \(n\) is at least its central term. It follows that for even \(s\),
$$
 \frac{D_s}{2^\ell D_{s-1}}\ge\frac{I(s)}{I(s-1)},\qquad I(n)=f_n^{*\ell}(0).
$$

For real \(n>0\), \(I(n)=\int_P e^{-nV(x)}dx\), where \(d=\ell-1\), \(P=\{x\in\mathbb R^d: |x_i|<\pi/2,\ |\sum_i x_i|<\pi/2\}\) and
$$
 V(x)=-\sum_i\log\cos x_i-\log\cos(\sum_i x_i).
$$
The inequality \(y\tan y\ge2\log\sec y\) for \(|y|<\pi/2\) follows by differentiating for \(y\ge0\): derivative of the difference is \(y\sec^2 y-\tan y\ge0\) since \(y\ge\sin y\cos y\). Therefore \(x\cdot\nabla V\ge2V\). Integrate the divergence of \(x e^{-nV}\) on \(P\); the boundary term vanishes because a cosine factor vanishes on each boundary face. More formally, integrate over \((1-\varepsilon)P\) and pass to the limit: the boundary integrand tends uniformly to zero, and \(e^{-nV}x\cdot\nabla V\) is integrable for \(n>0\) because near each face the singular factor is bounded by a constant times \(\cos^{n-1}\), which is integrable. This yields \(n\int x\cdot\nabla V e^{-nV}=d I(n)\), hence \(\int V e^{-nV}/I(n)\le d/(2n)\). Differentiation under the integral is justified by the same integrability (or \(V e^{-nV}\le C e^{-nV/2}\)). Thus \((\log I)'(n)\ge-d/(2n)\). Integrating from \(s-1\) to \(s\) proves (16).

Now let \(m=3r+1\), \(B=2(1-1/(2s))\), \(t=s/(2s-1)\), and \(s\ge32\) even. The factor \((m+1)/(m-r+1)<3/2\). By (16) and Section 1, the log of the ratio of the numerator-growth upper bound to denominator-growth lower bound is at most
$$
 \frac12\log(1-1/s)+\frac\ell2\log\left(1+\frac1{4s(s-1)}\right)+\ell C/s
 \le\frac{-1/2+\ell/(8(s-1))+\ell C}{s}.
$$
For \(4\le\ell\le2s\), the right side is strictly negative:
* At \(\ell=4\), use \(t\le32/63\) to bound \(\ell C+\ell/(8(s-1))<1/2\).
* At \(\ell=5\), the same bound holds.
* For \(\ell\ge6\), bound \(\ell C\) by \(9(32/63)^6/(1-(32/63)^6)^2\), and \(\ell/(8(s-1))\le32/(4\cdot31)\); their sum is below \(1/2\).

All three rational comparisons are included in the checker. If \(\ell\ge2s\), write \(s=2n\) and \(R_j=\binom{2n}{n-j}/\binom{2n}n\). Then
$$
 D_{2n}=\binom{2n}n^\ell(1+2\sum_{j=1}^nR_j^\ell),\quad
 D_{2n-1}=2(\tfrac12\binom{2n}n)^\ell
         \sum_{j=0}^{n-1}((1-j/n)R_j)^\ell.
$$
This gives \(D_s/D_{s-1}\ge2^{\ell-1}\). The numerator upper bound divided by \(2^\ell\) is at most \(e^{-\ell/(2s)}(1+\ell C/s)\le e^{-1}(1+\frac{1}{2s})<1/2\), using \(\ell C<1/2\) from the rational comparison at \(\ell=4\) and monotonicity thereafter. For example \(e>5/2\) suffices for the last strict inequality. This proves strict decrease for all odd \(r\ge31\). Section 5 certifies odd \(1\le r\le29\).

## 3. A discrete birth–death lower bound, all parities

For every \(s\ge1\) and positive integral \(\ell\), use probability weights \(w_k=\binom sk^\ell/D_s\), \(0\le k\le s\). Let \(Y=2k/s-1\), and \(T=\mathbb E[(1+Y)^\ell]=\mathbb E[(1-Y)^\ell]=2^\ell D_{s-1}/D_s\). Detailed balance \(w_k(s-k)^\ell=w_{k+1}(k+1)^\ell\) gives
$$
 \mathbb E[k(k^\ell-(s-k)^\ell)]=\mathbb E[(s-k)^\ell].
$$
Indeed, shift the sum of \((k+1)(s-k)^\ell\) by one index and subtract the sum of \(k(s-k)^\ell\). Since the mean of the difference of the two rates is zero by symmetry, the left side may replace \(k\) by \(k-s/2\). Dividing by \((s/2)^\ell\) gives
$$
 \frac{s}{2}\mathbb E[Y((1+Y)^\ell-(1-Y)^\ell)]=T.
$$
Termwise comparison of even polynomial coefficients gives for all \(-1\le Y\le1\),
$$
 \frac{(1+Y)^\ell+(1-Y)^\ell}{2}-1
 \le\frac{\ell-1}{4}Y((1+Y)^\ell-(1-Y)^\ell),
$$
because for even \(j\ge2\), \(\binom\ell j/\binom\ell{j-1}=(\ell-j+1)/j\le(\ell-1)/2\); the difference polynomial on the right has coefficient \(2\binom\ell{j-1}\). Taking expectations gives \(T-1\le(\ell-1)T/(2s)\). Therefore
$$
 D_s/D_{s-1}\ge2^\ell(1-(\ell-1)/(2s)). \tag{17}
$$

At \(m=3r+1\) and \(s\ge4\ell^2\) we have \(t\le64/127\). The numerator bound divided by \(2^\ell\) is at most
$$
 (1-\tfrac1{2s})^\ell(1+\ell C/s)
 \le1-\frac\ell{2s}+\frac{\ell(\ell-1)}{8s^2}+\frac{\ell C}{s}.
$$
The second-order Taylor upper bound holds on \([0,1]\) because the third derivative of \((1-x)^\ell\) is nonpositive. This is strictly less than the normalized lower bound in (17), since
\(\ell C+\ell(\ell-1)/(8s)\le6(64/127)^4/(1-(64/127)^4)^2+1/32<1/2\).
This handles both parities.

## 4. Even \(r\) at large powers

For \(s=r+1\) odd and \(s\ge5\), the central maximum ratio of row \(s\) to row \(s-1\) is \(L=2s/(s+1)\), with two equal maxima in row \(s\) and one in row \(s-1\). The ratio of any next descending pair of binomial entries to the previous pair in row \(s\) is at most \(u=(s-1)/(s+3)\). Hence
$$
 D_s/D_{s-1}\le L^\ell\,2/(1-u^\ell).
$$
At \(m=3r+1\), \(B/L=1+(s-1)/(2s^2)\). If \(\ell\ge2s\), the binomial theorem gives
$$
 (B/L)^\ell\ge 1+(1-1/s)+\tfrac14(2-1/s)(1-1/s)^2\ge261/125.
$$
Also \(u^{2s}\le e^{-8s/(s+3)}\le e^{-5}<1/100\) (e.g. the Taylor sum for \(e^5\) through degree 6 exceeds 100). Thus \(2/(1-u^\ell)<200/99<261/125\), and the strict numerator lower bound \(S_{r+1}/S_r>B^\ell\) proves increase. At \(r=2\), use the exact certificate.

## 5. Finite remainder, no unproved extrapolation

The companion checker [verify_unweighted_parity_agent69.py](../sims/verify_unweighted_parity_agent69.py) handles:

* \(m=3r\), \(1\le r\le14\): every \(\ell\ge4\) has negative adjacent growth (positive cross-product \(H\)).
* \(m=3r+1\), odd \(1\le r\le29\): every \(\ell\ge4\) has negative adjacent growth.
* \(r=2,m=7\): exact signs \(\ell=4,5\) negative, \(\ell\ge6\) positive.

The finite exponent checks plus leading-base tail certificates are exact signed integer power sums. Specifically write \(H_\ell=S_rD_{r+1}-S_{r+1}D_r=\sum_x c_x x^\ell\) after cancelling equal bases. The sign of the largest base coefficient, multiplied by its absolute coefficient \(C\), dominates all opposite-sign terms once \(C P^L>Q N^L\), where \(P\) is the largest surviving base, \(N<P\) the largest opposite-sign base and \(Q\) their total absolute coefficient. This inequality then holds for all larger exponents. The checker finds the least sufficient cutoff \(L\ge4\) and checks all smaller exponents. It verifies 2908 finite comparisons in the first family, 2696 in the second, and 14 in the third, plus their 30 infinite tails and rational constants.

The strict comparisons above reduce the unweighted uniqueness problem to the stated intermediate band. The cubic and square regimes are already covered by separate proofs; the unresolved band is not certified away by a finite numerical search.
