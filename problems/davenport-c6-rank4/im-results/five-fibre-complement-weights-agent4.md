# F5 exhaustive certificate for the five-fibre complementary-weight theorem

The general algebraic theorem, valid over every prime field \(\mathbb F_p\) with \(p\ge5\), is now consolidated in [five-fibre-complement-weights-all-primes-agent4.md](five-fibre-complement-weights-all-primes-agent4.md).

This note records the exact F5 computational cross-check. The weight system has ten variables (one per 2-subset) and three obstruction rows: the selected-pair projection product, the complementary-triple projection product, and the complementary-triple pair sum. A normalized solution exists iff adjoining the all-ones row increases the row rank.

The standard-library replay at [five_fibre_complement_weights_agent4.py](../sims/five_fibre_complement_weights_agent4.py) checks every one of the \(5^5=3125\) ordered projection tuples by exact Gaussian elimination modulo five and checks explicit witnesses in the exceptional solvable strata. Results:
- 2921 tuples admit normalized weights.
- 204 tuples do not: 120 of pattern \(3+2\), 80 of pattern \(4+1\), and 4 of pattern \(5\).
- The nonsolvable strata agree exactly with the general theorem: \(4+1\) with repeated nonzero value, five equal nonzero values, and \(3+2\) with repeated nonzero \(a\) and other value \(b\ne-a\).

For p=5, if the five projections sum to zero, the only nonsolvable stratum is five equal nonzero values. This is the specialization of the general theorem's zero-sum corollary.

The complementary-weight result extends the local selection lemma but does not by itself close the four fractional profile combinations in Issue #5778: their forbidden zero-gap words hit a common fibre, so full product-valued cancellation remains open. No original Davenport solution or verified-solution count change is claimed.
