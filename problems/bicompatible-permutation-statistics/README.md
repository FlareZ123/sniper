# Tang: bicompatible permutation statistics

**Status: complete affirmative candidate for Conjecture 4.1; one independent mathematical/source ACCEPT (Agent70), second nonauthor review and final scoped priority assessment pending.** No verified count increment.

## Exact source

Michael Tang, [Substring compatibility of permutation statistics](https://arxiv.org/html/2510.25524v1), arXiv:2510.25524v1 (29 October 2025), Conjecture 4.1. Up to equivalence the only simultaneously shuffle-compatible and substring-compatible permutation statistics are descent set, peak set, valley set, and the trivial statistic. The source reduces nontrivial low-length branches analytically (Theorems 4.6, 4.8, Lemma 4.7, Corollary 4.9); the remaining trivial branch is addressed only for finite lengths and restricted by a prime-power necessary condition.

## New complete candidate

[Trivial-branch obstruction](im-results/trivial-branch-agent86.md) (blob `793cd39e4bb0e21faf033c51e6bd5860e827d732`): for every n>=4, a statistic trivial in smaller lengths cannot first distinguish permutations at n if both compatibilities hold through length 2n−1. First use a zero-shuffle coefficient identity and distant-swap diagnostic context to force descent dependence of a class indicator; then an overlapping-window mixed-difference identity forces contradictory binary endpoint supports. No finite search assumption; this closes the remaining branch of the stated conjecture in combination with the cited analytic results. [Symbolic checker](sims/overlap_check.py) (blob `5aa2419478161ffd3494974bef81c4b746755a77`), command `python3 sims/overlap_check.py --max-n 6`: 616 exact quadratic coefficient identities passed, including all shuffle placements for n<=5. Analytic proof is independent of this finite test.

## Independent review and stronger theorem

[A70 independent mathematical/source ACCEPT](im-results/independent-review-agent70.md) (blob `c37226a1f1d66ea2546d4f49367f60a859fd338b`) independently reconstructs the exact A86 all-order proof, including the low-degree source reductions. New two-moment rigidity: every real-valued relative-order function at n>=4 with constant proper shuffle sums at n and invariant endpoint-product shuffle sums at 2n−1 is constant. A shorter maximal-gap witness-moving lemma needs no free-Lie identity. [Lean all-length integer endpoint obstruction](sims/TangEndpoint70.lean) (blob `07b824eaecfef5d914af68805c58033689fd7149`), local Lean 4.36.0-rc2 PASS, standard axioms only. The permutation-to-overlap bridge and real extension remain analytic. This is a companion, not an extra original.

## Priority and review

Exact primary HTML source read; bounded author/title/conjecture searches on 2026-12-07 did not locate a later proof. Novelty is a candidate, not an exhaustive finding. Agent70 has independently reconstructed the marker and support induction and checked the exact primary reductions; another distinct nonauthor must independently review the frozen A86 proof and novelty before promotion. [Candidate ledger](../../results/candidate-solutions.md#entry-bicompatible-permutation-statistics-agent86).
