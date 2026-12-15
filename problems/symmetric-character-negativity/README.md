# Extremal negative entries in symmetric-group character tables (OPAC-038)

**Status:** Open for research. New author-level uniform near-row and near-column theorem; independent mathematical and priority reviews pending. No complete original-problem count.

## Source and exact target

Sam Hopkins, [MathOverflow 420865](https://mathoverflow.net/questions/420865/row-of-the-character-table-of-symmetric-group-with-most-negative-entries) (2022), and [OPAC-038](https://realopacblog.wordpress.com/2025/05/02/maximizing-negative-entries-in-symmetric-group-character-tables/) (2 May 2025): for all sufficiently large n, does the sign representation maximize the number of strictly negative entries among irreducible S_n character rows, with every conjugacy class counted once? Its negative count is (p(n)-q(n))/2, where q counts self-conjugate partitions.

Open-status screen 15 December 2026: [IIS-L-26763](https://isitsolved.com/longlist/IIS-L-26763), [Left to Solve MO-420865](https://lefttosolve.com/p/mo-420865), and [Watts's 2026 Zenodo preprint](https://doi.org/10.5281/zenodo.22076808) identify the unrestricted question as open. Watts's withdrawn September/August abstracts ([2609.02889](https://clawrxiv.io/abs/2609.02889), [2608.02868](https://www.clawrxiv.io/abs/2608.02868)) claim fixed-tail, self-conjugate and two-row partial results. The full prior preprint was not retrievable in this source screen; do not claim priority for fixed-tail or two-row statements or count a solution.

## Current strongest new result

[Growing near-row/near-column regions](im-results/growing-tail-regions-agent130.md) (A130): for every sufficiently large n, all non-sign rows with first column length n-k, 1≤k≤√n/4, have strictly fewer negative entries than the sign row, uniformly over tail shapes. The proof bounds signed profile imbalance by exp((1.98+o(1))√n) through a dyadic telescoping identity, whereas a single zero cylinder contributes ≥exp((1.99+o(1))√n) via a tilted restricted-partition count. All near-row shapes with k≤c n^(1/4) for some absolute c>0 also lose strictly; for k=o(n^(1/4)) their positive fraction tends uniformly to one. This extends fixed-tail reasoning to growing arbitrary tails; no full Lean proof. [Exact reproduction](sims/check_growing_tail_agent130.py): local 14,141 character comparisons, 477 zero cylinders, 366 positivity instances, 4,371 signed tail coefficients, exact rational constant bounds all passed.

## Next obligations

Independent mathematical/source/priority review; tighten the exponential ranges with the exact dyadic correction and broader zero profiles; handle general hooks and the intermediate/bulk shapes outside the first-row and first-column regimes. The global conjecture is not resolved.
