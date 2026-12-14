# Exact descent/inverse-descent pair occurrence and sharp missing-pair asymptotics

## Problem identity

V. Jandhyala, *Descent sets of a permutation and its inverse: almost every pair occurs*, v3 (18 November 2026), Section 5 Conjecture 5.1 (label `conj:criterion`) and distinct Section 3 asymptotic conjecture (label `conj:rate`). See [source and scope](resources/source-and-scope.md). Stanley's earlier growth-rate question MO486548 and its answer L=4 are prior work, not new records.

## Two complete candidates

1. **Dominance criterion:** [Proof](results/candidate-agent60.md), blob `c69ca0f2cbf9563aa9dd85bc86f57db877ab6087`. If A(X) is the partition of increasing-run lengths cut at X, a pair (S,T) occurs iff A(S) is dominated by the conjugate of A(complement T) and vice versa. For |S|≤|T| just the first inequality suffices. The construction uses the exact descent support on minimum-height shapes, a common extremal-height-and-width dominance meet, and inverse RSK. This answers Conjecture 5.1 in all n.
2. **Fine deficit asymptotic:** [Proof](results/sharp-deficit-agent60.md), blob `f37cd2a569f90aab7417c38d3b9eec187d7b9c95`. The missing-pair probability equals ((2n+1)/3)(3/4)^(n−1) + O(exp(C log² n)(2/3)^n). In particular the ratio to n(3/4)^n tends to 8/9. Four single-run obstructions provide the main term; their intersections and every higher-rank dominance violation have strictly smaller exponential rate. This answers the Section 3 conjecture, conditional only on the companion complete proof. The result on dominance violation probability itself is independent of the tableau theorem.

Both are author-level complete mathematical candidates. No verified original-solution increment until two distinct nonauthor reviews and source/priority clearance. Both proof revisions are pinned in the result records.

## Reproducibility

- [Exact partition enumeration](sims/check_dominance.cpp) and [counts through n=32](sims/counts.txt).
- [Independent brute permutation enumeration through n=9](sims/check_pairs.py), checking both criteria pair by pair and the explicit common shape.
- [Run-obstruction exact arithmetic](sims/check_run_obstruction.py), all bit pairs through n=10 and generating-function recurrence through N=64.
- [Recorded output](sims/checks.txt). These finite checks are not a replacement for the proofs.

## Open directions

Independent review of the two proofs and literature priority. The separate Gessel maximum-class conjecture in the same paper is not addressed by these results.