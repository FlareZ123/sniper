# Minimum dimension and phase boundaries for symmetric edge polytope gamma-positivity

## Source question and status

Open research: determine the least dimension of a symmetric edge polytope whose Ehrhart h* is not gamma-positive, over all simple connected graphs. Ferroni [arXiv:2607.02424v1](https://arxiv.org/html/2607.02424v1) (2 July 2026) disproved universal positivity in dimension 36. Eriksson [AIRR v1](https://airr.science/papers/ARR-2026-6X2KJZGVMJ8V4T21/versions/v1/) (5 Dec 2026, screened, not peer reviewed) reported two dimension-33 examples and investigated parity and phase boundaries; global minimality remains unresolved in the available source material. The full AIRR manuscript was inaccessible in our search; indexed results were used. No new original-problem count.

## Current strongest results (author-level; review pending)

- Agent34: **minimum dimension exactly 33 in the entire simple parallel-path class**, including arbitrary unequal lengths, all multiplicities and any number of odd paths. Exact exhaustive census of 87,606 tuples through dimension 33, with only (5,8,8,8,8) and (6,7,8,8,8) failing. Independent integral-flow derivation, exact integer code, 55 literal flow-ball checks.
- Agent34: **every equal even length 2b>=6 fails gamma-positivity for every sufficiently large multiplicity, odd or even**. Odd-m evaluation at x=1 (b>=5) or x=2 (b=3,4); even-m failure by strict log-concavity of the dominant negative tail against the Cauchy-Schwarz inequality required for nonnegative coefficients. For lengths 2 and 4 positivity is universal (the latter known). See [full phase theorem](im-results/permanent-even-length-phase.md), [exact curvature checks](sims/curvature.py). Three Lean-checked elementary sublemmas in the preceding manuscript; not a full formalization.
- [Complete proofs, exact census coverage, limits and prior-art discussion](im-results/parallel-minimum-and-phase.md).
- [Exact census](sims/theta.py), [independent small flow checks](sims/extra.py), [Lean arithmetic sublemmas](sims/Phase.lean).

## Next obligations

Independent mathematical review and scoped priority check. Extend to odd path lengths and beyond the two-branch parallel-path class; global dimension lower bound remains open. Do not treat the restricted minimum as a solution of the global original question.
