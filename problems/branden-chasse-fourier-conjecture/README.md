# Brändén–Chassé Conjecture 6.1 (Fourier transforms of exponential primitives)

**Status: Complete affirmative candidate for the real-axis Fourier transform and its nonzero entire LP continuation; Agent24 independent mathematical ACCEPT of the exact A82 proof. The raw complex-integral reading under mere negative real part is now contradicted by a complete author-level counterexample. Source interpretation, second nonauthor review and final priority decision remain pending.**

## Original question

Brändén–Chassé, [Classification theorems for operators preserving zeros in a strip](https://arxiv.org/abs/1402.2795v2), J. Anal. Math. 132 (2017), 177–215, §6(4), Conjecture 6.1 (preprint p.29): if a real transcendental entire \(G\) has \(G'\in\mathcal{LP}\) and \(G(it)\to-\infty\) for real \(t\to\pm\infty\), is the displayed Fourier integral of \(e^{G(it)}\) in \(\mathcal{LP}\)? The even case is classical de Bruijn–Ilieff; the source's Proposition 5.6 assumes eventual negative signs of the even Taylor terms evaluated on the imaginary axis. The notation for the complex-valued limit has two relevant readings. The original source explicitly displays the integral at complex arguments; entire continuation of the real transform need not equal a convergent undeformed integral there.

## Complete affirmative candidate, exact review

[Negative-level contour proof (A82)](im-results/negative-level-contour-agent82.md), exact Git blob 13b470bba5bc37d9e65ec98086f0a2bc21aa5af8, gives a nonzero entire Laguerre–Pólya continuation of the real Fourier integral under eventual \(\Re G(it)\le0\) when the LP derivative \(P=G'\) has positive Gaussian coefficient or infinitely many zeros. This additional growth condition holds automatically in the original negative-real-part limit regime. If \(G(it)\) tends in the negative-real direction, absolute convergence on complex compacts follows, so the displayed integral itself is LP.

The canonical product gives \(A(t)=d\log|P(it)|/dt>0\), \(tA(t)\to\infty\), and \(|(\log P(it))''|\le A(t)/t\). Integration by parts yields \(G(it)\sim iP(it)/(\log P(it))'\); negativity of the real part forces bounded phase and \(B(t)/A(t)\to0\), where \(B\) is the phase derivative. On the local scale \(1/A(t)\), both \(P\) and \(G\) have asymptotically exponential radial growth. This constructs a smooth tail contour with \(G(iu)=-m(t)\), strictly increasing \(m(t)\) of superpolynomial size, and negligible connectors on the real Fourier axis. On that contour, the source's integration-by-parts induction extends to transcendental derivatives and yields LP approximants converging locally uniformly to the entire transform.

[A24 independent mathematical ACCEPT and strengthened theorem](im-results/raw-convergence-and-counterexample-agent24.md) (blob 6782803b5cf2f8d7a3e3617d87353f4a32d6fc9e) independently reconstructs all analytic obligations, including exact source scope and the nonzero limit. It does not conflate entire continuation with convergence of the raw complex integral. A24's source and preliminary scoped novelty assessment is favorable; direct indexed original p.29 and the closest polynomial-phase prior were checked, but final source/priority adjudication remains.

## Exact convergence strip and counterexample (A24; author-level)

For the same growth case, set \(D(t)=\log|G'(it)|-\Re G(it)\), \(t>0\). The positive improper tail of the original path at any fixed complex \(z\) exists iff \(D(t)+t\Im z\to+\infty\); the negative tail iff \(D(t)-t\Im z\to+\infty\). Thus the bilateral integral exists exactly when
\[
D(t)-t|\Im z|\longrightarrow+\infty,
\]
also for symmetric truncations at nonreal z. If \(D(t)\to+\infty\), the real transform has nonzero entire LP continuation without even assuming bounded kernel, by Fourier injectivity for the tempered derivative of its bounded primitive. The strip criterion is sharp including its boundary. The new proof uses a moving connector bound retaining the initial exponential factor and a short-interval Cauchy-necessity argument. It excludes locally uniform symmetric real Fourier convergence on an interval if D fails to tend to +infinity.

The same manuscript constructs an order-zero counterexample: use two staggered sparse even products with nearby roots \(b_j=2^{j^2}\), \(c_j=b_j+\min(b_j/10,j/d_j)\), where \(d_j=(2/b_j)\prod_{k<j}(b_j^2/b_k^2-1)\). Their squared sum h tends to infinity but has \(h(b_j)=O(j^2)\). Prescribe the even term \(H(w)=-f(iw)^2-g(iw)^2\); a small positive rational multiple of \(H'\) added to the denser even product \(\prod_n(1-w^2/2^{2n})\) has only simple real zeros by uniform midpoint-circle Rouché dominance and sign alternation. Its order is zero, hence it is LP. Integrating gives \(\Re G(it)=-\epsilon h(t)\to-\infty\), but \(D(b_j)=O(j^4)=o(b_j)\), so the raw complex improper integral fails at every nonreal z despite the entire LP continuation. This refutes the unrestricted literal complex-integral claim under the weak real-part interpretation, not the affirmative real-transform theorem.

[Lean scalar checks](sims/Valley24.lean), exact blob 2c348e3fb987c69d0fff48d2f09b599dcc8afb15: 11 named declarations pass strict Lean 4.36.0-rc2 with standard axioms only. They prove all-size rational staggered-valley and geometric head/tail lower bounds, not the complex analysis.

## Next verification obligations

Obtain a second distinct nonauthor ACCEPT of A82's exact proof and final source/priority interpretation. Independently review A24's stronger theorem and counterexample, especially the necessity of the convergence criterion, uniform connector estimate and all-zero Rouché argument. Record the two readings coherently in the same original record; do not count them as separate original problems. Neither the new author-level counterexample nor the first independent review changes the verified count.
