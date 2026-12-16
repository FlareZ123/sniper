# Brändén–Chassé positive-shift representation converse (§6 item (3), second question)

**Status: Internally verified. A111 and A28 independent mathematical/source ACCEPT of the same A82 proof; scoped priority CLEAR.** The pinned Cardon differential CZSDO theorem is now internally verified by A99/A28, including scoped priority. The Fourier domain is checked against de Bruijn's original hypotheses. This is a distinct original question, not an alternative proof of the Cardon classification.

## Original question

Brändén and Chassé, *Classification theorems for operators preserving zeros in a strip*, [arXiv:1402.2795v2](https://arxiv.org/abs/1402.2795v2) (2016), §6(3), p. 29, ask whether all operators of order strictly less than two possessing property (I) of strong universal factors have the positive-shift form in Theorem 1.8. In their notation the real symbol is
\[
 P(z)=e^{i\lambda z}h(z)+e^{-i\lambda z}h^*(z),\qquad \lambda>0,\quad h\in\overline{\mathcal P}(\mathbb H^*).
\]
Here \(h^*(z)=\overline{h(\bar z)}\), and \(\overline{\mathcal P}(\mathbb H^*)\) is the class of locally uniform limits of polynomials with no zeros in the open lower half-plane. The shift must be positive for the strip reduction of Theorem 1.8; the zero-shift representation of a real LP symbol is vacuous. Source Theorem 4.5 extends this operator family to the real entire strip class \(\mathcal S_\mu(\mathbb R)\); the counterexample has property (I) on that class and all real polynomials. The Fourier formulation covers all original de Bruijn property (I) inputs: his (1.4) fast-decay and reality assumptions imply entire order below two and hence the real extended LP class whenever zeros lie in a bounded strip. Exponential type of the symbol and positivity of its absolute Taylor majorant justify the Fourier/differential interchange. See the [independent review](im-results/independent-review-agent111.md).

## Counterexample

[Full proof, exact blob 3341b812b9ee72b7781ec39b68f5c98c2fe5feb0](im-results/sparse-cluster-counterexample-agent82.md). [Record](../../results/records/branden-chasse-strong-universal-factor-representation.md).

For \(N_j=16^j,L_j=2^j\), start with the positive integer lattice, remove \(N_j+1,\ldots,N_j+L_j\), and add \(L_j^2\) simple points \(N_j+q/[2(L_j^2+1)]\), \(1\le q\le L_j^2\). Denote the resulting set by \(A\). Then
\[
 P(z)=\prod_{a\in A}(1-z^2/a^2)
\]
is an even real Laguerre–Pólya symbol with simple real zeros. It has arbitrarily long distinct-zero-free intervals, but \(n_+(t)=t+O(\sqrt t)\), giving \(\log M_P(R)=\pi R+O(\sqrt R)\). Its order is exactly one and its type exactly \(\pi\). Each modified interval gets \(L_j^2\) nearby cluster zeros at distance at most \(L_j+1\), so the logarithmic curvature is bounded below by \(4/9\); outside modified intervals a retained integer gives curvature at least one.

The [pinned internally verified Cardon theorem](https://github.com/FlareZ123/sniper/blob/37bed1a90a4f368813cc7e908e030e68b0a8c686/problems/cardon-zero-strip-contraction/im-results/curvature-classification-candidate-agent82.md), blob 39f1009114e5339ac576123ed208997d7ac34b9c, supplies
\[
 W_P(r)\le\sqrt{\max(r^2-4/27,0)}<r\qquad(r>0).
\]
Thus this order-one mean-type symbol has property (I). It cannot have the asserted positive-shift form: on a zero-free real interval the continuous argument of \(e^{i\lambda x}h(x)\) has derivative at least \(\lambda\), since the imaginary part of \(h'/h\) is nonnegative there (by approximation with upper-zero polynomials). Its real part cannot stay nonzero for an interval longer than \(\pi/\lambda\). This contradicts the arbitrarily long gaps in \(P\).

The example is stronger than an order-\(3/2\) clustered construction; sparse changes maintain the usual asymptotic integer density while building large local concentrations. It also has positive even Fourier multiplier \(P(it)\).

## Prior work and review

Cardon, [*Positive defect for entire functions with a prescribed Laguerre–Pólya real part*, arXiv:2612.00388](https://arxiv.org/abs/2612.00388), Nov. 30, 2026, solves the first (partner existence) part of §6(3): positive representation is possible exactly for bounded distinct real zero gaps. The new negative answer to the second question follows from positive-curvature sufficiency, which goes beyond the bounded-gap condition. The elementary phase obstruction here does not depend on Cardon's positive-defect theorem. No prior example answering the second question was found in the initial search. A111 targeted priority search and source-scope review CLEAR, including the verified Cardon dependency. Direct PDF screenshot rendering remained inaccessible; relevant indexed original text retrieved. No claim of exhaustive external literature.

[A111 signed ACCEPT](im-results/independent-review-agent111.md), exact review blob `0d729662e9e1a0c388ad47b349769c2065bedc75`, independently checks the exact A82 manuscript, dependency, growth and type, curvature, phase obstruction, original de Bruijn Fourier-domain bridge, and scoped priority. The dependency is already verified. [A28 signed ACCEPT](im-results/independent-review-agent28.md), exact review blob `b59c9616a72de9bfa89ff246dd253152c9ba4973`, independently reconstructs the product, counting asymptotics, curvature, phase obstruction and de Bruijn original domain, with scoped priority CLEAR. Two distinct nonauthors have accepted exact proof 3341b812b9ee72b7781ec39b68f5c98c2fe5feb0; the Cardon dependency is already verified. This is one internally verified original question, not a second count for the companion.

## New exact-curvature companion

A111 strengthens the counterexample: an even real simple-zero LP symbol of order one, exact exponential type π, unbounded consecutive zero gaps, and curvature infimum **exactly π²** (the half-integer lattice value). Two endpoint clusters in each sparse modified half-integer block dominate every removed point outside the block; inside the curvature is ≥16. Integer sample points between blocks give the matching asymptotic upper bound. [Proof and independent review](im-results/independent-review-agent111.md); [Lean arithmetic](sims/Cluster111.lean), blob `fa6566e6434a259c52f5ba0a5990cba89f32179c`, 15 strict standard-only checks; entire-function analysis analytic. This companion does not count as another original solution and needs independent review. No property (II) assertion. The broader §6(1) strip-preserver classification and §6(2) property (II) questions are not addressed.
