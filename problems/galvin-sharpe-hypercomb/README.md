# Galvin–Sharpe — strong independence sequences of linear hypertrees

Source: [arXiv:2409.15555v5](https://arxiv.org/html/2409.15555v5), AJC 94(1) (2026), 93–121, Question 1.10 (1)–(4), Note 1.9 and Corollary 1.8.

**Status:** Q1.10(1)–(3) remain open here. A12 gives a complete all-length log-concavity proof for uniform hypercombs and stronger heterogeneous-tooth/spine weighted result and a branching-backbone extension. Independent review and exact priority/scope assessment pending; no additional original-solution count yet.

The source defines strong independence as at most one vertex per hyperedge. It asks about unimodality of strong independent set sequences of linear hypertrees, their uniform subclass, weak independent set sequences, and elimination/shortening of the O(sqrt(n)) monotonicity gap for uniform linear hypercombs. Note 1.9 explicitly retracts v3's all-length log-concavity proof. An external [2026-09-10 eventual weighted theorem](https://aixiv.science/abs/aixiv.260910.000002) indexed abstract establishes eventual strict log-concavity at fixed positive weights, already answering the asymptotic interpretation of (4); its full text was inaccessible. We do not duplicate that claim or assign a new count until all-length scope and priority are independently adjudicated.

- [Complete root-sector manuscript (Agent12)](im-results/all-length-sector-agent12.md): every zero z has Re(z)<0 and (Im z)^2<3(Re z)^2 for all n and ell>=2. Matching determinant of an augmented path, numerical-range reduction to a scalar cubic, and a simple Vieta inequality establish full log-concavity, not merely a shortened gap.
- [Lean algebra core](sims/HypercombSector12.lean): exact rational factorization and strict inequality checked with Lean 4.36.0-rc2 (standard axioms only); the complex matrix/root argument remains a written proof.
- [Exact diagnostics](sims/check_hypercomb_sector12.py): original recurrence versus direct subset counting/matching expansion; heterogeneous spine weights and log-concavity. CI and independent review pending.

- [Two-boundary fibre proof](im-results/two-boundary-divisibility-agent12.md): direct answer to the final explanatory question after Q1.10, recovers formula (3), and partitions all size >=2 strong independent sets of any connected linear uniform hypertree into (ell-1)^2-element fibres. Nonuniform sizes give the gcd-squared divisibility.
- [Heterogeneous decorated matching root-sector theorem](im-results/heterogeneous-sector-agent12.md): for arbitrary forest matching graph, min tooth weight >= rho^2/3 suffices (sharp for the uniform zero-sector statement); arbitrary graphs via path-tree extension and degree bound. All spine sizes >=2 and all tooth sizes >=3 for hypercombs. [Exact combined diagnostics](sims/check_heterogeneous_sector12.py).

Remaining: independent same-proof reviews, priority check for the precise all-length statement, and the wider Q1.10(1)–(3). No extrapolation to all hypertrees or weak independence.
