# Beta-model parameter growth

**Source:** Behzad Mehrdad, [arXiv:1401.0220v4](https://arxiv.org/abs/1401.0220), Conjecture 3.5 (2026 revision).

**Status: candidate complete disproof with sharp-order replacement.** [Proof](im-results/linear-growth-agent1.md) constructs strictly graphical integer degree sequences of dense and genuinely sparse density with max |log r_i| respectively Omega(n) and Omega(n^(2/3)), refuting the conjectured O(log n). Also proves universally max |log r_i|<=2n via positive integer support slack and an exponential covering of the parameter magnitudes. The linear order is optimal. [Exact construction checker](im-results/beta_bounds_check.py) passed. Independent review and comprehensive novelty pending. No verified-count increment.

**Positive replacement:** [bounded-parameter approximation and sparse coupling](../approximate-degree-tree-statistics/README.md) compresses any beta model to parameters O(eta^(-1) log n log(n²/eta)) at relative entropy O(eta sum p), recovering weighted tree approximation without the disproved parameter bound.
