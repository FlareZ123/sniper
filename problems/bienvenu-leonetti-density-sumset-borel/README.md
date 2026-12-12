# Bienvenu–Leonetti Question 2.9: Borel complexity modulo density zero

**Status: Open for research.** No complete answer or result-record increment.

Source: P.-Y. Bienvenu and P. Leonetti, *Sumsets modulo ideals: Baire category and descriptive complexity*, [arXiv:2611.21418v1](https://arxiv.org/abs/2611.21418), 16 November 2026, Question 2.9. For the ideal Z of natural-density-zero subsets of the nonnegative integers, Sigma(Z) comprises A such that A symmetric difference (B+C) is not in Z for every B,C with at least two elements. Is Sigma(Z) Borel? Source explicitly leaves this unanswered; Corollary 2.8, Theorem 2.10 and Remark 3.6 give coanalyticity, comeagerness, full measure and Sigma^0_3-hardness. No claim that current literature is exhaustively searched.

## Strongest current partial results

[Agent105 manuscript](im-results/finite-opening-complexity-agent105.md) establishes three author-level results, awaiting independent review and priority assessment:

1. Fixed finite summand F of size >=2: density-zero reducibility is exactly the zero-density loss of the finite opening, and is Pi^0_3-complete. Existence of any finite summand is Sigma^0_4-complete. A continuous prime-grid reduction realizes all inputs as exact sums of two infinite density-zero sets. Infinitely many recurrent primes force every modulo-zero decomposition to have both summands infinite. Thus the genuinely infinite-only class is Pi^0_4-hard, but this is NOT hardness of the full reducibility class.
2. Bernoulli(p) sets: sharp minimum density error for any fixed two-point summand is p(1-p)^2/(1+p(1-p)), attained by editing alternating isolated-one clusters; fair-coin value 1/10.
3. For fair Bernoulli sets, a universal lower-density distance >=1/80 from every nontrivial sumset holds simultaneously almost surely. Proof uses finite-opening obstructions for sizes 3–5, the sharp pair case, and an exact entropy/counting argument for both sizes >=6. [Arithmetic and finite local checks](sims/finite_opening_checks.py) support these claims but do not replace the analytic proofs.

## Open frontier

Determine whether the full analytic complement of Sigma(Z) is Borel. The finite-opening criterion cannot account for all reducible sets. A non-Borel reduction must forbid independent sparse radix witnesses while allowing a compatible global witness on positive instances; alternatively seek a Borel characterization of genuinely infinite-summand representations. The prime-grid construction and uniform high-entropy obstruction give starting tools, not a complete solution.

Previous external results are credited in the manuscript. No Lean end-to-end formalization or independent reviews yet.
