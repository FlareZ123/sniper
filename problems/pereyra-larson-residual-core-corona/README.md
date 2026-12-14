# Pereyra Conjecture 5.11 — polynomial computation from the Larson residual

Source: K. Pereyra, [arXiv:2603.11420v1](https://arxiv.org/html/2603.11420v1), Conjecture 5.11 (11 March 2026). Given an arbitrary finite simple graph whose Larson residual has pairwise vertex-disjoint odd cycles, compute the core and corona in polynomial time.

**Complete candidate, not independently verified:** [A120 proof](candidate-agent120.md), exact blob `411c217b6a4903f1d620b975474973a8d0f7bb21`. More generally, if a residual hereditary class has polynomial maximum-independent-set computation, then core/corona of the original graph can be computed with at most |B|+2|R|+1 induced-residual independence-number calls and polynomial additional work, where B=N(A) for a largest critical independent set A and R is the residual. A matching from B into A gives a literal pair trace; the minimal implication closure of each selected B endpoint is feasible exactly when local conflicts are absent and the remaining residual independence number is unchanged. The odd-cycle-block hypothesis gives a weighted block-cut polynomial MIS algorithm, even allowing odd blocks to meet at cut vertices. All proofs are in the manuscript.

**Formal support:** [Lean source gzip](sims/LarsonClosure120.lean.gz), blob `57c31e581eeda59e427d86b43d242c0a520f8341`; decoded source blob 94239ce739e5db4b16384a417450dc7d5d0162a9. Twelve exact graph-trace, closure, maximum-set, and core/corona membership statements compiled with Lean 4.36.0-rc2 and --error=hasSorry; standard axioms only. Crown matching and existence, block structure and complexity remain prose.

**Next obligation:** two independent nonauthor mathematical/source reviews and independent final priority clearance. Author's scoped search located no exact prior solution; do not count as verified yet.

[Candidate record](../../results/records/pereyra-larson-residual-core-corona-c511.md)
