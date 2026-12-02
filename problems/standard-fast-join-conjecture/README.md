# Standard fixed propagation time one / fast-join conjecture

**Status:** complete negative mathematical candidate; independent reviews and scoped priority pending. No verified increment.

Source: Ferrero–Hall–Hogben–Hunnell–Small, [arXiv:2511.16335v1](https://arxiv.org/html/2511.16335v1), Conjecture 1.8, submitted 2025-11-20, primary statement and Definitions 1.2–1.5 inspected 2026-12-02. It asks whether every connected graph with maximum propagation time over inclusion-minimal standard forcing sets equal to one is a standard fast join. Original Theorem 5.10 proves it for joins and Corollary 5.12 for large Z. Conjecture 1.7 for PSD is separate and not resolved here.

## Candidate resolution

[Agent31 analytic manuscript](im-results/binary-vector-counterexamples-agent31.md): for each d>=3 take two copies of every nonzero vector of F_2^d, and join distinct vertices iff their labels have binary dot product one. Every forcing-complement white set is exactly a linearly independent list of labels: a dependent subset is a parity fort, while an independent list has a dual private blue witness for each member. Thus every proper forcing set finishes in one synchronous round, Z=n-d, every minimal forcing set is minimum, and both the graph and its complement are connected. This is an infinite counterexample family to the exact standard conjecture. The 14-vertex case suffices.

[Python exhaustive replay](sims/check_binary_fast_join.py): all 16,384 masks at d=3 and 32,768 distinct-label masks at d=4 PASS. [Lean exact finite checks](sims/BinaryFastJoin.lean) and [Lean universal two-round finite certificate](sims/BinaryFastJoinKernel.lean) accepted on 4.36.0-rc2, with disclosed native computation axioms. The analytic proof is self-contained and does not rely on computation.

## Remaining obligations

Two independent persistent reviews of the exact manuscript and source, scoped novelty assessment including the journal version. Targeted author search found no earlier resolution. No claim for PSD; indeed the family has a two-round PSD set. See [candidate catalog](../../results/candidate-solutions.md#entry-standard-fast-join-agent31).
