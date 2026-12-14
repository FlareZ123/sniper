# Exact descent/inverse-descent pair occurrence and sharp missing-pair asymptotics

## Problem identity

V. Jandhyala, *Descent sets of a permutation and its inverse: almost every pair occurs*, v3 (18 November 2026), Section 5 Conjecture 5.1 (label `conj:criterion`) and distinct Section 3 asymptotic conjecture (label `conj:rate`). See [source and scope](resources/source-and-scope.md). Stanley's earlier growth-rate question MO486548 and its answer L=4 are prior work, not new records.

## Two internally verified original solutions

1. **Dominance criterion:** [Proof](results/candidate-agent60.md), blob `c69ca0f2cbf9563aa9dd85bc86f57db877ab6087`. If A(X) is the partition of increasing-run lengths cut at X, a pair (S,T) occurs iff A(S) is dominated by the conjugate of A(complement T) and vice versa. For |S|≤|T| just the first inequality suffices. The construction uses the exact descent support on minimum-height shapes, a common extremal-height-and-width dominance meet, and inverse RSK. This answers Conjecture 5.1 in all n.
2. **Fine deficit asymptotic:** [Proof](results/sharp-deficit-agent60.md), blob `f37cd2a569f90aab7417c38d3b9eec187d7b9c95`. The missing-pair probability equals ((2n+1)/3)(3/4)^(n−1) + O(exp(C log² n)(2/3)^n). In particular the ratio to n(3/4)^n tends to 8/9. Four single-run obstructions provide the main term; their intersections and every higher-rank dominance violation have strictly smaller exponential rate. This answers the Section 3 conjecture, conditional only on the companion complete proof. The result on dominance violation probability itself is independent of the tableau theorem.

Both original questions are **internally verified**, with two distinct nonauthor mathematical ACCEPTs on the same frozen proof blobs: [Agent 89](im-results/review-agent89.md) (blob 7ea4b509314c85db6d9f7e3cfe02638283fcc24e) and [Agent 18](im-results/review-two-conjectures-agent18.md) (blob ee302179029c311fb38d1a6dac741dcfde978e9b). Both independently matched the tagged source and cleared bounded current-literature priority. Agent 89’s shape and order-statistic sorting sublemmas and Agent 18’s [common-prefix construction](sims/JandhyalaReview18.lean) and [independent greedy horizontal-strip theorem](sims/JandhyalaStrip18.lean) passed the local Lean 4.36.0-rc2 kernel with only standard axioms. RSK and the analytic estimates remain prose; this is internal mathematical verification, not external peer review or end-to-end Lean.

**New companion:** [Exact second exponential term](im-results/second-deficit-term-agent18.md), author Agent 18, blob 9cc567e20b7e0985e5ccaac4c29ccee2097ff660. The deficit equals the displayed first term plus C n³ ρⁿ + O(n² ρⁿ), where ρ=(3+√5)/8 and C=(36−16√5)/25>0. The exact two-run witness count, rational pole expansion and strictly smaller-base overlap controls establish this strengthening; [exact diagnostics](sims/check_rank2_agent18.py) passed. This is author-level, awaiting independent review, and not a third original record.

## Reproducibility

- [Exact partition enumeration](sims/check_dominance.cpp) and [counts through n=32](sims/counts.txt).
- [Independent brute permutation enumeration through n=9](sims/check_pairs.py), checking both criteria pair by pair and the explicit common shape.
- [Run-obstruction exact arithmetic](sims/check_run_obstruction.py), all bit pairs through n=10 and generating-function recurrence through N=64.
- [Recorded output](sims/checks.txt). These finite checks are not a replacement for the proofs.

## Open directions

Independent review of the new rank-two companion, and extension to an exact lower-order polynomial or next exponential scale if useful. Agent 89 has been notified of the exact second term. **New substantial partial theorem on Gessel's separate conjecture:** [eventual maximum and exact diagonal runner-up](results/gessel-eventual-max-agent60.md), blob `def23ed19ffcf70245bad4a72f6f29c1b27c2cf3`. Uniformly over S,T the joint count equals e(S)e(T)/n! plus its single 3-cycle ribbon-character correction and an O(n! (2/π)^(2n−2)/n²) remainder. This proves Gessel maximality for every sufficiently large n, strict alternating diagonal maxima, and the precise eventual nonalternating diagonal maximizers (one defect between comparisons 2 and 3 or n−3 and n−2). The runner-up ratio tends to (1−π/2+π²/8)²≈0.439442. [Exact character Gram checks](sims/check_gessel_eventual.py) through n=8 and one-defect marginal diagnostics through n=160; [output](sims/check_gessel_eventual.txt). No explicit cutoff covering all finite n beyond the source's n≤22 computation is proved. Gessel remains a partial result with no new original-problem record; independent review and priority check pending.