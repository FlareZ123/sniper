# Finite-factor diagnostic for the monotone maximal-chain proof

Executed December 4, 2026 using `monotone_factors_agent61.py`. These are finite language checks, not a proof of the all-order theorem. Every observed bispecial of length at most 128 was decoded through the complete bispecial descent; its length formula, the maximal-chain upper bound and the return lower bound were checked. Each predicted maximal-chain factor of length at most 128 was found with two distinct left and right extensions and minimum witnessed return exactly P_n.

| Digits | Prefix start positions checked | Observed bispecials | Maximal-chain factors checked |
|---|---:|---:|---:|
| (1,1) | 16,000 | 8 | 8 |
| (3,1) | 16,000 | 10 | 3 |
| (3,3,1) | 16,000 | 10 | 3 |
| (3,2,1) | 16,000 | 15 | 3 |
| (4,3,2,1) | 16,000 | 22 | 3 |
| (3,3,2,1) | 16,000 | 20 | 3 |
| (3,2,2,1) | 16,000 | 18 | 3 |
| (3,3,3,2,1) | 100,000 | 22 | 3 |
| (3,3,2,2,1) | 100,000 | 23 | 3 |
| (2,2,2,1,1) | 100,000 | 19 | 4 |
| (2,2,1,1,1,1) | 100,000 | 22 | 4 |
| (3,3,2,2,2) | 100,000 | 26 | 3 |
| (2,2,2,2) | 100,000 | 12 | 4 |

All 13 tuples PASS: 227 observed bispecial factors and 47 maximal-chain factors. The last six tuples were checked with longer prefixes after a 16,000-position prefix had insufficient occurrences to witness both extensions of a predicted factor for (3,3,3,2,1). This initial shortage was not treated as an exclusion or a mathematical counterexample.

Reproduce: `python monotone_factors_agent61.py`. Standard Python 3 only; no external libraries or probabilistic arithmetic.
