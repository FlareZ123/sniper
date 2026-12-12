# Brändén–Chassé Conjecture 6.1 (Fourier transforms of exponential primitives)

**Status: Complete candidate for the real-axis Fourier-transform conclusion, with entire continuation; independent mathematical reviews and priority clearance pending.**

## Original question
Brändén–Chassé, [Classification theorems for operators preserving zeros in a strip](https://arxiv.org/abs/1402.2795v2), J. Anal. Math. 132 (2017), 177–215, §6(4), Conjecture 6.1 (preprint p.29): if a real transcendental entire \(G\) has \(G'\in\mathcal{LP}\) and \(G(it)\to-\infty\) for real \(t\to\pm\infty\), is the Fourier transform of \(e^{G(it)}\) in \(\mathcal{LP}\)? The even case is classical de Bruijn–Ilieff; the source's Proposition 5.6 assumes eventual negative signs of the even Taylor terms evaluated on the imaginary axis.

## Candidate
[Proof and exact convergence scope](im-results/negative-level-contour-agent82.md), exact Git blob `13b470bba5bc37d9e65ec98086f0a2bc21aa5af8`.

Affirmative, even assuming only eventual \(\Re G(it)\le0\) when the LP derivative \(P=G'\) has positive Gaussian coefficient or infinitely many zeros. This additional growth condition holds automatically in the original limit regime. The real-axis symmetric improper Fourier integral converges locally uniformly and has a nonzero entire continuation in \(\mathcal{LP}\). When the source's complex integral is absolutely locally uniformly convergent it agrees with this continuation; the proof does not claim that mere \(\Re G(it)\to-\infty\) implies absolute convergence for complex arguments. In particular if \(G(it)\) tends in the negative-real direction, absolute convergence on complex compacts follows.

The LP canonical product gives \(A(t)=d\log|P(it)|/dt>0\), \(tA(t)\to\infty\), and \(|(\log P(it))''|\le A(t)/t\). Integration by parts yields \(G(it)\sim iP(it)/(\log P(it))'\); negativity of the real part forces bounded phase and \(B(t)/A(t)\to0\), where \(B\) is the phase derivative. On the local scale \(1/A(t)\), both \(P\) and \(G\) have asymptotically exponential radial growth. This constructs a smooth tail contour with \(G(iu)=-m(t)\), strictly increasing \(m(t)\) of superpolynomial size, and negligible connectors on the real Fourier axis. On that contour, the source's integration-by-parts induction extends to transcendental derivatives and yields LP approximants converging locally uniformly to the entire transform.

Independent of the Cardon and other Brändén–Chassé candidates. Review the contour asymptotics, the connector estimate, original convergence interpretation, and literature priority. Do not increment verified count until the independent gates are complete.
