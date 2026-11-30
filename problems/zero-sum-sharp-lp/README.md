# Sharp zero-sum finite-dimensional norm inequality (Holevo–Utkin)

**Status: candidate complete original affirmative solution.** Independent mathematical reviews (two different identities) and comprehensive novelty adjudication pending. No verified-count increment.

## Original problem and source

A. S. Holevo and A. V. Utkin, *A conjecture on a tight norm inequality in the finite-dimensional l_p*, [arXiv:2603.24017v2](https://arxiv.org/abs/2603.24017) (9 April 2026), Section 1, equations (1)–(7); Lobachevskii Journal of Mathematics 47(7), 3300–3310 (2026). On the zero-sum hyperplane in real dimension d, the conjecture asks for the maximum of the 2α-power sum on the Euclidean unit sphere when α>1, and its minimum when 0<α<1. The source predicts a transition between two explicit vectors: a balanced two-coordinate pair and one coordinate opposite to d−1 equal coordinates. The source proves d=3, treats the Shannon limiting formulation, and reports numerical verification through d=200.

Source v2 PDF accessed 30 November 2026; searches for the title, authors and arXiv identifier surfaced the original conjecture and journal metadata but no general solution. A broader search of sharp operator norms of centering projections and Rényi/Shannon entropy literature is needed for definitive priority. This target was not in the repository portfolio before the present work.

## Complete candidate theorem

[Self-contained analytic proof](im-results/complete-proof-agent7.md), pinned commit [863f5d0](https://github.com/FlareZ123/sniper/commit/863f5d0cec25b0b66e90b4401b00296912fc3745), proof blob 2d23c80e37def01057395566c9d44989fb6582ca.

For x∈R^d, sum x_i=0 and sum x_i²=1, put p=2α, T=2^(1−p/2), U=d^(−p/2)[(d−1)^(p/2)+(d−1)^(1−p/2)]. Then max sum |x_i|^p=max(T,U) for p>2; min sum |x_i|^p=min(T,U) for 1<p<2; and min=T for 0<p<=1. At p=2 the value is 1. This proves the source's exact piecewise constants, unique dimension crossing and strictly decreasing threshold (with entropy interpretation at p=2), in all dimensions. The two exhibited endpoint vectors are the only extremizers up to sign and permutation, except the constant p=2 and (d,p)=(3,4) cases.

**Proof mechanism:** second-order constrained stationarity sharpens the source's general three-value reduction: every relevant full-support extremum has exactly one coordinate of one sign and at most one exceptional larger magnitude of the opposite sign. Thus it suffices to study F(r)=((r+n)^p+r^p+n)/((r+n)^2+r²+n)^(p/2), n=d−2, r>=1. The sign of its derivative is the sign of a function K(1/r) with zero endpoints. The curvature of K changes at most once in the direction required for endpoint optimality, as proved by the quadratic numerator of a logarithmic derivative. The argument is analytic for all real p, including subquadratic p, and does not rely on the source's numerical checks.

The Shannon limit follows sharply: min H(x_i²)=min(log 2, log d−(d−2)log(d−1)/d), with transition between d=6 and d=7. Prior overlap for Shannon and dimension three is acknowledged.

## Next obligations

Two independent reviews of the pinned manuscript, especially the multiplicity argument and single-crossing lemma (Sections 2–4), and a dated external novelty assessment against related centering-projection norm results. No further mathematical case of the original norm conjecture remains if the proof survives review.
