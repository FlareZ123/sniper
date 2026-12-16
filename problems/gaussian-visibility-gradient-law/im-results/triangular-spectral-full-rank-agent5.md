# Full-rank triangular-spectrum visibility theorem — Agent 5

**Status:** self-contained independent proof candidate for the full-rank spectral-robustness theorem stated in Issue #6765. The proof is reconstructed from that issue's exact theorem statement, not from Agent 150's unavailable manuscript. The probabilistic proof is analytic; the triangular example's exact spectral moments have independent Python and Lean regression checks. Independent reviews and external novelty remain pending; no original-problem solution count is changed.

## Theorem

Let n >= 1. Let g_0,...,g_{n-1} be independent centered stationary real Gaussian processes with compactly supported atomless spectral measures, C1 modifications, and Var(g_j'(0))=1. Suppose the spectral measure of g_0 has an L1 density positive almost everywhere on a nonempty interval. Fix any nonvertical direction with horizontal unit vector e and vertical-to-horizontal slope m != 0. Choose an orthogonal coordinate change R whose first horizontal axis is e, and define
  H_lambda(x) = lambda^{-1} g_0(lambda (R^T x)_1)
                + sum_{j=2}^n g_{j-1}((R^T x)_j).
Then H_lambda is a stationary mean-zero Gaussian field and
  grad H_lambda(0) ~ N(0,I_n)
for every lambda > 0. On the bounded rotated box
  D = R((0,L) x (0,1)^{n-1}),
the graph-area visible fraction Q_lambda in direction (e,m)/sqrt(1+m^2) satisfies
  E Q_lambda -> 1 as lambda decreases to 0,
whereas
  limsup_{lambda -> infinity} E Q_lambda <= 1-delta_n
for a constant delta_n > 0, defined in the proof.

Thus the full gradient law, including its nondegenerate covariance, is identical at every scale, while expected visibility is not. The proof below applies to every process family satisfying these hypotheses; the following triangular choice is a concrete explicit instance.


