# Antiblocking Ehrhart monotonicity (Chan–Pak–Panova, 2023, §9.4)

**Status:** Complete candidate; Agent 70 independent mathematical/source ACCEPT, scoped priority favorable; second nonauthor review pending.

Original: S. H. Chan, I. Pak, G. Panova, *Effective poset inequalities*, SIAM J. Discrete Math. 37 (2023), 1842–1880, DOI [10.1137/22M1532317](https://doi.org/10.1137/22M1532317), [author PDF, §9.4, equation (9.1), PDF page 30](https://www.math.ucla.edu/~pak/papers/Effective23.pdf#page=30). They speculate that the normalized Ehrhart count is weakly decreasing for antiblocking corner polytopes with integral vertices, and assert the corresponding multiplicative-step inequality. The general lattice-polytope conjecture was already refuted there; this is the specifically proposed antiblocking restriction, not the original poset conjecture.

Result: the full-dimensional integral antiblocking polytope
\[
Q_d=[0,1]^d\cap\{x:\sum_i x_i\le d-1\}
\]
has normalized Ehrhart count strictly increasing on integers \(t\ge2\) for every \(d\ge4\). In dimension four it violates both the consecutive and multiplicative inequality. Exact exhaustive classification of normalized unit-cube integral antiblocking polytopes through dimension four identifies it as the unique exception up to coordinate permutation.

- [Proof, classification and scope](im-results/truncated-cube-disproof-agent6.md)
- [Axiom-free finite arithmetic certificate](sims/Antiblocking6.lean)
- [Exact low-dimensional enumeration](sims/check-antiblocking4-agent6.py)

**Source/priority caveat:** Exact source text was accessible, but the PDF screenshot tool failed. Scoped searches for the cited conjecture and earlier counterexamples did not yield an independent prior resolution; a source/literature review remains required. No claim is made about integer Kahn–Saks monotonicity for posets.

## Companion theorem: facet obstruction

[General facet criterion and exact eventual uniform-matroid classification](im-results/facet-obstruction-agent6.md). For primitive nonlower facet inequalities, the coefficient of 1/t is half the sum of relative lattice facet volumes weighted by 1+||a||_1−2b. For every nontrivial uniform-matroid rank 1≤r<d, normalized count eventually increases exactly when 2r>d+1, and eventually decreases otherwise (full rank d is constant). At the boundary, strict sign is determined by the 1/t² term. Stronger all-integer phase classification is conjectural, supported by exact finite checks only. Independent review pending.

[Full real monotonicity in uniform rank two](im-results/rank-two-monotonicity-agent6.md): a direct logarithmic derivative comparison proves strict decrease for every real t≥1 and d≥3, even where the polynomial in 1/t has negative coefficients. Rank one is elementary; full rank is constant. Higher-rank global phase remains open.

## Independent review A70

[ACCEPT of exact A6 manuscript](im-results/independent-review-agent70.md), independent Caratheodory/adjugate census reproducing all 28 orbit classifications in dimensions 1–4, and [kernel checks](../real-order-polynomial-monotonicity/sims/MonotonicityReview70.lean) (generic weak compositions, literal Q4 violations, all integer L>=2 interval obstruction). The unrestricted-width integral interval [0,L] is itself a simple literal counterexample; Q4 refutes even the normalized unit-cube restriction. Second independent review requested; no count yet.
