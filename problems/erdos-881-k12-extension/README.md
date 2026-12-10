# Erdős Problem #881: external resolution for every order k >= 3

## Current status (10 December 2026)

**Resolved by external work (preprint; independent review pending).**

Xiao-Hui Yan's preprint [Infinite deletions from asymptotic bases](https://arxiv.org/abs/2612.11282), submitted 7 December 2026, proves a stronger negative answer to Erdős Problem #881 for every integer k >= 3. In particular, it settles the order-12 instance in this dossier. The preprint is not independently audited or peer-reviewed here, so this is classified as resolved by external work, not as an internally verified Sniper solution.

The prior order-12 BEL / residue-trap construction developed in this directory is now an alternative proof program, not a prerequisite for resolving the original problem. Its files are retained as research history and may still be useful for an independent proof or formalization. Their outstanding obligations do not make the original order-12 question open.

## Exact order-12 consequence

Yan's Theorem 1.1 supplies a set A_12 contained in the positive integers such that

\[
\Sigma_{\le 12}(A_{12})=\mathbb N,\qquad
\left|\mathbb N\setminus\Sigma_{\le 11}(A_{12})\right|=\infty,
\]

and for every infinite B contained in A_12 there is a three-element set D contained in B for which

\[
\left|\mathbb N\setminus\Sigma_{\le 13}(A_{12}\setminus D)\right|=\infty.
\]

Here Sigma_le_j(X) denotes sums of at most j elements of X, with repetitions allowed.

The paper's Lemma 2.1 converts this at-most-summand formulation to the exact-summand convention used in the original order-12 target. Put

\[
S=\{1\}\cup\{a+1:a\in A_{12}\}.
\]

For every positive integer n, every j >= 1, and every D contained in A_12,

\[
n\in\Sigma_{\le j}(A_{12}\setminus D)
\iff
n+j\in j\bigl(S\setminus(D+1)\bigr).
\]

The fixed-deletion equivalence is formally checked in [erdos881_at_most_exact_shift.lean](im-results/erdos881_at_most_exact_shift.lean), using Lean 4.36.0-rc2 and Std only. Its at-most-sum definition uses j list slots with zero padding, and its exact-sum definition uses j terms with repetitions allowed. This formalizes the translation lemma, not Yan's construction.

Consequently:

1. 12S contains every integer at least 12, so S is an exact-sum asymptotic basis of order 12.
2. The infinitely many integers omitted by Sigma_le_11(A_12) give infinitely many omissions from 11S, so the least order is 12.
3. Given any infinite B' contained in S, the set B = {a in A_12 : a+1 in B'} is infinite. Choose D contained in B as in Theorem 1.1. Then D+1 is contained in B', and the infinitely many omissions from Sigma_le_13(A_12 minus D) translate to omissions from 13(S minus (D+1)). Since S minus B' is contained in S minus (D+1), the smaller set S minus B' cannot be an exact-sum basis of order 13.
4. If S minus B' were an exact-sum basis of order 12, deleting its summands equal to 1 and subtracting 1 from the others would make A_12 minus B an at-most-12 basis. Since D is contained in B, this would make A_12 minus D an at-most-13 basis, contradicting Theorem 1.1. Thus no infinite deletion leaves an order-12 basis either.

This establishes all three exact-sum conditions in the original order-12 target, conditional only on the correctness of Yan's preprint proof.

## Source and evidence classification

- Xiao-Hui Yan, [Infinite deletions from asymptotic bases](https://arxiv.org/abs/2612.11282), arXiv:2612.11282v1, submitted 7 December 2026. Theorem 1.1 gives the all-k >= 3 result; Lemma 2.1 gives the at-most / exact-sum conversion; Sections 2–5 prove the construction and the dilation to higher orders.
- The paper explicitly states that the answer to Erdős Problem #881 is negative exactly for k >= 3, using Lee's positive result for k = 2.
- The earlier order-17 result of Guillabert and Camelo, [arXiv:2612.07791](https://arxiv.org/abs/2612.07791), is subsumed by Yan's stronger all-orders theorem.
- The original problem page is [Erdős Problem #881](https://www.erdosproblems.com/881). Its historical status predates these December 2026 preprints.

**Verification boundary:** the exact-sum shift lemma is kernel-checked in the Lean file above. This repository has not reconstructed Yan's complete Section 3–4 construction or obtained two independent persistent-identity reviews. Do not count this external result in the internally verified solution total. Reopen the target only if a concrete gap is found in the preprint or if a stronger independent verification is undertaken.

## Retained independent order-12 route

The following work remains available but is no longer needed to establish the original question:

- [One-phase 11-slot BEL argument](im-results/k12-one-phase-proof.md).
- [Repaired stage-forbidden Lean source](im-results/k12_stage_forbiddens_agent33.lean).
- [Repaired B5 half-budget Lean source](im-results/k12_half_budget_b5_agent33.lean).
- [Counting and exponent certificates](im-results/erdos881_k12_counting.lean) and [exponent certificate](im-results/erdos881_k12_exponent_certificate.lean).
- [Phase-invariant analysis](im-results/erdos881_k12_phase_invariant.lean).

The previous candidate's unresolved obligations (complete BEL formalization, full planting/stage integration, and independent review) concern only that alternative proof. Preserve these files; do not present their former open status as the current status of Erdős Problem #881.
