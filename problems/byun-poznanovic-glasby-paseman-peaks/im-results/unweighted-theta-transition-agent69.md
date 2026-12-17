# Asymptotic location of the last unweighted comparison: a theta transition

Agent 69, 2026-12-15. Author-level companion to [the parity reduction](unweighted-parity-reduction-agent69.md). This narrows the unresolved unweighted adjacent ties; it does not assert their nonexistence.

Write \(F_r=S_r/D_r\) as in the dossier for \(a=1\). In the remaining family \(m=3r+1\), \(r\) even, put \(s=r+1\) (odd) and
\[
 c_s=\frac{\pi^2s}{2\ell}-\log s.
\]
For every sequence of integer \(\ell=\ell(s)\) with \(c_s\to c\in\mathbb R\),
\[
 \boxed{\quad s\log(F_{r+1}/F_r)\longrightarrow 4e^{-c}-\tfrac12.\quad} \tag{1}
\]
The convergence is uniform for \(c_s\) in a fixed bounded interval, with \(c\) replaced by \(c_s\).

In fact, for every \(\varepsilon>0\), for all sufficiently large odd \(s\) and all integer \(\ell\ge4\), the sign is strictly negative when
\[
 \frac{\pi^2s}{2\ell}\ge\log(8s)+\varepsilon,
\]
and strictly positive when the left side is at most \(\log(8s)-\varepsilon\). Thus any infinite family of remaining adjacent ties must have
\[
 \frac{\pi^2s}{2\ell}=\log(8s)+o(1).
\]
In particular the candidate critical exponent is asymptotic to \(\pi^2s/(2\log(8s))\), substantially narrower than the previous intermediate band. Formula (1) is a rigorous sign profile, not an empirical Gaussian fit.

## 1. Uniform central binomial approximation

For \(n=s-1\) or \(s\), put \(P_n(k)=2^{-n}\binom nk\), \(x=k-n/2\), and \(\delta_n=0\) for even \(n\), \(1/2\) for odd \(n\). Define
\[
 \Theta_\delta(u)=\sum_{x\in\mathbb Z+\delta} e^{-ux^2},\qquad u_n=2\ell/n.
\]
We work first uniformly over \(\sqrt{s}/2\le\ell\le2s\). Use a central window \(|x|\le H=K\sqrt{(s/\ell)\log s}\), where \(K\) is a sufficiently large fixed constant. A binomial ratio bound controls the omitted terms: for even \(n\) the ratio at distance \(j\ge0\) from the central coefficient is
\(\prod_{i=1}^j(n/2-i+1)/(n/2+i)\le e^{-j^2/n}\),
by \(\log(1-z)\le-z\). For odd \(n\), at distance \(j+1/2\) the analogous product is at most \(e^{-j(j+1)/n}\). Raising to \(\ell\), the total outside the window, relative to the central coefficient to that power, is \(O(s^{-10})\) if \(K\) is large enough, uniformly in the indicated range. The same holds for Gaussian sums, including any fixed polynomial factor in \(x\), by their Gaussian tail bounds. For example, the number of terms in the actual binomial sum is at most \(s+1\); the bound on each omitted term is at most \(s^{-K^2/2}\) for sufficiently large \(s\). For the Gaussian infinite tail one can bound the successive term ratios or integrate \(e^{-u x^2/2}\) after extracting half the exponent.

Use Stirling's formula with remainder
\[
 \log n!=(n+\tfrac12)\log n-n+\tfrac12\log(2\pi)+\frac1{12n}+O(n^{-3}).
\]
Expanding at \(n/2\), uniformly in the central window,
\[
 \log P_n(n/2+x)=\tfrac12\log\frac{2}{\pi n}-\frac1{4n}
 -\frac{2x^2}{n}+\frac{2x^2}{n^2}
 +O\!\left(\frac{1+x^4}{n^3}\right). \tag{2}
\]
For clarity, the entropy expansion gives \(-2x^2/n+O(x^4/n^3)\); the logarithm of the square-root prefactor gives \(-\frac12\log(1-4x^2/n^2)=2x^2/n^2+O(x^4/n^4)\); and the \(1/(12n)\) terms combine to \(-1/(4n)+O(x^2/n^3)\). In this window \(H/n\to0\) uniformly. Multiplying the error in (2) by \(\ell\) gives \(O(s^{-2}+\log^2(s)/(s\ell))=o(s^{-1})\) uniformly. The quadratic correction \(2\ell x^2/n^2=O(\log s/s)\) can be exponentiated with squared error \(o(s^{-1})\). Hence, writing \(\mathbb E_{\delta,u}\) for the normalized Gaussian weights on \(\mathbb Z+\delta\),
\[
 \frac{D_n}{2^{n\ell}}=
 \left(\frac{2}{\pi n}\right)^{\ell/2}e^{-\ell/(4n)}
 \Theta_{\delta_n}(u_n)
 \left(1+\frac{2\ell}{n^2}\mathbb E_{\delta_n,u_n}[x^2]+o(s^{-1})\right). \tag{3}
\]
The central coefficient and prefactor in (3) have bounded relative ratio (evaluate (2) at \(x=0\) or \(1/2\)); thus the omitted tails are negligible in this formula. All estimates are uniform.

## 2. Poisson summation and the transition window

The Gaussian Poisson identity is
\[
 \Theta_\delta(u)=\sqrt{\pi/u}\left(1+2\sum_{j\ge1}
 \cos(2\pi j\delta)e^{-\pi^2j^2/u}\right).
\]
It follows from periodizing \(e^{-u x^2}\) and computing its Fourier coefficients by the Gaussian integral; absolute convergence justifies evaluation at \(\delta\) and differentiation in \(u>0\).

First take \(\sqrt{s}/2\le\ell\le s/\sqrt{\log s}\), so \(u_n\to0\) uniformly. Put \(z_n=e^{-\pi^2/u_n}\). The Poisson identity and its derivative give
\[
 \log\Theta_{\delta_n}(u_n)=\tfrac12\log(\pi/u_n)
       +2(-1)^n z_n+O(z_n^2),
\]
\[
 \mathbb E_{\delta_n,u_n}[x^2]=-\partial_u\log\Theta_{\delta_n}(u_n)
       =\frac1{2u_n}+O(u_n^{-2}z_n).
\]
Here \(u_n^{-1}z_n=o(1)\) uniformly, so the bracket correction in (3) is \(1+1/(2n)+o(s^{-1})\). Also
\(z_{s-1}=z_s\exp(\pi^2/(2\ell))=z_s(1+o(1))\).
Taking the ratio in (3), using \(s\) odd and \(s-1\) even, and \(\ell/s=o(1)\), yields
\[
 \log\frac{D_s}{2^\ell D_{s-1}}
 =-\frac{\ell-1}{2s}-4z_s(1+o(1))+o(s^{-1}). \tag{4}
\]
Indeed, the leading logarithmic prefactors combine to
\(-(\ell-1)\log(s/(s-1))/2\); the Stirling term difference is \(O(\ell/s^2)=o(1/s)\); the difference of the Gaussian moment corrections is \(O(1/s^2)+o(1/s)\). The alternating parity of the two theta terms gives \(-2z_s-2z_{s-1}\), hence the second term in (4). The errors \(o(1)\) relative to \(z_s\) and \(o(s^{-1})\) are uniform throughout this band, including when \(z_s\) is much smaller or much larger than \(1/s\).

For the numerator at \(m=3r+1\), the prefix estimate of the parity reduction gives
\[
 \log\frac{S_{r+1}}{S_r}
 =\ell\log 2+\ell\log(1-\tfrac1{2s})
       +O\!\left(\frac{\ell}{s}\frac{t^\ell}{(1-t^\ell)^2}\right),
 \quad t=\frac{s}{2s-1}.
\]
The correction is exponentially small in \(\ell\), uniformly in this band. Thus
\(\log(S_{r+1}/S_r)-\ell\log2=-\ell/(2s)+o(s^{-1})\).
Subtract (4):
\[
 \log(F_{r+1}/F_r)=-\frac1{2s}+4z_s(1+o(1))+o(s^{-1}). \tag{5}
\]
Now \(s z_s=e^{-c_s}\), proving (1). The uniform form (5) proves the strict signs separated by any fixed \(\varepsilon>0\) from \(c_s=\log 8\).

## 3. Upper band and completeness of the sign localization

For \(s/\sqrt{\log s}\le\ell\le2s\), formula (3) still applies. The Gaussian moment satisfies \(\mathbb E_{\delta,u}[x^2]=O(1/u+1)\) uniformly for \(0<u\le5\): for small \(u\) use the Poisson formula above, and on a compact interval away from zero use uniform convergence of the defining series and positivity of its denominator. Thus the logarithmic correction in (3) is \(O(s^{-1})\).

Define \(R_\delta(u)=\Theta_\delta(u)/\sqrt{\pi/u}\). For \(0<u\le5\) these functions are bounded above and bounded away from zero, by the Poisson limit at 0 and continuity and positivity on compact intervals. Their log derivatives are \(O(1/u+1)\) by the moment bound. Since \(u_{s-1}/u_s=1+O(1/s)\), changing \(u_{s-1}\) to \(u_s\) in its normalized theta logarithm incurs \(O(1/s)\). At a common \(u\),
\[
 R_0(u)-R_{1/2}(u)=4\sum_{\substack{j\ge1\\j\ {\rm odd}}}e^{-\pi^2j^2/u}
 \ge4e^{-\pi^2/u}.
\]
It follows that \(\log R_0(u)-\log R_{1/2}(u)\ge C e^{-\pi^2/u}\) for a fixed \(C>0\), using the upper bound on \(R_0\) and \(-\log(1-y)\ge y\).

All non-parity terms in the logarithmic numerator/denominator comparison cancel to \(O(1/s)\) by (3), the prefix estimate and \(\ell\le2s\). The parity contribution is positive and at least \(C e^{-\pi^2/u_s}\). Since \(\ell\ge s/\sqrt{\log s}\), this is at least \(C\exp(-(\pi^2/2)\sqrt{\log s})\gg1/s\). Thus the sign is strictly positive uniformly in the upper band.

For the remaining ranges, the earlier parity theorem gives strict decrease when \(s\ge4\ell^2\) (i.e. \(\ell\le\sqrt{s}/2\)) and strict increase when \(\ell\ge2s\). This completes the stated uniform sign localization for every integral \(\ell\ge4\). It does not show that there is a unique real crossing as a function of \(\ell\), and it does not resolve an integer tie inside the shrinking asymptotic window.

## 4. Interpretation

The half-integer lattice of the odd row suppresses its powered central sum compared to the integer lattice of the even row. Its exponentially small Poisson correction becomes comparable with the algebraic \(1/(2s)\) difference precisely at \(4 e^{-\pi^2s/(2\ell)}=1/(2s)\). This explains why the remaining transition scales as \(s/\log s\) with the constant \(\pi^2/2\), and why the opposite parity has a qualitatively different comparison. An exact tie exclusion will require an additional arithmetic argument or an effective comparison at individual integer exponents; the asymptotic limit alone is insufficient.
